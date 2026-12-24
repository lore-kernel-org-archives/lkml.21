Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075640;
	b=GptdphN0myMHp6V8ePA/JoXqkTC7URkaqzcrC3erl9IECRFsGNdwZ58ETTLAVGyIjA4S
	 TK+X0b2k22Nxa4dVcZaSjfSSMis6ojXIfW07/JzPnsgm+0noIGY/h9JgfU6KxEmtdWSDl
	 Se8eiOdNnj9RassHt+pO7YxgizSUl1PkdUNJRxzErO6OE4htipG8EZfDJ6zyiZoYqC0Y1
	 WVEy2dmLzjBq0vAeNZuFKx5kmdMT4TtSR68PuewuJRM2lxyNPq9VHsb+Mz6RICgIWr/nC
	 Fm1V/URmev/5FV/tlX++RyEourcQehMRO9OiCrpNKPr7lyL/htKLHRmvlShj7QiqvIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
	b=B7VEjrCAFLg08OLi2JGxK4NkFMgZcMC1YgAbwGbPHNvRpRYk2gLEVMH1+Nx97jmI9tL/
	 NQy0eTtQLwG4lGm6Czle4IuKQU38YUg0XcZLM0+2QQDhTPouXYGgs6yMVoWc5L1gWt0ub
	 F/5Ag+NHKnrQ1t3/kl0olMkmXhlJcwFdt0sayH+Ot0AW05Jy1DxyYnrJXz2ZlohwTas0Y
	 AvphcsqazsyK37btsLMpL3EOVZPWMRBvPvatALWtDJe3CfLKbs5XHLgdNo0TjMTgnev/l
	 Le7kz968z7WTxJROagRD92dty/sHpjMQ13lcbf9xsd7Nd+vZv/arh6RUeK5z2LEDx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vipL7QIC;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB1E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vipL7QIC
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5cd9b3131so694003c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075639; x=1798680439; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
        b=vipL7QICQvBfPDBkzbrvfmJqtaw1H2IX4fS7k1te1XReudhNRKdgid7KPbs2jNOT//
         4uWbLT325dVPzS0CqdBvw9Gt1GnjfCIgv6A9TbClVCLfe59pjftfnDX52QPK1y6vJapi
         K9Y9q0pYOtM8C/mO/cD+Nnu88yunZ2Fq6FGVeRtEEQK6p7AMBXSkVLLiGxF04Z5Gc49s
         lImpuevbc2B2HSPwsWj+ffOY4OxzNjuDi6Ts3Yt1HFPC75sBNL5HAn6aT1yoyvY2RH/b
         ucKpRsmbMwRk9/bRpYVMJCgKwFkL/2smzualc1RCwKThlv3CgcWPSy+7FYxTjXoAByJB
         5w4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075639; x=1798680439;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vmria6VU44B+ggSc6cTG39tYw16YADBxRkfw3gfp8sE=;
        b=LTMdMRIYZtSTJgcof4mNUw/YgM5NGC1JSuPqTVqC8pYhJKgCsfklJz8yAum5m9IgXd
         JqTaedxWtRubFrPqUIdk4Arvb9tuDIBcdOg7tUm+wZJXq4poj2OtPetoR7gNTtVIDQxK
         jyR8lYEtDLsoGeNmJ9ioF4Ax0/WS4kyYPRKcqvMuzkuIJm6b6DplXPXqTV/2EcI01GhY
         ZVGDe97f/E4FcCsG2wb4RCesbjJ253sF8SvbzCpUsENEjEtnEJGvsnhX0rwWF4Uqfl1e
         tircO/FKSRO3Nb2A62mknweW4O+so2wBtuYi0HYbDDbILwsAWokSTq7hfNHrRQ5Fh6wI
         ZrFA==
X-Forwarded-Encrypted: i=1; AL+hErFycZFt2GJNRpfx6wnlEmAVWmlt0kan0ajaq8fHAdLQ3Jt/Q7xb8qqtV83mzGFuilnYGAD1TnGSLDotd0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjHkmN8CFJqHB8yg1X9TWRcBGJnJwP1meFWsnjfP8b3s3iuRhW
	MIgvqB4SxSYM2ab8irNgeNX/+Wl7a4/Sucr8XJLkJhN6mqMRwTzk2GwD
X-Gm-Gg: AZFdTZdQs1eLduSe0JmF8GrEtXs4+y8RS+JRlFYNYXAUXg6wWcxes1Vim/E3HRZOJu6
	UOoHvm1+VDC9cJTX2jnssNCHE0/+GBDbUVNVahzqLUrvXXMGH6WZbWZBX1zdk9xiWfbQXJvFIhZ
	hxYEtiLuPA/H7R0NZUXWTDZolqaMmAaUpPw8pVwcfiitj8SHgP/7/VuZBLVn2scITCXeEno/IkB
	zzSxhXfSM+oYD7/Y1jIuMBbRKAlpxpJuHdonlRuhHgeg4OQHPrZ1Sxq+ip5UJUdDjr1n+ls+PxV
	Y61RkYjRbSrwjMAc6Rm/Sms4hqSwuaplmr1IX2681/tQVfQqzujMfikB8TAwYOouc5KOGOpGBjm
	C6z8d0twqfqYhcuwoH/toYcxGho8snqekHx5eJgB3IDzfBxVkQLpdaskYCNl5QLxllnlnk+FMQy
	4JB6TF1Q4o/YsZ+Xljx+tfA9ouKQN2o1hU3+grGcKkuXTxRqT4eZvqmaBoRBl2ldQZ78CMoiZbG
	J0zvSiksGjWjSv1ZpBDSQ+xGhVrJjvicyHz9MyteTS5t7hvs75DsOPfyLd93WezFpZ8AVSbk9a8
	XdK84LZldSVDVeRF4x4CKrLSuN332vjGazdl0u1kP0Xk5Z1S0nlkd2//GDU4lm+kVLTA+t17utN
	WcB+8tQ==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr10922436eec.3.1798075638669;
        Wed, 23 Dec 2026 17:27:18 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm49228989eec.13.2026.12.23.17.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:27:18 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] io_uring: defer request file release for task completions
Date: Thu, 24 Dec 2026 09:27:15 +0800
Message-ID: <179807563564.84257.4255806979003968176@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Keep the synchronous release for SQPOLL, where deferred task work would
delay the release until after the completion is visible to userspace.
For task submitters use deferred fput in the completion flush paths so
->release runs after uring_lock is dropped.

Fixes: aa001b5a2660 ("io_uring: put request files before posting the completi=
ons")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b3..9e0bfad 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1254,6 +1254,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
 	struct io_submit_state *state =3D &ctx->submit_state;
 	struct io_wq_work_node *node;
 	bool drain_done =3D false;
+	bool sync_fput =3D !!(ctx->flags & IORING_SETUP_SQPOLL);
=20
 	/*
 	 * For a lockless CQ, nothing is visible before io_commit_cqring().
@@ -1271,7 +1272,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
=20
 			node =3D req->comp_list.next;
 			if (!io_req_shared(req))
-				io_req_put_file(req, true);
+				io_req_put_file(req, sync_fput);
 			if (!(req->flags & (REQ_F_CQE_SKIP | REQ_F_REISSUE)) &&
 			    unlikely(!io_fill_cqe_req(ctx, req)))
 				io_cqe_overflow(ctx, &req->cqe, &req->big_cqe);
@@ -1283,8 +1284,10 @@ void __io_submit_flush_completions(struct io_ring_ctx =
*ctx)
 	}
=20
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
+	 * Drop the files before the CQEs are posted.  SQPOLL needs the
+	 * release done before the completion becomes visible, but for task
+	 * submitters defer it so a blocking ->release (e.g. FUSE writeback)
+	 * runs after uring_lock is dropped.  Not for requests that are
 	 * requeued or still referenced, those aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
@@ -1292,7 +1295,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx)
 					    comp_list);
=20
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, sync_fput);
 	}
=20
 	__io_cq_lock(ctx);
--=20
2.50.1 (Apple Git-155)

