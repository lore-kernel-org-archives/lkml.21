Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199301;
	b=Db9lxRiu3R+XwVNNru/Oc4qvPXNyLRUZQZTfXpVaZZP4BbYAmXwIANGP+/6pGA5+bSi5
	 LFWYNCodK5NT55EyAYMNCx3Qp6caOPkQuZQE2RMLO/h8yH39S/IdDyRYtKMGj+zopVTxq
	 zAHgpBaDDlNnRLQ1NQ2/4rRP526AvvgJ7q4hP8PuYRlEESGt+J8IaHPN8AS0UW3tseBYk
	 MHNi9hDcZvpk294hLZz7/jGpjftEHB1h0ivTUk54k4NbO/rmB8nf+aI8Zs/sqVquOLkMP
	 CKkXHYfLRk8sL4wMO1AmenVLnzFK2Bz1hI6AGPJfLqALUHbxMM36knJMsT2g/Dd4HHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199301;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=6Ixma9ECNlDcShW6aqvXKFRfg6JrLrGdQ6eGz8Xp/f0=;
	b=X17CS2mxVNIybxlKvphuwK6jiQgpbg3nrH/NzQmZ56SP/7eocLO46k4NzdZBpMrdAM7S
	 h5ZK6k4uqYdI3I8jihqF8GmELW+a9WH4d2qhwi+K+E7eMU3R1j/w3z0VVbFzdC7BWU/E1
	 A1+UoHmyv3ynEShkuVMu7mrYRGC87mhL5N4s6J50ASPWMO9e9aaw5fsQImnh8WUaSVki0
	 Rk60EAW833OJfiOaEGMg8WVwe2PxrrQaDG7HlRabZA0Jm3m/Z8fGXqhIRQF+SxLP+eyYy
	 cFHSiE/eg+BFtUW2zpA1Dss4Tn7U2UYSGVS1R/tO+UMauh5ePmJ5KlLS4Dkq5WLKvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPH9LodN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0AD606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPH9LodN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42BC1F000C1;
	Wed,  2 Dec 2026 08:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199300;
	bh=6Ixma9ECNlDcShW6aqvXKFRfg6JrLrGdQ6eGz8Xp/f0=;
	h=Date:From:To:Cc:Subject:References;
	b=cPH9LodNFulrGoBgaa1DPcCnsk35OpsqTinIzvOnr6ZT/M4qrXrWc/PVx9Y/P8CjY
	 ssatL3u+VDZd126f7bLMSR3bpV4A5z1ww2m5daNSpbhZrCM55lLAsFjBGLgIcsgAr8
	 EnN07HsTZp6+ZV0fMAORFRlNzawBX0QpTagm+wxaKl+lmgvFds76BgoGvoXzpTwbVC
	 wjTODRMtpCD92QH0hNvPy+tVDfTliFBWFW4PRDG1ZkUDmYIoU0SkkSU1JHdZ1lb3Gx
	 kxoy1OgJbcJarj063Ey8Pjt8f0czrKQnq54aFxvUevQmtuJ7ugxMFCy+UwHpqRNlxr
	 aeyJH9uI1VzJg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUS-0000000AFB4-0gcY;
	Wed, 02 Dec 2026 03:15:00 -0500
Message-ID: <20261202081459.971645197@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:38 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>
Subject: [for-next][PATCH 2/8] tracing: Do not bother getting user space stacktraces for kernel
 threads
References: <20261202081436.100375310@kernel.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

If a user space stacktrace is requested when running a kernel thread, just
return, as there's no point trying to get the user space stacktrace as
there is no user space.

Link: https://patch.msgid.link/20261130145215.347d42c0@gandalf.local.home
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 926a2eb247df..181b565786a9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -2280,6 +2280,10 @@ ftrace_trace_userstack(struct trace_array *tr,
 	if (!(tr->trace_flags & TRACE_ITER(USERSTACKTRACE)))
 		return;
 
+	/* No point doing user space stacktraces on kernel threads */
+	if (!is_user_task(current))
+		return;
+
 	/*
 	 * NMIs can not handle page faults, even with fix ups.
 	 * The save user stack can (and often does) fault.
-- 
2.53.0
