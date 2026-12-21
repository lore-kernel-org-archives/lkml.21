Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890556;
	b=HJAWptNkLr9qhSTtmUQlecKtA5g0pKkVQK99rHy9QYeO6rbzyBD0+/DlLIPSmoLxVUoj
	 BjI3ylCXuemNL4O/Ee/ck+W3Ui2saewIL/GxvR3pcYJnaleP7dWgxob5HI/+6+D/+SERl
	 keh0an5aCXGonEHM2Xn/uUH39MARMxQSuPrgweO04Qqe9eNNwMyhtpZt4ar8CQO968hAs
	 1uGpObnMqEgAGrfo/h8Ik78BJXkUhcq00lopo0Ale3iANItB6e7b8MbfhEiQi/k8IqfrD
	 ajN3ICrvTJ0FBa0FZ509jdFF6QHg1jyXqWJZy+knCRVWoDt5Y5rWC018i2RNCY0AwKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LwWkQAoU0wKNrUQMPq/CAIJ6h228Jr3HxS+LBz2DJPc=;
	b=DLbpHh6VAas10LCht4I4pjwJ4yhJoBZXbrYR81WtYgAiAbiPaxzuGLFh/e726VA2NYqi
	 Iw5faoWbs19YQ09sUCJTanISRAysaugYyH3h+DX/MpN9hDjnM4XXAOTGdCCwWJW992niQ
	 u7CQDRoRVCNjD7QDtZy0wMVLdzML1nQSJy1HQlO/+wEnMhH57LC16JYWJbNuteXp2uu42
	 DFr5hDEfc7n3+l4YpILN4LnLzBFP1VSUgZRnNxRQsRIEvwUWGq4fJV/zIbamC8QA/fD2S
	 Xtl6ZSDsl20+pMrX6KCS+UCFPAmjGIqyrBYrDDv4+t28lvXNuUn8UyqVH0MNFi1sDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6lAOMga;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F308606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F308606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6lAOMga
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70059e4dab6so123792eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890555; x=1798495355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwWkQAoU0wKNrUQMPq/CAIJ6h228Jr3HxS+LBz2DJPc=;
        b=F6lAOMgaqXiIZjEGRBlGjp6FUqGxaCSzmTG2KCNcrr7KlnT39vUqt03VPBFSyS8ezy
         c5A/uvgPI2UvViSlSV9VokC+r48RV7OdEdMFOyoWgJZeo56gmZSUrfjhli4U3/RRig7d
         X3C4aD4gp0S2XqjofBuzffrFRgCxTrx/9HyC+W/OlNWOlbyLGgMJxVVPG2OXHdFWjQxC
         V7eejueKGwLQiN35ydQbTjIc74GNyeIyM5LIqW/XznGygMLQa6d2Gs1jA/OttNbLQY5P
         CfCDRUFdsDW4pb8XZfggGwXSnWkBuA6NJCgKmD3eTSJbAarRTzPhK2fCFYtarbD6jLy7
         XTQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890555; x=1798495355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LwWkQAoU0wKNrUQMPq/CAIJ6h228Jr3HxS+LBz2DJPc=;
        b=f+dJKA1kKVDWFpIj97OJnYW21XUvQvWRQ2YqncR/ldXR8lCKBXUrLa5jkyQgNeQg4C
         dFoN0ImPMqxqSJJsdRYcC9UK/ndRbX8km6JRe3EYJZubyjXhotnrygIqIg3xtl6PZjcJ
         6K2RtuUpAfJwERjGzMQm2RGk0002k6gkVlWR/rQgA6zeRVUEJMCjRDNbi3bQVxFVS/b0
         evka/KJh9M5Ha2VE6w4iLLEifIR8kx4RFMWJrunsx6cQnqkyvxWJNrDl+xHxGrJOHMFM
         CESqqMomX6CDGKx3eIB8peuhq8Gg6d6pkN7cIisrxZ6XnZ0irKQM2mgEoojdGhwdwb7T
         QViQ==
X-Forwarded-Encrypted: i=1; AL+hErEC/ZxArqxdFFSqqEBYbxELsEyJjbgUgZsDDN1cU0z1xZwO6x4m2BCLCcWn/IXT4Km26CjRnSEbsQvoOrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtx0vXJ4XCKPenizzSI1KZtKsI5ey4k7+au2959YcIOs0vmmFE
	o2xqAjp4nLYu3Derzstp+NtWaNgAT2jLopoFR3eroXwlQ+5w6JaT/0Db
X-Gm-Gg: AZFdTZdb6Wroqp61uUqmHnrCapVioM+U6QbJHumOHhB3C7PQHPtSxMDPejZ+0R+9Bh8
	dEkexXXyFcEnWmKLaQWXblGzM5Ox7tzBbxAdTYOVVEZ3tEZBxK0N+qkFdFth0hPpQ2jPHQgZ+mm
	hjNrh/mP2ldFVq+rHcIw/vWiWF3wUhrcpgm8Zg5WjYD5n9S9faT04uiL6cnBDcFwj4XIcjchFLQ
	fiTqrptZLhrA39PUmvMWzkR5pzgW8L+k6mqG71Yr8SQ96BfXjMSmqe1rnEtYPXv9hi919pavU5t
	5oV2gucFpAG6wpzX2VUxBk21fJjoi9MWg3DS3uIGJc/6+c0eskSA8AM3jzB+VqoDWydSIvuibPb
	Wrm5YLWUpgZI5LwKuMgXw70Qq00GTScQG0UAVC5A3Q/EkM74UBui1VU+UjsqKqBdRgfbbR1dk35
	OcJfUbHp0jE303jOBWj1bxYdlHWTQMuRnhMBpem2eV0AYeOZWOucvhMRUrT3alidGkX4YpIos9a
	nLWdMjJPGSpstcJX5aqaI1/7Tci7yaEf2cuddM6t5Fli8x7koyHStmXteqkUj08qugTypn1QNxx
	hSh+Mg9CeFZTywXlLsanlErGIs+uhVLC1eVui9zPl54IUCR08nyQtXUcNIrv/JtceVzJy+607rY
	NTIZc9M/ZdiSmIMtWX1vkTy/Z467rQcp+z5Zxa8olkGeKHXRMteFe013B2qs=
X-Received: by 2002:a05:6820:a283:10b0:728:b750:7bc7 with SMTP id 006d021491bc7-73ac8921ee5mr33965eaf.82.1797890554937;
        Mon, 21 Dec 2026 14:02:34 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7486648fac.9.2026.12.21.14.02.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:02:34 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 1/3] RDMA/rxe: Restart a read response whose first packet was not sent
Date: Mon, 21 Dec 2026 14:02:29 -0800
Message-Id: <20261221220231.48411-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220234734.16951-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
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
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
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

