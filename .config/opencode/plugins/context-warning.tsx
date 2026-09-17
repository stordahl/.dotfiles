/** @jsxImportSource @opentui/solid */
import type { AssistantMessage } from "@opencode-ai/sdk/v2"
import type { TuiPlugin, TuiPluginApi, TuiPluginModule, TuiSlotContext } from "@opencode-ai/plugin/tui"
import { createSignal } from "solid-js"

const CONTEXT_FRACTION_LIMIT = 0.4
const ABSOLUTE_TOKEN_LIMIT = 200_000

type SessionPromptRightProps = {
  session_id: string
}

function latestAssistantMessage(api: TuiPluginApi, sessionID: string) {
  const messages = api.state.session.messages(sessionID)
  for (let i = messages.length - 1; i >= 0; i--) {
    const message = messages[i]
    if (message.role === "assistant" && message.tokens.output > 0) return message
  }
}

function usedTokens(message: AssistantMessage) {
  const computed =
    message.tokens.input +
    message.tokens.output +
    message.tokens.reasoning +
    message.tokens.cache.read +
    message.tokens.cache.write

  return Math.max(message.tokens.total ?? 0, computed)
}

function modelContextLimit(api: TuiPluginApi, message: AssistantMessage) {
  return api.state.provider.find((provider) => provider.id === message.providerID)?.models[message.modelID]?.limit.context
}

function warning(api: TuiPluginApi, sessionID: string) {
  const message = latestAssistantMessage(api, sessionID)
  if (!message) return

  const tokens = usedTokens(message)
  const contextLimit = modelContextLimit(api, message)
  const threshold = Math.min(
    contextLimit ? Math.floor(contextLimit * CONTEXT_FRACTION_LIMIT) : ABSOLUTE_TOKEN_LIMIT,
    ABSOLUTE_TOKEN_LIMIT,
  )

  if (tokens <= threshold) return

  return {
    tokens,
    percentage: contextLimit ? Math.round((tokens / contextLimit) * 100) : undefined,
  }
}

function formatTokens(tokens: number) {
  if (tokens >= 1_000_000) return `${(tokens / 1_000_000).toFixed(1)}M`
  if (tokens >= 1_000) return `${Math.round(tokens / 1_000)}k`
  return tokens.toLocaleString()
}

const tui: TuiPlugin = async (api) => {
  const [version, setVersion] = createSignal(0)
  const refresh = () => setVersion((current) => current + 1)

  api.event.on("message.updated", refresh)
  api.event.on("message.removed", refresh)
  api.event.on("session.compacted", refresh)
  api.event.on("session.status", refresh)

  api.slots.register({
    id: "context-warning.status-line",
    slots: {
      session_prompt_right: (ctx: TuiSlotContext, props: SessionPromptRightProps) => {
        version()

        const current = warning(api, props.session_id)
        if (!current) return null

        const percent = current.percentage === undefined ? "" : ` ${current.percentage}%`
        return <text fg={ctx.theme.current.error}>CTX WARNING{percent} {formatTokens(current.tokens)} tokens</text>
      },
    },
  } as never)
}

const plugin: TuiPluginModule & { id: string } = {
  id: "context-warning",
  tui,
}

export default plugin
