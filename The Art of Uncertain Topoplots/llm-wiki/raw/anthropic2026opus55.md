---
id: "anthropic2026opus55"
title: "Claude Opus 5.5 Model"
source_file: "The Art of Uncertain Topoplots/papers/ai-tools/anthropic2026opus55.pdf"
source_sha256: "4af144fbfcb0b8e5e9a130f2663287283bf4b79e9f79f6a1ceeff147bdad38aa"
extraction_format: 1
---

# Claude Opus 5.5 Model — extracted text

> Machine-extracted from the archived PDF. Page and passage anchors are stable for this exact source hash. Check the PDF when layout, equations, tables, or OCR matter.

<a id="page-001"></a>

## PDF page 1

<a id="p001-b001"></a>

<!-- p001-b001 -->
Claude Platform Docs

<a id="p001-b002"></a>

<!-- p001-b002 -->
Models & pricing  Models

<a id="p001-b003"></a>

<!-- p001-b003 -->
Models overview

<a id="p001-b004"></a>

<!-- p001-b004 -->
Claude is a family of state-of-the-art large language models developed by Anthropic.
Compare the current lineup, find the model ID for every platform, and open each
model’s page for its full specs and resources.

<a id="p001-b005"></a>

<!-- p001-b005 -->
 Choosing a model  Pricing  Migration guide

<a id="p001-b006"></a>

<!-- p001-b006 -->
Latest models

<a id="p001-b007"></a>

<!-- p001-b007 -->
If you’re unsure which model to use, start with Claude Opus 5.5 for most workloads. Use Claude
Fable 5.2 for demanding reasoning and long-horizon agentic work, or when your evals on Claude
Opus 5.5 at higher effort still fall short. All current models support text and image input, text
output, multilingual capabilities, vision, and tool use.

<a id="p001-b008"></a>

<!-- p001-b008 -->
Claude Fable 5.2     Claude Opus 5.5     Claude Sonnet                    Claude Haiku
                                                      5.5                              5.5
             For demanding        For long-running
             reasoning and long-  agentic coding and  The best                         For high-volume,
             horizon agentic      knowledge work      combination of                   latency-sensitive
             work                                     speed and                        tasks such as
                                                      intelligence                     classification,
                                                                                       extraction, and
Comparative  Moderate             Moderate            Fast                             routing
latency
                                                                                       Fastest
Pricing
             $8 / input MTok      $4 / input MTok     $2 / input MTok                  From $0.10 /
             $40 / output         $20 / output        $10 / output                     input MTok
             MTok                 MTok                MTok                             From $0.50 /
                                                                                       output MTok

<a id="p001-b009"></a>

<!-- p001-b009 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1                     1/13

<a id="page-002"></a>

## PDF page 2

<a id="p002-b001"></a>

<!-- p002-b001 -->
Claude Platform Docs                   Models overview

<a id="p002-b002"></a>

<!-- p002-b002 -->
Claude API ID         claude-fable- claude-opus-        claude-                        claude-
                                                        sonnet-5-5                     haiku-5-5
                      5-2              5-5

<a id="p002-b003"></a>

<!-- p002-b003 -->
Capabilities          Adaptive (always Adaptive (always Adaptive                       Adaptive

<a id="p002-b004"></a>

<!-- p002-b004 -->
Thinking              on)              on)                                             medium
                                                                                       1M tokens
Default effort        high             medium           high                           128K tokens
Context window                                                                         Jun 2026
Max output            1M tokens        1M tokens        1M tokens
Reliable knowledge                                                                     Jun 2026
cutoff                128K tokens      128K tokens      128K tokens                    Not sooner than
Additional details                                                                     October 7,
Training data cutoff  Jun 2026         Jun 2026         Jun 2026                       2027
Retirement
                      Jun 2026         Jun 2026         Jun 2026

<a id="p002-b005"></a>

<!-- p002-b005 -->
Not sooner than  Not sooner than  Not sooner than
                      November 9,      September 22,    September 28,
                      2027             2027             2027

<a id="p002-b006"></a>

<!-- p002-b006 -->
Model IDs             claude-fable- claude-opus-        claude-                        claude-
                                                        sonnet-5-5                     haiku-5-5
Claude API alias      5-2              5-5

<a id="p002-b007"></a>

<!-- p002-b007 -->
Amazon Bedrock ID     global.anthro    anthropic.cla    anthropic.cla                  anthropic.cl
                      pic.claude-      ude-opus-5-5     ude-sonnet-5-                  aude-haiku-
Claude Models on      fable-5-2                         5                              5-5
Google Cloud
(Google managed)      claude-fable- claude-opus-        claude-                        claude-
ID                                                      sonnet-5-5                     haiku-5-5
Microsoft Foundry     5-2              5-5
ID
                      claude-fable- claude-opus-        claude-                        claude-
Claude Platform on                                      sonnet-5-5                     haiku-5-5
AWS ID                5-2              5-5
                                                        claude-                        claude-
Claude Models on      claude-fable- claude-opus-        sonnet-5-5                     haiku-5-5
Google Cloud
                      5-2              5-5              claude-                        claude-
                                                        sonnet-5-5                     haiku-5-5
                      claude-fable- claude-opus-

<a id="p002-b008"></a>

<!-- p002-b008 -->
5-2              5-5

<a id="p002-b009"></a>

<!-- p002-b009 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1                   2/13

<a id="page-003"></a>

## PDF page 3

<a id="p003-b001"></a>

<!-- p003-b001 -->
Claude Platform Docs                  Models overview

<a id="p003-b002"></a>

<!-- p003-b002 -->
(Anthropic
   managed) ID

<a id="p003-b003"></a>

<!-- p003-b003 -->
Once you’ve picked a model, learn how to make your first API call. To understand how model IDs,
aliases, and snapshots work, see Model IDs and versioning. For the reliable-knowledge and
training-data cutoffs behind each model, see Anthropic’s Transparency Hub.

<a id="p003-b004"></a>

<!-- p003-b004 -->
All models

<a id="p003-b005"></a>

<!-- p003-b005 -->
Older models might still be available, but where possible, you should default to the latest models.
To move to a newer model, see the migration guides. For retirement dates, see model
deprecations.

<a id="p003-b006"></a>

<!-- p003-b006 -->
Model                 Capabilities    Max output   Base tokens                         Output

<a id="p003-b007"></a>

<!-- p003-b007 -->
Name                  Context window  128K tokens  Input                               $40 / MTok
                                      128K tokens                                      $20 / MTok
Claude Fable          1M tokens       128K tokens  $8 / MTok                           $10 / MTok
5.2                                   128K tokens                                      From $0.50 / MTok
                      1M tokens       128K tokens  $4 / MTok                           $40 / MTok
Claude Opus                           128K tokens                                      $50 / MTok
5.5                   1M tokens       128K tokens  $2 / MTok                           $50 / MTok
                                      128K tokens                                      $50 / MTok
Claude Sonnet         1M tokens       128K tokens  From $0.10 / MTok                   $50 / MTok
5.5                                   128K tokens                                      $25 / MTok
                      1M tokens       128K tokens  $8 / MTok                           $25 / MTok
Claude Haiku          1M tokens                    $10 / MTok
5.5                   1M tokens                    $10 / MTok
                      1M tokens                    $10 / MTok
Mythos 5.2 Claude    1M tokens                    $10 / MTok
                      1M tokens                    $5 / MTok
Claude Fable 5.1      1M tokens                    $5 / MTok

<a id="p003-b008"></a>

<!-- p003-b008 -->
Mythos 5.1 Claude 

<a id="p003-b009"></a>

<!-- p003-b009 -->
Claude Fable 5

<a id="p003-b010"></a>

<!-- p003-b010 -->
Mythos 5 Claude 

<a id="p003-b011"></a>

<!-- p003-b011 -->
Claude Opus 5

<a id="p003-b012"></a>

<!-- p003-b012 -->
Claude Opus
4.8

<a id="p003-b013"></a>

<!-- p003-b013 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1                     3/13

<a id="page-004"></a>

## PDF page 4

<a id="p004-b001"></a>

<!-- p004-b001 -->
Claude Platform Docs                  Models overview

<a id="p004-b002"></a>

<!-- p004-b002 -->
Model                 Capabilities    Max output   Base tokens                         Output

<a id="p004-b003"></a>

<!-- p004-b003 -->
Name                  Context window  128K tokens  Input                               $25 / MTok
                                      128K tokens                                      $25 / MTok
Claude Opus           1M tokens       64K tokens   $5 / MTok                           $25 / MTok
4.7                   1M tokens       32K tokens   $5 / MTok                           $75 / MTok
                      200K tokens     32K tokens   $5 / MTok                           $75 / MTok
Claude Opus           200K tokens     128K tokens  $15 / MTok                          $10 / MTok
4.6                   200K tokens     128K tokens  $15 / MTok                          $15 / MTok
                      1M tokens       64K tokens   $2 / MTok                           $15 / MTok
Claude Opus           1M tokens       64K tokens   $3 / MTok                           $15 / MTok
4.5                   200K tokens     64K tokens   $3 / MTok                           $5 / MTok
                      200K tokens                  $3 / MTok
Opus 4.1 Claude      200K tokens                  $1 / MTok

<a id="p004-b004"></a>

<!-- p004-b004 -->
Opus 4 Claude 

<a id="p004-b005"></a>

<!-- p004-b005 -->
Claude Sonnet
5

<a id="p004-b006"></a>

<!-- p004-b006 -->
Claude Sonnet
4.6

<a id="p004-b007"></a>

<!-- p004-b007 -->
Claude Sonnet
4.5

<a id="p004-b008"></a>

<!-- p004-b008 -->
Sonnet 4 Claude 

<a id="p004-b009"></a>

<!-- p004-b009 -->
Claude Haiku
4.5

<a id="p004-b010"></a>

<!-- p004-b010 -->
Using the Models API

<a id="p004-b011"></a>

<!-- p004-b011 -->
You can query model capabilities and token limits programmatically with the Models API. The
response includes max_input_tokens , max_tokens , and a capabilities object for every
available model.

<a id="p004-b012"></a>

<!-- p004-b012 -->
Each model in the response also has a line field, which names the model line it belongs to.
Claude Opus 4.5 and Claude Opus 4.6 both report opus . Use line to group models, for
example, in a model picker. line is null when a model belongs to no line. Read line instead
of inferring it from the model’s id . Anthropic might add more lines, so don’t treat the set of
values as fixed.

<a id="p004-b013"></a>

<!-- p004-b013 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1              4/13

<a id="page-005"></a>

## PDF page 5

<a id="p005-b001"></a>

<!-- p005-b001 -->
Claude Platform Docs  Models overview

<a id="p005-b002"></a>

<!-- p005-b002 -->
Each model’s capabilities object includes thinking.types.disabled , which reports
whether the model accepts thinking: {type: "disabled"} , the setting that turns thinking off.
supported is false when the model rejects "disabled" with a 400 error, and true on a
model that doesn’t support thinking. Even when supported is true , the API can still reject a
"disabled" request for another reason. One such reason is an effort level that the model
doesn’t allow with thinking off.

<a id="p005-b003"></a>

<!-- p005-b003 -->
Each model’s capabilities object also includes thinking.types.between_tools , which
reports whether the model accepts thinking: {type: "between_tools"} , the setting that
turns off up-front thinking. supported is false when the model rejects "between_tools"
with a 400 error. Even when supported is true , the API can still reject a "between_tools"
request for another reason, such as an effort level that the model doesn’t allow with
"between_tools" . For Claude Sonnet 5.5, for example, the Models API reports
thinking.types.between_tools.supported as true and
thinking.types.disabled.supported as false .

<a id="p005-b004"></a>

<!-- p005-b004 -->
Each model’s capabilities object also includes server_tools , which reports whether the
model accepts the web search and code execution tools. It doesn’t cover other server tools, such
as web fetch. server_tools.web_search.supported and
server_tools.code_execution.supported are true when the model accepts at least one
version of that tool, not necessarily every version. server_tools.supported is true when the
model accepts at least one of the two tools. Even when a tool is supported, your organization’s
settings can still cause a request that uses it to fail. For example, an administrator can disable
web search.

<a id="p005-b005"></a>

<!-- p005-b005 -->
The top-level code_execution capability is a different check. It reports whether code that
Claude runs in the code execution tool can call the request’s other tools, as in programmatic tool
calling. For Claude Haiku 4.5, for example, the Models API reports
server_tools.code_execution.supported as true and code_execution.supported as
false .

<a id="p005-b006"></a>

<!-- p005-b006 -->
The API reference lists the List Models endpoint’s parameters and full response.

<a id="p005-b007"></a>

<!-- p005-b007 -->
List Models

<a id="p005-b008"></a>

<!-- p005-b008 -->
 GET /v1/models

<a id="p005-b009"></a>

<!-- p005-b009 -->
List available models.

<a id="p005-b010"></a>

<!-- p005-b010 -->
Query parameters after_id before_id lifecycle limit

<a id="p005-b011"></a>

<!-- p005-b011 -->
after_id: optional string
    ID of the object to use as a cursor for pagination. When provided, returns the page of results
    immediately after this object.

<a id="p005-b012"></a>

<!-- p005-b012 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1               5/13

<a id="page-006"></a>

## PDF page 6

<a id="p006-b001"></a>

<!-- p006-b001 -->
Claude Platform Docs  Models overview

<a id="p006-b002"></a>

<!-- p006-b002 -->
before_id: optional string
    ID of the object to use as a cursor for pagination. When provided, returns the page of results
    immediately before this object.

<a id="p006-b003"></a>

<!-- p006-b003 -->
lifecycle: optional array of "active" or "deprecated" or "retired"
    Filter the list to models in any of the given lifecycle stages ( active , deprecated , or
     retired ). Up to 3 values. When omitted, the list contains the active and deprecated
    models; retired models appear only when retired is requested explicitly.
    maxItems: 3

<a id="p006-b004"></a>

<!-- p006-b004 -->
One of the following:
       "active"
       "deprecated"
       "retired"

<a id="p006-b005"></a>

<!-- p006-b005 -->
limit: optional number
    Number of items to return per page.
    Defaults to 20 . Ranges from 1 to 1000 .

<a id="p006-b006"></a>

<!-- p006-b006 -->
default: 20, minimum: 1, maximum: 1000

<a id="p006-b007"></a>

<!-- p006-b007 -->
Headers anthropic-version anthropic-workspace-id

<a id="p006-b008"></a>

<!-- p006-b008 -->
"anthropic-version": optional string
    The version of the Claude API you want to use.
    Read more about versioning and our version history here.

<a id="p006-b009"></a>

<!-- p006-b009 -->
"anthropic-workspace-id": optional string
    Optional header to select the Workspace for this request. The value is a Workspace ID (for
    example, wrkspc_011CZkZaBF1tNoB5wlCeusgy ).
    Only needed for credentials that can act on more than one Workspace. A credential that
    belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

<a id="p006-b010"></a>

<!-- p006-b010 -->
Returns data first_id has_more last_id

<a id="p006-b011"></a>

<!-- p006-b011 -->
data: array of ModelInfo
       type: "model"
       Object type.
       For Models, this is always "model" .

<a id="p006-b012"></a>

<!-- p006-b012 -->
default: model

<a id="p006-b013"></a>

<!-- p006-b013 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1               6/13

<a id="page-007"></a>

## PDF page 7

<a id="p007-b001"></a>

<!-- p007-b001 -->
Claude Platform Docs  Models overview

<a id="p007-b002"></a>

<!-- p007-b002 -->
  id: string
      Unique model identifier.
  
      capabilities: ModelCapabilities or null
      Object mapping capability names to their support details. Keys are always present for all
      known capabilities.

<a id="p007-b003"></a>

<!-- p007-b003 -->
batch: CapabilitySupport
         Whether the model supports the Batch API.

<a id="p007-b004"></a>

<!-- p007-b004 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p007-b005"></a>

<!-- p007-b005 -->
citations: CapabilitySupport
         Whether the model supports citation generation.

<a id="p007-b006"></a>

<!-- p007-b006 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p007-b007"></a>

<!-- p007-b007 -->
code_execution: CapabilitySupport
         Whether code that the model runs in the code execution tool can call the request's
         other tools, as in programmatic tool calling and dynamic filtering for web search and
         web fetch. Support for the code execution tool itself is in
         server_tools.code_execution .

<a id="p007-b008"></a>

<!-- p007-b008 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p007-b009"></a>

<!-- p007-b009 -->
context_management: ContextManagementCapability
         Context management support and available strategies.

<a id="p007-b010"></a>

<!-- p007-b010 -->
clear_thinking_20251015: CapabilitySupport or null
            Whether the clear_thinking_20251015 strategy is supported.

<a id="p007-b011"></a>

<!-- p007-b011 -->
supported: boolean
               Whether this capability is supported by the model.

<a id="p007-b012"></a>

<!-- p007-b012 -->
clear_tool_uses_20250919: CapabilitySupport or null
            Whether the clear_tool_uses_20250919 strategy is supported.

<a id="p007-b013"></a>

<!-- p007-b013 -->
supported: boolean
               Whether this capability is supported by the model.

<a id="p007-b014"></a>

<!-- p007-b014 -->
compact_20260112: CapabilitySupport or null
            Whether the compact_20260112 strategy is supported.

<a id="p007-b015"></a>

<!-- p007-b015 -->
supported: boolean
               Whether this capability is supported by the model.

<a id="p007-b016"></a>

<!-- p007-b016 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1            7/13

<a id="page-008"></a>

## PDF page 8

<a id="p008-b001"></a>

<!-- p008-b001 -->
Claude Platform Docs  Models overview

<a id="p008-b002"></a>

<!-- p008-b002 -->
      supported: boolean
           Whether this capability is supported by the model.

        effort: EffortCapability
        Effort (reasoning_effort) support and available levels.

<a id="p008-b003"></a>

<!-- p008-b003 -->
high: CapabilitySupport
           Whether the model supports high effort level.

<a id="p008-b004"></a>

<!-- p008-b004 -->
supported: boolean
              Whether this capability is supported by the model.

<a id="p008-b005"></a>

<!-- p008-b005 -->
low: CapabilitySupport
           Whether the model supports low effort level.

<a id="p008-b006"></a>

<!-- p008-b006 -->
supported: boolean
              Whether this capability is supported by the model.

<a id="p008-b007"></a>

<!-- p008-b007 -->
max: CapabilitySupport
           Whether the model supports max effort level.

<a id="p008-b008"></a>

<!-- p008-b008 -->
supported: boolean
              Whether this capability is supported by the model.

<a id="p008-b009"></a>

<!-- p008-b009 -->
medium: CapabilitySupport
           Whether the model supports medium effort level.

<a id="p008-b010"></a>

<!-- p008-b010 -->
supported: boolean
              Whether this capability is supported by the model.

<a id="p008-b011"></a>

<!-- p008-b011 -->
supported: boolean
           Whether this capability is supported by the model.

<a id="p008-b012"></a>

<!-- p008-b012 -->
xhigh: CapabilitySupport or null
           Whether the model supports xhigh effort level.

<a id="p008-b013"></a>

<!-- p008-b013 -->
supported: boolean
              Whether this capability is supported by the model.

<a id="p008-b014"></a>

<!-- p008-b014 -->
image_input: CapabilitySupport
        Whether the model accepts image content blocks.

<a id="p008-b015"></a>

<!-- p008-b015 -->
supported: boolean
           Whether this capability is supported by the model.

<a id="p008-b016"></a>

<!-- p008-b016 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1  8/13

<a id="page-009"></a>

## PDF page 9

<a id="p009-b001"></a>

<!-- p009-b001 -->
Claude Platform Docs  Models overview

<a id="p009-b002"></a>

<!-- p009-b002 -->
 pdf_input: CapabilitySupport
    Whether the model accepts PDF content blocks.
 
       supported: boolean
       Whether this capability is supported by the model.

<a id="p009-b003"></a>

<!-- p009-b003 -->
server_tools: ServerToolsCapability
    Whether this model supports the web search and code execution server tools.
    supported is true when the model supports at least one of the tools. A supported tool
    can still be rejected for your organization, for example when an admin has turned web
    search off.

<a id="p009-b004"></a>

<!-- p009-b004 -->
code_execution: CapabilitySupport
       Whether the model supports the code execution tool: true when the model supports
       at least one version of the tool, not necessarily every version.

<a id="p009-b005"></a>

<!-- p009-b005 -->
supported: boolean
          Whether this capability is supported by the model.

<a id="p009-b006"></a>

<!-- p009-b006 -->
supported: boolean
       Whether this capability is supported by the model.

<a id="p009-b007"></a>

<!-- p009-b007 -->
web_search: CapabilitySupport
       Whether the model supports the web search tool: true when the model supports at
       least one version of the tool, not necessarily every version.

<a id="p009-b008"></a>

<!-- p009-b008 -->
supported: boolean
          Whether this capability is supported by the model.

<a id="p009-b009"></a>

<!-- p009-b009 -->
structured_outputs: CapabilitySupport
    Whether the model supports structured output / JSON mode / strict tool schemas.

<a id="p009-b010"></a>

<!-- p009-b010 -->
supported: boolean
       Whether this capability is supported by the model.

<a id="p009-b011"></a>

<!-- p009-b011 -->
thinking: ThinkingCapability
    Thinking capability and supported type configurations.

<a id="p009-b012"></a>

<!-- p009-b012 -->
supported: boolean
       Whether this capability is supported by the model.

<a id="p009-b013"></a>

<!-- p009-b013 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1      9/13

<a id="page-010"></a>

## PDF page 10

<a id="p010-b001"></a>

<!-- p010-b001 -->
Claude Platform Docs  Models overview

<a id="p010-b002"></a>

<!-- p010-b002 -->
   types: ThinkingTypes
      Supported thinking type configurations.

<a id="p010-b003"></a>

<!-- p010-b003 -->
adaptive: CapabilitySupport
         Whether the model accepts thinking with type 'adaptive' (the model decides
         whether and how much to think).

<a id="p010-b004"></a>

<!-- p010-b004 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p010-b005"></a>

<!-- p010-b005 -->
between_tools: CapabilitySupport
         Whether the model accepts thinking with type 'between_tools' (thinking turned
         off, and any short progress updates the model writes between tool calls come
         back as thinking blocks). False exactly when a request that sends it gets a 400
         from this model. A request that sends 'between_tools' can still be rejected for
         another reason, such as an effort level the model does not allow with thinking off.

<a id="p010-b006"></a>

<!-- p010-b006 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p010-b007"></a>

<!-- p010-b007 -->
disabled: CapabilitySupport
         Whether the model accepts thinking with type 'disabled' (thinking turned off).
         False exactly when a request that sends it gets a 400 from this model. True on a
         model that does not support thinking. A request that sends 'disabled' can still be
         rejected for another reason, such as an effort level the model does not allow with
         thinking off.

<a id="p010-b008"></a>

<!-- p010-b008 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p010-b009"></a>

<!-- p010-b009 -->
enabled: CapabilitySupport
         Whether the model accepts thinking with type 'enabled' (extended thinking with a
         caller-set budget_tokens ).

<a id="p010-b010"></a>

<!-- p010-b010 -->
supported: boolean
            Whether this capability is supported by the model.

<a id="p010-b011"></a>

<!-- p010-b011 -->
created_at: string
RFC 3339 datetime string representing the time at which the model was released. May be
set to an epoch value if the release date is unknown.

<a id="p010-b012"></a>

<!-- p010-b012 -->
format: date-time

<a id="p010-b013"></a>

<!-- p010-b013 -->
deprecated_at: string or null
RFC 3339 datetime string representing the time of the model's most recent deprecation.
Populated for deprecated and retired models; null while the model is active .

<a id="p010-b014"></a>

<!-- p010-b014 -->
format: date-time

<a id="p010-b015"></a>

<!-- p010-b015 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1         10/13

<a id="page-011"></a>

## PDF page 11

<a id="p011-b001"></a>

<!-- p011-b001 -->
Claude Platform Docs  Models overview

<a id="p011-b002"></a>

<!-- p011-b002 -->
  display_name: string
   A human-readable name for the model.

   lifecycle: "active" or "deprecated" or "retired"
   The model's current lifecycle stage.

<a id="p011-b003"></a>

<!-- p011-b003 -->
active : The model is available for use, open to new adopters, and not scheduled for
         retirement.
          deprecated : The model remains callable for organizations with existing access, but
         is headed for retirement and closed to new adopters.
          retired : The model is no longer available for use; inference requests naming it fail.
         It remains in the catalogue as the historical record of its retirement.

<a id="p011-b004"></a>

<!-- p011-b004 -->
default: active

<a id="p011-b005"></a>

<!-- p011-b005 -->
One of the following:

<a id="p011-b006"></a>

<!-- p011-b006 -->
"active"
      "deprecated"
      "retired"

<a id="p011-b007"></a>

<!-- p011-b007 -->
line: ModelLine or null
   The model line this model belongs to, such as opus for both Claude Opus 4.5 and Claude
   Opus 4.6. More lines may be added. null when the model belongs to no line; do not infer
   a line from the id .

<a id="p011-b008"></a>

<!-- p011-b008 -->
One of the following:

<a id="p011-b009"></a>

<!-- p011-b009 -->
"haiku"
      "sonnet"
      "opus"
      "fable"
      "mythos"

<a id="p011-b010"></a>

<!-- p011-b010 -->
max_input_tokens: number or null
   Maximum input context window size in tokens for this model.

<a id="p011-b011"></a>

<!-- p011-b011 -->
max_tokens: number or null
   Maximum value for the max_tokens parameter when using this model.

<a id="p011-b012"></a>

<!-- p011-b012 -->
retires_at: string or null
   RFC 3339 datetime string representing the model's currently scheduled retirement date.
   The schedule can be revised until retirement occurs; null while the model is active or
   while no retirement is scheduled. A past date on a deprecated model means retirement is
   overdue, not that it has occurred: lifecycle is the retirement signal.

<a id="p011-b013"></a>

<!-- p011-b013 -->
format: date-time

<a id="p011-b014"></a>

<!-- p011-b014 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1             11/13

<a id="page-012"></a>

## PDF page 12

<a id="p012-b001"></a>

<!-- p012-b001 -->
Claude Platform Docs  Models overview

<a id="p012-b002"></a>

<!-- p012-b002 -->
first_id: string or null
First ID in the data list. Can be used as the before_id for the previous page.

<a id="p012-b003"></a>

<!-- p012-b003 -->
has_more: boolean
Indicates if there are more results in the requested page direction.

<a id="p012-b004"></a>

<!-- p012-b004 -->
last_id: string or null
Last ID in the data list. Can be used as the after_id for the next page.

<a id="p012-b005"></a>

<!-- p012-b005 -->
Prompt and output performance

<a id="p012-b006"></a>

<!-- p012-b006 -->
Current Claude models excel in:

<a id="p012-b007"></a>

<!-- p012-b007 -->
Performance: Top-tier results in reasoning, coding, multilingual tasks, long-context
      handling, honesty, and image processing. See Prompting best practices for general and
      model-specific prompting guidance.

<a id="p012-b008"></a>

<!-- p012-b008 -->
Engaging responses: Claude models are ideal for applications that require rich, human-like
      interactions. If you prefer more concise responses, adjust your prompts to guide the model
      toward the output length you want. Refer to the prompt engineering guides for details.

<a id="p012-b009"></a>

<!-- p012-b009 -->
Output quality: When migrating from a previous model generation, you might notice larger
      improvements in overall performance. If you’re on Claude Opus 5 or earlier, see the Claude
      Opus 5.5 migration guide.

<a id="p012-b010"></a>

<!-- p012-b010 -->
Get started with Claude

<a id="p012-b011"></a>

<!-- p012-b011 -->
Whether you’re a developer looking to integrate Claude into your applications or a user wanting
to experience the power of AI firsthand, the following resources can help.

<a id="p012-b012"></a>

<!-- p012-b012 -->
                                                Choosing a model

<a id="p012-b013"></a>

<!-- p012-b013 -->
Intro to Claude       Quickstart                  Establish criteria and pick
                                                  the right model for your
Explore Claude’s      Learn how to make your      use case.
capabilities and      first API call in minutes.
development flow.

<a id="p012-b014"></a>

<!-- p012-b014 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1             12/13

<a id="page-013"></a>

## PDF page 13

<a id="p013-b001"></a>

<!-- p013-b001 -->
Claude Platform Docs       Models overview

<a id="p013-b002"></a>

<!-- p013-b002 -->
Pricing                                           

<a id="p013-b003"></a>

<!-- p013-b003 -->
Complete pricing,          Model deprecations      Claude Console
including batch discounts
and prompt caching rates.  Lifecycle status and    Craft and test prompts
                           retirement commitments  directly in your browser.
                           for every model.

<a id="p013-b004"></a>

<!-- p013-b004 -->
Looking to chat with Claude? Visit claude.ai. If you have questions, contact the support team or
the Discord community.

<a id="p013-b005"></a>

<!-- p013-b005 -->
https://platform.claude.com/docs/en/models/overview as of Nov 26, 2026, 3:04 PM GMT+1             13/13
