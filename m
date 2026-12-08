Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755392;
	b=drtWpdrhMFiuum0eBcQ0yVFlJg9d0bLLxTGTo0zSd3yIRm5wQ0u4H4jnGY0DMnla175Z
	 KKLgPBQFjJkum9yGhIzhxaWYIVuLFCSAeKMVGasZpbnGRaqUDvt5e669zq54zGqUl0B7y
	 UhSc9HEUoTYYeIJEkhXOxFXu1kZ3wVmYZOOTbfn2CrWnv/N/NrC7fstnPnMCZeU5/AmXY
	 hgslIzsxiSowWOmfEL2l38twbDRDPut2Kvf3MlYb9FGFZNysj2SxXggF6pbmRPNhAJVps
	 CJl2Rv+eDkr2SIwcdYHspDEo2IYGieXCcO6LAXwTEogrs0BX3GwwXSQE3Zo1Ken8ljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
	b=G2BX/h9O+0PgvhvVhqzsqgExwex17X9b2WiAgtJ3F1lfNEUtY+gf3hbXARDPMANOyTe2
	 3XsopvIEyV1ktirMgjJHNXqrW4PB1fj2ss0SSrOindi+B2hPh8/LE2ryJG6ikI5UGYQAK
	 Fv2rW2ycjaG9whVz4T3cRZVUjRAIyVA/FturjStNylk0yaErC/8zFdmo6fFb7Ithr09be
	 yr3oQ2x+QV7MWhgf+tXpYnNuX3w1YUhXcy+tcQe+3i4sKe7vtzNc+EKaibyT2IxghD12Z
	 iLzO3hBy0OP2RMnDMFwSGsZYiIIEFoqADgj9oBa7r4+bYq7E/U6X8lyO+loaUe/YERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMbdbOGR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632FD606A690
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632FD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMbdbOGR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so139845f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755390; x=1797360190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
        b=TMbdbOGRkYyI/RCkNun1xzinwxBuQow+nhxS932xrvzl6vbJ5wTa6Klb4rX3PvcITt
         V0NS9nMu1Kb6pblnkyeq6GxoZzRpTSQh0JOB42/y+WR9tXlZ/TSLefJ0i0HixQTCSIhc
         cRLqVf8N058MwKuxZ5JjoobX8HcFv58q7j5jXj2CmEd72jUt37QB5AJxqI+J9Zzp07x0
         v1T4y+mXImRKi7Cp4zrju4tCXSZiMTVspHzg9+DrrkgxFlP+OM9BU2p7+eTa9OSzhncQ
         niAAqj4a0yPZrtAE+dkHk9UbwJTb1jRJtjyQ9TvwIB2MqYoDV1GG4EvSK4jTpUudxjrS
         kVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755390; x=1797360190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
        b=Inz798AKLqoOWMnhmcTLhXrTqoLANmdd6yW8+eOMspAKDfCC8JEndwFy95/+NnANGb
         65hY3RkhtY+7ECa344dMW9C9bhQUDxA4dnDxmE0h5WKK1vHtnU9jr7MRCXySWNQxqjn4
         JThGxZckj3Mmy6G9I/XGbZYGZBExqt0sU7Vm6JMTgjLbDBokqlxkQ9odLQiaEl1BtbOr
         YDtDYw25LSyzR2xqwpxfOra756kamu2Q2zv3WDtownq2qF+FfLuR60i80q36j85qy95M
         LpV6+zPiDdHKIxbb/8UYqO7BoWtjhxJizPePx2Dnei/u8CToLKTOhZHH8szVjfbcSbj1
         +5/w==
X-Forwarded-Encrypted: i=1; AL+hErFU627pDozglpuHmbEN99TtSXWMAEtvWd8O43IcYqSW2Zuith5nwo/bYaT0VJ+PonoH75Oq5eAbi2QA9fI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmcS5psS/dQdkC1BW2GXsFGbQf8G1UeKUhvD+qaDBCUwLF0hwm
	aTQ9WhTe7Pn38oDRzhFuUKzRv4xwQJQ/f7P/XiAfliBmIOWkmHmMu2y5
X-Gm-Gg: AZFdTZfks+qsyhCvYbvHh2GC/IxDrEUnvevAzvq0cMAGHs14EM+dJJm/veLuowtaOHp
	v30nBBWYS1KLC1KHySmYgn7uW/FRJo1Zki+puiBk3Ini+4B+QCgssOuQ2ufwi+i+L4FzRpNoFaO
	cR11tmQ56DSZkguKQqcneJHJXw1Q8KDUulX1e99jnTVSkxXLfBaTrlpuvnZwfW6fvoL0i/11e9h
	7UyIFuD6ZG4rYD5K5+Yjbug3EaScnsFCgjDVI22lZk9acCuantXoVHbqSD07jEjyC05PdXFMMrv
	BIcyH4JFYmpftMcEsgKNg8yL/3huiAF1JEF2ckht+jFndsNOpl1GBzNrDjsHpPg2mFENDMOoxFv
	1su+OBIGINcQyKO0jbvRlnkQsLACPzbxDCjvmk/Wfo4w1leqEw9dya/hRPd6SUqmxh0VCFkNavx
	ddymzW7N5tCRLJLx0XSoXOW/LRkN58VcLTNn61WjToomG2nTU8guk8wqINDBr3OxVB7KF+FxXMK
	Q8/587do3JacAp9RceJRQJnESYrRgv2ZSFyORJwi62rWsru9wV5NOaPl2sxmyq3WM8cBFVlLzsA
	hwbBP+7M/mXjC+6Lq5gssaVlu3F+s+N+tF4bCrxdvDQz0T+5maGhgh33TpV5RXynpaujcXESFbB
	l9KTmJgEJ8Tl8dheezg+O8gDJFpV8M32jMj2lt+r6IwKZ
X-Received: by 2002:adf:e014:0:10b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4e0427bda51mr426840f8f.2.1796755389583;
        Tue, 08 Dec 2026 10:43:09 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:09 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Tue,  8 Dec 2026 18:42:47 +0000
Message-ID: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_vb2_buf_queue() completes the buffer with VB2_BUF_STATE_ERROR when the
instance is in the error state. For buffers queued before STREAMON that
happens from vb2_start_streaming(), where a buffer may only be given back
in the QUEUED state: the buffer lands on the done list while it stays on
the queued list, start_streaming() then fails with -EBUSY and vb2 warns:

  WARNING: drivers/media/common/videobuf2/videobuf2-core.c:1821 at vb2_start_streaming

The next STREAMON repeats it with the same buffer and list debugging
reports 'list_add double add' for its done_entry. A client that keeps
retrying STREAMON on a session in error produced 43807 such warnings in
two minutes on a Surface Pro 11 (X1E80100).

Give the buffer back as QUEUED when streaming has not been started.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org # 6.15
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..f3be4cd35ad9 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -343,7 +343,13 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 exit:
 	if (ret) {
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
-		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
+		/*
+		 * Buffers queued before STREAMON are handed over from
+		 * vb2_start_streaming(): they have to go back in the QUEUED
+		 * state, or start_streaming() finds them on the done list.
+		 */
+		v4l2_m2m_buf_done(vbuf, vb2_start_streaming_called(vb2->vb2_queue) ?
+				  VB2_BUF_STATE_ERROR : VB2_BUF_STATE_QUEUED);
 	}
 	mutex_unlock(&inst->lock);
 }
-- 
2.43.0

