Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682920;
	b=tSCBd89tWvo6D4V/DPzxbj93fXhZs1aJvv6jOhuRBbsgxCHDj0w/xwHl0sqzd0J/m/S3
	 7E/Yv8eXiup83nNETDt9lxcb6yZFA1ZeUtTCeAdzC2O9CGDHhQ/EQh1dysgA0i63CcYXO
	 KLJ1dtCAVuMcvQi+3i9G4Sx95cDL6j/A/EDCa3PM6XMcKS32lWZjgga28BGivYDNLRj9R
	 0BsnUHcLxXgmie2twlhTkb2bZIe16G6wuRQQ8t04miPzO/qxBiEa8/K8mSBJ0ZXQvTT8u
	 DMKhu0JmhvESCqKxGmzYX+mYgEwsNCUUxrbuahpTAxvdQv++sNKMHAmweHcsZJ2d7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
	b=XFT1MFaE20WXJecI8gmIhlcAnaM6yhZ5+n680aIEP0qWvQ4QRSeVaMPwzoq/e/ebLNLd
	 jlYo2fANdj1sYLvEAFmkeo5V+Phi4/QeLZt77JtYCo9PItychHKAiRKGzDryoETKnLKq2
	 dKvA++96yvfFOIRYckiBH9GHeJ2P9qUW7XzukvAl1Tb0bz6dDB7if/srtUTCkhpgZc+B9
	 9FpFZ4zXUxg5Dh9+1hxCHYagceKj5kQIkkRGJulOddcVK2cAtV4jixbmaH7VuNzGteY5S
	 UaaQwK6blZJbw+ClpO9HM2CI4mrSf/BJ0YRDU1W4jyE6yUqbVX8HLGwbeLZcrrwopQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfc1jaPQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BB1606A69A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BB1606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfc1jaPQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so14180715e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682918; x=1798287718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
        b=Mfc1jaPQJBFRf8M6Jq+xS+lcatZc2wMNRUzrhxEigwi6fHd0g0HqP2/Tb46MrBCz+r
         scnHQe5J8O5b8KCBjnGcqGc1oU4fxzwJh71MZ7F3SqspSRttL7qsgiWmgI8isPalrihQ
         7al/iybqHy7V1G139ia2EAVGWXQcImOR5i+Xh69duloFk+6PE2SRV5AcVIrjZ1lgHXVc
         VOj9SjuY4vgk3cQrABB0b7aSE8s104ox2w3hYp9qE77tdS0OMWVd3l4SZorr5pFNsNOL
         tz3BH/kiadwoFaqYh9tqlfqxdVKF2WRkN/X4c1YFNxgxUmYvG0VKylEJQZXygc7ZPAUa
         oXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682918; x=1798287718;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
        b=ifblf5cOLMHUIrw77KXmpZ/ab+OrI7nf3NfDGVSFMJAg4LL45N4LKApRbblqOiry+M
         Rw99lyuqx56Zr6ClXgxbNWUV9Vun1aS1sfu1zxIzNPunYgNoQIz9z5wmIodagCrgCod4
         X/6VBs+nIGeeJwoArOX5v2J2w4VUKdaw51QnHaR0I/mmCfQ5fs6DZ1MR9eLq0W1qyZBJ
         +kVRv3PIlMJ4hn9xqmJILUNDjVtCY+OVoVc5VAuV+4dHKDDdjD7DDuTsxPo79gXrAj1n
         mh0v1X74V6zyXRMwPH8k78Y55L0riGXAcohJJFYS4eLt2IPJkPeDc/RW6MIZE/LPiA8s
         77GA==
X-Forwarded-Encrypted: i=1; AL+hErEWm9obUb/WAs7SgOFkQ9j8Mn7JQdCe6BSwsjkmAXaWjdpKRl9QvH6IzZt4AE2ldyAEMI3tf4gV0Ujn/A4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNZSrbnMBcs2XVZtsSeRCXU9UoSB/wUZ9kGnXSYUqfCQa6eeNl
	94cDkHz7rlDX0c6NsIdtlnvec2F0ipN5PVVY71WSHfO3kgkRUbDpTJI=
X-Gm-Gg: AZFdTZe/oh/bmG7T84zShBls5KDA0dRCZM/mC39IBFsnGUBj3+33VWYjj1Y6Q06Rdym
	4yDwAOO5WuqR1GLIfGE2YNczQVlhZ0t0lwVOe789ZfPfRC/NjcTsZyySGfZ5J5qnxaVcv5LTnzL
	Xkz4DAfqtYVH5BIstr+rdm0p+l+B10HkfROa50y3TAYJ6driAysWTn2mnccZmfEXQd/GZ+qgHE9
	V/ylnRZVGFSmyblZHbpLKkUlR5SGFQ3a4IJhW7T2me2A/IkUsoaRCiEPVQ92vIfSdX//isaDKC8
	UTzTUenYdBHeyudWjpl4PYg0Kfxx3/YSDl76QxGJBp4EpYwzGwsYkvfXMXqvxq6r/4f2RpLe9C9
	OEdsBESYTd/ykb0H/lMLU8V6n60WQnyt86t5y734AxobvzBoqS54GsX2MEXoXhQxwqndTrp6gYN
	e+0mwLFxhM8ayn1CaMAPrTtrvW2wUOVvuzt7Nt3JJOqD/lw4jIi7nzyvWc29C5GsJc0s+ZjUotg
	jUxgvB4iQj34jH/3Y4amAiZeX7PSzCIAckoQmn8VdGs4YGugJy0xeUsT3InEdsvcVpm44TOBs3e
	gGSSIQceuTwdgla9OgCIItBaxb72601EAz2SchnjXkA2c9JJOnlmFbp/sXFRSo11qPrRnCLFONL
	NtANDioIcaFmSZv5/r2VIDcTdCtZQRqhciabuccyW1AJ5C//vcr8hoqZjItcgdG1tVQ==
X-Received: by 2002:a05:600c:c173:b0:4bd:c5d:7dc1 with SMTP id 5b1f17b1804b1-4bdb2556c0fmr24051565e9.14.1797682918060;
        Sat, 19 Dec 2026 04:21:58 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:57 -0800 (PST)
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
Subject: [PATCH ath-next 3/7] wifi: ath9k_htc: count length-discarded frames in the RX stats
Date: Sat, 19 Dec 2026 14:21:41 +0200
Message-ID: <20261219122145.2089392-4-nerijus.bendziunas@gmail.com>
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

ath9k_rx_prepare() drops short and malformed frames with a log message
only. The recv debugfs file prints rx_len_err, but nothing increments
it on ath9k_htc.

Count the three length drops there.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc.h          | 2 ++
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 6fc681ae3edb..1b8d7c3853f8 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -325,6 +325,7 @@ static inline struct ath9k_htc_tx_ctl *HTC_SKB_CB(struct sk_buff *skb)
 #ifdef CONFIG_ATH9K_HTC_DEBUGFS
 #define __STAT_SAFE(hif_dev, expr)	do { ((hif_dev)->htc_handle->drv_priv ? (expr) : 0); } while (0)
 #define CAB_STAT_INC(priv)		do { ((priv)->debug.tx_stats.cab_queued++); } while (0)
+#define RX_LEN_ERR_INC(priv)		((priv)->debug.rx_stats.rx_len_err++)
 #define TX_QSTAT_INC(priv, q)		do { ((priv)->debug.tx_stats.queue_stats[q]++); } while (0)
 
 #define TX_STAT_INC(hif_dev, c) \
@@ -380,6 +381,7 @@ void ath9k_htc_get_et_stats(struct ieee80211_hw *hw,
 #define RX_STAT_ADD(hif_dev, c, a)	do { } while (0)
 
 #define CAB_STAT_INC(priv)
+#define RX_LEN_ERR_INC(priv)
 #define TX_QSTAT_INC(priv, c)
 
 static inline void ath9k_htc_err_stat_rx(struct ath9k_htc_priv *priv,
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index f22a6c1bc417..64875a7567f1 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -1012,6 +1012,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 	if (skb->len < HTC_RX_FRAME_HEADER_SIZE) {
 		ath_err(common, "Corrupted RX frame, dropping (len: %d)\n",
 			skb->len);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
@@ -1023,6 +1024,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 		ath_err(common,
 			"Corrupted RX data len, dropping (dlen: %d, skblen: %d)\n",
 			rs_datalen, skb->len);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
@@ -1035,6 +1037,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 		ath_dbg(common, ANY,
 			"Short RX data len, dropping (dlen: %d)\n",
 			rs_datalen);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
-- 
2.56.1

