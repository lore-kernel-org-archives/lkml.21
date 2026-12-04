Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406033;
	b=s0UtrBs2PdX2/egeEuIAy4W97hiH24uVacDkOVITAArp5/NfCY8aFBFetEa6wIv0MFdv
	 8pvLRWQJgz7+mARaDNglq9EDf85EJ8rPqgbjUbJg2frARpqSc2nx4AwkozE3LRFmr61HB
	 xn/u2RbyGrfJtk1ASwgg9wPV3BP6cGMHAX6SGH/TOwgF0Jqkbz7uCPmx0W/0Wuu9JMHq0
	 fWwvC8f5FS0D7EdWL9JwQOjd37llVSkJj5PyGbAoLJVJzRf9zNnI5XARDTwaD1jshyil5
	 cNUIKbnMemERwIyazIUAEq7/ZjwYBXa4YvCT53HU37le86uJ8c7rO9xQ6xlcZEi/oqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
	b=D57Q93RQsr42bwUgGJgV7MSuU/Ge3E6/9qfH1xR7lFg1JVusgBpVoDwAVzImqqh55sDK
	 GvR5brHF3x+6095TTk5Q3Wh9I35KQyovYLbmJcyOn6Xj6a12F+k9qvUj8/1kossRWq5Zd
	 yy3d+qZe+bIXovWuBTJNkTr1Gby8DIA4RqPggj0rTnJJMQhG6jVuXH+SPYXUKkhWcxlGW
	 y7kOWu4LtLwJclAdhs+D8cH43GaKFc8yCmtAfxbXJimwgzhuAaxoEk/5WAARw2Ehvu7kN
	 N/VYhrMyJrsHHjkAokXVv0Oe1KfxDAH4URGnHyX1X8I0lhOPKPxgIisLbggECcv3s1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b="kC9INP/0";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D798606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D798606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=kC9INP/0
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02ee04378so12106245ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406032; x=1797010832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
        b=kC9INP/0yVlWdk1aV4DIhp+M0rC9HI9/YI2N84ZUT4bXq6Oj/77VkmcvMv4dwuPTa4
         YQ2P+YxBFhRHfId/l8o2fBsmi62pAJo8aOaZDf5U8Fm09i0b8YLRZKxrCU/3pR75yG3i
         00LWITw2SLBYNhSSwWt4WZxArqoqx8Yo1xvn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406032; x=1797010832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rfmyun7YDA3cp3oLOvS63YzGW7WbIR0UYnU0V34ung4=;
        b=ziX4WiuwrM+wKAv4Lwj9x2JJTh2JOTkmBqj7ABsugRvcrt5EbjtkcciQ6KfeGtGDgb
         7VHNRpXpDgkne7cWZPgWGyGhW9XtWxKvj23kuBnDOaPQr8r7F+ndrX3yRZuIEXAHEwk2
         bMqmMDF7MNiYNQo7uHyT0zK0PEEC/HQMpkHZ6ddWUcrtruUhlmzBwRDim9z66n22ehJy
         gvEF/t5VGJK9BuOZgiPZ7VHi4yPDdeg3zWFmHvoGgQS4rl8ChTGlMJfhIheJcvGCBqUH
         NUrx4FTDbrURCd9Vmfvyclf6WdEUDMKG/IUPYKfDRW4cb4Rpuet7UaOViPh7vSV/Iaat
         Zjng==
X-Forwarded-Encrypted: i=1; AL+hErGppFpPoewLGfrzkktWXhptFD+SOfAxPs/jg4Rcksv7KUziRQh+j5ulWXjyYL9UQu102w8ADkPtlZsyU1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7zlI+mo1xBY7SxwLkzF589PVauwMa+noyjakHH9HzD/XcbktC
	IqpG0rjO021q6K088b3omCzG+/g22yYCBviVgxze+HsQkMlpG9iVlJNiWvlXHL4IXqo=
X-Gm-Gg: AZFdTZdWvG1W6RD9NJ962LrEYhAOJ8uu0Sel70jeHWzdZPMnxauMTCpoSna2azpJRRp
	NP/LOkBqztC/AQg0BV2d0+a6ISLTvrys0lDe3AKv2UOSc9T+/GA/oL17XziIj9xJLJo9nKrNVF4
	eg0TOpG0XolssviuA7tRJ8p8xwc4v5VwjkOkPXs/L8nvawom1aOcuOyr30c05XxGRyRzPNrK2pX
	8Kj0DOA0AkKySzxWGhE6+HmPuB+dXKTnFVi1PgfqIVmfGrbx3wwUyJFsAGMnSkY3gn+jh5twHV/
	5jpJdBpV+ykThbJ+evpK8gD4bVJt42AuErlA/w9mbbSozWyAFJLCkcTGpEFohkho8S+c3C1ZayA
	ShuWcrvRJHveQr7joLJVZuPG+mzrxId2pE5FtXSGBUIIaS0h3PQ2bK/o24m5/lsQRpjxw7pKg6y
	5aGpSjJfM4CyjJGx7zDdw9LNNKa9FuUZBtfRRwhmi20WIXWIXHTzB7OFBAyPS2CgRtcRSD/CZ41
	UrZdxeChZGfPYYJJTboKo1RWrgAzdBcxAYXmj9pB+ekD7rADVQIpQiWq3pizNKCgpyn1E0qgHHI
	CyKrMPkTULIHMH9Pjw8IZi4SxdIw+Rj2Okbbv5y2nWn29/GmXI+RxJU9RXhc7/dxf3tvfmvrDmJ
	JE2Qx7jQ4BW9bTPWmvIO4M+dhFb7ZXRwvNw==
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b5e063ee1amr2398872a91.19.1796406032419;
        Fri, 04 Dec 2026 09:40:32 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:32 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] accel/rocket: Skip CPU cache sync when prep_bo wait fails
Date: Sat,  5 Dec 2026 02:40:08 +0900
Message-ID: <20261204174009.274509-3-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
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

rocket_ioctl_prep_bo() calls dma_sync_sgtable_for_cpu() unconditionally,
even when dma_resv_wait_timeout() fails with -ETIMEDOUT, -EBUSY, or
-ERESTARTSYS.

When the wait fails, the job may still be running and the device still
owns the buffer, so it must not be synced for CPU access. The caller
gets an error and cannot use the buffer anyway.

Only sync the buffer for CPU access when the wait succeeds.

Fixes: 525ad89dd904 ("accel/rocket: Add IOCTLs for synchronizing memory accesses")
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index c50b685bf6df..2fdf9cf6548b 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -167,9 +167,11 @@ int rocket_ioctl_prep_bo(struct drm_device *dev, void *data, struct drm_file *fi
 	else if (ret > 0)
 		ret = 0;
 
-	shmem_obj = &to_rocket_bo(gem_obj)->base;
-
-	dma_sync_sgtable_for_cpu(dev->dev, shmem_obj->sgt, DMA_BIDIRECTIONAL);
+	if (!ret) {
+		shmem_obj = &to_rocket_bo(gem_obj)->base;
+		dma_sync_sgtable_for_cpu(dev->dev, shmem_obj->sgt,
+					 DMA_BIDIRECTIONAL);
+	}
 
 	drm_gem_object_put(gem_obj);
 
-- 
2.53.0

