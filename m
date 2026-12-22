Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955028;
	b=DMiD1OiXQMIf27A7lGuEg2zQnCpPSs2GuzFvFism4JgYrX39CD5Llyx5r0dqEnMnjqO+
	 mtQKpl44UdKg/6O65+Fn6Fe8NNaunj1zMb2G4vmMqeDsXWOKphtkcS7nJt+7Cm0XWBFK6
	 CdLWDV23q+HixPsjyuly1ymvgvKhMieU/WDkUBfFQ7wWb6ahrLEivezWX43AoBVa3amZJ
	 1+MSz5Uxcaq2E5fD/hM1NvjGoAOyiyFjqPvvuJVT4v+vLFTQBVtqLXeH70OLRLPy1YmrQ
	 ++EjdEv4RTompQzvIHdsWaI9XONxdx0f8kmdDeFGlSmg5HaTinqT6AM9Ao2m0DKbzmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DsClsT04jyXNKEXxBmm+KGoJOfEm6NzI8h4dQlZGjeQ=;
	b=thSKb8qN7eUdsuJ1JWZXMDgoLM9r+7yCEq+dC7AiOH27O0Vm2RdrvJbseeAbRi82UPyn
	 6skx63nJh8Z9bSnuNQUfJAjbJzdWF7diYDxn7nOkmMvjvS9czXn0E/BkUX46z08vyfrDc
	 PjE7xdNEefSKc3slsKIIEnWTqHGgt6DH2xBztPVMVDzYlIP/SDKaSNOGLPMqi0A6UaTyx
	 Sj2704mildR6GpKDbU9e+FjtR8HTENdAOkwTmT4QL/X1i4MRl1a6vg7WQuQbq1Zq2YItc
	 WUrqdTMmwWKbA8SoyFGYCh7iFOnAIIbYMqy0P83HLoWPEuA+r8ltqy8Xio4xok94NVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClFv5JCp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C87606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClFv5JCp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C751E1F000D9;
	Tue, 22 Dec 2026 15:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955028;
	bh=DsClsT04jyXNKEXxBmm+KGoJOfEm6NzI8h4dQlZGjeQ=;
	h=From:To:Cc:Subject:Date;
	b=ClFv5JCpu0hyIDT66a5xoFQe/CuHiF3Sv8g6uQfdojfXLZc6NamfneGDqHxPnsCDn
	 sHw3cMVuzjJ3ozrHQLci6bqgseUFjq1Im5ejQdWnoPnd6irGvr9fAByl5O0mDObrmO
	 ApIt/sa/WNKmwiZwnPeRG7epq54HLbN4c/a6MJoGrETOaWl3rKFbP+bFa8Jl9WX77v
	 CjkUpBWJIM+ajl8u5/vC9u6PnFswpMxUHawVlRLNqV0EaFmikVl09eQWX95sq3dMKt
	 mnlqCepUPiKdolzLLafyZKc6uQQmgHRZurwkmBi9yiMcMSFNL6WSQCC1rs8/Jbkp9r
	 lE2J/Gy3dtnow==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>, Thorsten Blum <blum@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] bootconfig: Updates for v7.5
Date: Wed, 23 Dec 2026 00:57:05 +0900
Message-ID: <undine-1797955025430876479-ff018fdfc7e2f352@undined.local>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Linus,


Bootconfig updates for v7.5:

- init: Use scnprintf() to simplify setup_command_line()
  Replace deprecated strcpy() calls in setup_command_line() with
  scnprintf() for bounds-checked formatting and track
  saved_command_line_len directly without extra strlen() calls.

- tools/bootconfig: Export reliability fixes in ftrace2bconf.sh
  * Quote comma-separated CPU masks, event filters containing bootconfig
    delimiters, and event actions with embedded quotes so exported configs
    remain valid bootconfig syntax.
  * Preserve event trigger filters and paused histogram states, and convert
    display-only trigger counts (:unlimited, :count=N) to replayable
    trigger syntax.
  * Improve histogram dependency resolution: recognize underscores in
    variable names, ignore filter strings when scanning variables, reset
    variable tracking per trace instance, retry until no progress is made,
    and preserve per-event enable state on retry.
  * Guard function graph tracer files (such as max_graph_depth) so tracing
    state exports cleanly when the function graph tracer is disabled.

- tools/bootconfig: Replay and helper fixes in bconf2ftrace.sh/ftrace.sh
  * Skip the global ftrace.event.enable key in the per-event loop and read
    the documented ftrace.notraces key instead of ftrace.notrace.
  * Quote command strings passed to eval and structured histogram filter
    values to prevent field splitting and wildcard expansion.
  * Preserve filters when resetting histogram triggers and restore the
    initial tracing CPU mask during --init.
  * Match bootconfig keys literally in xbc.sh helpers instead of
    interpolating them as regular expressions.

Please pull the latest bootconfig-v7.5 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
bootconfig-v7.5

Tag SHA1: 857e95ddb5d34d50beafe8c0ef67ebaf2c1b83fc
Head SHA1: 91865e81e5b79643549160e529078aed181b2ddd


Eduardo Mucelli Rezende Oliveira (19):
      tools/bootconfig: Quote CPU masks containing comma-separated words
      tools/bootconfig: Fix enabling all events in bconf2ftrace.sh
      tools/bootconfig: Preserve event trigger filters in ftrace2bconf.sh
      tools/bootconfig: Recognize underscores in histogram variables
      tools/bootconfig: Quote event filters in ftrace2bconf.sh
      tools/bootconfig: Export replayable event trigger counts
      tools/bootconfig: Reset histogram variable tracking for each instance
      tools/bootconfig: Preserve paused histograms in ftrace2bconf.sh
      tools/bootconfig: Read the documented ftrace.notraces key
      tools/bootconfig: Preserve quotes in exported event actions
      tools/bootconfig: Ignore filter strings when resolving histogram variables
      tools/bootconfig: Resolve histogram dependencies until no progress is made
      tools/bootconfig: Match literal keys in tracing script helpers
      tools/bootconfig: Preserve filters when resetting histogram triggers
      tools/bootconfig: Quote command strings when applying ftrace settings
      tools/bootconfig: Preserve structured histogram filter strings
      tools/bootconfig: Reset the tracing CPU mask with --init
      tools/bootconfig: Preserve event enable state when retrying histograms
      tools/bootconfig: Export tracing state without the function graph tracer

Thorsten Blum (1):
      init: Use scnprintf() to simplify setup_command_line()

----
 init/main.c                              | 54 ++++++++++------------
 tools/bootconfig/scripts/bconf2ftrace.sh |  9 ++--
 tools/bootconfig/scripts/ftrace.sh       | 19 ++++++--
 tools/bootconfig/scripts/ftrace2bconf.sh | 79 ++++++++++++++++++++++++++------
 tools/bootconfig/scripts/xbc.sh          | 13 ++++--
 5 files changed, 118 insertions(+), 56 deletions(-)
---------------------------
diff --git a/init/main.c b/init/main.c
index f14780345051..6565263a3312 100644
--- a/init/main.c
+++ b/init/main.c
@@ -683,36 +683,31 @@ static inline void smp_prepare_cpus(unsigned int maxcpus) { }
  */
 static void __init setup_command_line(char *command_line)
 {
-	size_t len, xlen = 0, ilen = 0;
+	size_t xlen = 0, ilen = 0;
+	size_t saved_cmdline_size;
+	size_t static_cmdline_size;
 
 	if (extra_command_line)
 		xlen = strlen(extra_command_line);
 	if (extra_init_args) {
-		extra_init_args = strim(extra_init_args); /* remove trailing space */
-		ilen = strlen(extra_init_args) + 4; /* for " -- " */
+		extra_init_args = strim(extra_init_args);
+		ilen = strlen(extra_init_args) + strlen(" -- ");
 	}
 
-	len = xlen + strlen(boot_command_line) + ilen + 1;
+	/* Keep bootconfig kernel parameters before any "--" separator. */
+	saved_cmdline_size = xlen + strlen(boot_command_line) + ilen + 1;
+	saved_command_line = memblock_alloc_or_panic(saved_cmdline_size, SMP_CACHE_BYTES);
+	saved_command_line_len = scnprintf(saved_command_line, saved_cmdline_size, "%s%s",
+					   extra_command_line ?: "", boot_command_line);
 
-	saved_command_line = memblock_alloc_or_panic(len, SMP_CACHE_BYTES);
-
-	len = xlen + strlen(command_line) + 1;
-
-	static_command_line = memblock_alloc_or_panic(len, SMP_CACHE_BYTES);
-
-	if (xlen) {
-		/*
-		 * We have to put extra_command_line before boot command
-		 * lines because there could be dashes (separator of init
-		 * command line) in the command lines.
-		 */
-		strcpy(saved_command_line, extra_command_line);
-		strcpy(static_command_line, extra_command_line);
-	}
-	strcpy(saved_command_line + xlen, boot_command_line);
-	strcpy(static_command_line + xlen, command_line);
+	static_cmdline_size = xlen + strlen(command_line) + 1;
+	static_command_line = memblock_alloc_or_panic(static_cmdline_size, SMP_CACHE_BYTES);
+	scnprintf(static_command_line, static_cmdline_size, "%s%s",
+		  extra_command_line ?: "", command_line);
 
 	if (ilen) {
+		size_t len;
+
 		/*
 		 * Append supplemental init boot args to saved_command_line
 		 * so that user can check what command line options passed
@@ -722,19 +717,16 @@ static void __init setup_command_line(char *command_line)
 		 */
 		if (initargs_offs) {
 			len = xlen + initargs_offs;
-			strcpy(saved_command_line + len, extra_init_args);
-			len += ilen - 4;	/* strlen(extra_init_args) */
-			strcpy(saved_command_line + len,
-				boot_command_line + initargs_offs - 1);
+			len += scnprintf(saved_command_line + len, saved_cmdline_size - len, "%s%s",
+					 extra_init_args, boot_command_line + initargs_offs - 1);
 		} else {
-			len = strlen(saved_command_line);
-			strcpy(saved_command_line + len, " -- ");
-			len += 4;
-			strcpy(saved_command_line + len, extra_init_args);
+			len = saved_command_line_len;
+			len += scnprintf(saved_command_line + len, saved_cmdline_size - len,
+					 " -- %s", extra_init_args);
 		}
-	}
 
-	saved_command_line_len = strlen(saved_command_line);
+		saved_command_line_len = len;
+	}
 }
 
 /*
diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index ba29f7411f62..3df9ca78c51c 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -41,7 +41,7 @@ fi
 run_cmd() { # command
 	echo "$*"
 	if [ x"$APPLY" != x ]; then # apply command
-		eval $*
+		eval "$*"
 	fi
 }
 
@@ -64,7 +64,7 @@ fi
 
 if [ x"$INIT" != x ]; then
 	. `dirname $0`/ftrace.sh
-	(cd $TRACEFS; initialize_ftrace)
+	(cd "$TRACEFS" && initialize_ftrace) || exit 1
 fi
 
 . `dirname $0`/xbc.sh
@@ -163,7 +163,7 @@ print_one_histogram() { # prefix
 	print_hist_actions ${1} "onmatch" "event"
 
 	if xbc_has_key "${1}.filter"; then
-		echo -n " if "`xbc_get_val ${1}.filter`
+		printf ' if %s' "$(xbc_get_val ${1}.filter)"
 	fi
 }
 
@@ -218,6 +218,7 @@ setup_events() { # prefix("ftrace" or "ftrace.instance.INSTANCE") [instance]
 	prefix="${1}.event"
 	if xbc_has_branch ${1}.event; then
 		for grpev in `xbc_subkeys ${1}.event 2`; do
+			[ "$grpev" = "enable" ] && continue
 			setup_event $prefix ${grpev%.*} ${grpev#*.} $2
 		done
 	fi
@@ -257,7 +258,7 @@ setup_instance() { # [instance]
 	set_value_of ${instance}.tracer ${instancedir}/current_tracer
 	set_array_of ${instance}.ftrace.filters \
 		${instancedir}/set_ftrace_filter
-	set_array_of ${instance}.ftrace.notrace \
+	set_array_of ${instance}.ftrace.notraces \
 		${instancedir}/set_ftrace_notrace
 
 	if xbc_has_key ${instance}.alloc_snapshot; then
diff --git a/tools/bootconfig/scripts/ftrace.sh b/tools/bootconfig/scripts/ftrace.sh
index cc5250c64699..cf3b5b72eb33 100644
--- a/tools/bootconfig/scripts/ftrace.sh
+++ b/tools/bootconfig/scripts/ftrace.sh
@@ -21,13 +21,13 @@ reset_trigger_file() {
     # remove action triggers first
     grep -H ':on[^:]*(' $@ |
     while read line; do
-        cmd=`echo $line | cut -f2- -d: | cut -f1 -d"["`
+	cmd=`echo "$line" | cut -f2- -d: | sed -e 's/ \[active\]$//' -e 's/ \[paused\]$//'`
 	file=`echo $line | cut -f1 -d:`
 	echo "!$cmd" >> $file
     done
     grep -Hv ^# $@ |
     while read line; do
-        cmd=`echo $line | cut -f2- -d: | cut -f1 -d"["`
+	cmd=`echo "$line" | cut -f2- -d: | sed -e 's/ \[active\]$//' -e 's/ \[paused\]$//'`
 	file=`echo $line | cut -f1 -d:`
 	echo "!$cmd" > $file
     done
@@ -86,10 +86,19 @@ clear_synthetic_events() { # reset all current synthetic events
     done
 }
 
+default_tracing_cpumask() (
+    # A new trace instance starts with all CPUs enabled in its mask.
+    instance=$(mktemp -d instances/bootconfig-XXXXXX) || exit 1
+    trap 'rmdir "$instance" || exit 1' EXIT
+    trap 'exit 1' HUP INT TERM
+    cat "$instance/tracing_cpumask"
+)
+
 initialize_ftrace() { # Reset ftrace to initial-state
 # As the initial state, ftrace will be set to nop tracer,
 # no events, no triggers, no filters, no function filters,
-# no probes, and tracing on.
+# no probes, all CPUs, and tracing on.
+    default_mask=$(default_tracing_cpumask) || return 1
     disable_tracing
     reset_tracer
     reset_trigger
@@ -106,5 +115,9 @@ initialize_ftrace() { # Reset ftrace to initial-state
     [ -f synthetic_events ] && echo > synthetic_events
     [ -f snapshot ] && echo 0 > snapshot
     clear_trace
+    if ! printf '%s\n' "$default_mask" > tracing_cpumask; then
+        enable_tracing
+        return 1
+    fi
     enable_tracing
 }
diff --git a/tools/bootconfig/scripts/ftrace2bconf.sh b/tools/bootconfig/scripts/ftrace2bconf.sh
index f62372adbfd5..72a4e7ebe375 100755
--- a/tools/bootconfig/scripts/ftrace2bconf.sh
+++ b/tools/bootconfig/scripts/ftrace2bconf.sh
@@ -45,14 +45,20 @@ emit_kv() { # key =|+= value
 }
 
 global_options() {
-	val=`cat $TRACEFS/max_graph_depth`
-	[ $val != 0 ] && emit_kv kernel.ftrace_graph_max_depth = $val
-	if grep -qv "^#" $TRACEFS/set_graph_function $TRACEFS/set_graph_notrace ; then
+	if [ -f "$TRACEFS/max_graph_depth" ]; then
+		val=$(cat "$TRACEFS/max_graph_depth")
+		[ "$val" != 0 ] && emit_kv kernel.ftrace_graph_max_depth = "$val"
+	fi
+	for filter in "$TRACEFS/set_graph_function" "$TRACEFS/set_graph_notrace"; do
+		if [ ! -f "$filter" ] || ! grep -qv "^#" "$filter"; then
+			continue
+		fi
 		cat 1>&2 << EOF
 # WARN: Cannot export kernel.ftrace_graph_filter and kernel.ftrace_graph_notrace.
 # Only the expanded function list is available.
 EOF
-	fi
+		break
+	done
 }
 
 kprobe_event_options() {
@@ -85,14 +91,12 @@ synth_event_options() {
 }
 
 # Variables resolver
-DEFINED_VARS=
-UNRESOLVED_EVENTS=
 
 defined_vars() { # event-dir
-	grep "^hist" $1/trigger | grep -o ':[a-zA-Z0-9]*='
+	grep "^hist" $1/trigger | sed 's/ if .*//' | grep -o ':[a-zA-Z0-9_]*='
 }
 referred_vars() {
-	grep "^hist" $1/trigger | grep -o '$[a-zA-Z0-9]*'
+	grep "^hist" $1/trigger | sed 's/ if .*//' | grep -o '$[a-zA-Z0-9_]*'
 }
 
 event_is_enabled() { # enable-file
@@ -116,8 +120,35 @@ per_event_options() { # event-dir
 		done
 		DEFINED_VARS="$DEFINED_VARS "`defined_vars $evdir`
 	fi
-	grep -v "^#" $evdir/trigger | while read action active; do
-		emit_kv $PREFIX.event.$group.$event.actions += \'$action\'
+	grep -v "^#" $evdir/trigger |
+		sed -e '/^hist:.* \[paused\]$/s/^hist:/hist:pause:/' \
+			-e 's/ \[active\]$//' -e 's/ \[paused\]$//' |
+		while IFS= read -r action; do
+		action_cmd=${action%% *}
+		action_rest=${action#"$action_cmd"}
+		case "$action_cmd" in
+		hist:*) ;;
+		*:unlimited)
+			action="${action_cmd%:unlimited}$action_rest";;
+		*:count=*)
+			action="${action_cmd%:count=*}:${action_cmd##*:count=}$action_rest";;
+		esac
+		case "$action" in
+		*\'*)
+			case "$action" in
+			*\"*)
+				case "$action" in
+				*[,\;\#\}]*)
+					cat 1>&2 << EOF
+# WARN: $PREFIX.event.$group.$event.actions cannot be quoted for bootconfig. Skip it.
+EOF
+					continue;;
+				esac;;
+			*) action="\"$action\"";;
+			esac;;
+		*) action="'$action'";;
+		esac
+		emit_kv $PREFIX.event.$group.$event.actions += "$action"
 	done
 
 	if [ $GROUP_ENABLED -eq 0 ] && event_is_enabled $evdir/enable; then
@@ -125,6 +156,19 @@ per_event_options() { # event-dir
 	fi
 	val=`cat $evdir/filter`
 	if [ "$val" != "none" ]; then
+		case "$val" in
+		*[,\;\#\}]*)
+			case "$val" in
+			*\"*\'*|*\'*\"*)
+				cat 1>&2 << EOF
+# WARN: $PREFIX.event.$group.$event.filter cannot be quoted for bootconfig. Skip it.
+EOF
+				return;;
+			*\"*) val="'$val'";;
+			*) val="\"$val\"";;
+			esac
+			;;
+		esac
 		emit_kv $PREFIX.event.$group.$event.filter = "$val"
 	fi
 }
@@ -135,12 +179,19 @@ retry_unresolved() {
 	for evdir in $unresolved; do
 		event=${evdir##*/}
 		group=${evdir%/*}; group=${group##*/}
+		GROUP_ENABLED=$ALL_ENABLED
+		if [ "$ALL_ENABLED" -eq 0 ] &&
+		   event_is_enabled "$INSTANCE/events/$group/enable"; then
+			GROUP_ENABLED=1
+		fi
 		per_event_options $evdir
 	done
 }
 
 event_options() {
 	# PREFIX and INSTANCE must be set
+	DEFINED_VARS=
+	UNRESOLVED_EVENTS=
 	if [ $PREFIX = "ftrace" ]; then
 		# define the dynamic events
 		kprobe_event_options
@@ -164,10 +215,10 @@ event_options() {
 			per_event_options $INSTANCE/events/$group/$event
 		done
 	done
-	retry=0
-	while [ $retry -lt 3 ]; do
+	while [ "$UNRESOLVED_EVENTS" ]; do
+		prev_unresolved=$UNRESOLVED_EVENTS
 		retry_unresolved
-		retry=$((retry + 1))
+		[ "$prev_unresolved" = "$UNRESOLVED_EVENTS" ] && break
 	done
 	if [ "$UNRESOLVED_EVENTS" ]; then
 		cat 1>&2 << EOF
@@ -239,7 +290,7 @@ instance_options() { # [instance-name]
 	fi
 	val=`cat $INSTANCE/tracing_cpumask`
 	if [ `echo $val | sed -e s/f//g`x != x ]; then
-		emit_kv $PREFIX.cpumask = $val
+		emit_kv $PREFIX.cpumask = "\"$val\""
 	fi
 	val=`cat $INSTANCE/tracing_on`
 	if [ "$val" = "0" ]; then
diff --git a/tools/bootconfig/scripts/xbc.sh b/tools/bootconfig/scripts/xbc.sh
index 1f0ebf50dd2d..16ee590661b4 100644
--- a/tools/bootconfig/scripts/xbc.sh
+++ b/tools/bootconfig/scripts/xbc.sh
@@ -36,21 +36,26 @@ xbc_get_val() { # key [maxnum]
 	if [ "$2" ]; then
 		MAXOPT="-L $2"
 	fi
-	grep "^$1 =" $XBC_TMPFILE | cut -d= -f2- | \
+	awk -v key="$1" '$1 == key && $2 == "="' "$XBC_TMPFILE" | cut -d= -f2- | \
 		sed -e 's/", /" /g' -e "s/',/' /g" | \
 		xargs $MAXOPT -n 1 echo
 }
 
 xbc_has_key() { # key
-	grep -q "^$1 =" $XBC_TMPFILE
+	awk -v key="$1" '$1 == key && $2 == "=" { found = 1 }
+		END { exit !found }' "$XBC_TMPFILE"
 }
 
 xbc_has_branch() { # prefix-key
-	grep -q "^$1" $XBC_TMPFILE
+	awk -v key="$1" '$1 == key || index($1, key ".") == 1 { found = 1 }
+		END { exit !found }' "$XBC_TMPFILE"
 }
 
 xbc_subkeys() { # prefix-key depth [subkey-pattern]
 	__keys=`echo $1 | sed "s/\./ /g"`
 	__s=`nr_args $__keys`
-	grep "^$1$3" $XBC_TMPFILE | cut -d= -f1| cut -d. -f$((__s + 1))-$((__s + $2)) | uniq
+	awk -v key="$1" -v pattern="$3" '
+		index($1, key ".") == 1 &&
+		substr($1, length(key) + 1) ~ ("^" pattern) { print $1 }
+	' "$XBC_TMPFILE" | cut -d. -f$((__s + 1))-$((__s + $2)) | uniq
 }

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

