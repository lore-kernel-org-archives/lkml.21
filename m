Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781777;
	b=v5IReWLkUpxC0ctKwWtY6Eheh77Etln9bQUXrJoqtPwUyfurOeSaBvfreS7W3HOoLRWw
	 Tq2Ug/x9KTdvNmWjb145V/0wCogIiKRP2OEmhhy8c2UHfhVVG17V7jBDA6WEDsbvoPDjS
	 itskus/rCW4ZLtpCJrUJnBpAzF1S08jIzx6+egghxmXD31V0M6cueBI2TYGBZ3tpb/DFV
	 5aNPQOUHcw1ukDtXeFi6oc8Kq4OJWYYccFJoXfnz82xEV2zhAbe1D4Vuw62D6aBI+g/sk
	 yeMGf5C8+oHJ5jAK806RJUAaTpSM3FNanStl4oU01GnqQ+iJw30t514MqGzT6LgirYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
	b=i4dcgsgbLXH98P6lTOQFQB9nMz7DhIeLWrvan+7nmq1Wbn3zqXM1tNF5fHuxVc5A8JzS
	 DXglwhnwhSyx78dGkdafrD7TnLGG6akU4QuojUH3Su+LasoC2iE4IgXfb0/rXpWNwnEKZ
	 g02drToMGAZEBwVpZcT1u5Ovv6WE4uuJIwSuYxnYkV1JhD0PC1vs3bH1nlo+NmXCQ+paN
	 ZI9hEEwo6qaLZv5pTQuhtBilXdxyhwwKdz7OeysLub4CTs0XNky2t9fDDrd3j1EDuAw+z
	 lgvuWiLX0X++xbu8Q67UbfF3cUFGmwYcJPVf+euCSgX19L4lE5YOJ3tEGiE9caudKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYriZK6k;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23344606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23344606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYriZK6k
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so20084731eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781776; x=1799386576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
        b=lYriZK6kSMjtAsAH9LcBSFExBshl/Gn/2JcFPH8RPWC4phA5CWGW4Yah+73NGqSpE5
         07y7UCxxHYsRuRzeO70ryyDe2+3QcEkNTSnqtrcyYg2YYape6jmYtszeXYAOa6Q/wp9P
         fiAJa/8+f+EWL9t/KqHE5TRtwq4HXbWQ1A5FJXL6wt0VrzkPXetFicg+8W5o0FpaEwnI
         eVNTgeqmNh70FCEN2bT8rID22ZPJE/S25kGvTR2/nTiGeiRsZiO06oyU7wYhU+k8sArJ
         4ffo8WlVJE3auWH8l0CNKo/XzuKwYfSGyKBRzcVQdjNz/ESspHPrMJUi73+3Mstz/vRb
         2EWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781776; x=1799386576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
        b=2zPX+m0t9TWf0ZGdmHmtDxdQJrYUDeeGt1q80/8PSpPXEHUHubKmGJVC0TGRnJ7LNG
         fYp9EJdlxDkIiL624X4zAPCGBumi5uwgj5dVtLGmsF2APUwFFe7WmFn50YDZYiBtkiqU
         gFVl+9B56GHOnYhGuL/0W9vEwgmxbvLfqmaDqBF8g4wN4lz+TB7UP1XtynxL0BPGq670
         WBMSl+yGj5XJFAeHu1bFhbSWv7mRkObi6vccCVtBZOjdZhrLljtP8DaDH+fpDBscCGKM
         Heoz8gaTPuKOojH9zC6FyQkF7JNcGE9fLt2lJFwChQKUwh+X70ShJf6oN7Q4Q6mgMSSY
         /lmg==
X-Forwarded-Encrypted: i=1; AL+hErGj8hqoVsh+S/26s4vudY0i+9YH1LRff/eWZIC2EtVkVEik60YComilVgiR+72YrVdopMHsvf+j6nQZb1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgi8I6+AWuu359HRDsHOpxOQW6OVU0wuKydTaNBPdZILKzWw4k
	s2X1lg8hXbDqY8iAmP63a9psUyLzUKADAPnCZ/vmasVCCEyIbF0iW2mkni9PDQ==
X-Gm-Gg: AZFdTZd3KrjfkkwMXZOWKINojywrtp73Y6yPf6XzDXTxMKzaufOenMPMCaKj6b/EKf+
	5kgxt5AY3PL7YiCv7HLvbU8REZohaxuf2to2Q3Jo/l/ZecLdgG4viYgBfjMs+zojspBJb9sqqta
	U4lIxHDrTyU/VKdDN8zs9f5NvSmcxKvo3WRCYMAFBYpu1OL6v+sYV9pW227yqk+cRPWcTnh+gnG
	W3zFctJhVmA7jgqJeC2wF3f50qlpSFqyuZwekbZihSY4F3RS6FRO8fObEQi8Tyous6NFhk8aUbR
	fAjbD7Dcc0FvddwMkcsiey3hbhhJuB1C4S4bP7T2tm00V3usr0Y5qCu34+6tj8y30DBWyI+DEt9
	Qr5pl03qfmU0Utm/ott7GyZq5RarrLqxNLRuu067fcjovI8iNqnVut/HVKYqA/aoZg7kusKmYcD
	RqkedsDNkiVLJ0mkBnn0l67pY1d0JmchQ9qMwJvh+57vzUQAUnXDFheUIO8A1YeH8G9n0VQ6CjY
	2havMtNIpusja9r+0EbD+6FXvJi/dJ9n26yb9dZXrGx2wQjQ2Wcv+BFK7cVr4Q/gEqMNl/yxKn9
	fn2pFnFEVfwa17ANz1LnWMig/WHiW08mjK8uCzv1KNgRLyG0SaC16nRK02iC+wcg7dl2WTkCrLe
	EvQMl15KpH05KsXZ7V05mCn/yAWuQTJW1FMC0SY+sjAUXq+ToO/AjdFLFuq1XqCbYj/fIRpcWAK
	dOElDTXEBUohJHGULMFqFq1FDP7ZiXlAFNOaCtPV9/JhFdTQqdvRq7t8HWo2r+
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr41795788eec.12.1798781776147;
        Thu, 31 Dec 2026 21:36:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm63859241eec.6.2026.12.31.21.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:36:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Steve Lin <steven.lin1@broadcom.com>,
	Rob Rice <rob.rice@broadcom.com>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: bcm - fix reading the status of CCM requests
Date: Thu, 31 Dec 2026 21:35:58 -0800
Message-ID: <20270101053558.1773628-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The response for CCM is padded before the ICV, so the status that
follows the ICV is aligned. However, handle_aead_req() provides a buffer
for the same padding again between them. A part of the status then ends
up in there, and spum_status_process() doesn't see its error bits. A
message with a wrong ICV is accepted.

Don't add the padding twice.

Found with the crypto self-tests on a Meraki MX65W (BCM58625).

Fixes: 9d12ba86f818 ("crypto: brcm - Add Broadcom SPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/bcm/cipher.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/bcm/cipher.c b/drivers/crypto/bcm/cipher.c
index ec9fe0607f7e..b4f4e5f8713d 100644
--- a/drivers/crypto/bcm/cipher.c
+++ b/drivers/crypto/bcm/cipher.c
@@ -1276,6 +1276,7 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 	u32 spu_hdr_len;
 	u32 db_size;
 	u32 stat_pad_len;
+	u32 rx_stat_pad_len;
 	u32 pad_len;
 	struct brcm_message *mssg;	/* mailbox message */
 	struct spu_request_opts req_opts;
@@ -1449,7 +1450,10 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 
 	stat_pad_len = spu->spu_wordalign_padlen(db_size);
 
-	if (stat_pad_len)
+	/* For CCM, the padding before the ICV already aligns the status */
+	rx_stat_pad_len = ctx->cipher.mode == CIPHER_MODE_CCM ? 0 :
+								stat_pad_len;
+	if (rx_stat_pad_len)
 		rx_frag_num++;
 	pad_len = aead_parms.data_pad_len + stat_pad_len;
 	if (pad_len) {
@@ -1505,7 +1509,7 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 	err = spu_aead_rx_sg_create(mssg, req, rctx, rx_frag_num,
 				    aead_parms.assoc_size,
 				    aead_parms.ret_iv_len, resp_len, digestsize,
-				    stat_pad_len);
+				    rx_stat_pad_len);
 	if (err)
 		return err;
 
-- 
2.98.0

