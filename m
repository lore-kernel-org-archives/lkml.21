Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648230;
	b=GP5gGaJC1VKUJMPoz8qKuOKsWL0JISuYWgWjFVosWePjU5761Ye4sxfoFP6/Phet3NO5
	 nWK03cDHlpo4t1E/hWwZ0H0uWFPqcJYNq96g2FekMTNNExHs5G+Jax4/jFImHrREzlTVw
	 RtInqBywdCvMY3nUrf2pAN3/zYrT6pjoatOUyMkUGbKvmX4UQNKq7B+23NspvSzmTTwem
	 g25ahXCJiOIRVbGXBhPTs89B8Q6EiDZRX/6WS9Cf8VhRAX9cIwbElauFZciCI6QVYe4tM
	 Klv6DewOMCO0w2BGeZ3UdgrrjdrjyEKPgYtUqyllYlcJf3Et2/5WXaYxQSwxcvxdUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
	b=UuzrRSDb5HOvw7X/+Avc9QO7lLHeBZc1YJVoDW846V4mAptEAuOSsF+HzZgDynC0Efyd
	 V5vJAJPMPQAyuRb0roC3YmYShfjvTr0fIiwQzNjLZiBMgd+Xmiy+U72gZGarNvNeCYRXc
	 7znBv40Ncp7sxMA+jHDhAE1t6XovWkEV5XhmZfRTL8BO+/NrMAQ0Q8ax/L5hwqIeZb9ZH
	 64513UAvMjO+wNXGz4NwllBwEFyCutC5+ymW7y5C+KfNTNFl5rxIj+ezHJ1aZbTkjPhN6
	 svaA06ky7reA1wxH04UuyTpL4wlqyPOq3ISmJnFsyxrmCs8wpVrPpq3jsWfOi41qq+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVrkhtvl;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F889606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F889606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVrkhtvl
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1194900b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648229; x=1798253029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=yVrkhtvl7jK0s3MQhnxAaTq2afIWH/naNWGtYziMNrUn3eXiQiQu6TLu+J62WwkVtk
         y6tGdNwXlCwmX9puuirwT6JaEYnWFSdYaHU1dlaHVMLHQzATZZgd2Qud/iY+Fapmwbb9
         GpwLq7ounS87SNOC/f18k98fDyYPXm6tT4E63o9BKG/ZVQak6iXTXYHJ/1LpK+Jepi/p
         zCt9GEnANXCLKWPseivMrhjbSDAhQsfbkhCeO8fgGavhfFvaUCA3hiXEEIGrPYZVgSeq
         OxrTt/fEr4wLd5fRS1cEaTR77RGGqJIe2Wav9zDCqgGCBzckvNLD2P+Es/HG11kZ4959
         PgoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648229; x=1798253029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=cu4Z95A3pPqrWMAESUa4CqNOcXxEiRCL8Q76xS6XxiSIljbmFc37J6Y0VrQXtIVKdu
         E4Cx61OJ5XjI9z9E6M9ODd6lcWXNq7a3LAC28ZN5GfEtdpLHFFN/yYBAsPnw7YXPIczF
         2i1NhmvCBQi9l8sSCaX4/sMAEnxF+8MoubCBKBOWBVkP0DURsZGpqNcLXjiag9H1e5ES
         aIod8aM1wT/cCiLtn6jZ9W7eD/GkC6UApfWe3sIg1jaPM1LYIhIf7P08R3GswdBMl8vD
         cyh9EAQlYWLjhITysDlnCzPFqPX3UbcbpcZYmCiYDGMpKwDLjDBfsGtpnxjzcpLbYTDk
         7xaQ==
X-Forwarded-Encrypted: i=1; AL+hErE319DOJoyERhEFKnE4RYUz03SIFpTpFeSHTXsTIyifQ9h7wCiJPjVF1AgxzfQsxbYZrFG9f8lEE8uJ4CU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtzuWqpJxLsP/2VXleoKcxFcWh0mrFsYa5dGhDrCWTBNIuI6Sq
	QkAVoku2JCeYTag5PyGQdn/M8yU4bxim+BTpKfGPzggf2I8uz8Ht/jfo
X-Gm-Gg: AZFdTZeoQj9IcHo+ae4P3ioOM6d4nuMYO922scIVY/ekrAQkjr3B8bjfTJ4+npwC1GG
	DqnrhWUzL6OGRqrnw0VVUcmUye/0/9wW6lGs0qeW6sWup6wWdS198zGuOf6PwDbEURVg6/vlkPR
	hnLQ2HJlg0aTMAMlsiwEUWcbk1GHJYwTfSfjCmu3oz5Twf+Dy2bP/NU+CFKDhKi5zTBbWG10jyA
	qwc4GsxNDtflPuU78RXwFMpHLJnNaD5BoqdXsE68a/AojC+p1XIUPX5AGmkc49x4uPMAdUdMIIu
	fIzxxpBC6aIgWyqF3yszZo9cbS6w3F8zgNRwU34/AJcc5HfmsI8ppGfCif+cs2ZE7OmCnnkFrpb
	kfmWuu7DbIzsJ1g9rIVrQ/qIePWGYbtocuYYb709qXAQoaD/8m9DfN/g/aDyEMH1Cyseg8ePiZp
	1YEU/JTg7Qwl/hMDhtAL0+Hhgb571MYdDT+qSlErkipCJImqJVAR5euZeWRSi4otjlFaxAWHUfH
	zwJD02AIyrkYrL118n2+kRuPnDWrEcHFaY3J3Ea150wjLT9pA1f42iF3S95vqv9CHHArJxdquxT
	Nln6Q5c7wEKpnwhciyDmjtUJ/KR7CY+xL95HYCxhP6JoEsr8vynqRF8axpQAEmgyrQ//DpteK+O
	KEcxojOLMhYypolDAcTjFDUzQj7Tg8DSPnZY=
X-Received: by 2002:a17:90b:440b:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b9b38902ddmr441485a91.2.1797648228690;
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] media: bcm2835-unicam: Fix refcount underflow in unicam_async_complete()
Date: Sat, 19 Dec 2026 10:43:39 +0800
Message-ID: <20261219024340.2243100-1-0xbeac@gmail.com>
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

unicam_probe() acquires the baseline reference on struct unicam_device,
which is released on probe failure or in unicam_remove(). Each call to
unicam_register_node() acquires its own reference via unicam_get() and
assigns unicam_node_release() as vdev->release. If registration fails
before video_register_device() succeeds, unicam_register_node() drops
that reference on its err_unicam_put path; once video_register_device()
succeeds and node->registered is true, unicam_unregister_nodes() calls
vb2_video_unregister_device(), which invokes unicam_node_release() and
calls unicam_put(node->dev).

Because unicam_async_complete() does not take a reference of its own,
calling unicam_put(unicam) at its unregister label drops the baseline
reference held by unicam_probe() while the async notifier and platform
device are still active, leading to slab-use-after-free accesses in
async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split the dummy_buf_cpu_addr DMA double-free fix into patch 2/2 and drop
  the redundant change summary, per Dave Stevenson's review.
- Clarify why unicam_unregister_nodes() does not need an additional
  unicam_put() when node->registered is true: vb2_video_unregister_device()
  invokes vdev->release (unicam_node_release()), which calls
  unicam_put(node->dev). Verified in QEMU/KASAN when UNICAM_METADATA_NODE
  fails after UNICAM_IMAGE_NODE registers: unicam_node_release() runs for
  unicam-image during unwind and unicam_release() runs once per removal
  (10/10 iterations) with no refcount leak and no UAF.
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708c..6cb284b 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2510,7 +2510,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0

