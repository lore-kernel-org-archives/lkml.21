Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765404;
	b=GDCkq3WkrpdYKxozOKaZrI/UohBUHYh4xkrnSywPEkE1WyVs0NPX30tvT6htfJ1o8P+E
	 ASgOAzM7q4q+a2gBR0q8ESemNpoaban5lUbLLKC/A/F75hn4Y7+77sjBOxTPMbdLyeLxB
	 nkoqIP54U/YKmujd1p77jD1DaWPGL5ZF5hJZY+HMahnVtyPWWDiJolV6uw/jCUyE7Zi3i
	 /XPoelLiHiVoBB8XDcve4ABELxoGRWVYy7uAq5x7WmmLNPRqYup2j+zFGSYbYdA+uDGsi
	 xzslpji25v4hBiAa+BExzOt8qrfWfQ+hbLMbq11eFZzGMOBrV+eb+RPb6qpvlGASJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765404;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=B+CdZDORsmGL6gqaoPuznK2KM1RFUucrSLRbxzueF64=;
	b=He23li4QhhZGtS3sVLT4tnfmQKq4X3Ty2yf1e0oXwCIUkmqTFMeHp7Hbtpb6T0n0gA4X
	 UOvLXm6QQ68aHH6dx8TGyWoLA81VxgBVEZzHyr0A1jdOElPhKHvovMJXsyxq2WE57Ok4q
	 mlRkpR5f6ezjgFGlgygwNDUTEf20zP/uBfd2SQNErWUcf88o0Syo2zztFP3p7PHalvw2g
	 LCG/lL+IIBd1oPtAm6upOAQ9w3NbPaZ7jw+Ws86HwSm1n3bExjcrsy00W25Vx9goDQGLM
	 jzoHkcwoJRgcSey2QF84otX3Ks18HCFW6M+TLydAuImees6H6vdJ4xLyLlXMbCKCMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWGsHB5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA99606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWGsHB5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC2D1F00A04;
	Tue,  8 Dec 2026 21:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765404;
	bh=B+CdZDORsmGL6gqaoPuznK2KM1RFUucrSLRbxzueF64=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=PWGsHB5eV1IpcXQeDAPn6t/3Ra58dngWGpmDzsn8XbmUp14laitWLYYj9riNJ1w2v
	 PvuV1dFf5J3xJ/awE3U8TUPSF6YiULxLsV0Negx65ONUn4CYxphpW0rl4LkYG0A4XX
	 i4bhCBV+kfgIKunaGvBMm8M45Knmd/2gkGppkhMXvY3YTvicn9Lmyy1XBATnp9YxYi
	 LrlW5x9vwpqIhPSRglB+QOC5ConJgPepiw3071ngzPx04I0TxyoSnlgH33hJ6dxFeT
	 debLlDBwt+jLkgEtdbaC7LpJ62PYAlNVQLtWriZDFaEXipl8xuxR2K5NTbBUUO3CyN
	 gStdOcT7V7Wkg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A0BBE780043;
	Tue,  8 Dec 2026 16:30:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:30:03 -0500
X-ME-Sender: <xms:23YYayUe6kVBJhYvER6OJMZLuFUxysaq-JMv8AY63cg6XTpZfwGhhg>
    <xme:23YYa5bnbtdEH3YMyWO-kH7-0_LRs68E6s21C9aHTIgbvhMg2TsqFMHTldqC7u7bv
    vkejecTnW58IZ3thM-bpJ0Iz-JVPB1exe_Q430Yh8-BJcwIAUgfR1k>
X-ME-Proxy-Cause: dmFkZTFxCeSl8RXnSOLJJbO566wfVmJK9UXcM8qFJ04tiCcnmy7EAVB04j0KvpiuCH+B4L
    R/AGz1zGM+E+3eWjXzwsPQs4bQi9rv+7ay1Bpb89rkgWKKMogpLbv9HDnEu3pGqhtd4xoF
    1oFS4o7G3l8qXfe7ROkxHN7OjMsYB5icEIfi5DoAupLiJ4qnmvyCdt3aYpYKp9DWxQNho8
    uuPd+RJAFnzOcfuj4F77rfaixyYskCw3s3whHag1yoSZLeuh230Nq9N1fCKNsHd5/F+5Op
    QVz4YW85NA9BwA1CsfhQd1ib+WYkOCs5dXQBE95riMge+GJaI66UL+lDVr8ynIehQo12Y0
    ko6zuNpQgJalxBnpFvXurrd7b3xoTqaY4/zNwItLXh7M8bs+n0hhC1rm5PDe3QWBfvgYKd
    3m1UnVQdGZOsYUamSaaQqF8UP01A/7rY3mg8gvFt0eCAHxBYdcFpqKM9tpK5jLIiH5zl1E
    YsIncQBq45ScvEh+vx1GndWU+raSkTqdxOIeMIjgEkirUer4yJv8k+UhoqAimcZU9on4QV
    kTxw65JrJJbk1gkbzSxrjrySdGiYm+6BzzI5fjaLlYWNJ26+2yHoqiMiy7lHeuWgbmnuGS
    gBcsraBU+93ox4q6ihGrnjvkgEnaQodSykb10BbJvFF/WcDMGYn7//VA4v1A
X-ME-Proxy: <xmx:23YYa6dKbSM6CDCD0ZYHQYOARIzPifoqPt4G7m3c4Tu999iZPmu6LA>
    <xmx:23YYa_rk1-lx5j5xkGnZ5n2wxSJvKDnEZ1fyJKOMHErCAtVEy6zpEw>
    <xmx:23YYa6NADrt88fVs_4SA4Yxn99I1mfazX6WCEZqVEAxjciz0AG_R6g>
    <xmx:23YYa1EmCrxqdoERBJGBue_DIlf-Y7TRjq3M-OCArBI0YcMSgNK6-g>
    <xmx:23YYa9FitedCgbgmp0MnO7vBwAdn3-VjtUel1vG0rB3Fo8ysvKcsp-nI>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 58F2CF60088; Tue,  8 Dec 2026 16:30:03 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQTuYwOhV_MN
Date: Tue, 08 Dec 2026 16:29:42 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261208154000.15208-4-mason@kernel.org>
In-Reply-To: <20261208005001.15208-1-mason@kernel.org>
References: <20261208005001.15208-1-mason@kernel.org>
Subject: [PATCH v3 3/4] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A perf event on a module's trace event causes a use-after-free if the
module fails to load.

The perf event takes a reference to the module to keep the trace event
valid. But it can do so while the module is still loading, and a failed
load frees the module without checking refcnt:

    module load                       perf event
    ===========                       ==========
    trace_module_add_events()
                                      perf_trace_init()
                                        trace_event_try_get_ref()
                                        p_event->tp_event = tp_event
    mod->init() fails
    free_module()
                                      perf_trace_destroy()
                                        tp_event->class
                                          /* use after free */

The other users of trace_event_try_get_ref() have the same bug.

The fix used here is to allow the reference only after the module has
loaded.

As a result, perf and the other users can no longer use the trace events
of a module that is still loading.

Fixes: 1c024eca51fd ("perf, trace: Optimize tracepoints by using per-tracepoint-per-cpu hlist to track events")
Acked-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/trace_events.h | 2 +-
 kernel/trace/trace_events.c  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de4..b46b1cd110f41 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -431,7 +431,7 @@ static inline bool trace_event_try_get_ref(struct trace_event_call *call)
 	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
 		return trace_event_dyn_try_get_ref(call);
 	else
-		return try_module_get(call->module);
+		return !strong_try_module_get(call->module);
 }
 
 static inline void trace_event_put_ref(struct trace_event_call *call)
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a16..396906a7c38e9 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4238,7 +4238,7 @@ find_event_file(struct trace_array *tr, const char *system, const char *event)
  * This function will look it up and return it if found, after calling
  * trace_array_get() to prevent the instance from going away, and
  * increment the event's module refcount to prevent it from being
- * removed.
+ * removed. The function fails while that module is still loading.
  *
  * To release the file, call trace_put_event_file(), which will call
  * trace_array_put() and decrement the event's module refcount.

