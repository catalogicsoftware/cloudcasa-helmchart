{{/*
The role files of agentPermissions.modes, as a JSON list. Empty when no mode is
given: the agent's account is then bound to cluster-admin. Same rules as the
CloudCasa install file: every mode needs common, and dr also needs restore.
*/}}
{{- define "cloudcasa.agentPermissionFiles" -}}
{{- $ap := .Values.agentPermissions | default dict -}}
{{- $wanted := dict -}}
{{- range ($ap.modes | default list) -}}
  {{- $_ := set $wanted "common" true -}}
  {{- if eq . "dr" -}}
    {{- $_ := set $wanted "dr" true -}}
    {{- $_ := set $wanted "restore" true -}}
  {{- else if or (eq . "backup") (eq . "restore") -}}
    {{- $_ := set $wanted . true -}}
  {{- else -}}
    {{- fail (printf "agentPermissions.modes: unknown mode %q, use dr, backup or restore" .) -}}
  {{- end -}}
{{- end -}}
{{- $files := list -}}
{{- range list "common" "dr" "backup" "restore" -}}
  {{- if hasKey $wanted . -}}{{- $files = append $files . -}}{{- end -}}
{{- end -}}
{{- $files | toJson -}}
{{- end -}}
