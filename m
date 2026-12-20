Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731923;
	b=bXCYiCGIZuRUhL7wxNfnTHMnqgCSRMZ9yrRxo2XAQrWoVHhpLDUaLC1uS4WHGKHSKpPc
	 cOgdtxoDaF1moyRE9ebLDlJoGYxZDR6J1quT6cDqJEov2drTd3Y9pQA6r3F3CKazbVY5u
	 bmWSmPTXJSnBPnXgjzdw0wyBT+peOFiIJi5fgoZA811VyGHxGd3s4BB+urx1OrNnoKuJF
	 ko4+41a8O5pAFk0JcBJg6gqeDVBBKEMlv8eUTPvtaofKaBm49uFImPcdi05KHoMTwLwQp
	 nmt0HfeBJOHykH4kCeSpR0SFmjuG5b1fTuLcEMbvNWbovZYE6aCPI6+j3WqRG41Ae6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731923;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=M/a1cSWm42KHaZjng/x2dHcJFoq1b7WH28aOtnjGslo=;
	b=3+7t/JaSNTKHejKYIHn0Wfpfr9BZ7RYBVWakWfqBVXLa6WQMtrr8cfn6aVeEpHO2vACI
	 BvzRGRJR9tpHffpYZelGLQ+ErvjTfFG8uQMJ9P8hdLZ2/GLLux9XvruFO1xIdlpTpAmGB
	 P45DdH1NpcdgAKE+PNNAKQjj/XQWNk1f0jKOgHO+tl4KZjOaoIcBO21zW3SC8Ru/VQ+DP
	 ybo7GPG1Ji5DpGojg7iSCLLbu1Cm55rq5pCKrDo2s6cHYYRCfCV3dwVij+d7iVVVnfw1s
	 FBCowJPQPxgJikmi5cZ777GcVnGma7FS7CFch/oSeVQqPtktym2oY15+mpB7szafpCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=VncCkQPx;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C165606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C165606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=VncCkQPx
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9E573160ECD;
	Sun, 20 Dec 2026 01:58:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id D1B7132;
	Sun, 20 Dec 2026 01:58:32 +0000 (UTC)
Date: Sat, 19 Dec 2026 20:58:31 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mark Rutland <mark.rutland@arm.com>, Song
 Liu <song@kernel.org>
Subject: [for-next][PATCH] ftrace: Make function_graph_enter() and related
 helpers __always_inline
Message-ID: <20261219205831.7fd63f3a@robin>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: D1B7132
X-Rspamd-Server: rspamout08
X-Stat-Signature: 84pfxk5p6ro1i7p4kx7bx53wpgmogdqm
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19JCynuwe4A+UglZnn7MhJ116eTwlgNe9E=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=M/a1cSWm42KHaZjng/x2dHcJFoq1b7WH28aOtnjGslo=; b=VncCkQPxJ7Qzp9ngpSFr2qDjz5moSpt++yU2ie2CGtxB0PmGs4y7ITaRR1+9h5HAw4SJttO9IFxILBrRemsSFeHwrX3d4vXTiyc4pmliZcDGV9KVsJO/z4vgpuns6H25giDwAeux3HjU1UwMpHvixud0t8f+gaEEr0m4xruwTpo=
X-HE-Tag: 1797731912-712820
X-HE-Meta: U2FsdGVkX1/DUuu+SOGIfVP/A7mCcJiDjq6BngWuqbwRaoKwo9bKzIjGCrntezeJtClLS4UVE/cFYv18hglTp3UZNrzsvd7oinr+kRIOi23hSiURHrZwUBEvkMXMBdI/4/EXUWlhtJOTOMSXGQpkJ4Cj5fDkVtiVaCsDZus8UPCd0CbOVtbLbRwVm/wK+wz+MDScfC6FeeQ9gFxNcwDQUCKkLO4hPk9AeqGxzPlXVQaKrvThTQ/fBNPw6NUSogULODBtTpTMUBPoz86tLAbglX7Aecf8w1hmX5gLdA980ESjVaHZTjiE4a6ctIahZpPDjVOz277OowIE4FEnZjtUszUSwfpYODJvZNdCeudlA6GOG6TOI723623snI7a2UJY7XUpIFK7W3wgkAJd4G2KE3N0XQUt+nDX1poeM8+eYyEZRO46g2Ws4HLawdelbEmBxtM8Q3CIeqFsp1I5I/fpbxYcc/VONNSL9KiooKYiOE0=


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
ftrace/for-next

Head SHA1: 886df0f6456f8287c801c21f688171715022ddf5


Song Liu (1):
      ftrace: Make function_graph_enter() and related helpers __always_inline

----
 include/linux/ftrace.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
---------------------------
commit 886df0f6456f8287c801c21f688171715022ddf5
Author: Song Liu <song@kernel.org>
Date:   Tue Dec 8 13:20:11 2026 -0800

    ftrace: Make function_graph_enter() and related helpers __always_inline
    
    The architecture function graph code, usually prepare_ftrace_return(),
    calls ftrace_graph_is_dead() and function_graph_enter() before
    function_graph_enter_regs() takes the recursion protection. Without
    CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS, ftrace_get_regs(), which ftrace
    callbacks such as kprobe_ftrace_handler() use, calls the generic
    arch_ftrace_get_regs(). These are plain inline functions. Most of
    their callers are in files built without ftrace flags, but the
    function graph helpers run before the recursion protection, and an
    out-of-line copy of arch_ftrace_get_regs() in csky's
    kprobe_ftrace_handler() is untraced only because inline implies
    notrace.
    
    Make them __always_inline, which implies notrace. No functional change.
    
    Link: https://patch.msgid.link/20261208212023.2149318-20-song@kernel.org
    Assisted-by: Claude:claude-opus-5
    Signed-off-by: Song Liu <song@kernel.org>
    Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
    Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index 1c2056a1a68b..cc65767c972c 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -166,7 +166,7 @@ struct ftrace_regs {
  * arch_ftrace_get_regs() where it only returns pt_regs *if* it is fully
  * populated. It should return NULL otherwise.
  */
-static inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
+static __always_inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
 {
 	return &arch_ftrace_regs(fregs)->regs;
 }
@@ -1298,8 +1298,8 @@ function_graph_enter_regs(unsigned long ret, unsigned long func,
 			  unsigned long frame_pointer, unsigned long *retp,
 			  struct ftrace_regs *fregs);
 
-static inline int function_graph_enter(unsigned long ret, unsigned long func,
-				       unsigned long fp, unsigned long *retp)
+static __always_inline int function_graph_enter(unsigned long ret, unsigned long func,
+						unsigned long fp, unsigned long *retp)
 {
 	return function_graph_enter_regs(ret, func, fp, retp, NULL);
 }
@@ -1334,7 +1334,7 @@ extern void unregister_ftrace_graph(struct fgraph_ops *ops);
  */
 DECLARE_STATIC_KEY_FALSE(kill_ftrace_graph);
 
-static inline bool ftrace_graph_is_dead(void)
+static __always_inline bool ftrace_graph_is_dead(void)
 {
 	return static_branch_unlikely(&kill_ftrace_graph);
 }
