Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463740;
	b=HT1UWS9poQsDuOteZbT/kFdKMFoV/A43aFSzX1X6ACU5AUE9B64vbCJjDyXDhErkVx+D
	 PeZFfLgA6lgdiPeztGd0Wsi0g9Aq7sitHHXoM3ByNLgE/KB6SPO5fDR9S44wEcloF5+sr
	 Ix3VZHIiKaTTlz38kDIUIyE4DqAJ1905mUC4Q6StJl2j5PNh5oV3+aIayqRMjv/kBlFm9
	 AuBbTm8RLlM4kIJVLqHhAq2hXAtU5JAYPoRoDys4uFnuFAboXzWrpke++FkUHVa2EwZn3
	 Ti5BsrW/dRFo03b3SD76H+excQNBKD4N+4iWzeybBmBhaZSsQ1xaIdcbMaaEXRyvrLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
	b=JZxc3NL6IC5KoGZOiqfo6+coEp6g3nOnyVzDZj45xRDt4OMevcKzkIMrXmquFQwLKPBB
	 1CDpH9Kd+vzkqdG8cCgUOOIrH2p4bRqPBctSIlh1GsiA3o7YPPoY1Aze1khlT2zoW7yGD
	 DnmkhP6eySzSdUKFymCdgFv+l+14jfOdczYixUv3reci3kMNVZzLKbED5vJn4Mp5BopIL
	 QpNXdhc+4sHGhLrJbSldTcDid6lhdElgCu/DSXp9rmSTn7S2ltvcNcUVglScH0SQgQ5VM
	 YHrZsvuwTA6Y91jGVrUe4u8eZl+JTKUWbWeCcrhUkTU0Weear1jhm0yCDEbvBfPfZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="NpPJFS/l";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B2060A2601
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B2060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NpPJFS/l
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56ac34384bso768478466b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463738; x=1799068538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
        b=NpPJFS/lIRuu0uVO/ucx34Eg9osBX5vCyW7fW9ORwLX2OL6OvpZvdmoXISU0HU/oEd
         h5WyRax4+wRFncdTauGqlaAZQIPm6aqUduaPX8gs7ayoow1Fq5B2YtWoZ7mjBuy+YTm1
         UedOFjLhsiB4mSQRcVf3MUMv+A+d99GHYkrpCz9jQEhdMSZsnJ4n7pexSWMEW1fzIN2j
         mCrI9dg00wX+thp5uPlvvI2fBfmAN+JBBGfDxS8vEeCkgC/g01c97yjFGu/yI6mFNqhl
         57+NMBxXssxSsQJhSeC8OaPDbYydGyO+/XL+p4X7FJI145Pw8YXBIu97HVhoA9KyA5Et
         ulTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463738; x=1799068538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
        b=RtHFLjFkbaxZ+ka+r8O9GR4ejl6xbwSS3LJRGB2GTUCZQTHOSH5oiKKBCoFLjFPEGs
         oFb8IIF3PzHrWlQjdgdMwKGxJMwfDNFL8iLAo2pqKx1u6H1HRwT3N8zGsorIlPe62H27
         pKchfCNuiCarSOZwKAlH5uBLAR2mVnu3bUNlnLXKExdlaeia6W0Hl0v0Iyan7XLzbKM+
         o90nlYGOQWPLMGtA0NBui9O1hHJ3zxulDPwJCtNd8jagJ23s36XZeOfaC18ESL9Pdaq5
         z0NJOsbna05DPJnpAWdhsLqu4qCWjnEXzY7l85qdT+Ao2HkLAIXa3qkOIxzvMRtyJ8In
         Bh1w==
X-Forwarded-Encrypted: i=1; AL+hErESPKITmzB+jk+yrIEw5oRZx8B0cw3SDxXwI5L3eS8FYlGJOLuTBi8SfK00U5yLY3p1ZL+FOE4gzXkNzPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9wZ+3r6JphBMbJA3f9mX9x7dLZeaJkKyU7cg9Mxb41cWok3rz
	WXJ1oyYKcYZyeJq4x0cF9Jr2zNHieVXoD+0aiYHzR3C6vM7KRS9bem2uOaLhhpue3w==
X-Gm-Gg: AZFdTZfW8UqI1+2SjGzm305oF9YPMTQQ9TqpFN5dc5w7Ot2IlyC4Dl5aAyE62kDUrr7
	xCDWnJyzo0bLlp1UrpgmnMKFe2FqXFrJtZC3yNVZPShmNZCu5v5RtGMD3msYJ5afC31rrbHfmeq
	F1lYlK1c1uCCLii7DPmaLEcVtq47TJjN59J/zMgozjKZ200MWsNdy48rK3GA0ei+c726fdb/YdK
	WdQuNAtFI2uTesFFxPys+bO+a5Q27WmbXRMfdOsDFObyIKFfs62K8cFi1CuldmEVlgYVSWlHWQR
	T7lXxEraiLdpyZI97r1mk8dBLDf44GytRByj4BqFS+LbPpFhMlYy06Y5DHMziF2nfKgiXiK8Dlt
	i0Umtn+Y3p/zABTsAVkZG4NVECC8sQzEpVY8SFsR5SZtmn+eE069C/iQi6ltPZ7+lHDyNse54yP
	yM/zExZdwYo5/Bl+OmCpPVSdYPgv0CKrMIN3XEpGQPpgF8B314+w/kehoIegCnxcGyd6u9cQhs9
	CJeKZ8ydazM8mcXAkmlmTqhhIEQxN+d2lYqtgsgw4Gb4IwFfnwcQGO0COTO+B5sRazs/En2txW0
	Gj2uJbWGdFqTofgf/1Gq2cxlVDPqTkkjV4NBA8k8ZGvFphab1VyxLSVtXFuJe7huugt4/Ys5thv
	yEMlxusbMpc5aWd/UyvQsqbLijqe3eDMp2pTkpb5v6ACfqhkTtqC33oTKvc/+VOLjtM1slZSudC
	smaRPhTi0y6B3D0gwGW9VCPUdqzNR1Kxi838lLVJDIfTEFA8U9VWyra3VElD0caF0SVL7wuEtkU
	/duhRjnT/IpF53Ul5VbTgc77wAVV5bUR45deU5D1JEDVbgToT0z1MRJsJryiNACTjScIItUwClQ
	GjHCslo1dpnH9R39RhEvHfEoCb+mSUkCMvDIEVzx3knSaTPdcK+Xp0wVgb81nUg=
X-Received: by 2002:a17:907:928b:b0:c55:5357:606e with SMTP id a640c23a62f3a-c59ea8264bdmr1195149266b.32.1798463738456;
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.37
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
Subject: [PATCH ath-next 05/12] wifi: ath11k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:25 +0100
Message-ID: <f0ec66e50cdd6005d38a125b2fbca6b3658e469c.1798033252.git.julius@bairaktaris.de>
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
mask, and ath11k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c  | 13 ++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..e6490635cad53 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -359,6 +359,12 @@ struct ath11k_reg_tpc_power_info {
 };
 
 struct ath11k_vif {
+	/* Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	u32 vdev_id;
 	enum wmi_vdev_type vdev_type;
 	enum wmi_vdev_subtype vdev_subtype;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 013647eb41cde..0dd59651880fc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7136,7 +7136,10 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 		goto err;
 	}
 
-	memset(arvif, 0, sizeof(*arvif));
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		memset_after(arvif, 0, has_user_bitrate_mask);
+	else
+		memset(arvif, 0, sizeof(*arvif));
 
 	arvif->ar = ar;
 	arvif->vif = vif;
@@ -9263,6 +9266,9 @@ ath11k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		arvif->user_bitrate_mask = *mask;
+		arvif->has_user_bitrate_mask = true;
 	}
 
 	mutex_unlock(&ar->conf_mutex);
@@ -9282,6 +9288,11 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	if (reconfig_type != IEEE80211_RECONFIG_TYPE_RESTART)
 		return;
 
+	list_for_each_entry(arvif, &ar->arvifs, list)
+		if (arvif->has_user_bitrate_mask)
+			ath11k_mac_op_set_bitrate_mask(hw, arvif->vif,
+						       &arvif->user_bitrate_mask);
+
 	mutex_lock(&ar->conf_mutex);
 
 	if (ar->state == ATH11K_STATE_RESTARTED) {
-- 
2.53.0

