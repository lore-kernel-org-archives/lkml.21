Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228216;
	b=vnTRCsH4MavG0iGfiSqbppywikPjn8rHiEw5Qmm6DQjjtsNh/iIuCsVAu1SjW1EzWF1H
	 s14Xj7fJr+nFisFvbWxXfeuVL2M8Pvulr6bsOiIehYS/Jb9s4g91ouMjqc4/Vsiebz+IV
	 MTPgtwD6TgpfvC044lfo0+InwsJU/Ggtj57kB8V2yPgoVyLU01rcm/STcTJAXB1//7WtE
	 I12fDejySt6tszoaDzRpCbsBbZfMlaVHPzZrHFNmRkoxGe4ud5I8r7CexCWOv9Mgpt12q
	 fHRy5A6AyGlDieKc+SsqRl7jiQ1/ukaqmusgKGef7cWJZrjS7mWSMvjT7tMBN3lbr+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ba/YxKkTZBtkLddeVPiqbl0E4BYSWtx2t3HOL8ZNpIk=;
	b=iDVzBkd9y0UHd94G1AGxCNZgldCdVFiUB1YwVDSWMwhBLMeCdAYzFgHsb+yicRLNybDE
	 LJmyKV9Hy6hv3ip6PEIJ9Pd2svFt8dxsRBSjj/PhBt4J7h1fBfPN/xeh2+R5WFdESP2o5
	 XAATz8X6U5dSfrkQAQ/r/lcv5+89ZxJOZaWsHu/jKiF2e5LaB9qPTXYQImurHjIRXTHd8
	 UE4JoH9Z8e19s0jAoqnITnmlQ0NOlUforp3sJchs/vrZRyJp+d3Z7/odeUL/uliyTgQKW
	 UsT/7ylysmIy1C3jrtumWbsmdozdZ2zCb/LuUYNSeaGOKfCJ0eZnabQqkR6r5j0cxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GP8zdXEf;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3B5606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3B5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GP8zdXEf
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so5706303eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228214; x=1798833014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ba/YxKkTZBtkLddeVPiqbl0E4BYSWtx2t3HOL8ZNpIk=;
        b=GP8zdXEfGivq15ULjIZrIPrnl2fpEOe8l5CrEz+KsRi89iC9tVcSA2uJpglZ/YwyHN
         /un/hdhLSsiyesvPRlRp+8QF/CAyVHEc+5HGQ5KFgOsYgSnhIv0KDBSPXqB7M57Jhc/6
         Oe47fbLYyP44UBUvKPkT0LiH4SkoJLDO7+n+LW02RsTxRpcprU0t2wUajg7tgHWRUZQW
         u5upp1ZVlxh32K8r/5tN4tT7uqHLjTNckLSCYtcS5PUnmvwghOeASlnQsRF4swy70CmJ
         LYHMk5qhJFynlgw8jDFKhWBM13tInsEKUMEsrCYlJtukS4BjVVfgMYdfn5B2sHrmTWUE
         ivUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228214; x=1798833014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ba/YxKkTZBtkLddeVPiqbl0E4BYSWtx2t3HOL8ZNpIk=;
        b=nFEuiceDksxzrQ6YA5Sso8/SvlFes7r3I0d/hTVute8rS0QAp4IffcdJ4qGwwvdAAh
         AK5BTEhaSjfqfJYMNpndKe8VBH+TZs6hTEukC9swmMdh7vTZrJQj1gxewF+SHXqZyQhF
         WR2w2/S49C+io8+6+zOYEPxmRBUa/YfTEKNirvBxq9EE8IDZ8VPH3A6SQ20xMH1TPGZc
         K8CRPynPBlbkf27EC0puUaka1BlEHzCVdEUcU+Y0sKOsZ67HrhcFNSYJT/+Rvu+4IR2O
         rQ0XU1/8r8iatbMPvEnrRHoS7siG6ZtB9znDT7itDHW+mslnjlmE2VLKxabr4vejR20x
         hqpA==
X-Forwarded-Encrypted: i=1; AL+hErEugeMzMFpBgrUMM3G+sfx7zXDKqcLlCWmkjyISvlddlkrNDK1xop8Rj1DW03PLH7RTiCZumD42+QmZh04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv0ux8CXBPJSakjz+0/x4smox3aGNsqkJzxM1UiX50EYROSwka
	72Rsgvx/pB2YDhh80Dkaiio/x0WXCVmim8lkoHTfNxliHNKfUEI1r9vT
X-Gm-Gg: AZFdTZf6Pr/sObg8TcswvA43IO+5KRNBRc9qfgzwsGnlyioWf2vlqh071vzds59ZzKF
	sqfVl0AB99gswJtf5GXzjgRovCfejAfGVl7lTrAKzO6tfM/scSXVjY2TVA8QGkhYTZMLrOEbbUW
	eV3E1SaXIfwXxn5rErAXtR6Iw/rc9CAOW1hbVSmrlRMigf0rQ6Fxn23baeVbwPJLMXQxgV4/Adl
	CYsEKNNJBj8qATKgbJIP4p9TtY9hJSkes8AHKeFUr7n/FbxmmWtARx7qhJGfyy6DNwyqHqpQpeM
	Ng7hzyf6JsawUvQzQr6x24oyTkKECBEg8CTj51vH1bAQp6r80SD3EF6nYD3zYiJKHYdSvn6qdUs
	iaVpTdgi/FwqJMYR5gmSu/YdLBrHRg9yUXd29FFmKGcuGJv6sy4MARq4uIaxs5M6BRnLTMUgZhv
	bSEYTU4awk01Rqwil2/qrukFSWbHYyMj34xWC28P3rfXXLcL/QQzyVGqzKnORtHLTN3A5LfTQA9
	wc1yeqOTXoxQoF0gmkGnA4v3Th7OOwSPSV7YfFIWLiIjNqVqDvuc2ME7qZe7SeMvR1+jC6WRWgQ
	3RgdgRLKjE7D+FxojP93HTWDPNWySj+j0Jeovs9Z7rzvlcj4fL68cXLYn+oMvtnHHWMbE6Rdue4
	t28ahhGQnuNG9kAwuBF6a74ab3hXJmXElptd+JE8J3Pvt2yZYSv/ufFIKFzH06wW5pzNPbFMQ3i
	fGAtvHGqQBvSt4dB23vcioUac=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr17390244eec.13.1798228214409;
        Fri, 25 Dec 2026 11:50:14 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:14 -0800 (PST)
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
Subject: [PATCH rdma-next RESEND 2/3] RDMA/rxe: Do not report success for a read whose data never arrived
Date: Fri, 25 Dec 2026 11:50:07 -0800
Message-Id: <20261225195008.54115-3-evanfengff@gmail.com>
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


Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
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

