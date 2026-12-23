Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028496;
	b=AA4mpwcFhIy1g1p5zdU0aeuIvqKWiR+PdyqtbgaGGnDPRte2y1QKnsvTs8aeJ8HnMhUT
	 Hdai1ppeAMVbAzUnJ/P7CfndK+d9W+yso7XnLXxh/+7wlqiRbbaJ1Cx+G8hGZdfQ9Pk89
	 rvqxDtHJXST8n+86zKypaJMujeac/GNpLCJ4+DJPhe9CDaSZDICpEMv2Y7WvrClfD7TQY
	 hNvgvAsJC4bl2rUlo7D+EgA/DpGY+RFIIvS4JpfdrY7k3dvpdPxwVBnObTU+rM9yXxWqF
	 HKzqKuBugv+Dm+4gMvGfmhYF7xF3l5l4Vgjd35JxPBimYjLtGEZ1JsvRsrnG4npipHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
	b=j1yc/XoSp+pQ1ZixirR/IgdIh9HNjtB9oMG8CjfFmxJSXZhwzR1C4rMAvWhP3/s7ZWX+
	 +1+yTDieFUx/TBOC2CZyxq61zJ1pSLSfkxLukwDd8u5eAI+qAL7qYSzIlCP8GtcauzjZm
	 bJGQQQgkyVW/zB6KHpciXuQkt/+K8IEvWoXeTblyUSP3dXdUYS4M5tvga5X1Kj6zfvKpZ
	 3uRh0Dmflzi0cOYwylKk7tg9Io8UvnwQ6ecJUK5BXVQCuQqkrrjdtOwVktgpPHGAZ8d5W
	 TByQCmqrmuAPLJwZIwBJqDNRSLqIAp+wYSuJGuWNLgyTydhk3AvDDKS9m0GCt7FoTbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W7ccicuY;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1172F60A5BC7
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1172F60A5BC7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W7ccicuY
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso266958066b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028494; x=1798633294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
        b=W7ccicuY3KDzLUK21auxdMoxUsVOS5e6eDaSJIrXowc7/FG915fN66pzlE0V8J9/O5
         mqutCPR309DoHq9PqWvV1OxOUlSVQXsBzWOuXtVYAmMksSPhLeDavdNOdAj9j+hyoDWq
         rBu+0oS6OxHKUwBioHkermNIpZmqkQ4+ht0kRji5eyfqjymw89yzEOmPGWdQGXxIy/lo
         069uxoiMc7YMfxvMGYvXybdJTkY88deBm2MZTH4UVNcdTsp0sr1y7XURQs84ES9lNeT6
         kHm7BMo/6R74+m/I3dnpnnDnmHDRHvNa0jc4yIznPRNKiGJFZg+xm4yjAMXFOivrz1DK
         aQqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028494; x=1798633294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
        b=aAuFX/9/cJ9w2MLYS2r1O0VdL2VbHhgZNV7aWXx92Ty8br+w61+rfk3Qgl9qxBrP9B
         g6hP3VJ3XAre3YI/2m7OEogmgk0tGF3QwgSZNAD+akWZbDgRFT8tVA9TVUXTRH5PmiLG
         jzZHLu05P5vUn7ci9y64kr8lLehqilzfsbw9c02gH4BwqWpNdk+M6dDVxGbTI6wCq5yK
         8enz6mN4+JV79y1J0u+upnyVJcexJX0MOHmmk5YsgWsYfHB+t9qMm07xSjzudQrXuN9J
         3D+T1uQfI93BRgpJNVrpjzANAfJcL2dO5p8iyUFZPFWf7uvMAx9qJI+eC7MGSeYg6tTE
         5Piw==
X-Forwarded-Encrypted: i=1; AL+hErESEPwxhPVFlS3VrgpmS8NGC3MJ5ndAzUfJ2ZPYN1zLckczr6ftkq9cZtnIKUYXd5HmiYSiS4HJiTt9OuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIM9jo4eFbLrkrozWS/McWANX1ff9oDSZQ9Y0ncj5l4gM0c8qB
	hMYrvW8MvbTegMdjMaLa8RpCPmyAIQWimVhBmGWUDXAgyNwL2HN+Xn5dYHdM+6cH/qhkXcV8AgA
	YxOaG0jJ3
X-Gm-Gg: AZFdTZeNGNWeXpPhkTSvyCM4YUK//PoPMAwpobEODKAqUfaKRg0aQAu+8rdk/XNoiBH
	TFyvveTn4Wcx3GDHFNvvX2d0/ZjGwbWcRYWWlbyGFGkkhBQe9j4f6NhrSuVDVDt8wsn/AyWlPac
	eE5rbJAd6JG2Ji3WtAiouT7MzD1m2eczD6goM5wJ/6qMRzdoYpLS0j4ZGFBzOWsrmINhptLnv+y
	i6nu84limMdJuX5bCDueEZO210eFQz737daqCXlTtLCTzExNzz3qRA5WWptFpLbQrRF16pLYOrV
	Xwx+1hQba5oJ/hrVrq1mF1Kecv6hS2FL8G8gRWg9J4FY47HuEuBeS1mOuNwiUrqs8sQ9lBS4h4z
	b1z0n5tESdzFscHXXV/QTzgjv14ADo7UltPat0mCZ0G390XVHvZhdQDfPoTdzMq0dVKp76YVXDS
	IFqzlybJ5VtzCwlVb/B53BJnoTs3IRNOaKsTUAuR/L+0mafqNaTGm8TL6w/D7ZP82iz9uPMvD2a
	0/ny3HLT5j/GFL7wqGnDaLfIdDNVc4O6dM0EaUiL2k5kyIFijN2wPi2CbaUTVBqdc0IO3NJg1uf
	uu6zhD31I6CorL8tE5ITWn3S1IH5WyXCw4XFBqGmpiif8n7UrHy+xgvkih+52KjI/1MXAqgmLBf
	8FJQhHWmTVS/EUEkrXzVOtjfVaMiiZuiXA8JSRR22QMJipz2jymf8riAzL2WEPe/K0ky15iz8XN
	o0g691ngQOgWZOoHSBj+0ZZnaHtSOFa247vQbYpT/HBNWRoWnOquMKrM20ibJEDnw8wF/GrKlXS
	ryYX9REmKisgNdBj/aPP+5syrOYas5wJ79NpHWJGUlEn1Jkn5SpaLbzXiCRyYtE7OaJbaN+kiKb
	dmnwQogwSR8GlTywW8BthAHYToIMpB5w7Q==
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr383512466b.22.1798028494395;
        Wed, 23 Dec 2026 04:21:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 07/11] wifi: ath11k: move the monitor to the new channel on a channel switch
Date: Wed, 23 Dec 2026 13:21:22 +0100
Message-ID: <bce12cef02da41c76c3360f8035cc1549f84f4f3.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

When the channel of a radio changes, ath11k stops the vdev of the monitor
interface and starts it again on the channel of a channel context of
mac80211. The context that replaces another one is listed only after
switch_vif_chanctx() has returned. ath11k finds the old one and starts the
monitor on the old channel.

The firmware then divides its time between the two channels. On IPQ8074 an
AP that went from channel 36 to 44 sent no beacon for 1.3 seconds, and
after that one every 204.8 ms instead of every 102.4 ms.

Start the monitor on the channel the interfaces are switched to.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 689a5e6fff75 ("ath11k: monitor mode clean up to use separate APIs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e9b4d58cfffd1..77d4c62dc10b1 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1158,9 +1158,9 @@ static int ath11k_mac_monitor_vdev_delete(struct ath11k *ar)
 	return ret;
 }
 
-static int ath11k_mac_monitor_start(struct ath11k *ar)
+static int ath11k_mac_monitor_start(struct ath11k *ar,
+				    struct cfg80211_chan_def *chandef)
 {
-	struct cfg80211_chan_def *chandef = NULL;
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
@@ -1168,9 +1168,10 @@ static int ath11k_mac_monitor_start(struct ath11k *ar)
 	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
 		return 0;
 
-	ieee80211_iter_chan_contexts_atomic(ar->hw,
-					    ath11k_mac_get_any_chandef_iter,
-					    &chandef);
+	if (!chandef)
+		ieee80211_iter_chan_contexts_atomic(ar->hw,
+						    ath11k_mac_get_any_chandef_iter,
+						    &chandef);
 	if (!chandef)
 		return 0;
 
@@ -1319,7 +1320,7 @@ static int ath11k_mac_op_config(struct ieee80211_hw *hw, int radio_idx, u32 chan
 				goto out;
 			}
 
-			ret = ath11k_mac_monitor_start(ar);
+			ret = ath11k_mac_monitor_start(ar, NULL);
 			if (ret) {
 				ath11k_warn(ar->ab, "failed to start monitor: %d",
 					    ret);
@@ -7833,7 +7834,8 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			return;
 		}
 
-		ret = ath11k_mac_monitor_start(ar);
+		/* mac80211 lists the new context only after the switch */
+		ret = ath11k_mac_monitor_start(ar, &vifs[0].new_ctx->def);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel update: %d",
 				    ret);
@@ -8409,7 +8411,7 @@ ath11k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (arvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
-		ret = ath11k_mac_monitor_start(ar);
+		ret = ath11k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel context assignment: %d",
 				    ret);
@@ -8434,7 +8436,7 @@ ath11k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 
 	if (arvif->vdev_type != WMI_VDEV_TYPE_MONITOR &&
 	    test_bit(ATH11K_FLAG_MONITOR_VDEV_CREATED, &ar->monitor_flags)) {
-		ret = ath11k_mac_monitor_start(ar);
+		ret = ath11k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel context assignment: %d",
 				    ret);
-- 
2.53.0

