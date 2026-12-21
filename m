Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890558;
	b=oVJUSG7ztgqHMliIhpFETvnGhGbyzCmcvxJ12AkrnglYA4vk9eVB/XHWSibXMlwj1W10
	 aF0+m6VCDVOduqqOYyBtyjbJ8XRNskNjEmII9jeMc7ofp3Jcpd4QaK3ndbpNBhHg36vlb
	 S/ZdIndU5lI+jfRaOM0rIe/BVDQ+G9S2PDOqmb2/gGPLHWUgs6T+NOJTpwCt0RXQKmr59
	 hCMAFhsq2yAYrD8o0FEXOhkeYKKvUsU02QZDcyxzRHitLAcxrFar+D9OklJXGbhOVzEPy
	 RaxKYv8rFLkYSTJmRNfx45V4Z9+niGYIiOg8XFmKhK9uqpUUYuJWkdYCLQW+QjCbSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GMomP3aMQtAOC7EC4nYIyi7FZPN9OEDHcCIGrmcC7/s=;
	b=AN/XyEkcnglSPqvdWevP44q6PJl2KVHZN9sFoKIVMab5biDzWBwAOjNqqYAd489CJP4d
	 dx/q83ggXIdNyMgRDcxYDK0bQecziMapDUhFZ7ZG7xPSGZFiUwGzXa6qjVqk3zqBiMgWS
	 nkL4BVnzMwPdygqfs0HQH5AGdkzDRFHPy6TQsib37OFhYFut5NAjaVeOtterAW7LqIfsg
	 wVipFMOLzlc+j4vy7BrcwCSze6Ia9AwL1VFSbMbmXxXj4oS9KNcFLyrPRuB+a4AZ7sjKr
	 VEVxhQhZPF30IJHdDRixm1JqdzceBrmlemveySSEMZAHGCiemdZ684HGYZmWvZStqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxqvUeUl;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F01606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F01606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxqvUeUl
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71e022635e7so124794eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890556; x=1798495356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMomP3aMQtAOC7EC4nYIyi7FZPN9OEDHcCIGrmcC7/s=;
        b=zxqvUeUl9yugovwAyDwMdCh1Zb7qBLoCqaa5UdheaAbIxOW6I78jzueO/uulIhhY2u
         Aec7ipgcZ6dwZ1dNiB3syeGrsc0lRmHpJhEaSkVIUaejeyAZEWyM1cnARDN/ZH1iiGh2
         MWNADiP0reTjdJc5SSIX0F1jEvqQQTC6Gq9jFcGEM/l8YmmbaxgYxn8VDep4VFxnnaAx
         lrlS53MztBTMwLQB5Av36K0uMvV/8V0r6PG/1RUXATi1rPqB5wKnX4gcRlWA1cbIBIHU
         eclS719ub7zhuLRY9PjlogiieExlBo5oiCgFkvPreNlu/vaAg1Rix68hcA9juioECXfZ
         rYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890556; x=1798495356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMomP3aMQtAOC7EC4nYIyi7FZPN9OEDHcCIGrmcC7/s=;
        b=iw3t7J78hZ6PAVd3QO9f6IYGsEHmMjhKADFPSMx/MLm+QXEUNcFpVCE2JDNT+E2hwR
         HdNhlS22A1wF/4xTkz2CCXD1pxPpwl4FyDAdYcI9d/IQnxdmTjUmuA7iGBuKzkdGnx90
         kmTcpkFq6Mvaukt1KQQUv9LoPlV4bFEyRtPDQI7vv2o8Gi1FM7/b5CT7xdR3SRPiaiy+
         WOn4b4t9a6DIk+kkJyjFxRDjdOcvgAQOSmpy5nrxnzdfxMlrsNLSAnv06oEdWcbYcgV8
         rHb26iszA8hX2tdAkxiGlGrpYG4QJ6O4s4YRWI5ernjjwUaRXA2wqQMU+LYTrB+XlBK+
         dy3g==
X-Forwarded-Encrypted: i=1; AL+hErGQWhtG0Vx8I8lURzt/nAF/a7jmBDfaeNMU7pRKH2FuG+qMZSIgn/GwIT9MMUYxk94eZLCWFSP5P2+Qn0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uED2oux3BYTuRLYJn4rIbR7w0kmoxM5DusRzWpQ5a8v9EFcsbYc
	Jyhh38IqgWcPvy57Q2wCM+3+kLkJDQWZYuW2lTGRVZuOB0Eyq24Gggrm
X-Gm-Gg: AZFdTZcQ2F/gtd3xNcBOwlCu0bFv7ov1qs77ab/j9xJWPQyoRSZnyM3N9hwEXBFYbsa
	LCORXV+K8er+UplGj1kUPRSpoTFLdeZV2cjr0xlXXdgZYl5h3rVlzC4J/KxaqbPSZGwhtmnc8i9
	+YKgoN5yEIs2TSeqVxVQQ9Bgj/DRXlmfTXcN1q8qo6sa429qNoSaKLdxVeWzRb5tKpkBBgkdzlb
	IoIl3rVAXuWbHCkqVG9RDE0dcKhzkVzVtF8vrfDbYKypwclXB5eyfvlCSjpC6zhbrJjNJZV9Iij
	7cmkj5OgfBeyXObraj03+lLMmImCssncIZLaiOyH6nnfxWY7sezp6g6uSe8NJJAtJWhU1eiReOT
	N/UKpKFM9OCuOd8GL1b/lCO8lEH6Rs8Oh18vaLgFsUTxrRqXND7usgo24fqff/krDmDgPusATNU
	FROX9lheSlG31HiYVGH70DTftmufPiTKKnyL0bHi6Ght7YO5dhvAjTPIcgeG+ATK8nzT2xnJH+g
	wx6VdNYlfG6dBOpQIdtysl8p8e0glVtCXC2n3P32VVtWm0egSWNdIJ8eH5mUmSP+PHaY7yIDVYN
	wkpMdNaJ01644Lv2czvml3PiD0CvyBmEYfQi91uSOr6+d1PzW4ZN1MVnzSJjp+1hTEpRR7E/UdR
	eL4AF3cjIZzIZED1UwpIOwfyEoFaKOsRebWLhmyjrzaSwa8ueze3YlPUJWeACkxZykuQbdvlk7L
	jpq5Mv
X-Received: by 2002:a05:6820:1513:b0:6da:453d:7cdf with SMTP id 006d021491bc7-73ac667ae1amr46961eaf.57.1797890556213;
        Mon, 21 Dec 2026 14:02:36 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7486648fac.9.2026.12.21.14.02.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:02:35 -0800 (PST)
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
Subject: [PATCH rdma-next 2/3] RDMA/rxe: Do not report success for a read whose data never arrived
Date: Mon, 21 Dec 2026 14:02:30 -0800
Message-Id: <20261221220231.48411-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261221220231.48411-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
 <20261221220231.48411-1-evanfengff@gmail.com>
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

When a read response that does not start a response sequence arrives
while the completer is not collecting one, that is qp->comp.opcode is
-1, check_ack() returns COMPST_ERROR without setting wqe->status.
do_complete() then reports the status the work request still carries, so
the application polls IB_WC_SUCCESS with byte_len set to the length of
the whole transfer for a read of which not one byte arrived, and the
WARN_ON_ONCE() of the COMPST_ERROR case fires.

Return COMPST_ERROR_RETRY instead, so the requester retries the
outstanding read instead of completing it with a false success.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 2021e7301c8a..917963ea7c2b 100644
--- a/drivers/infiniband/sw/rxe/rxe_comp.c
+++ b/drivers/infiniband/sw/rxe/rxe_comp.c
@@ -293,7 +293,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case -1:
 		/* Will catch all *_ONLY cases. */
 		if (!(mask & RXE_START_MASK))
-			return COMPST_ERROR;
+			return COMPST_ERROR_RETRY;
 
 		break;
 
-- 
2.39.3 (Apple Git-146)

