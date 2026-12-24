Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124616;
	b=w5n3C6v4gALa31OAp1bTAUNXswR/TUGoC++C0HVOtRjp6BdLcXsMt6ekag+IHVpOEexJ
	 SuA7jjYV/pziQpEJJOFYG810R7xQdBP++bB2pyXovv+lok4hUC1ytvvxg5ZveeHb+he49
	 ikoqFIQMNdssfibw8puWg+MqHTcUIOTZLGNu7zsT/KfsPOTMTdAqcMh74kGS0m9tAbG41
	 Z20eBbh78DHzmo4+au2osv6xehn3Whg9NLQtzjpIJAtAxKNn1OhKPA4KTqoAgh9bJcWki
	 7693MBciYWz2Q+Vnxcs7sL8B2ufQTg9kozcs1iZ0dK6cKxVzXS+1qjqrqI7OlKSIdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RxuiL2I6tlI5QGOuTeffhhcPM1QSNVJ+sHBAuQnBhXI=;
	b=mf59Uwdn4zRmiltiW9vJAYu8Nn9mMjIxhwkDyZMq6sSImeIFrzQx8gmiMTsIwAQwPja/
	 S4G8G1AFk//hyLZjKBrotJ0/92RxCF0vFDskeusjN9/1hqp6WQPtty83xQPgydEVwKBde
	 p+TcMBzrwkkgEDehh+OZETRsoI3j/Lnrvd13Fq93eAGgb8RvdIZQKCENFgAfM/U1aHnJm
	 ubZ0M/7M1mcgtsw8PKWesgzdkrS7TLJMIccruL8KYwLlIEsVJ1ERFa2DDYCI8MacL4rnS
	 ojccp/x4j1A9Y45F8zKpxbq6LfmheVMTiYK5lrGTTWlnNPlefm/WOK9YfVV9gz09zUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eN4+Qtkb;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7CF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eN4+Qtkb
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b931543721so1677328a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124616; x=1798729416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxuiL2I6tlI5QGOuTeffhhcPM1QSNVJ+sHBAuQnBhXI=;
        b=eN4+Qtkblq18MlMLGD+KVPWT76zc6rSOm5bfhJNpzx+qgdOz/jIOs0Wvn6puPXQeed
         E2qFxoGGw7L/P0dAugeaM+q8TlxRueuR5KXrtAmqVlrUCP5STavwluGCaIEeiMCP69kG
         li7dd3qoPnw9WC3ZshxsjHxFjXtLQzn8yaylwoiiOLbIYGeEcQDWjs7vbMCcrrA7RpXz
         /SxLEj/nhcI6TpNmHjbQbt5mPvTNEyRAeHn2WofHvDXllr3h5YDDZQgCYqhNWtvG1HkN
         9Me4pKR/+vbhwaDaZwKLrzB/HcI3DA8ud9JWNGRu5CGis1GBODMzTy1U1sLbuRcTDU8j
         A07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124616; x=1798729416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxuiL2I6tlI5QGOuTeffhhcPM1QSNVJ+sHBAuQnBhXI=;
        b=PWy3ix9/82bnt59e05yWl/OpAkiDPKX9oyglt0IR6jDpKVD5LH3SG/mYXyxvIpiUBw
         GiILRGsQDXGN00WWt1mFitIqyc9CeEhMDZxdV1U3ADihE36OqzmWjv9l9yOpOkSN32UP
         Ahdr8YGhUNzOffuYfzXmIE73JLve1lcgxSD6V8SWSk2V9Q8YcbXfZcOIbQLpAXCVswjV
         EFAfwD0bu5zy5j4Q5Z3E9aOfrd8T2cRnLVANg7xub+fI5RsljtsLQvA6FdLgvW1WEldP
         1Hdu5kNoLp4FdTcmxnF3hkeet6Nmq+Xvmb+xFmYx7uYefrsoYG9i5CMmFP3UNuKzcQtf
         889A==
X-Forwarded-Encrypted: i=1; AL+hErHE2pQIpbuH7pR7q2T+MaDQYnJZz+8aYXnS4g/Dv6xBc65iLFEvyg78d9Pn88+J7HdkiQnns7koPMliVoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtJb1ourwk/W9CKqORqkxKcoSdaQKUnOty2gQ5yT0Jpok5hFO5
	rJSXT0zFmjVBBdedGEhzhVYRJMlZB2+tce8ELkQHIaWKy6C33CdgsaAm
X-Gm-Gg: AZFdTZfXn9wHuUFGbbAijPB1Fsr/LsAR2Zzy5bbMRuyylYwwYHzE0aX2nPFTd8dpA3n
	2izkq8Pr3mhKJtRhwSJfvZLQNXd2AefP4PO7J07avyL13pAbPBs5SNzLPzWPGoBxIQaL+sjrZ/1
	EQawulh69LbwWpvt9onDFr5vekQ+EA53Cu/pdnqQ8S8ngmOuiNjSLYBsy9grRtex6x6e3fPyqnb
	d4bjZ/00ey56RXKk6glZyGoEnA8MvITDpXRtrbTNXq5bQ5rKGcFARLfJmWCdiqGtxHsnXTNXJea
	sYRedy3SnuNVN4CVLNbhKLpCatf6lrUbwJLcz6PNvCJJCc3anxAq6lfPn9tCaZhcg1ih2Be57sA
	LJCAxAe2hskPQq/4HC/AuxsRIVOrnmRWIFXiIAjW3Hq++A+TG2h2Hx4XBfhBBh2AoU92vVcj8k+
	Y+ieTCH9cO8HOSR86jyLgEM4cJcWn4HEMmcBjiFTeR1a+xQnzpKKbOHvWXJfhCXSYj1Mnm/Ws1v
	RFeNDFsR3jEcflFKPtjAA/api/fulH8MlVL7/xpy0ZZ1C0Rw5M97566mn6sNvBgF3SHpX0yZ+Tk
	tCYkG+UiEydrJhAmPQ0tJpF07pmrKtJH3yVs695rNbAHDxtcqrBxtlrjFbRAvrSPblAVl+W3RYW
	nAA94nOmn91rmyDM/tIsjxC+MhFKUCutORK7JUqeckiBNc9b4fQ==
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr8005200a91.3.1798124615653;
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm28245816a91.1.2026.12.24.07.03.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 2/3] platform/raspberrypi: vc-sm-cma: Fix kthread_create() error check
Date: Thu, 24 Dec 2026 20:32:59 +0530
Message-ID: <15a937ddc0b0b7b6876d2a30af067899bfd4d911.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798124500.git.sinha.aryan03@gmail.com>
References: <cover.1798124500.git.sinha.aryan03@gmail.com>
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

kthread_create() returns an error pointer on failure, & never NULL. The
current check misses the failure and the error pointer is then passed to the
set_user_nice() and wake_up_process().

Hence, Use IS_ERR() instead.

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
index 77a9b81de..25564bdd4 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
@@ -349,7 +349,7 @@ struct sm_instance *vc_sm_cma_vchi_init(struct vchiq_instance *vchiq_instance,
 	/* Create the thread which takes care of all io to/from videocore. */
 	instance->io_thread = kthread_create(&vc_sm_cma_vchi_videocore_io,
 					     (void *)instance, "vc-sm-cma-io");
-	if (!instance->io_thread) {
+	if (IS_ERR(instance->io_thread)) {
 		dev_err(vchiq_instance->state->dev,
 			"%s: failed to create SMIO thread", __func__);
 
-- 
2.46.0

