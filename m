Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935985;
	b=FaLwotdGxrkJu+Ho7XqvCuvCWD/jdf8mx/3WwA62pKVsMuKGmIwqHUw3fvujQxTUQxyL
	 TcKqTrd6Su2tIHx7vB31/wtW8oXCxR3dfDE8SPYL4IO26e4g9l1K6MogUHO+iVdi5L5ua
	 LP6BOHXiYyLFS0xonPf8eRCbIZCxVmvCplMFFLefc5QfrQ4EuBs9G/wzEnQMQ4kQ4dqie
	 px6XTLeq927mt/af80oln440Zza3FrGIWSLqIW+4ds0STrchwevuW+qwJNwftJUt2Tlbe
	 u6aGl/KOB5pJj6Pvkwu69bgVIdPlWGwnHFaoNsbt79YJH7q/EdTRgNgcTEMez3yLs4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935985;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=FzSN3re6pzX5sKe0Vc3qmvsr04yOUvwZ05R+dNPMIKM=;
	b=qz9ch6Atth+sZ0IgIlAVtrhvYxAU0+Pxj34S7jedWHABAkoYfbMclG/wVDyHu//xjG5x
	 mApzWohlIcHPP+Nmqb+ER1Gz/QpqlW5F+At/izRQktOa0YjGjp1tflFVnAs+EoBSSGQZb
	 rCwOn7EovUo+UFkxtJpGVfT3dohiHKEuYTP2AbbdZsGV+65G4/DgMK+kLEUlmOI1yIsgd
	 mDJYnuXQZmF7GnYC9OswUxkdU5dcJTcdmCpgm621v8uij6J1AF83dHP0fqYdm4QMKMV7S
	 t2J0pGt4H/ewUvoU/hwhhdNNpaEcAhYwcyYvYJmN0hyhh3rOWK7GrrfNnQXlDPSsoNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=tZMtCL7O;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42402606A334;
	Thu, 10 Dec 2026 20:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42402606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=tZMtCL7O
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D3BC1D87BB7;
	Thu, 10 Dec 2026 21:53:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935983; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=FzSN3re6pzX5sKe0Vc3qmvsr04yOUvwZ05R+dNPMIKM=;
	b=tZMtCL7OHcO5NfJq/FTrWCaW05gWUijfcpo+1LaVer7HzJD0us4+UVh41YU7wV0x9N0jFK
	4bL5UeBWczLh5CyDx+4BI/S9LSO4nqzlVPfC19xj+r+zRlPAsPGuP+e16at/i1njVjdRWG
	JBURINmHNafOrRbKo2sgiqFwDPSXSeSCFoU9ATTIqpJjrLjkjojfIEAJz1MpGbKu6wkqRs
	naAsYxJNokC58+u/zgW1m+vof9MGkpXmLi6++u8J+XuH3L2CnJo2MnkrtSgzXapNJFU4kx
	yVQLsfjM5K9z7qHq5u7p8yylCHOXLL58Dp4hFFQdxh/jG6AOkNw54jn0NxAgPA==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Shunsuke Nagashima <shunsuke@nagashi.ma>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH ath-next 2/2] wifi: ath10k: stop a station vdev before taking it down
Date: Thu, 10 Dec 2026 21:52:51 +0100
Message-ID: <20261210205251.1753951-3-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210205251.1753951-1-mick@yoxcu.de>
References: <20261210205251.1753951-1-mick@yoxcu.de>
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
X-Last-TLS-Session-Version: TLSv1.3

On a station disconnect ath10k sends WMI_VDEV_DOWN from
ath10k_bss_disassoc() while the vdev is still started, and
WMI_VDEV_STOP later from ath10k_mac_op_unassign_vif_chanctx().
Qualcomm's own driver for these chips tears a station vdev down the
other way round: VDEV_STOP, wait for the stopped event, then
VDEV_DOWN. ath10k already does that for a station vdev that never
came up.

On a OnePlus 6 (WCN3990) the firmware keeps the radio on the old home
channel after the ath10k order: the pdev cycle, rx clear and rx frame
counters (fw_stats) keep running while the host is suspended, and the
WLAN firmware in the modem DSP never lets the modem power-collapse.
The phone then draws 100-270 mA in suspend instead of about 20 mA,
until the next association or until the vdev is deleted (interface
down/up).

Bring every station vdev down after the stop in
ath10k_mac_op_unassign_vif_chanctx(), and keep the down in
ath10k_bss_disassoc() only for a vdev that is up but not started.
mac80211 releases the channel context of a station after it
disassociated, so the down is not lost. The was_up flag is no longer
needed.

20 minutes of suspend after a disconnect, modem sleep share from
qcom_stats and current of the sleeps of 60 s or more from the fuel
gauge:

  without this patch   modem asleep 0 %       100-270 mA
  with this patch      modem asleep 81 %      18-20 mA
  associated           modem asleep 85-89 %   about 20 mA

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
 drivers/net/wireless/ath/ath10k/core.h |  2 --
 drivers/net/wireless/ath/ath10k/mac.c  | 35 +++++++++++---------------
 2 files changed, 14 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 373b84082128..dfee432615eb 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -605,8 +605,6 @@ struct ath10k_vif {
 	union {
 		struct {
 			u32 uapsd;
-			/* vdev was brought up since it was last started */
-			bool was_up;
 		} sta;
 		struct {
 			/* 512 stations */
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 53c3551ec5f0..acb6e8a84dce 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -3169,7 +3169,6 @@ static void ath10k_bss_assoc(struct ieee80211_hw *hw,
 	}
 
 	arvif->is_up = true;
-	arvif->u.sta.was_up = true;
 
 	ath10k_mac_set_sar_power(ar);
 
@@ -3204,20 +3203,17 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
 		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
 			    arvif->vdev_id, ret);
 
-	/* During hw restart reconfiguration, mac80211 replays disassociation
-	 * for a station with a pending connection attempt. The vdev is started
-	 * but not up, and the AP peer exists. A down then asserts at least
-	 * WCN3990 firmware.
+	/* A started station vdev is brought down after it is stopped, in
+	 * ath10k_mac_op_unassign_vif_chanctx(). This also covers the
+	 * disassociation that mac80211 replays during hw restart
+	 * reconfiguration for a pending connection attempt, while the AP peer
+	 * still exists.
 	 */
-	if (arvif->is_up) {
+	if (!arvif->is_started && arvif->is_up) {
 		ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
 		if (ret)
 			ath10k_warn(ar, "failed to down vdev %i: %d\n",
 				    arvif->vdev_id, ret);
-	} else {
-		ath10k_dbg(ar, ATH10K_DBG_MAC,
-			   "mac vdev %i disassoc bssid %pM skip down (not up)\n",
-			   arvif->vdev_id, arvif->bssid);
 	}
 
 	arvif->def_wep_key_idx = -1;
@@ -9021,9 +9017,6 @@ ath10k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 
 	arvif->is_started = true;
 
-	if (arvif->vdev_type == WMI_VDEV_TYPE_STA)
-		arvif->u.sta.was_up = false;
-
 	ret = ath10k_mac_vif_setup_ps(arvif);
 	if (ret) {
 		ath10k_warn(ar, "failed to update vdev %i ps: %d\n",
@@ -9107,15 +9100,15 @@ ath10k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		ath10k_warn(ar, "failed to stop vdev %i: %d\n",
 			    arvif->vdev_id, ret);
 
-	/* A connection attempt that fails before the vdev is up never reaches
-	 * ath10k_bss_disassoc(), so the station vdev would be stopped without
-	 * ever being brought down. At least WCN3990 firmware then holds the
-	 * Auth frames of the next attempt for about 20 seconds. Bring it down
-	 * here, after the peer is gone and the vdev is stopped: a down while
-	 * the peer still exists asserts the firmware.
+	/* Bring a station vdev down after it is stopped, whether or not it
+	 * came up, as Qualcomm's own driver does. With a down before the stop,
+	 * at least WCN3990 firmware keeps the radio on the old channel, and
+	 * without a down it holds the Auth frames of the next attempt for
+	 * about 20 seconds. The peer is gone by now: a down while the peer
+	 * still exists asserts the firmware.
 	 */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_STA && !arvif->u.sta.was_up) {
-		ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i down (never up)\n",
+	if (arvif->vdev_type == WMI_VDEV_TYPE_STA) {
+		ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i down after stop\n",
 			   arvif->vdev_id);
 
 		ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
-- 
2.43.0

