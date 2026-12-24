Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124664;
	b=RIIKHWAVWEdAvFricrXZr2Urgu8GYg+i/vSYuMgUjjuQp6KyyfNRPjsU81fbGzKkZ5iW
	 OJuf085LCMDJefal81YZLXFLPIQc1KTNejAzRGwW57g7UpFkZWmH+S7HVlg+qU2HhtH8a
	 MGp+xo7GCfb2159C3ThiUO3ScO8Ma6Pll0Zn7qSqD8YF8CYFdyPtWDFo+JYpLr/JU57qi
	 dZIv+7icwl6O31pSYe8x5BNKS973gvBxPlXEJeHoxc9fTgko6gNJ+qmlkYx9ke9QOW9eA
	 3S5OimDb6zMkKes+QJWC3IVJhUUb1GoPyLwd4hsBwHBTA+rt0bjFaQy1IwudA7jbbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zTeaCySuh0Uhe5OKE7alLlm5Oxb+HItYJfVLJ6VFKtg=;
	b=Vi0C3xW1dp2BbVunhPvxY10n97GpJXaO8e5pQdhNupBqfq+MGXFCP+D2sERCRukpFRKL
	 xiA1mna5zZ34sPCTEjlA+J0pmiZCRp2sCGWH9azZUG41uDNc8kKAkov7hlUaf62S6GFIw
	 3ET3F5ypXDmhmpTuOrKWUAm1s9R9YruQWtRXbngJl2AakJLmCgEj3ih8R+TH1btZVthGM
	 pUcs0he2NjuExP829OwdNwBhIU8tjnKOEuFZkWKDjQz8xEax46M56oa0Uh6mn483z91Rq
	 IQPuGlFT1cqYgVedMK0CZG4rujNh9mgG4o288vwO7rKSFAH3xbGZag/8g3pe2J02f/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U39UfYDS;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5FE606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U39UfYDS
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1318037a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124663; x=1798729463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTeaCySuh0Uhe5OKE7alLlm5Oxb+HItYJfVLJ6VFKtg=;
        b=U39UfYDS5sY6MWZ2iTF4vYtwhKBFCEOuDyu0bNi/dcZnubJa0Ln92nqN/SiYoO+iQC
         Rerj4487sO9XaslENGigJMFQZP8K/2oJyAI7mLVtuaOu90cXLevhT7isJ7hzzFucRlmp
         VM72vBeqmFH7vUvr+SQ0hsdalbvr7tEvPVLEXbFBhBgsGa7TgDRyjy5rRALtZICQXBii
         DZ1685KSBPP+ju+QsoexxnltWA0PSaMdQIALDTQcSEncXTlfrNaOYID3BMe9b/eOiUQ0
         OWo7wqbtX7Nls7ilS+c66Lojcv6abjp1dD4KFOh5n76bVLuRSHHQDBIBxCTlPk5qcrco
         +OgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124663; x=1798729463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zTeaCySuh0Uhe5OKE7alLlm5Oxb+HItYJfVLJ6VFKtg=;
        b=YKH0zQw4mqjSU/P5AkXXFuZ+pn983Lz1Jmtfii5juFIfLBPmj9uBsqbEJ1P/QKshLW
         LSkdg8mAjHRD1ymsWcQ/YqHqZVawR5PPu6qsxvLKo8UDQZamSa7rDVi8eRZ1JZvXQ4Li
         4pBtOA+ql3h7Ms9fsFVu5xmuJMShjCs1hZIiG4pP+tN+nNAh1EEtVsm1Yqv9AtCgtb1x
         ANoMT8M/jK+aGk6JTZ2XN2xC7fHHFN7mNXbw8wUstoMiwDXoRKrYPUVqIp9hmtjUUlnQ
         WRoqQN2OWv03hoTkQ8L/w8iMwLls4EjyOn86N1TapKwKi1GpRYeK5obiawUXhlqy+D7p
         BbYA==
X-Forwarded-Encrypted: i=1; AL+hErGJNbmVABf8xV71cNEbKEsTZ7ZRVPQ5tFm3LYi0iQ5tXPuljetdpeBhw9f9oUj/wOb4CzGWu25BIIsBqKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyFF6uJtcO7Md6tZ7LHKTsNkPUvoLbA5Er8fWXQlrG5uj6N22N
	1lm6cBd2BmUPXxVwwX8E89I798zr0ExSHz7+Z2fmw5RrN4Snx/jNKobV
X-Gm-Gg: AZFdTZc4B6GJu0RntBjd/bkJgIiO3B1vpJ29jBLZxhW3rer/Z4ABAtxO6Ex6G8d2Vfh
	EPqvaVbBgwLRu9GL+8NQZqwVq61sBHg60iJuo7cbUz6r1Wkz6O9MYDBxY2kBol72/Ww2wsYA9aK
	j7XybmSjnLvXGqLJMTXn2UXGml5CHS2zmVCez9XAjCbplcHDBUIxQqqLd0wSqc/2lR9xEZvnU7G
	egFwI+mDiNX69ZxOjisLLpKX86eLB+HUX+BEWpR2Np0uy9ibJczAGuSnZYT9frPTnOTkkedxMIN
	2M6DIjJrarhmrBNW4gdXY5sioY5V7FY524KE7J9MdRm/LQs2uyj2eMidgfhvV5PZrpmoMdDhLlG
	WVpgRi4f1iXCDBe8QrcwKftAlJcP9V8O8l7Bb+GdsaNfO/2Jk4ax0x7N+67+O32cvNHzaae4c7X
	HCEdVqMeAxJT2Vt67ES6rUMhRG3VABBm8kiYn3csIZeKwQgfDe3J3Y9HwjwE75xA1E1rjsIYlAk
	TdK4CC9bZaoN0+uQccORSKGKzKdt1eP46TIkKf5DV+KbE5For1PKl++4r6/OqoOInPf+0Cu/HrB
	Vn1lcAaKYLlLjx74KKsX9/jxHJnOW6rG7eu7+rhYW0RjCkrOnOIqbLZhjfGNgt5sr/IG4KuzGWi
	8r0QU1Fo0wY9MWm9BqoU3qRTT+jMyAI4BsPD5xSF/NpG762/6oQ==
X-Received: by 2002:a17:90a:e7c7:b0:3bb:8691:cc99 with SMTP id 98e67ed59e1d1-3bbbbbc87f3mr7913721a91.59.1798124662769;
        Thu, 24 Dec 2026 07:04:22 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm6797720a91.1.2026.12.24.07.04.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:04:22 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 3/3] platform/raspberrypi: vc-sm-cma: Drop unused fd import path
Date: Thu, 24 Dec 2026 20:33:36 +0530
Message-ID: <0b3d77c48ede41bc669f95f4a0d18ed964c74c16.1798124500.git.sinha.aryan03@gmail.com>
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

The only caller of vc_sm_cma_import_dmabuf_internal() passes -1 as the
fd and has already checked that the dma_buf, is not NULL. The
dma_buf_get() branch is never used, and it also checks for NULL where
dma_buf_get() returns an error pointer.

Hence, Remove the fd argument and the dead code from here.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
index d9535b88f..e40c801f0 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -404,7 +404,6 @@ static const struct dma_buf_ops dma_buf_import_ops = {
 /* Import a dma_buf to be shared with VC. */
 static int
 vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
-				 int fd,
 				 struct dma_buf **imported_buf)
 {
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
@@ -420,13 +419,7 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
 	int status;
 
 	/* Setup our allocation parameters */
-	if (fd < 0)
-		get_dma_buf(dma_buf);
-	else
-		dma_buf = dma_buf_get(fd);
-
-	if (!dma_buf)
-		return -EINVAL;
+	get_dma_buf(dma_buf);
 
 	attach = dma_buf_attach(dma_buf, &sm_state->device->dev);
 	if (IS_ERR(attach)) {
@@ -770,7 +763,7 @@ int vc_sm_cma_import_dmabuf(struct dma_buf *src_dmabuf, void **handle)
 		return -EPERM;
 	}
 
-	ret = vc_sm_cma_import_dmabuf_internal(src_dmabuf, -1, &new_dma_buf);
+	ret = vc_sm_cma_import_dmabuf_internal(src_dmabuf, &new_dma_buf);
 
 	if (!ret) {
 		/* Assign valid handle at this time.*/
-- 
2.46.0

