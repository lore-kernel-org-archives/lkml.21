Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228213;
	b=rp5wFFKkdzrP/mQY1UGmL4xpLmxgjU+afOPao6z/vXuQxysSVZYehtd/3O9rZKjelDVn
	 cHcp2n00P1U0gdES213gcmVTAxq3vH9CyafNkiamWGe4rMufoXQSuxTjwSzgcxwzKZrEM
	 HkULHAFHXB0wRWKGqogd8+dM2r2cmijGPGSslOVaqyBvM+Ji+EymeGvcxCGblYqLYeZ+j
	 0dDgz6nW0VpDp3uZBnBkdJJn/8llbA5awNjSJzYsZcfWZhwerSg9D882ZzuRXKu/B/y0a
	 umeOmj2BDIPYh3UTIqOon7Wl/U2fFQaslg4aNi+RozeXztsnDRmWeQjiBa4Ugv+CSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v6xYpc/hKTM6o0CoIbhHZKKGejNCCNXVVDOhYTXtU28=;
	b=FlB+E7mwqNHuqDG19sle2NZDl+h2XIPFeyNBWjVsSKqQIJam91b2sZ5pVIMWrW84URoO
	 iWo1aetxRL1kCDle0MRyqCNFmPSq97mWWI+bRKlbePVHh7Oy0pNwQpQJNafi8Oybym0Wb
	 3yxeomcRZ/dmb0nEC4/g5wX49YD2/JlPMSutL4B2H3FHluny0KuY1bzBL4nusBcFRzaQG
	 rcGY57KdC/tqUfSXrGajY9/5gCtPFwCea2fCcoLqlCYvWbpsgtWR4dsXOhUqF/oItOap7
	 q5cTrUltpWmV23Mh4oJmn78UKZTuk8Wq4252EkftgaTmxsUXY6hJpMPnEaoXmYYzoug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ved+eQF0;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0784F606A336
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0784F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ved+eQF0
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so5842897eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228212; x=1798833012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6xYpc/hKTM6o0CoIbhHZKKGejNCCNXVVDOhYTXtU28=;
        b=Ved+eQF0FWijG29N4pFjMFW7sWd0jSGHR4h5uvf4CS4mWdqfcKd4IRn8uNH620HquJ
         1SqWXC2pFocObTPOVGJKjhyP0+n2pyaFBxCGr29NmfZBHwAKffcOOApb5bpf2yl7f+S3
         TLcnI9uhdTfxsWQ9X73agO2UVx2YtEeGAH8fu/bgVY908eL7Eucg2230KEkwRBuCaIc9
         /pneaVrKw6xW8GdMQXESyNCQFX1nV7UrCXqwYtji019zVSmuiD1DUhlt82YTr1Nk+O61
         8/isMqswlhG7w5gAgWetIiF8mVZHxJUOr9qqFKcDREI/cvSktiXKTvWPjklamQnC6JIO
         iTMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228212; x=1798833012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v6xYpc/hKTM6o0CoIbhHZKKGejNCCNXVVDOhYTXtU28=;
        b=I5v3/zAHluXWYILkKbE+9MeHtLphE2v3pMF7o5rtyVewRETZQ43Rg37T9sbF/rVTtj
         r31TRrOggwO1MhIa5aov/d2JzxQozn2S05IkyyVzH+JMwAO4N74GO0c1Jd9zlyRm/yQH
         sbRO0hWfidZwjn7uX6H7PLsOp+eU4lsbiSthlaIqJWq8i3bnR6WByxnDi4/4OfXVoEfk
         lBWt8OuBYsbjKbKjYOd8ZlVJH37/2xwLdMA6SdsUCBmf7bjTuSOBmNFy3EnzXnhEG3Zt
         YNPTJDKoDbmz7QUSDnxVCPV3wUY2NQCvqgqf23+F4PqzY387fUI8BVUsIibHy2BMIpUF
         HJfg==
X-Forwarded-Encrypted: i=1; AL+hErGApHwZo/6CduIli8VISISt7II0xqHeKYB0Z2mlnBw5oUIXi4yqzRDSvalmyo7ZnqHFWkQzOiKs9mWaeFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnhXcJHRpq2VhRwL93rEJdLVVUBVa6KZMZoLfJHqOJf/mH0a65
	ERu/fbg0Mq9FqAErkwMyTqFxoJpCgins6wzoNvEu9OOk4Dl86FfXiUh7
X-Gm-Gg: AZFdTZf3w0FT6pt8WavR6lx2Lh9414wChQJAMbYLf/wyo2qNR/lT+OymfXZQHAItv1R
	ol1ctk5eB1IXrbPRBObYmZ8bv6NCGQ8i3zebrlKtzLUh5vqzObiA0hPGiwZIu9IMrkv9hhwitRs
	BwLgroJmTtXPD8GHHp9ihOEx62tcPvATTy1DYws0LaEe4KPYqm14g1DV69krNb8tn8GVV+Acz/x
	zXvfyrh05/pJrpxdPyDcQ1OBT7PygxiqoxjWYPXzqdR9lLhodsMV02dak3n64+OAa1UOrqauNs5
	uv53qhOogEcVZntaUPx7j6+viZnD/QP1vjq55KZJhivTgkgQn/xWKuGFn2ctxlrQok9QQWIS3ps
	iBJ0HVJ38OyGtPNcD2tcseGpqHvUQcE6EPT8ruqw4z1wVxT+S3gj+IvT2Buf6aYCQ+r/lC85ytp
	FqCWA7O+tIPPnKDGUGabySQuEebeMp4Xbof0hTKPp6zIqoWKs5kqFEEX5I4iOw1Z3do0UE3N3r2
	Dc8iPVVqzjx2FWoslgR64NkqC3BxUuQYOSqlRYc58PEqnJwigYj7qb1feYENE4l6EoDi8CkdWKr
	WLV0aErVHg43j/M86hS1x0U1lQJutE77RLkEJrAJF26Su4lu1DTI8Iif18mdrOGlj+UTviprORW
	vHhXXnNIy9pk0QDxkaMsE8tpjBfHfMxRIGsCn5wztXggs1MUpo6F5+g5WbGRHMOb++jIE9g3TA0
	Fh7N+hmw9vXLyT9T/YCD/Ob69L
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr17052958eec.9.1798228211970;
        Fri, 25 Dec 2026 11:50:11 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:11 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next RESEND 1/3] RDMA/rxe: Restart a read response whose first packet was not sent
Date: Fri, 25 Dec 2026 11:50:06 -0800
Message-Id: <20261225195008.54115-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261225195008.54115-1-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

read_reply() chooses RDMA READ RESPONSE FIRST or ONLY only while the
responder resource is in rdatm_res_state_new, and it leaves that state
before the packet is given to rxe_xmit_packet(). When that send fails,
res->read.resid and res->cur_psn still describe the packet that was not
sent, so the retried read request is answered with a RDMA READ RESPONSE
MIDDLE packet carrying the PSN of the first packet. The requester has no
response sequence to attach that packet to, and the read does not
deliver its data.

Choose the opcode from what was sent instead, and begin a new response
while res->read.resid is still the whole length of the response. The
state keeps its other job, which is to tell the memory region lookup of
a new request from the lookup of a response that is being continued.
For a zero-byte read, do not recheck the invalid rkey when resending the
response, since no memory region was looked up for that read.

Fixes: 8700e3e7c485 ("Soft RoCE driver")


Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
 drivers/infiniband/sw/rxe/rxe_resp.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index 1e6622ce2158..b8abbe4e297d 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -971,20 +971,26 @@ static enum resp_states read_reply(struct rxe_qp *qp,
 			if (!mr)
 				return RESPST_ERR_RKEY_VIOLATION;
 		}
+	} else {
+		/* re-lookup mr from rkey on later packets of a non-zero read.
+		 * This can fail if someone modifies or destroys the mr
+		 * since the first packet.
+		 */
+		if (res->read.length) {
+			mr = rxe_recheck_mr(qp, res->read.rkey);
+			if (!mr)
+				return RESPST_ERR_RKEY_VIOLATION;
+		} else {
+			mr = NULL;
+		}
+	}
 
+	if (res->read.resid == res->read.length) {
 		if (res->read.resid <= mtu)
 			opcode = IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY;
 		else
 			opcode = IB_OPCODE_RC_RDMA_READ_RESPONSE_FIRST;
 	} else {
-		/* re-lookup mr from rkey on all later packets.
-		 * length will be non-zero. This can fail if someone
-		 * modifies or destroys the mr since the first packet.
-		 */
-		mr = rxe_recheck_mr(qp, res->read.rkey);
-		if (!mr)
-			return RESPST_ERR_RKEY_VIOLATION;
-
 		if (res->read.resid > mtu)
 			opcode = IB_OPCODE_RC_RDMA_READ_RESPONSE_MIDDLE;
 		else
-- 
2.39.3 (Apple Git-146)

