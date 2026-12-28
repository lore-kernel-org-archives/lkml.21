Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463746;
	b=VAwCs8OUU4s+w0aN/aqiDiZbe9XWUG4sLahgeJ4hSAUmge0TAhZ1aE4xETaVJEy2ZJmu
	 5zEdWCCzMVmpP4RDzJXZOJCPPmH0R4UzqYbmLbGJ/SMCg7kvsD0Y8YtzJ3o6L8XFV+aQk
	 pzMDx6moKkeHS5AXMCIYQxjZeTRYNgyxJGrjHcQmzf/JsLwj9D56XP4mfe96IGFSto8qe
	 WLQoAxPDmWwZK+yiiAJrn9aq9sOzMX4veQg9lzhrNL8Gdh4G2Jzr6h/SaZMp4sUTW51c3
	 brQ85ucDK8K9XY8U5XVU5NNtkfgJfXyQS1AcvrZo9Pn8WelkrUdk/vwGqSBN80HzDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
	b=j2EnUtbNVprwFVdKpC+Kw7EETe2gaTLryL5QO2keRzymLG82HVpfgREabsOsNocNRNyZ
	 PtvivcFEH8MN3KKTja7AygSiZ+lQ9MafRenlUfcbd/eRbiuBbiqkX3qHY7Fv3+I6z4jGi
	 F8XzvldhKbalWgkUlfxPatFnM+hLNh3VBvAfX585BKtAnKlU1Bgt6hsLYuSjtje3k/nTF
	 Rd7jS9P+MqOEzwFK3Pr/0RqYWd0ONVd7eIAEsPDOoToExAyAzt2tW7O6lsFTLLq+N2HqY
	 smguCUQWsfMmkWMs3+7Qu7L3K3ildpxEbBPAMKYMxQ1pFr4R8dKstHxfhrbQgHfkq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=obe+qq9v;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA85460A3830
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA85460A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=obe+qq9v
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598e30a5a8so747310166b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463744; x=1799068544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=obe+qq9vGzy40YbTM3ZlbAzqDbbUmCz4u4q15m77FvqihU8opFEO7zCCA16Z9LoFYX
         VoTB0XF38NbllYrWwLMQsNZORNC9jkZj3BwpwIkbzzOwgrW3yyi16zsslNr20a556AWx
         4OgdZWHunU1dRLL+267fvQWO6Rf+xkaVVPOd3YuK9KIqwPm9ZRgxDuVNjC6zeIRhPgC4
         yJobwPOv4BemAc9JkMVPYlTl1Ic7iSq/ixui8cszsXbylLYsb4KizmsyIkuJ9fowgWux
         4KleXK4b0GpJbfplGTUlp7b5kxTdf1OyGSXt4wo4IQdRILJnYNj2X6JqL+a5nd3fIWXl
         JQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463744; x=1799068544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=ciRpQMPOjt0XyqUc2fkjL3ZEILc0mZJ2ItfyLfjWX9I4JFXe+YduXa/0fattsKo6fl
         jynyww5DF0wWSd6qao2V6OIJkRdkH4LpCyW7W2BLvcNxdFiqnt5jQHGVfpIhFxuWFbNw
         RbBu5PxFwGIsWsWi0wS/pCAVOX+WKaUVEM9vhB2gt57G2gXABgv05wW8o2lPZMzpZZw3
         68k7qNNlpOUNS2VQ5mUsspLkP25Zk9uh4iYNKpdEDVY7VLdT4PLcIa5wHUsaNGFn0Agd
         wgAqdKKs8FJslx8dcwhkqut8D797Axq0xB/EkwluwjCe6KFI/4roU+erW2YCvvtRUkwi
         daeg==
X-Forwarded-Encrypted: i=1; AL+hErG0dAJE5JzWB9dB0fu0+uK3dAOOXfYExuSTnKrG74mocjGPW1e+PAsMQzLOUFSIDZ1D2kW4ZVh/9QPXUoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOKOJ3gnDEw43C+fQxBWS11jQTXCXgq1gxSoD3IFo39gSZoSpY
	kauHefjaIGfDNAaHJVwQfDgxLttPrTI49ryQJR3NKP16WRmD/AycAg/WeJp/5IQnKw==
X-Gm-Gg: AZFdTZcAF7A0/wuzt8ZX+WXykrAXE2FH7mnzxVUVPsgQWpF7dTy7Gc7XcjfvtHxL2bu
	1KiAXM3qryu9bMVtKurd9dE0me3i7SW9/0P9SYwdUYCVBAX/PqXQjybeQDoJdcg0RlPGPCFsJm9
	LyjlQzIsYxvDFsn3eypM/jCRwKb217jvXxE8pM9iFYi3G5lundldHOpgPAo1m0TZjR65JXW6tfF
	W+ptaQ0H72ZbKOOzqZaHYoXemyQmFNcHeKxObm+tNwIVO3mFxnuVGoTaMqT/947x5ou8pvJNq/m
	hGvJb43XDkkFrSYFzLE3q9c3eOZ8nsxwrPgVWqaQ/oGb+bLSTieId/DB2iUDwY3xK81qGnlpMqL
	JeVXRTcrKQmm7Jiu6+y75WnAThQDG2nQjyjR5tFEtzFdzq5e+nBAUiqde4d481Zreb6qykQefhg
	jrvH724x7Y8ru5FOSByvrbdKA8E3naNZTYOwZwRBC4NexsPpdrIMjmIwbzoTyAPN0K6tvEAomkM
	WylACzlzB6sL5mOg6bam4dTinvwgwtBK+El1ei7TFfsRxxhkdjUeGLs2RyJLKoWLU2cs//OrQIy
	4Rz+AiGZPFzBtOTREex+67f89hPQc1A3NbVVluPaBdC3eXgRAKKrJFHVlJUHotSEPSv7K5HZiuG
	qJ2w6xwZr4k5eH7zpRPryikoRzECH9O+ewMMLkNgbww6z2scsQN9bO3F6LIpJKC68/ZGtscHRbq
	Xq3uDdtL1VT0bRfhClep5jR4DLEaDuAkBRjfBYNQql0q1SNLsHxxRKOHx0WUQFXC+SyHbWvcU6M
	rbU3EbnHS/by4yEfLN9JjHzlbFHY9zrOuAZ5V2AYSwq/WhoTtYXjgytkaelRZHqmomAGaQJZ+zW
	QFA/VsZKjBePyRsNLPGsmdf7RVk+cMpTUPIObnFrAMuk1PTI7ARz31owsZkQZEk=
X-Received: by 2002:a17:906:7953:b0:c59:90be:1896 with SMTP id a640c23a62f3a-c59ea82f14dmr1169077766b.40.1798463744232;
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:43 -0800 (PST)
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
Subject: [PATCH ath-next 11/12] wifi: ath11k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:31 +0100
Message-ID: <ae619c66881417a88943297809be9af78b8534fe.1798033252.git.julius@bairaktaris.de>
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

The firmware switches TWT per radio, but the driver sets it from the
interface that changed last. mac80211 raises BSS_CHANGED_TWT for every
AP that starts. An AP without 11ax that starts beside an 11ax AP, or a
station interface that joins an AP without TWT, therefore turns TWT off
for the whole radio. The 11ax AP still announces that it is a TWT
responder, but its stations can no longer use TWT.

Leave TWT on as long as one interface of the radio uses it.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 35 ++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index be9a59071c6bc..e9a738d568ad5 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3580,6 +3580,28 @@ static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
 	return changed;
 }
 
+static void ath11k_mac_update_twt(struct ath11k *ar)
+{
+	struct wmi_twt_enable_params twt_params = {};
+	struct ieee80211_bss_conf *info;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = &arvif->vif->bss_conf;
+
+		if (info->twt_requester || info->twt_responder) {
+			ath11k_wmi_fill_default_twt_params(&twt_params);
+			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
+						       &twt_params);
+			return;
+		}
+	}
+
+	ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3844,17 +3866,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 	    !ath11k_mac_vif_chan(arvif->vif, &def))
 		ath11k_recalculate_mgmt_rate(ar, vif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		struct wmi_twt_enable_params twt_params = {};
-
-		if (info->twt_requester || info->twt_responder) {
-			ath11k_wmi_fill_default_twt_params(&twt_params);
-			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
-						       &twt_params);
-		} else {
-			ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-		}
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath11k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD)
 		ath11k_mac_config_obss_pd(ar, &info->he_obss_pd);
-- 
2.53.0

