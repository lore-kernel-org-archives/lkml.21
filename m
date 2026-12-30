Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668031;
	b=TaYhmLGvp1kPsvLn+mO+UL7OHuEa2Ggs0MJ4V3IBoxlLq5ecu15D62NKGVuPYYsBB0XY
	 a5eislMrO7XOY+IydSBgbo0Dhiv523Ju/CojpWGfQF+AJA3pdH9eEYmX+vAZlRs5AptyO
	 RwbTqdU91Qr44xHY1ol4ziHkPN43SnguMoJkc4y/HJR4rLem8VNdYx8qGqrJd4Pl1ZTtb
	 zAy10JLi6uujpMKrf0ZvPa6/L7iS66zhetxLRYiTzNMUZbVWzrwFfMJqwWivOzy72vo0R
	 SqZNOWfF5B30dabPs/Z2kEM60NZVSj6lt+9X74Pwjbq1UPqbi+8i2T7lI8b2SoUTsDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esvCbI/gyMxqcBGXY6mxldVF6sfyyjdIbWRn6NF1P1E=;
	b=vcLzAHbt2gWuT04euZgFqmeU2zM7m/ZvxbOJRggW5bBrG5OUR+dUtQtBwvX2HLcXAjOD
	 zKdLgXoJquM5Oin4361Wl2DShWlzFySpoXT2yqjq7YRGtKrVzmu67qGxWSyhq5pA3yp6S
	 MGCT3ogPIvtgUQl7JJG48G1uSrwPoIrRUpMJuV3gYAibu+1rxyZaqfene6hvR/YKGkmD2
	 C6HdXMdGK0p/IvKE6rzPSY5xZyuGhr2ZnN/26o91rJEG9RGm7YFAE3iwypTvEwGNEAzam
	 Meb20wflBvPb5DJNb5p7NzqK+fveXcjYkV8zY/f+9RpdMuYHhMwoXtonplJqGNL2K5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOR2Ycum;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D45606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D45606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOR2Ycum
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso49642705e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668029; x=1799272829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esvCbI/gyMxqcBGXY6mxldVF6sfyyjdIbWRn6NF1P1E=;
        b=UOR2YcumaEKAOZyti5veV2GM9ek5PYwth/sepcAtbY0M3RZ/zC/mlrS1J7JiXKmLvC
         SAPIOXkQC/Mv56TSAkL+G8lyEXGuIhxkOtNAuZI2ZfVAQq3j1p7Zs4W7ASOLd44E4nEd
         0WlikNU7MiALMBdoneFMy8DmmB603xb16Ur2Z28lrWwyrivQ1z/5n80eSj9U8WDskxX7
         sl7WHoHrWaxYciWxxfM05Q7DJnvc+wtKaweB8F5ltGu/9Go+F7ulh3ZTmIQGBIEzkkhq
         BM74imWjrqtEDMVLJae5YR9ymV3OP3oU8vyNwZgOj8fqirMgYoQxn6mMtdlGObko78pH
         ZxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668029; x=1799272829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esvCbI/gyMxqcBGXY6mxldVF6sfyyjdIbWRn6NF1P1E=;
        b=GuA1eBZsDlUpECevXBQJaqfM+9CfxipjmHVIwxW6lSVzvULO4yRjAg4M6s4+QW5zPM
         b3c1cN/uLanw8VfihnyQwrR1sb55iWmJkBGq7Ia7LF0lt4YIqIFXsr/DDhE+/zxVfAW/
         5lnAKGR/Cl6fZu2KemTOiXfUiUWjtoevTP65HHAPvlKc0zNFMMsH9CGs8y/0wt2IbMCL
         BTbpXdxx8GLoSX8vbAPS0EO7fJl+46/H/KWAY3VXm6yP2Lj9lKDd6Ul/InvsltYO1taM
         uyFh4EbHaahahZ8gPWxYx//Phz+7NVjxrfHnf7H/dQUJMnxzU1XLstuktNWEPYbr6nw5
         Flng==
X-Forwarded-Encrypted: i=1; AL+hErFqKRoWK+MyuzG3q/oukvBOT+OJjdaVBxQDQGmw4VenYWlC9UptsEwG4+754OyKGfbIAWJOVX07UMQh83U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Q0ckDDAznEmQAYZFWIRzEkD+z1LNkQ3gN39O0sTTYqCv94o2
	SCY0DV/4NsexEG6hyAysnat35r1Bi/fa3cCVXy1w8pw0THKCCpWh71Jd
X-Gm-Gg: AZFdTZdSTd59NDwi0LhqoKVV9jCHIfRMK0t2r6MQschNJqiR6azt0s0siBNTgOUPnCa
	s7Fhwcd4oYKz7KpgM7ef3NJB6MZdAvYSyXCYPPIhFn5VXf7mK6nPX7z2iIgAz/9rLTK+ZRqIdbJ
	PeqEAMeeEpsmnS97e4OgVsFfO6tsvQLgfHvcTqCpp+q7qaZtRoZBbpIrR1Td2Qq0L1yheSeO85T
	GixlzzkSJvnjBkof/E06CuzP6piFrsml0O02+zeFtAcCvNIW8F+dgHDRbz3o9HVClBHWqIFQSIt
	o2N176sVbA4iMwlhj62uvlzzx2zxYaWMydZd1k1qfKF5oZ/UF5f3AbxQXBwZC0ekdrAeJPFdn1M
	pPvywk12EiFk+yWq2zJmBsaMxrfMHvCkfZnAgUZHdDWSRrLaebhxf0wL8jF2JtglQe6zAeOo3kR
	8oLZIbQ7yAiBMNjGXAG5updOEiAx/rTWQyn0J2N9lMxlL4GAoHNRtETWixUI1zPb3DjybOdPWUz
	bnGYPBx+i7YnHOUAVFT/X4yuC2OXfxVi8cxRHddJWO26Z620DJg2o1K1+NdxR3u7OBsMY0d67GO
	eYaYfy72wSj0ywOWY7C3JZcgk9CypJyOEWVodE9iPhNLogjKz8vLxvZS+KkYaELLgtM4nBSb4HT
	BLQ==
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429876945e9.6.1798668028697;
        Wed, 30 Dec 2026 14:00:28 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:28 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 1/3] wifi: ath9k: hif_usb: clear HIF_USB_TX_FLUSH when the TX URBs are allocated
Date: Wed, 30 Dec 2026 23:00:22 +0100
Message-ID: <20261230220024.3867650-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230220024.3867650-1-mehmet.fide@gmail.com>
References: <20261230220024.3867650-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

ath9k_hif_usb_dealloc_tx_urbs() sets HIF_USB_TX_FLUSH and nothing clears
it. After a suspend the URBs are allocated again with the flag still
set, so the completion handlers keep treating every cancelled URB as
one that is being freed.

Clear the flag when the TX URBs are allocated.

Fixes: ff8f59b5bbdf ("ath9k_htc: Handle pending URBs properly")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    2/3 depends on it: with the flag still set the completion handler
    leaves a cancelled buffer on the pending list.

 drivers/net/wireless/ath/ath9k/hif_usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 8df49611f166..9e73efcfc24d 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -850,6 +850,7 @@ static int ath9k_hif_usb_alloc_tx_urbs(struct hif_device_usb *hif_dev)
 	spin_lock_init(&hif_dev->tx.tx_lock);
 	__skb_queue_head_init(&hif_dev->tx.tx_skb_queue);
 	init_usb_anchor(&hif_dev->mgmt_submitted);
+	hif_dev->tx.flags &= ~HIF_USB_TX_FLUSH;
 
 	for (i = 0; i < MAX_TX_URB_NUM; i++) {
 		tx_buf = kzalloc_flex(*tx_buf, buf, MAX_TX_BUF_SIZE);
-- 
2.56.0

