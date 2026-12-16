Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434948;
	b=q0dWlnYNdcVmBP7pAs9gOTXnEbw/LhK5Ikx66zGGfGrh4FCgbpmdn0HDiD8mmgKNZ9N/
	 AWsvslkFV/V8D/yPAsdcWRKTT7F0RvHbRBL9+K27eAPXlxZ+o/fhLNRGoDqK4HwIcJbW3
	 XAVKGkcxGxsdStBD79iwngsDXOYfyUmRQpUO+qxts1/srb7QhfXyYKxcmxYhanL398dNU
	 Bv8VXjikGM/TRYzW3qC+6jozNN/0NM/jfse1uDaSWKBqY9vT3+PCY8Ema4Y77vfjjLIu4
	 Dhhwh0JNRyIZ2krCRY7i80cT8aAeXYV5d901XNwcCZ2yoI5U47kjUzLc/UN+SBrBu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434948;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=JBlX5fJfZwEqVen+rmuvOTneGcTGaNROSLHD26vpg24=;
	b=t/DImV5z6IupTR4gP2ppE6wDFiq6NKbS3x9lJ0WasLB7OXJ3FfH+ybkMaEQc8HxMKHA5
	 DEQwoLVQ1lTeRV388lybd56inVHR3xhIxSA/bSDmZqUYEYT5TPjFzFHSMlJ6AwbCqx04j
	 WiveuFZ8YYFbQM+RsAMjpx7zMtg24lnF/7epAIT9ETeUzuioDsShrGorcadfB/wSpuFgp
	 z/4A6s589ezr/0pJNRdBe2RJabB65Q1VUpPRv30QZpOCpF8sSjPftrkReJ6BxAh0INKnv
	 DeLeMF/lVTqny8kRymKD8wRaGYz82vRvsZqj/hVxV5JtyKec+Jy63tZw4tism6w+6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UA4bno8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6765606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UA4bno8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2AB11F01567;
	Wed, 16 Dec 2026 15:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434947;
	bh=JBlX5fJfZwEqVen+rmuvOTneGcTGaNROSLHD26vpg24=;
	h=Date:From:To:Cc:Subject:References;
	b=UA4bno8oYablHIDODK2dow+1kPbeJ0YCIgknMk4JAJ1MsgN4wp2BOZBiO0gOH4Leh
	 f3/coRW/vVSogR/PVbMeQqwAmKSaBw00Q8zYlPXewgBwqXMqSqeZU0F0og68Xm/iaU
	 NHTQVivfZTVdQlZHA8P4rTkcH4AZWZa6IHHAx68UlCLEIYwvppTuBxueBUNmqoxq5u
	 mGtvIzIXHUqgDhk37YjPJfNcreDJ8qsNpp4Fg6WcXurg+Q6kXdUoiyPPv51G2ucUuZ
	 TRxGvn99ZdzxCwm175hpD4D6bU0JIrMxZKaXtMdd8i6PmBRAt1hCExXfOWywIPHXaI
	 nU7AJ5Ubhs7Lg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xdqwF-00000004fdI-0RKG;
	Wed, 16 Dec 2026 10:29:07 -0500
Message-ID: <20261216152906.916583900@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 16 Dec 2026 10:28:38 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Carlier <devnexen@gmail.com>
Subject: [for-linus][PATCH 2/2] tracing/syscalls: Fix the user string argument of kexec_file_load
References: <20261216152836.355165230@kernel.org>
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

From: David Carlier <devnexen@gmail.com>

The cmdline pointer of kexec_file_load() is argument 3 and its length is
argument 2, but the event was set up to read argument 4 (flags) as the
pointer with argument 3 as the size. The read always faults, so the
command line is never recorded.

Cc: stable@vger.kernel.org # 6.19+
Fixes: 011ea0501daa ("tracing: Display some syscall arrays as strings")
Link: https://patch.msgid.link/20261213033725.29486-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_syscalls.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d..94ac05c8929f 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(struct trace_event_call *call, int nr)
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif
-- 
2.53.0
