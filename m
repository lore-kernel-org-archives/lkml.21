Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463743;
	b=LiPlfSQYagAj5AFrZbXrqdqcZYvszl8YtkJpJOtBuimTGnWsv7hA/r5oztsd26UXyjAO
	 IJ/iiDrV9JJLxcPU62jIvbMq42o6nXuKpdwIGZuSHRFQ+//pclUKVLUsUhSgq5Kj86Ave
	 itR6HDyHTgyuvKn4g6raS4addQsu0TLnjCI9ZybvIryppj1h229wBKviPHxFB58CIGNB7
	 vwiWS+4npWIAIZTnqQ3W4KaUshV3KHLmW3gTthfIhouPsA6vn/jcm/IHyO8M8jszxP5KL
	 TArHGtniFtyPSllDWFWqFdqG51Fhxj9MUMzGNhZlMV1ZdyuQ9kL6xKIKUR2souOJSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
	b=BfthxS4BsWOtYofH9NAOj4pS70awNQxj5jimtCO/niU+Yj3Jqu/J4485GA1BrdL4936S
	 mOz+F7nRaNmScyT5DHJRW6z2YILW0ajzZh9TZpR7Kd1whsOWxvj0gogjlgJ3qkZvAi/gr
	 hV7cJdB7ftMZ67+93BwVAUExGepITYlili7Mtc2Rz6EVXC0y7r83WuAJ3FVyPiubPdu0s
	 enkDU0Rqxu1fmZ2htvFy5X33vXnYxc/DjyF2IXFjoJ5j1zvLTGNml+huwgCtlE2fQNKwn
	 CM4KIVfuURJnYFv4PIvxC0v1JG1F1s0pdlEmmjuHqlFqVEentzDA85ZQXH7zUSX29vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="hs/FBvhZ";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB5960A3810
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB5960A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hs/FBvhZ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59da68672dso834729366b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=hs/FBvhZx6zuwDmkn+E0ZMIyj3+IA9hn8SaTV3i2kLpswoZmDAr1rKhACZSjLnLWwD
         ujPLiya+oVp9h4Dz99Q2ohv0Eg9TxbAYQkOtCT1hVRVbQuKBiALCugadm9y9oBpVH5/O
         +bYBzQlE4dxTVAoPo5KgmbyZHT79cu1ykuOT8b22t2GyVaoj5ZwDIBprLTKAfxstovk/
         lp56F/Bzs6+tUs2JIaMiBHh8BrU1jSr1nDBfwVI3iwgQda9ybXpuU9vYjJ/oSwLy/w1p
         Bw1aDCG3JnmjFX1xxrpqknMLEE9eLTajORpEwHZh8y3bfexe55t4x3Vh5QtwCSn4e0b7
         5vNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=sY7fjW6J7F1lIgWmsxmLDFesXgUiwbVIhX3z++aTc//iaIA+kqorWOkx2VN8LMNsNb
         +ewJjnw+ehRgLfcnwLRFaJR6N5HcG44Ch1lHEByqi8VHNxrz90o0hC7w2K8nRiNHOCea
         0ekCbefJhXqIHfnFjVuhREIRnQAiIIGeDei7SjTPo1buj4H8A1+JStwiAPvWEzS69Ccq
         AUDy5GwRt/p9AWZkO8R73YHNMknwT5D13lRxfzdDSfS+4gdmPbXFCJtFZ4o+d3C0T8jR
         OdeW6M3Z+RSs+2zoyiFLIxPqs5cwRFSmFhPCIiFpB0wpoxMsl6hRhHdUPtMVc3SxBxlV
         D0Sw==
X-Forwarded-Encrypted: i=1; AL+hErHU8ARbQ41vpyCXBh2pF7EKoDoVm0x49CbX5nImYabs6y2IRWKkujD8OQSwHXLHGsBOU636FE90Dr54/gQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/697wwSQqFMEH8TpP9APeMlRhzSarb808k1Vp6AES1MFd5jHC
	pSzmHJvl0wQz92RfWzDaALXaYS3lqYib8ZLqiZrn3PJtsow/6gtOUbFlknYQi+HDhA==
X-Gm-Gg: AZFdTZc5QSWn5wPbxR3IO3ZHdCY3YqK958HXnsdUK+6H4OTqL1jyzLK1/BY/Cqps2V4
	RQuzaaW6Kf4XOUMkp8GPgMtar/pxnFeg/vmJEatdKn0U1INQ1SbGg44wPrw2YBewgeUFGiThWr4
	HICrRFBM+dOXqOnwihJqZT9Czs8dhUITXNzY/nSF4Ns9kR7bIw3mtO2zSYctYaFknbAwE8KsmIS
	7lPPlx0k3+U/odQQXz4BgDEVcvjBD0zIs/sQpVnBAUBjKTIt6ov0eRLdzfS7cA3e7gz3FlCYTAt
	/zX5j82zSTCQnEUYaDvellnCMMvLo9LQ3oVHWOQVxPZo50g7xG35z3CF72IAfsbt5212mfDU+Pe
	9msZaMIJpn4D6HgUPkr4UOvx3p+yA09FGKQ2J36lMOQPMzFpmk4OWwjTNEUNYZL16gGkaOriKsn
	+H16xnxgPN73bOpfrenJxAnIqKSTjTkOBGSgg6tMtzBrBHrkVg3Y+CCnf3JuyLg9kF0YLSKhw7G
	NeEEWqe/1zczWBqpvZncbvbxW6wLEqe7PGvRM3gMjkroJDun0UVc+kjXoHodubhlWggN5xClVsc
	Mmzyib44/YXEfPobZ3ab/eQrAw/1+kexteXgYMFkFlziyJvaWlEFd8l3lyaDCI4/gfp5etiE2rT
	PiERZFChUrsFcZBM85oydThRWE3wwABqwIUQrJgab8hOpNAbhvzuqS36KeinPUernBLScTyKZ+p
	zw9fqu4mhVxKM9BlOQ3H15VpT/8ONJKnFL/zjhxK7WTFPn7NUY+Po1+rd3y1fM61ywfCrE1NwDa
	224nnUC3/iuIO2qGYJKmI+yB0DbikG88PEWqOABL1wRcQmXyamj+cKYrFS4bBoMCg1b7mAcZakk
	f8hNjxHHzmQ9sDyMXU21wPc/+t1i6YG45OeGSqWvXlhhY35GFxUZpg7eXrWMTcGSjI+AU3ESDeU
	x4uJKw+lb
X-Received: by 2002:a17:907:d405:b0:c55:90dd:4ab9 with SMTP id a640c23a62f3a-c59ea5fc976mr1123005666b.5.1798463741482;
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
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
Subject: [PATCH ath-next 08/12] wifi: ath11k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:28 +0100
Message-ID: <da74f31a944438a4bfe0cd8f2002fdd2a2903dca.1798033252.git.julius@bairaktaris.de>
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

mac80211 passes the BSS color, the OBSS PD thresholds, TWT and FILS
discovery or unsolicited probe responses to the driver when an AP starts
or when they change. ieee80211_reconfig() repeats none of them after
a firmware restart, and the new firmware does not know them. The AP then
sends its HE frames without the BSS color its beacons announce, and it
has lost spatial reuse, TWT and, on 6 GHz, the frames that make it
discoverable. As a client, BSS color collision detection and TWT are
gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Fixes: 3f8be640077a ("ath11k: add spatial reuse support")
Fixes: beb2f77297b0 ("ath11k: add handling for BSS color")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0dd59651880fc..9d1e15aa6c876 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3554,6 +3554,32 @@ static bool ath11k_mac_supports_station_tpc(struct ath11k *ar,
 		chandef->chan->band == NL80211_BAND_6GHZ;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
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
+	if (info->fils_discovery.max_interval ||
+	    info->unsol_bcast_probe_resp_interval)
+		changed |= BSS_CHANGED_FILS_DISCOVERY;
+
+	return changed;
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3576,6 +3602,9 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		changed |= ath11k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0

