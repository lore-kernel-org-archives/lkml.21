Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463747;
	b=xnwUjOXNOrbZAXJySwrsLUwuvW18RhZOnTtm3ffrN+r1xT8Rwq0vS7XI80TjeKN6MHlX
	 oAvCD/GsEM4bYUpnUCQioLLCKVCR0gDcm4awYH2HM2+pdUQm1vbB5wjcK2gpeTtfFCiO3
	 +szrlUICkyYOmVov7h2hUZOGIEbJYiLImldDIfoDDoClnPrFUd5N/GCxe8G7Nbat02fP3
	 z7kb6wvaoOqpwHgiFXMoJhrVZOMEjQlfmw87VjkFhfvdP9krSb08zPCmrDk6svywI2bfs
	 p3PxoB34Oek0887juudVeV6zvQrED//7RqnzjApqZ7ydAJM4p7t6EeLjK0vTZweirwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
	b=dw8fvXhehSdAU4KIfmTVBe5vcgiXcCsnWftjHtIJ3swNBvmmQ2PzGngCYqrTxdAWm3z3
	 nga/zk/TUAGHpBkd9pnBCDdE8Naax5QqMHtmeci1M4FOxFGpfnq+Y2slS2EYgGTJeQOdd
	 HCj5dAeN1AknPxrrMPeRW3KNWMOEz8VCURZOQVwaBhZw3SjzFWOTFH0ae1eIUwk/rPAlD
	 RbfdV9Gh7Ueus0s/l1X2xSi7e1B8BDCy3ZnuimBY7oGvgJp7VfAnpgphQIY0XmkUVK6s9
	 SbJ5ghCrQJqd5OA/uzIjJMvD6bgvEmumxYeDPMw6i9PRt1TYZFP4EVHWUX+diVcjSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HfYJEzoX;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B751460A5BC5
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B751460A5BC5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HfYJEzoX
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566cf8359cso800864166b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463745; x=1799068545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
        b=HfYJEzoXV7OqzLgd/ZO3aJfAHr58IrSUMWzsRG3leOnHU4DCv6Y2H/i3PB2Z+5Jd0D
         CggMhWw3csjdYWm6oKEzGkTMuVx/croDoMZpHoLgXPiPmbqjdoEu7LtP++0jQdH87fUo
         OwJGfAxRVDvpsgLhBKMkBo2TV5fYV57hSiYS4SocXgT7WimCThA6AydjTcVqmazB8Ks1
         6im6bguaiCo0u2WGGUyAUZBokyDagzzb0aeS9uEes23reqmMc3F8B1wPKQRSVsglWn/z
         ZZAxOjPv+Xe5WPnFLfre/Hdt7aT1TSpNOkSnW7N/LVZbsPPKSkEziquWTisiC9/tNfXO
         k8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463745; x=1799068545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
        b=rpd705u2v8aKl+agGQtUlyoMVH5ygtcAlYP0YUZaehlWlKk+aiLcUKWIPz5piA9ec+
         4mERRosPz195fQhSzgZvJAAr+FrU2MONVXcf9ohRq9QOkPMMEG3p9gAzOHelyUombJBF
         ZnRfVnqotMYlVFfSpm8VfEPBfZVXgNDwAUindbs6zYxEmOaHaPvkZdExfkcUqckIKTll
         gNZwjOhLx6Q29NtN44OoNBPIPEJc+NcTUXTfkTxSF6X5U6nrLQ+2dZ2duY+cTrE6lgq7
         5u/5nqISV/6qvEjVCejhHBalg4iRW3ftPzB/Rv3X3XkTDsU/CBvJbjvz+4RV+JJRRA0g
         UNIA==
X-Forwarded-Encrypted: i=1; AL+hErFoFM9/FrQh/9eKjw8SiIHGIMeVPN5so0GnduMZhGd/cbN352YTfk+3bW2lJFpRYLNLDTC84HeCcF4evDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUKekYiRwcGXuxphaqtlfdDXfZtWzbxpjT3vJzFp4CvEyIfbHH
	jFWuOCHc4shklaUdIAHlhesJzb79LpJqObO+a6ZEcJNHXEWJv0h2qBlt1MvdNw60RA==
X-Gm-Gg: AZFdTZfzEFskPuRAFcvdEfaOavR0h/rcoNH84JRldUceic7tZQJXEJ2/Qht5j6HlwJ9
	10owykxjlgiX7fTccvTwyC95GzXWB8z7acpY6BGMoZHkjVqPbgQbplXYSCUt6CBxYUFzPrphDI6
	JDzsDdc/SdzhxVFkL/UkwCWy4ol8MUTE37nlGFyMYVqh0n2QW/1dyD0QkvmcImPhSPW2Oss3oY+
	YbeYXR551TUYIrkGGhQDWhRor8GJhFYAP2KFxxsXljLPOjSq6EVeX/DAluEVLLQv+4ZjDK3nyT6
	fnWMpxMjwUF3sZgO6OXRYruSPf8QgoB6J+G9CKjG5vGHY5t9xvHWNG0oaT7+AxKdQ2dT5rBKsKV
	ltiWZrSU7aWRFYdZNAIbY4xe/yJ1Z4qk4v0ugscQJZBi75+xgflQDPyepWr6wmElXvVmjGV66n0
	L367e8COwssDoE8wIy9tvcUV3aCKZEpxU15yIAftn5aEOagrlab7vJcqIT8aAIPY3bPPCEdIxUO
	5iS+yQUiP1Cu+ZpXF/9ucY3jeuWAy4i/TAUTeglDRpEOPtj1QD79zIHLxRtL6RilJcFTKSlOuVy
	bnFtGPsRVuVLpSIkACTGj5g2l443BIjXnvSdrcQdYlL0Uh/43LsM+R7+OFFQhU5qrvDDVez03RO
	5TqPVXA5ogCdUQisvacQwRLMXmREKnI6Wp9vEC0aHCmmAGk5V+Mbe9bfUl9szZld9OwmKqaittt
	aN6JpxXo3I84ARxSXq7FG83vo/QXUWw7enOKYSEY6qe35dsqz2KOrJUPrcGmB4snJH8JPJ5Gqcr
	LtRnp3pj82QmZIQWsiaiD2QlPQUT6HVzPtIQUYzVSr9ripmsJ7KKwhGnSmoO3OggYO+PL2x/k/U
	q09rblK0cWL1C3wBKuWizrEoSswTHOqDXmVsp0LipTA7IBHLN911sfjadhXV9+Y=
X-Received: by 2002:a17:907:96aa:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c59ea826446mr1204877566b.40.1798463745110;
        Mon, 28 Dec 2026 05:15:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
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
Subject: [PATCH ath-next 12/12] wifi: ath12k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:32 +0100
Message-ID: <37213171514894ab53cda5000858f8fb41ac54fe.1798033252.git.julius@bairaktaris.de>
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

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 73b6611b458b7..61db7ddc732f1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4083,6 +4083,25 @@ static int ath12k_mac_set_sta_txpwr(struct ath12k *ar, struct ath12k_link_vif *a
 	return ret;
 }
 
+static void ath12k_mac_update_twt(struct ath12k *ar)
+{
+	struct ieee80211_bss_conf *info;
+	struct ath12k_link_vif *arvif;
+
+	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = ath12k_mac_get_link_bss_conf(arvif);
+
+		if (info && (info->twt_requester || info->twt_responder)) {
+			ath12k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id);
+			return;
+		}
+	}
+
+	ath12k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath12k_bss_assoc(struct ath12k *ar,
 			     struct ath12k_link_vif *arvif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -5276,12 +5295,8 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 	    !ath12k_mac_vif_link_chan(vif, arvif->link_id, &def))
 		ath12k_recalculate_mgmt_rate(ar, arvif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		if (info->twt_requester || info->twt_responder)
-			ath12k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id);
-		else
-			ath12k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath12k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD) {
 		if (vif->type == NL80211_IFTYPE_AP)
-- 
2.53.0

