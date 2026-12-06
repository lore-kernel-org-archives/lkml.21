Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530892;
	b=b1K+uSxRPAmI4mPXZu4RBPtx6l+0Jr8JWJ1SHxdnvbGw6AjMTy8pEwL5EbM84iaqzSNi
	 tfhBWWXB2eOo+ACNGOZqldjkk0dLlPCaTPlqnti1M75UPTzeqHoDpCwYvVP/7boIH0ihs
	 UjS5QNI+AjsIQinPdlnDQ8/YlxsQLwLcLZX+d31dmwErcD2Y0lRrOKZl2PLCO/IEdRg5a
	 EAserwTSdQTmucEBE2kaQEOBgfGFPSGsjtkszne89t09dqZyagbgX9KZq0Zgpbq2T+WiO
	 v6dO3zVvymUJm7rspqEleGGpKr5pV22+HIrZJp2iSuu8FdCkAeMA0JfbsUorJ24cwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
	b=jD6DBienkE/ksHGqKWnbUK920/tckq4msG3LN8M1yvi5ACMQ/opIby7f25VvYxYdK74P
	 SCLVtL++9u16JGa0Wjx1sBT/9cGPIdqTsvnzBBPU2tcLo3SxpsMuyTXsZtq+kofwTFOLj
	 oKBUlz3LOo6MbzPnN3X4WM+z2Ml2YzpPYYlMBLW9zH16qFQyiQxCscm0Gc9bWYTVPmHEW
	 kvTHQUqQyK7F6lJKveUykZt9m5zA/hr4VIZhuP4HzRl0R3WkJs9FcRJKqYIfxfEvhZtfe
	 wwsyGa9UFpcnYyko0QvHSawVAlFWrCB6sZQXeq6O94NGOXQtSSTcx8u/HBL41Zj9X7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyunb9y5;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209B1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyunb9y5
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so2751833eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530891; x=1797135691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
        b=hyunb9y5JsmQ5mKh4KUd58uJfJ48X1qT70y7HOfgxHpMq4iWw+ac+B1C2Gppgo2Z4p
         hlnvvGyLPnTMIRV8zEzOqg+2Tf506lQcrsB01ANGvpof6XdcYZd6jM5oLmRVmhJIFl7y
         D3oC89hER0fhPBQ3E8ImW50CP1skDn/g9hRjfQj45YMBQSM22w+FMeTuXEKKaRltKbFq
         d9uqrNUoodV7fcrlNMckQFJDeI+e/sJrm4kJgHym8s1+iBWsFU8JdV9CW2PA5JxbfTaJ
         NTUnmpRAkB7y4bVxfM9uUhWpSy1T2dCIHcOQJfaAAECIsOfhx87LQPvhIOLepWPmwZ4H
         K2yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530891; x=1797135691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
        b=Qe/KCLd/vGJSa9T6rH+cWHxzOOTq3LDqDeCZuymyaoeGr0bNkExbVramPnM/Trj0u7
         WbOMy4jk+Xu7Edcgw9baOuCV6VU3zkOZRIie4xszgPUOgQ47FL020k17CSgY68CTuHhQ
         AvZL3IrO/ZsGLp0+fZqH7wMjQEd2BlSAC327Q5KnsGhkdZv6pB932ZvUZxi00FjxDE4m
         K5Nr458Ne6K9muLazkMt/x6dEN+m6a6jfO4uGE/WNJ8+/9GuIrrJRM/cCy9ISRyOauhu
         JLvyT8/hcy+1pY3X70ksL5Hwn2dWt5vxVLgREIJjg/WUMxYYT0KR9QlwjU5jSJ0kUL/H
         78KA==
X-Forwarded-Encrypted: i=1; AL+hErHcD6a7wHtXxkyJbLBlIVAwqvZ21os8rkDP5hrJoRa8pSgdGrwQcUAMbAjSJ1ftXy1eP7hxzG/KpFJhZH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiV25xpnSRR9TvECdgYTh6n7SjTcvDKfHpesnFdBS69EvA4EH8
	9NtJ3z+hA5zTBan85XtKmUX77pDu15wDlvA0hWkkACSe6Ka0Wf0dbfb8
X-Gm-Gg: AZFdTZcOEVNW6SvWG22G5zavATY9hzFV7opV3nqYASG6vrpo/vzJkHnWZUNZAI4iyk8
	UfZX0tEOAfDjhuxCxFEEgldNw8Zik5mdCRWVkMd6O8LzBdgB4tuH/dTvUYbgzJtf3oWfY8d0MLK
	OichDSftRp9ZokGC055qxQ5xfMXTV73Aov/MOyWjMuVptX18NYjkrNoTdVUVARbjq3/CFt3juev
	dEZJ2AbOrN1/7P98Z/AujAqmkc1o4+B50uzqBQsjJH9O11GtdDnBdbCqfF0eedRoXENqABklvJP
	Pd6k+ZO37cad8OiHH9dMWBaEEZan1qx1/4Lrcj1A+g3PmWIBX+AzHi+tbATb64Yd6t7o8kbCtRL
	f0lwRzYI0NcMEs6TvHtrVqLpxsWjh7cBYLGHH7aKC/1PVmh7CBaIYhuZ5QTd6Daz4uRwSZ29Ry2
	ikzfe92dPzljjVGsstzScvZPvWTLv61e9pmdMK4dSCb8HZhG8bHsuL76ShPhZVHXzruu004Z18k
	Xh/vd8KhmcGpgtGes2KVDl+ZoIepcMFW0DZHH15sVmdhAaIFwWLNvPv0a+mu+M7GBvmGtOt5ciO
	IFqRVy6ujGfPwUZ245woAPG7X7aj/5e6ckMqm1mePPPddR/yQtPYOLLOOFM1SojNAw==
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-3875215e1abmr6101104eec.12.1796530891083;
        Sat, 05 Dec 2026 20:21:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm25382234eec.24.2026.12.05.20.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:30 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Norman Maurer <norman_maurer@apple.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sun,  6 Dec 2026 04:21:27 +0000
Message-ID: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on for-7.5/io_uring and 6.18.66 in a KVM guest with 4096-byte
buffers and 8192 bytes queued: limits of 100 and 6000 give 4096 and
8192 bytes without the patch and exactly the limit with it. On
for-7.5/io_uring the liburing tests show no new failures. I'll send a
liburing test separately.

With 1500-byte datagrams and a limit of 4000, the third CQE is 1500
bytes without the patch and 1000 with it, as with a bundle. As with a
bundle, the CQE doesn't show that the datagram was cut unless the
request passed MSG_TRUNC.

 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 994f6aadbda1..15f8d4558aff 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1201,6 +1201,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

