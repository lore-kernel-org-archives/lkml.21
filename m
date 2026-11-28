Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908726;
	b=M11nAZDda56MfvxcMdOH2hGcNwQv1qch/SgPTl5qOiN3l6DZWtjE4rsloy4cv9vwmkbG
	 1nI/EJt7VqxTT7kkmzZZZHVTnvs9Mmi74Jih9k3Iqm08itpF6YGwf6l1Y0oVSyLhwUzED
	 0CTxf1XdzAdcOsz3tDmivB7ElKKUjUIKP5dQwDCrHnTnCJT5CRPe1CWRm+isK13U+4vgY
	 ra6Ft0AowEO3tLk2VwFfVhL+9TUm6zQBuLoLcFAcLv8Cy/iN5dHnGEGwxrUGjrltZCcWc
	 AKyecBQJfsjDSi+MwQphXooQS/YoY8kb+opllWiVDJgXK88N34PP1lOQeXJEB4tlrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
	b=s5FryHjuGMnsLL8crLxjM63GttDGsiWKFzVTl+CcTTvwvKh3KbFWNskwnsVYAQHUTShS
	 dQS1JPAY7ofYLZp6vtgXvi+JQWk4KZPyXeqtwQd+9sc30IvYmN1kaCwpiUk44iHdAQOA9
	 aW6rdrpikQ/j9axMnZYAPpEmhm0628ID381eGddpY1iUJzYjM97ON8dqnAuwQHrjtcGGH
	 8yopdKnjfhZu0AhoAnS2/db5LIhX170fcmpvsrJMxZxciWSjqEfY1SvkIk5Z3MXN7eySS
	 7BqLUxEog353TziO327ppDKB6GRjUEk25HsaBnVG7EFnxvhvqrsmaEpIdLqxikWzFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3j4ffQN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252E5606A337
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252E5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3j4ffQN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa5103so5431066f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908724; x=1796513524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
        b=V3j4ffQN0Q234e14Rzb16gyl5/qSDAEFfgHHgTCnYYLcp8gBxY6cBYs4ERWT00NObJ
         G+eSdIxwNeNZ9eZH+867gOpv4Juisw3GookkH5ftc6FjA5V5NxiKMxuaA7mSRPW05OMb
         Pd7KawFY9IpR314AbBr16uskHps3j7Uabd7fmcOtpB9ecaFTYlMrMjqSEGS67QEs2TNd
         76PlFhuQbzPcGURN2MvIB2JSdOKllKzubTy7dqD9EHFwXNj1AUAAACQpffehRVkOPuja
         Vvnc0hpVAfJRwlbzYFQtNCX0xNVHDEkDaAU6FFhTmzHz3iCsT5wD7QV5Ckti/na9jUfB
         Cicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908724; x=1796513524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
        b=K0cUOdU47mdrZ9pC960C3IGW1LUnoi4E5siEDpUvWjm8ihM/bHMCFaKF/LzbanM+Wr
         Eep4IN95iN5YjbfHlPjYJ1z/Y8lDK/O9KF6Kbzf/9N6k/N0zLMTeJYU5khVCcOLVLtcJ
         A27dd0qNaO+laKGiHxXwljQIyy1u05dD/9bWTLTCa0sczB9Nn0s/ZFkIqSiOXgmDjGpl
         t0CipPmn/nzBhD+/o6y9WPb/lKiYjhGesHvznb2hphhvtywQ0Gg19zpnwmsiavJh7bS7
         fft5xOryWKEcPvQOtDHNuEIxhq9nktcwLEBrMsWPPJs47+zub2Zd3nBnqXc1J0W66UUX
         fOWQ==
X-Forwarded-Encrypted: i=1; AL+hErFTEspD9Q/hFR0jsxbVHE82J9uI8hMvrV4g9bPZC3v2WPGfudAI+fyU+vgwgpMnaHN9Eu+onxx0aaE1P4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R5kpku7wWZ3uSS+N/H76Vfb06qNdRDRLEz+rFGDasB4AdWNz+
	C9/hfU8qAQuUD3Gh/rPLSlg3v6WZKim1kM+nvadOnZkaW+II4po6/wRkc1MIHA9r6Ttsgw==
X-Gm-Gg: AZFdTZdtmeZ4e33ZPSEl6hS2P6EmR3qZMekEhlEtjQxWqphKT6UaXWK5jxNB2H8GNPO
	nrTeqKSRTPglM1B5yhZLx46HWT2F4iYxGuMWdSGbas1FiNhosO1+NYEo8aBy2mNdj1lxynxYVeY
	WH+d/aw1nTmvwA4fUA5p8egf21E2dJlKh2RcSDAzvm/QxsgLfrhr+ipaKrmV1k4va21Ic9f82Gn
	kktg9QuuN7yaXauAj20zYToT+acGVwWfaJvNrTnM/lTu7An53z1WKiksaRE2e6P1MtWCmoGssGz
	8oRwnUAdee50fUFXuuyad+qp4rHWAAIYcO90AV7DtnPjvWFwNaEKMszUoWrIxhTOjM+cq3uVDi3
	xtnzWe3bEwNH7MJpHwzxdV1ndxHMTVqPB+ZzJcFkNbZTe3eU7H51G+FFuCFl9UHwe1N+lPf97ip
	wAjZGMAAw8K34en7UGtAV8Lhirf5m4jdPFpdW+1RQSowzRIPj1DEhDBDavwpoh4eetLoETtN9vY
	Mo86hG10C8YAG5xV+GugFQwfJiQbS7xob0gRX61IejTQ63vxJYGAzLVksmXDO7qAspNUCqrZ5+O
	wqWWRgQcCRYT1HRXbDq+Ythve1oge97w8gjjTYlL520sx30vbM4J0RAL5x/2NkOzUG9jni9Ikyg
	=
X-Received: by 2002:a05:6000:4616:b0:48d:e61d:68da with SMTP id ffacd0b85a97d-4abb3678783mr48359635f8f.20.1795908724404;
        Sat, 28 Nov 2026 15:32:04 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:32:04 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 2/3] wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
Date: Sun, 29 Nov 2026 02:31:56 +0300
Message-ID: <20261128233157.966718-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128233157.966718-1-vlwwwwww@gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com>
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

wcn36xx_set_rekey_data() sets vif_priv->rekey_data.valid = true, but
the flag is never cleared on disconnect or checked in wcn36xx_suspend()
and wcn36xx_resume(). As a result, firmware GTK offload is enabled even
on open networks or with stale KEK/KCK data from a previous association.

Check vif_priv->rekey_data.valid before enabling/disabling GTK offload
during suspend/resume, and clear it on disassociation/BSSID teardown.
Additionally, skip enabling firmware GTK offload when MFP is active
(sta->mfp), as BIP/IGTK is handled in software by mac80211 and older
WCNSS firmware cannot safely offload SAE or IGTK rekeying; waking the
host on group rekey frames lets wpa_supplicant and mac80211 update both
GTK and IGTK consistently.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 35 +++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd91..f7e0a4aa8 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -835,6 +835,7 @@ static void wcn36xx_bss_info_changed(struct ieee80211_hw *hw,
 					       bss_conf->bssid, false);
 		} else {
 			vif_priv->is_joining = false;
+			vif_priv->rekey_data.valid = false;
 			wcn36xx_smd_delete_bss(wcn, vif);
 			wcn36xx_smd_set_link_st(wcn, bss_conf->bssid, vif->addr,
 						WCN36XX_HAL_LINK_IDLE_STATE);
@@ -906,6 +907,7 @@ static void wcn36xx_bss_info_changed(struct ieee80211_hw *hw,
 				    vif->addr,
 				    vif->cfg.aid);
 			vif_priv->sta_assoc = false;
+			vif_priv->rekey_data.valid = false;
 			wcn36xx_smd_set_link_st(wcn,
 						bss_conf->bssid,
 						vif->addr,
@@ -1102,15 +1104,19 @@ static int wcn36xx_suspend(struct ieee80211_hw *hw, struct cfg80211_wowlan *wow)
 
 	vif = wcn36xx_get_first_assoc_vif(wcn);
 	if (vif) {
+		struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+
 		ret = wcn36xx_smd_arp_offload(wcn, vif, true);
 		if (ret)
 			goto out;
 		ret = wcn36xx_smd_ipv6_ns_offload(wcn, vif, true);
 		if (ret)
 			goto out;
-		ret = wcn36xx_smd_gtk_offload(wcn, vif, true);
-		if (ret)
-			goto out;
+		if (vif_priv->rekey_data.valid) {
+			ret = wcn36xx_smd_gtk_offload(wcn, vif, true);
+			if (ret)
+				goto out;
+		}
 		ret = wcn36xx_smd_set_power_params(wcn, true);
 		if (ret)
 			goto out;
@@ -1138,10 +1144,14 @@ static int wcn36xx_resume(struct ieee80211_hw *hw)
 	mutex_lock(&wcn->conf_mutex);
 	vif = wcn36xx_get_first_assoc_vif(wcn);
 	if (vif) {
+		struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+
 		wcn36xx_smd_host_resume(wcn);
 		wcn36xx_smd_set_power_params(wcn, false);
-		wcn36xx_smd_gtk_offload_get_info(wcn, vif);
-		wcn36xx_smd_gtk_offload(wcn, vif, false);
+		if (vif_priv->rekey_data.valid) {
+			wcn36xx_smd_gtk_offload_get_info(wcn, vif);
+			wcn36xx_smd_gtk_offload(wcn, vif, false);
+		}
 		wcn36xx_smd_ipv6_ns_offload(wcn, vif, false);
 		wcn36xx_smd_arp_offload(wcn, vif, false);
 	}
@@ -1160,15 +1170,30 @@ static void wcn36xx_set_rekey_data(struct ieee80211_hw *hw,
 {
 	struct wcn36xx *wcn = hw->priv;
 	struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+	struct ieee80211_sta *sta;
 
 	mutex_lock(&wcn->conf_mutex);
 
+	/*
+	 * With MFP active, BIP/IGTK is handled in software by mac80211 and
+	 * firmware GTK offload cannot safely handle SAE/IGTK rekeying.
+	 */
+	rcu_read_lock();
+	sta = ieee80211_find_sta(vif, vif->bss_conf.bssid);
+	if (sta && sta->mfp) {
+		rcu_read_unlock();
+		vif_priv->rekey_data.valid = false;
+		goto out;
+	}
+	rcu_read_unlock();
+
 	memcpy(vif_priv->rekey_data.kek, data->kek, NL80211_KEK_LEN);
 	memcpy(vif_priv->rekey_data.kck, data->kck, NL80211_KCK_LEN);
 	vif_priv->rekey_data.replay_ctr =
 		cpu_to_le64(be64_to_cpup((__be64 *)data->replay_ctr));
 	vif_priv->rekey_data.valid = true;
 
+out:
 	mutex_unlock(&wcn->conf_mutex);
 }
 
-- 
2.43.0

