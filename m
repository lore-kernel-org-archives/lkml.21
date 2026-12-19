Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681949;
	b=CBBdLRCAYqXA0hOaRK8GTvxpr3kPghuuR5rUHVfMNRvY97HLq86NfUqjDHauWQ5kR28H
	 9h1DtAaDsRH/nr2iQdD1j2S+r+vm1LJKDwixy528X8YasYI/nrp4dK9OVvt6Xz8o7myXL
	 MexAkILOQg/TT9TIxNkoShjPSeRvUBh8jshnxMnH2HGko34/tx36L2Arw/FZLIgaKak9q
	 YT2wDRMnCIdyp6ZHvXC8sOkIVJ4zZFX3NQ8r/CdR4J8LGyT5acitUn4elvgqbrd8UNTeJ
	 E//akzWTXh5zSpGkcT+A2OOpl3Lpu79bUkatvuMt27PjiIkwmzubq8bOgPueL9LotMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681949;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=cjKVXzTGi3TqXdi5CDeueZzRseHeG+IoM+B4OH1jKvA=;
	b=Wf6rxGg1b9CoPUCl8NTLLuWGcufxD/VsOebONeLsTh0i+Krpc7hucC6j4X97bPfI+wIC
	 CySoF31estSm5KLpYEi3Qr+GQPRbhiofn0K4jfmahjlZHXPlzM/RMMziFFvvpQk+iFUSQ
	 eUq7XQhI+8Ttoxj2RJyK1lpG6looeKIiniFUxyrmEhvoVWLN/Dep8cotcvgA+UiuJTTrG
	 h9IQMlgr92ioMgcpPTLS+s9jjMmZM3Wi5cxCM8SNlOhAg6FaRpRKJPEq4dXuhZNhSQBsT
	 yP4m2MGoZTj9wxNhM+IQrKLBfaM/QvyTYTuwmROJgoZbrTU193cWH4l060OTPlswcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4fGG4sO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7971606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4fGG4sO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48721F000DA;
	Sat, 19 Dec 2026 12:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681949;
	bh=cjKVXzTGi3TqXdi5CDeueZzRseHeG+IoM+B4OH1jKvA=;
	h=Date:From:To:Cc:Subject:References;
	b=C4fGG4sOiS2JzK03qdgfJNv9By2YB+w5Bkmf7zB5YLseiuEPxrP+oemDmYYjmBEYa
	 TCKLo7Nna6TGlfyX1s8LbkA3mGTqVehunwK65shMgPYLeBnzkycTxEWo2R9ZcUMuS3
	 PFYwo6V9nhW2CjKyQMRLc7hxj2/gv+BaqeoU9CIVMl14xq3mfo3e7c6I/OBocQsGEA
	 +JA2o5n/6+mixDnB+oeEDka3HSlIVBLL0Vf1JiNITth4KS89kSTamXUXiQiyvz4oQj
	 A/tBwxIQMI4GhpyT4L5m4O2YwaaLe8D4uuv7tocbGAWu4RMVmXTWkTsnf8LcCRmOnr
	 rGRFHXSfl+uhg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetC8-00000006Mhr-49p4;
	Sat, 19 Dec 2026 07:05:48 -0500
Message-ID: <20261219120548.799122001@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:25 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>
Subject: [for-next][PATCH 01/16] selftests/ftrace: Support multiple error positions in
 ftrace_errlog_check()
References: <20261219120524.122461600@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Masami Hiramatsu <mhiramat@kernel.org>

Update ftrace_errlog_check() to accept multiple '^' error position
markers in the command string and succeed if the caret position
reported in error_log matches any one of them.

This is a remedy for the previously submitted filter error position
fix patch [1], which corrects the reported caret position in the
kernel filter parser and updates tracing-error-log.tc accordingly.
Because newer ftracetest suites are also run against older kernels
that do not have the parser position fix, allowing a test case to
specify both the new and old caret positions (with a comment
explaining why) preserves backwards compatibility without weakening
other tests.

[1] https://lore.kernel.org/linux-trace-kernel/179323794702.740114.679129900715570251.stgit@devnote2/

Link: https://patch.msgid.link/179622480672.618733.5201288220652463257.stgit@devnote2
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 .../testing/selftests/ftrace/test.d/functions | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/functions b/tools/testing/selftests/ftrace/test.d/functions
index 826141e299e5..80c0cf3d5e2d 100644
--- a/tools/testing/selftests/ftrace/test.d/functions
+++ b/tools/testing/selftests/ftrace/test.d/functions
@@ -191,9 +191,11 @@ FUNCTION_FORK=`(if grep '\bkernel_clone\b' /proc/kallsyms > /dev/null; then
                 echo kernel_clone; else echo '_do_fork'; fi)`
 
 # Since probe event command may include backslash, explicitly use printf "%s"
-# to NOT interpret it.
+# to NOT interpret it. Multiple '^' markers may be specified when older and
+# newer kernels report different error positions; matching any one succeeds.
 ftrace_errlog_check() { # err-prefix command-with-error-pos-by-^ command-file
-    pos=$(printf "%s" "${2%^*}" | wc -c) # error position
+    local command rest head pos N
+
     command=$(printf "%s" "$2" | tr -d ^)
     echo "Test command: $command"
     echo > error_log
@@ -201,7 +203,21 @@ ftrace_errlog_check() { # err-prefix command-with-error-pos-by-^ command-file
     grep "$1: error:" -A 3 error_log
     N=$(tail -n 1 error_log | wc -c)
     # "  Command: " and "^\n" => 13
-    test $(expr 13 + $pos) -eq $N
+
+    rest="$2"
+    pos=0
+    while true; do
+        case "$rest" in
+            *^*) ;;
+            *) return 1 ;;
+        esac
+        head=${rest%%^*}
+        rest=${rest#*^}
+        pos=$((pos + ${#head}))
+        if [ $((13 + pos)) -eq "$N" ]; then
+            return 0
+        fi
+    done
 }
 
 # Helper to get the tracefs mount point
-- 
2.53.0
