Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463744;
	b=prZYLQQ1lFyWTndpetqwO3mqNZ8Wz71Bo+3MJbz/UrHTEl/2b8oKyE7eQ+FcLyGTBKF7
	 Qg5h53E9Q9UTEA30E0EKltmvjHBdwOiV/rD1BtEt1WO32Fz2yoBGVhLDESZfCL1NMUmzL
	 6XDToKVMEhzJIsyr5SrT5/G430MHzXBm6DRl/ZVE+K/fpEQ2+LSPWfoHW7wfRFuN752Sy
	 UcxQXhiQWXI2X/UPAC7IPRSp/Lz4QTVaMaEpiApWPgkCQmgOmkH0jd+3Nd9FQeLWtpwtX
	 eoq5OBFxsA6NbirZ8eLfJJXWxg/iJDNp1+QzzgiZqpz5Bx/qjReHApqKaJLAKVThSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
	b=XI1MP8oHRwgYuxbPO6XPD+4NfuilELD6N1cI++hjsJQfhdIHpPyF1U3a2qvPU9lAgf8k
	 7y9Q8K66fdnHxO2Sx8XFWql2P2otwJhTBUzz8ax+bbzaaUF0V8uToksTNjE0fKVqckGsC
	 6WMpeq3bYv08Rkfpw4WfzKK7QLVzLhjtiKmZA1p2n2GqH1aTiZDUB8nih4jdo6XXp2w/q
	 5DvTOwnhJpO3nEWeE3R//jkqtNe7pe9+7lrBdh2FHn5kZI8uoP/tFHP+tev0lzmk2eHR2
	 Ejm7afjG30+6H6cKar7H62O1JHmTI0DdyYXZjNeCTk6UV2/7V+xPMWRgQbV84g8aAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DjfSGXbG;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78A760A3811
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78A760A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DjfSGXbG
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so717436666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=DjfSGXbGNM8VIwpMj8TjVD67+GhRa+VCr+cRXr+6BGkqPPM5FoJo/F3vFvNJiqjyuf
         Rrs5RwmO7kpxxJzTXJmOlNndr+Vdq9+0DVqIUmGgch0K9I5x7bVH1PYLVynS0uWA+Nql
         23FjBolDfEaV73G1HcNhRMuRrseAdPwZH+InoURD1zcw8G7A+lZt4ArF3Ewf3jlYpq42
         AHacBIeIrilL8Y0Uz9HHFH2aJHQmLxvML4TcQTR7FMjNCHaI3CGUBvpGiQ6X7bjnPdN+
         ue7ajT43ZSiIBP8rnmYsGk1sArSA7C+B3owK5S4ilF3jaIWNrxZjnwgOFaoIUVM6DDA3
         pipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+3GDB0ZpvHznV9toAE4e8JoCSYivi63yCQkKggndKo=;
        b=SRz/LMqPLUbJM9i5BEXvQxzVQl/vPW33dVdHDVh2Ugultk3F/0I6gxxqeBggWvlHxe
         G3tWoez/T/41t3QtqejZaJsgiOJ7vkp+EDLaMNE8DsM2oCbFFYig92uJpPaJ70GueEfs
         WPoXENjLIBvsw0WdxuZUkorSJF9jYTQm+lPelMYt4SzwKX/4kiXJsUPKMtGP8DgRY966
         O+5+nD1WGfvKP5zyl4JrXhoZWVCnc11RCyeH69CYUYWqFT8po8Bg/UCdxJlJ5hiCAr9C
         toEJtkbw0MLhVOvXGdIZnbKomoIp9BnaY5aP9dZdyc8/eOzoItyT6LhBHZn7nTAJshBH
         0cFA==
X-Forwarded-Encrypted: i=1; AL+hErG2huaJJP7c5I44/VleGW97UZsUvwhs3vquj7GGgVBjnjGOfHWGryEyszaLDVXDr8ZmXeEajrIW4AfaEdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRDErmDm1uVlQV799UL/XkC7iJ+ByZ3AGCQ6l+Jo8NWd9KDm7G
	5vXWYcR98tV1iDCdruBT9Ll4tqtTokpfxwzsfo+mEreGwugX+BNVfIYA0yg15Qif8g==
X-Gm-Gg: AZFdTZdjsMBs07BLpsIfjEX7ll1jBu7nKZcYOZWXXabhePVCdlZCxe/A5Nlui7pXsrA
	5krE77Gl3Enwg597tgI7d5S3NBPaJTRJ5cwM9S6sD8+e26ylDWOVdQQcrDhqD7gQF3QNpZNay5e
	GPeHpiMFNJRhi2lVZW1HY8Z9l+SaK0W+Gous0btdqb1ZTO+QwWesNshAwOcUKTLGwHyeUwKCShS
	RBJ1S7wwEcG/qpWi934GeBLKHylnxYiTftvLuIv6+lnMqPWNN/ChwRVSu4kpkF58yK6+jVy4cyj
	fHQfHsXd6KHzlKATzczNnESsSBUwXaSnW1VfyO2lOdMdpFI1VZq6rydmUKlo99hGf6Xz71aliKZ
	e9Npd4H1JFjrb9OEZCdKqhgyVXzc5XeIIjCx25X/7VwBZ4LQCFMcPA92lpkdyC8s4kYT9bXzgu/
	xr/8miJ7H+3vVK1zQlvFA2TtPh3YTNCyfiGjBvtEnD+8OBsAKND86icaBpT2nIxLLZBxEk1dfbG
	AeHP66oWe11nJRguAwVG8nHL8v83xLVIO2/ofmAAi74oWOLheujrSpWH1VriIUZSH+JG4eTkLjM
	yl9MkemelH2xh8JcBnyud2ALlITAa2kQD2yEejyc7WdItwClE8Oo8mw5nJ/iyp9JSSNsbLGQl0j
	wVXnndGjtDZUVnExz+bjjq31INlfGuAe8rGuL23E8/p8+0YFPLWE/5oZ0BRd/1B9dZAAX+7N714
	24TjoiW93Psx3FUB1x/9YhUfCzw6Fs8eih2AWIgTko6GWhD3FanFr0P2+51xyNBnSs4jDxuQIgc
	HArYaukn7ryB3Jn0aNyCTqQ10TEEtasoNrv5KxJJhRzGSlXnRWKM6GZt1exdO98yrkb93ZuIAtY
	zMaGwRdWee5RCWy2ctoZYPTFNzqtdpgB8NsCU4drQa2A9t5FvdyxKoli+W3H4pDWrMl7kBPdlhM
	IWRXUl+dO
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr1134344966b.15.1798463742402;
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 09/12] wifi: ath12k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:29 +0100
Message-ID: <dae9eb28858e183939d64ead54c6345d959c3f27.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

mac80211 passes the BSS color, the OBSS PD thresholds and TWT to the
driver when an AP starts or when they change. ieee80211_reconfig()
repeats none of them after a firmware restart, and the new firmware
does not know them. The AP then sends its HE frames without the BSS
color its beacons announce, and it has lost spatial reuse and TWT. As a
client, BSS color collision detection and TWT are gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Fixes: 7b789ea39045 ("wifi: ath12k: support OBSS PD configuration for AP mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 74dba647661e7..73b6611b458b7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4952,6 +4952,28 @@ static int ath12k_mac_config_obss_pd(struct ath12k_link_vif *arvif,
 	return 0;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath12k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
+					  struct ieee80211_bss_conf *info)
+{
+	u64 changed = 0;
+
+	/* the setting is one of the radio, leave it alone when this BSS has no TWT */
+	if (info->twt_requester || info->twt_responder)
+		changed |= BSS_CHANGED_TWT;
+
+	if (vif->type == NL80211_IFTYPE_AP && info->he_support)
+		changed |= BSS_CHANGED_HE_OBSS_PD;
+
+	if (info->he_bss_color.enabled)
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
+	return changed;
+}
+
 static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 					struct ath12k_link_vif *arvif,
 					struct ieee80211_bss_conf *info,
@@ -4975,6 +4997,9 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
+	if (ath12k_ar_to_ah(ar)->state == ATH12K_HW_STATE_RESTARTED)
+		changed |= ath12k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0

