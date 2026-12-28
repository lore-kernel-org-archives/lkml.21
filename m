Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463741;
	b=DUaDBu1C/zhvsZZnpQvm3+TQR9nJOPvidxC6FEBucp9tnBVmvipD+wronG65/sxFsJiN
	 NbuFkr7lLCiTyMynomPP6U+HC6oZmEdH5BfSi2fm0U7sDCbRah1W5Qzb5Es6tOyHIJABy
	 TFW/xDP2oL5Yln62QgxwIWv0IUfbGhBO3DPM8CCLyDCokUgujCDj84jhtQEC9Pz35h7fG
	 WpaasYetdzSwXJ8flow07DJ7CpsgOxW3VbENAgI6SrcOS4sR/a0BDc095EkVgTEFQUSBP
	 gW9kmJmno8lQv80kPm/4CLOKZmOtFvRGmb7kpgZml5qBSCS7Wj62shkXEWzNpAK4l1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
	b=yKUqRWLsGXy/7/bgJYV4bddj75i7zv6ZwcnOLSYkFXUCIRB/XGQesfkcJT45CZTGSeWD
	 Zpbgz1DoFHXkDD6u3C3DE92spltkEIIvnwG/XHLthGBl4RY81Yq+mkGs3Aj+g8KO1AZhR
	 LlBsNKHlL59bZzANJxbKTl+f4BxNyK9htgF3GiTTMfTdCqTmtOX2+dyUcmTEIDW/hO+Uo
	 2LHRf0mmJ5pvFsMaUc/l3st2++JtmpoUO65Vl2YvCz1U+YfFNZN4xjeZeOZAm+CRf2k76
	 ZM2WI++8fP4PDflyltnzuAAOmTMh8w/w6fZz7Yu33p2uLMHxTnVLBbMUZmJYrzq2HYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="OOep/klO";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD47C60A2611
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD47C60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OOep/klO
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so161848866b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463739; x=1799068539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=OOep/klOiTBL6P0ihufIq8cZcOVNWeMkiRCUP6cQaT4pfLrPsr7IdmEE5UGYk6jwMx
         LoXaf20WPlGvFqip5eW073sQxOFuZJul8Mq9OdqAsMbeQ6y1dtlYcGBQ+a/mIEvol+IY
         AJ7V0sWCLErlW0WhFiUan7NzGwI4hgnEDOsDp1LsIvQzhGrF3sqMBAMiGUDkyxKSwmmp
         rMrpKYFFC1QIktODw8Hdu2vjrTGrkPDz0j42dOgNL83SnhlaHFcmyFYR9Yjzq69M1wsF
         4ewNDgRBP4qagyJ2NLqvXYwuHg+H/nJh2RU8bL/ANMi0IPFKK+pX8kzFQ3rmNILPG9iG
         Jnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463739; x=1799068539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=wh3w6tFeyBVjHexEW64XRi1NYSxnKeV0FTU/wt6ZDqPh8cUkL9gi/taFOhsXNVaaMK
         +N93qS4yPrUCJOm3Lrus+Hc8z9/x+pwqx1ERMZtUA50pGDDbfSoBQBL9+YXJeq/Ox2HZ
         QWYFydtmDhk2bCa45CRcDBSYSKVKJSKQfvid/mXfukxaBIaEIhccepG1xMXodYHXFN7G
         xZ7HONIKtBbBZNn17HBxooIKmkCmo3O/6Uo+7nROrbCJX1ADYthirxJ13cwUXbumbZhi
         Rk1L204yCZ1MCHo7d+195/0c/pFm4a0A7F26XVR/4/9xLLhmBR+9OJ44z7kJ+EtV5r1I
         MfmQ==
X-Forwarded-Encrypted: i=1; AL+hErFRLwqY3Fi8nTFhRbnvTFJ+R3CQJtnneMuanHzhW4J+w6CT92yjzneqVyuYre9kWZU4ZCZusknatulfkE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbksJdZKDDNd+J02c5tLczOCRUlI3kwSV8vbami4FikFH9RIdl
	e4ta6BmHcRaNwTDGs9jh2qWD+f0AlBt9AOypHxCFduKQMgjp85TrvUnn2QrV7BpWYQ==
X-Gm-Gg: AZFdTZfngPGQnDjVTYx9nV9WTsHfeD+8AS5SjzVRGrfBBhnNBaA9dXTnGv00Y40IONQ
	NGX4QwYHrNLWlILB0hh21tKvpC10OrdMOyOMBCBrio+LJYHmAnZiKjJ0+QbXGexrak33Q53KN/2
	WsARy2nYhKdHhHznipgzY/Hpps4LfiiiOycXFQuM69J2EPQvFNXSKVcuPn0Ie+kHBXKQsN5vqGW
	gmPaRImxLa6vn2ciw7v7+DVjzFpvQbq48nhvOaLOKI7D0BhqS564DfqNMb3zrK4wikjTAr1Vg4L
	87hfpIjmwRwG5TLrAEz3b6r0jdF+hXS0YM+QmbkmdFAslKbVxJ/PoOyjbEFdTTEp/AofHzKeBM7
	UiB0hDnGqJ/t31jP/D0/cKI9kkRdgjBqzQBkA4lpspNdSwPGc+d0JbN2OhXoPdPFvNlqySvuxIY
	PEtvAHNhpKMY9cvcRjh3OLLWvQF4LPuE81+JazOe1tdr9mWP7WvnfRqt7uHhzV03WPLBOXzu790
	J1ezP4uG0xgjFHeUqoUfY9Tt2eHZlNb/gB+S0K+4IjZVf0NLoVcpywtA65BlyW0OxLa1ABxPYzs
	U4UO8T8Rka/IytaakM+SsLCvUZny08Jbt30bS29toQripUCBq0egYlhVVLkr5kJ2nOoRBiEDYxx
	OlWxOkb0nObGZUmUfe46aTHCT2WLLcdniKbR4Y3lBdZif3c9/WYYikQ746++zjN0pEpc/yOrM5E
	2dBaI56c1amv1zHg9/3OOqIFB0Sg6ZdWcGPxsq9wYH0B4++yxMoPcdFlQmrWXGASrKYzJPtuQSb
	w5oeqzKWsWvPMpBGxWcYnFNgUMZzm+9EPsZ8tppGebwyKxzoq/o594t8eabv7bTOzpE+gxCFA4i
	9HylETIULhPtIQQh9ZmiERVlgJPOoBD7zYlfySdXtFfxE8YKQiitMnw1brhK024=
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr1191046766b.41.1798463739300;
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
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
Subject: [PATCH ath-next 06/12] wifi: ath12k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:26 +0100
Message-ID: <c3ce4ce4fd0ec81761172135c45b337735831741.1798033252.git.julius@bairaktaris.de>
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

User space can restrict the TX rates of an interface ("iw dev <dev> set
bitrates ..."). mac80211 passes the mask on once, when it is set. After
a firmware restart it adds the interface again and does not repeat the
mask, and ath12k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h |  7 +++++++
 drivers/net/wireless/ath/ath12k/mac.c  | 13 ++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..cdb464b91dc86 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -367,6 +367,13 @@ struct ath12k_link_vif {
 };
 
 struct ath12k_vif {
+	/*
+	 * Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	struct ath12k_dp_vif dp_vif;
 
 	enum wmi_vdev_type vdev_type;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e74f8437e36a7..5f5b77f07d997 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11098,7 +11098,10 @@ int ath12k_mac_op_add_interface(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	memset(ahvif, 0, sizeof(*ahvif));
+	if (ah->state == ATH12K_HW_STATE_RESTARTED)
+		memset_after(ahvif, 0, has_user_bitrate_mask);
+	else
+		memset(ahvif, 0, sizeof(*ahvif));
 
 	ahvif->ah = ah;
 	ahvif->vif = vif;
@@ -13767,6 +13770,9 @@ ath12k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		ahvif->user_bitrate_mask = *mask;
+		ahvif->has_user_bitrate_mask = true;
 	}
 
 out:
@@ -13833,6 +13839,11 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
 			ahvif = arvif->ahvif;
+
+			if (arvif == &ahvif->deflink && ahvif->has_user_bitrate_mask)
+				ath12k_mac_op_set_bitrate_mask(hw, ahvif->vif,
+							       &ahvif->user_bitrate_mask);
+
 			ath12k_dbg(ab, ATH12K_DBG_BOOT,
 				   "reconfig cipher %d up %d vdev type %d\n",
 				   ahvif->dp_vif.key_cipher,
-- 
2.53.0

