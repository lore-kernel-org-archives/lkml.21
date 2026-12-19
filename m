Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682923;
	b=E89joshsb7gE1GGVuH9WPlZPMXumxbOUQNm7ctvNop8fbntGOaTeDiJohVwB+OnBYV5Q
	 YakdC8sGUMryZxEqNPFivv8LWB+IrX2SLqK4OadA90PcXLWeWXJZZkI1AREtIu4AgNrMM
	 cFHASwmmJ1bDWu8ucBIpoSAvcHDRhkOpso6OUXPnBoJdE1FKnP3l+JXiVzlfWcG3+npex
	 x813Hzi46/ZPJZzfkBV1YA7b+a2xr456mkTSF6PueBIqvA2PGV50LVzyHTeKvKRl4zFpP
	 Z1vUwvj9bmQlXqPQbtl6LnJulhQYY5dcXGQauv49ZNTa8gBpzneomAifAakzDIuNgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
	b=biR6UHjYXl3TTv9qrFxzPm9xcs6N0ym4VrvGzSVHjEcvHizajoBaK75u16SqMKS61B2D
	 yDEegCO9CVcXxxu+7ycXNnZ1DZYSNqHCWdjT96SMmSvX91s6VapLjzts+YvE64voRGrJi
	 4+9b9ghXsfyYPPJg68QYBFRg62nHakwSEANxEcuycJVP3bAy2eUy5Il1zLf++iA7IOXDB
	 XNc6f4fJsokgUQS8P5Mb0cnkew8PW8W0AQa07p09ndeZ6YTKEfK2hb/0F+YT1XPci7e6A
	 77JVs7JZC8S/xABkCYwtxSQK5mUGyMz+gBuRHkO/YIaXb7auWV5ycCvqMUPnEtCM0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9jkToGa;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C93606A6B2
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C93606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9jkToGa
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso26932555e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682920; x=1798287720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
        b=D9jkToGaxaUPOP2MKWEDEKi2yuMeVeSwvSK4RyNMaW5kKsU+pfZ1oNlflrkq6aGnc5
         jh7PDbQzcqmrBg+zYpQ92NmUICkZnBRvWO3fEz998UYY68o7PINJ1Fs3W7LAe+lU/kvI
         J+gxxSR7WF/5mMIkFX4BfJ8AKuCCx93IXQ3WpQHF2psKDucoQ78m/sJ8UvxsGmGLinfw
         uDx7ePx/+JCfGcwQFd8dseWino8DxYAPrG6nxJgoSW/xjjkIy4HRIJorFuT7nco+tYI5
         eis3q+7vQGTLwQOJdyn+kaIT3mTlED3MNqgTSXXVFmF/W2dUvHt9mT5wwsvm2om9LDSX
         aNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682920; x=1798287720;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
        b=k70aP4wet5L10g1eDBobyeZW7SN4PyieQFMHLuBJbTs92vCCXQx55RLjGhElPW+dHG
         vZt467yd2AXaXEF8U4c5sQkuYoAAbkev7xnK6r3q5uc4tVbwKeV2jlq4a0YOzZTjgCyB
         l3ezmcrsTbdjG4TwsM9us3JHi7dcuzr4HktMl9jx+Dx8wdW5VgKnKHpugiNnKyLrYm9N
         N0aTSThm/Hs0TPdhcvQKUHktivi2h5IwdtjNFZ6OQ2nRwPQosOfIGS3wAl+dMPOJ4Fn4
         jTe9YTxNhEvbrhe2WxR2vRzPb/6wzdrFiMFszyOhXvyt7s4SmFi7VXYv6A5qKe+CEBui
         hSiQ==
X-Forwarded-Encrypted: i=1; AL+hErEXRhEEDzycM9McgpAU6xMU2o4CNkxa+Sv0adbESb3MOB/e0DHZ6+B02Sj0pMMRkf3y5OpCkHzR/yeddrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgTnqrxfENr79KQB4XjYa/EUIsKI7CLnkbfzjDhygKzEmK4nse
	A45yC76JonMM7t0wqi/XSE8KGo2k3hlinvEjQym4kqvUBGaKXc1ESFUIaWTMFv4=
X-Gm-Gg: AZFdTZdmJWVQbmvCH+nhXR8vv8OaPSK8s5rKSNYpHkVRR/1yHlywMazFNhhZqcnyXlg
	hRyULjbvGtkoB/zYroQKFpNZQj/mrxzBqWys+bMTwEosUAEt/BsCekCGS8fmqCgeiX5ohtd8I+H
	Fs0xZvI/7l62ZG5hmEuXNP0yZY9ckzXKpI9710GmbhpCgaKE99plIxBZiiY4IIztMPi/tNDmz4E
	2Uoh3QPhzHdVUQ9oaeoa9/iyvDYFIgH1E6vz9JkvLTWKA3kzpuDPFOQYecunnMyTmtNICkEdWVA
	PXWol/kVrbPMBmKH9rtdjZdc7ASRiFbWeVn9HQIHgK+/37zofkLP8hyx/VnFvnVcQEnIuXye0nv
	wj/fLGF2HYV+7BYzw0jHM3HyurpvsYMCIEFHQOTimSZE6Y4liEJMWtv7FMVXT+pK2JxPInsWn1L
	cbYQOgNJITqTCHzxDEhbzGjm1IXYb4BgcpG9XYeBLqvjlM25AP+vCPv+0BGL3fKaGIZchDhm3Zp
	Kv0s07jhFy8x1vJRHm9S8J85PFTe5OFrdOdW8sn3sVSTFL2/BGpT8WimcCsh3ubGHvcBli6tsPX
	/PoVZHiU6zEOIjfYD83ir+N9uLC608EHR+9+A4PQVu1plHPQ8vpKhzsmoXjGmVDso2f+sQ/zZO6
	gI9uZHDl+2NVuDPgTiu9C/uqqqM/Bbgz6dask99oqJY00WlTpi4fBxgrZ1eLCdwbDCA==
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdb24eef57mr20011595e9.4.1797682920317;
        Sat, 19 Dec 2026 04:22:00 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:59 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 5/7] wifi: ath9k: check all tx queues with two multi-reads
Date: Sat, 19 Dec 2026 14:21:43 +0200
Message-ID: <20261219122145.2089392-6-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ath9k_hw_channel_change() asks ath9k_hw_numtxpending() about each of
the 10 queues, up to 20 register reads, and on the USB devices each
read is a WMI round trip.

Read the 10 queue status registers and AR_Q_TXE with two
REG_READ_MULTI() calls instead. A failed read counts as pending, so the
caller falls back to a full reset. The debug message no longer names
the queue. On PCI the multi-read is a loop of single reads.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 38 +++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4519f7246332..4dd042b45e7b 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -1540,6 +1540,34 @@ static bool ath9k_hw_chip_reset(struct ath_hw *ah,
 	return true;
 }
 
+static bool ath9k_hw_any_txpending(struct ath_hw *ah)
+{
+	u32 addr[AR_NUM_QCU + 1];
+	u32 val[AR_NUM_QCU + 1];
+	u32 q, txe, done = 0;
+
+	for (q = 0; q < AR_NUM_QCU; q++)
+		addr[q] = AR_QSTS(q);
+	addr[AR_NUM_QCU] = AR_Q_TXE;
+
+	while (done < ARRAY_SIZE(addr)) {
+		u32 count = min_t(u32, ARRAY_SIZE(addr) - done,
+				  ATH9K_MULTI_READ_MAX);
+
+		if (REG_READ_MULTI(ah, addr + done, val + done, count))
+			return true;
+		done += count;
+	}
+
+	txe = val[AR_NUM_QCU];
+	for (q = 0; q < AR_NUM_QCU; q++) {
+		if ((val[q] & AR_Q_STS_PEND_FR_CNT) || (txe & BIT(q)))
+			return true;
+	}
+
+	return false;
+}
+
 static bool ath9k_hw_channel_change(struct ath_hw *ah,
 				    struct ath9k_channel *chan)
 {
@@ -1547,7 +1575,6 @@ static bool ath9k_hw_channel_change(struct ath_hw *ah,
 	struct ath9k_hw_capabilities *pCap = &ah->caps;
 	bool band_switch = false, mode_diff = false;
 	u8 ini_reloaded = 0;
-	u32 qnum;
 	int r;
 
 	if (pCap->hw_caps & ATH9K_HW_CAP_FCC_BAND_SWITCH) {
@@ -1556,12 +1583,9 @@ static bool ath9k_hw_channel_change(struct ath_hw *ah,
 		mode_diff = !!(flags_diff & ~CHANNEL_HT);
 	}
 
-	for (qnum = 0; qnum < AR_NUM_QCU; qnum++) {
-		if (ath9k_hw_numtxpending(ah, qnum)) {
-			ath_dbg(common, QUEUE,
-				"Transmit frames pending on queue %d\n", qnum);
-			return false;
-		}
+	if (ath9k_hw_any_txpending(ah)) {
+		ath_dbg(common, QUEUE, "Transmit frames pending\n");
+		return false;
 	}
 
 	if (!ath9k_hw_rfbus_req(ah)) {
-- 
2.56.1

