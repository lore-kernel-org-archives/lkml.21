Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816061;
	b=QGaKwY7lPVR6qwYAkcHO50MbyNhtprG3eYsa+blL+MiAsLZxtS+E1Bbu0U/f1Ck9ysyD
	 k//87x+1fkNpJBRYypVxbMoRMVgbYKk+h5N88+CbBv0b+IMive5lORoAEG17ztZWz91ay
	 BGzFuTSB3/jqkPi018RlwsyTY+7tzAqAuLrUn0LK3jlcfOSBP1wN1PKqyDf9HKqRXLvDA
	 yNZVYk5/riz/deIMXPSw9rUNdGUFSem5uJR3OpTPC31loAL80G/TVUpz1A+Wq2kKpgIls
	 VY1553aPl6CqZ4o5eF6QA1McE/CuouMmqOHQfZ+MRd7y4L5xYNS4NBbd0IJ5Jo+r+Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816061;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nnlyy2kdPj3dqlowx/ZW04Th8h0Xra2lJTwVIGx1/IY=;
	b=BFBozuamHRdKys78tvcnhZ2eWsEpRQZP2fkyMj9GOJcWLQYLDYNQnJbTQvCcHLxZEw/V
	 5SenqkoDnUrsH6InNrxDA6iVlVOaudSPjArHHN12m7oC8Vv8KSl+guGlBjQn95hVu5ArF
	 RD3pwrQ62KcPzMarBc9OJIbsmICYSvZ2vMRkPgrBZ4IdhJUDzXtrI/zh5WJmfrgKb05A+
	 gPKyqj11630CsqkOsTFFEomOPj4g6qYyLWuIKsWsFGhPONFElxgnkTdU56fgWxyWXKsz4
	 X1BP+0iyqjF42DdQr53x7n3VWaSl6IBpRhLaWhUEaT1XFQegekjN7zPo/Q2Kdnq+JAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hp2iPRTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79134606A68A;
	Wed,  9 Dec 2026 11:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hp2iPRTW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816061;
	b=KBlRuMrJ+hCGIQPs0wRE4jeTLcURZ7Lb2lxgvwZLPuHxbxeFuEbCltuwMD15vtSbuYl3
	 jUVQ7+opem1AuoT7XSc+XVRPAhRdoChbAH6FV5AnPdWXSlYG3A8L7jgoveBzae1pF150D
	 dPzVUV33J/c4qg07mNa9peh9CXgjAM6Uh38O+OgpEZJK8UqTpYtIeL2LJyMMoDk0qMWtp
	 P2w5S7j+AcaoV3vVoqG+5HC3bx5jJLRGK+uJmLupERHw6WPNgcHBViTrDJqTFIfFuMy0B
	 9wqyboSEGiU9S3Hu0rHKnhBt7hsm02MzZsMfvbzd+UarN7sWf8yS7a5htGP/jFBtksQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816061;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nnlyy2kdPj3dqlowx/ZW04Th8h0Xra2lJTwVIGx1/IY=;
	b=qgQ8ke8E9H7ezeYpW9cwYceApUVEsrsZ+XXkGFo+TyI3UFLuBcY61ihQmwtR2sZOb44F
	 zom+1j7BDl82mKEW0NsFK6p40NfRsiw3FAwXqbF37//oYNZwO+fKnsGvPjQWyGg+a7dNZ
	 J4MRAo88Z8c3dj/RXkQjytPMXB3TfnU5kR0lvB9uoklwaeNzu94dhiS4FFq/n43Oc2VcI
	 cVYPNnU0fYtVNZLhP2Ju140zxoOm/A9yerhJmB2kJxOs8u3FfYaDNcaoVM5/grTQufaD4
	 Bvwlyv3bz4K/draTO6Kt4JuRmFloteZbRDsN4lu9BeZqPLy5km2TVHExPHcb4TdSV4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80B3F1F00A06;
	Wed,  9 Dec 2026 11:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816061;
	bh=nnlyy2kdPj3dqlowx/ZW04Th8h0Xra2lJTwVIGx1/IY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hp2iPRTWQEU8s4/CXkI2NOPLgGrWkE5LHV0By+S7E6nE+YF0lhs/84FwAEHQeujW1
	 qVnGFkbKxxURVjkdzc8PqkFN4AMivTeKpJpJvMVd/FCPTaQmAZPezY+V65mPNlEQz1
	 EsymIZfMGwMluEkdbCfe9WwZFfDwZHZLJH1QDVuLUXNxAUi3DbtuQzQBGO86G1QquL
	 7kGEhZmQrcaSPTf8gAhjgcpIeJfBH+u82rRw8azR2xZZjU0ZhIpT9wWiz0s3oDmGFR
	 mIeGawYXvQoRRfn2i142DqtRWI4osSrTx9pZ07RNLb/zLyAkQc/tGXkoT1SrnAOHnb
	 /GHEKX4k47geQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 10F0651886;
	Wed,  9 Dec 2026 11:34:20 +0000 (UTC)
From: Shunsuke Nagashima via B4 Relay <devnull+shunsuke.nagashi.ma@kernel.org>
Date: Wed, 09 Dec 2026 20:34:05 +0900
Subject: [PATCH ath-next v2 1/2] wifi: ath10k: skip disassociation down for
 a station vdev that is not up
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-ath10k-series-v1-send-v2-1-d46cc978b62e@nagashi.ma>
References: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
To: Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 James Prestwood <prestwoj@gmail.com>, Conn O'Griofa <connogriofa@gmail.com>, 
 Tawheed Makhdoomi <_@tawheed.cc>, Michael Auer <mick@yoxcu.de>, 
 Fabricio Akio <fabricioakio@gmail.com>, Orel Fichman <orelmz@gmail.com>, 
 Shunsuke Nagashima <shunsuke@nagashi.ma>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816058; l=4541;
 i=shunsuke@nagashi.ma; s=20260927; h=from:subject:message-id;
 bh=Lv5z//cJo5HQ6MgR6EpCjicOoEUz9XW7PSU5XaEpiSA=;
 b=GJLyT1jxKOA4W/dh2ar04eVn3rXMSaMdmm6ZDnh7lOmUIXMlcGL1/LtcTGV5CORe5zgburar1
 Gm0RcPlvfpKCldRjfTG8+0dyqSxz+FhBhjA1tskcQ6SpzWjIiYdKa8L
X-Developer-Key: i=shunsuke@nagashi.ma; a=ed25519;
 pk=5WP8Bzifiy3DFoCeQ1lLy2osPmlNAkq71Un7ly9lbpk=
X-Endpoint-Received: by B4 Relay for shunsuke@nagashi.ma/20260927 with
 auth_id=1069
X-Original-From: Shunsuke Nagashima <shunsuke@nagashi.ma>
Reply-To: shunsuke@nagashi.ma
Content-Transfer-Encoding: 7bit

From: Shunsuke Nagashima <shunsuke@nagashi.ma>

ath10k_bss_disassoc() sends WMI_VDEV_DOWN whether or not the vdev was
brought up. When mac80211 replays the station state during
reconfiguration, it can call it for a station whose connection attempt
is still pending: the vdev is started but not up, and the AP peer
exists. On WCN3990 firmware WLAN.HL.2.0.c10-00459, a VDEV_DOWN while
the peer still exists makes the firmware assert.

Send VDEV_DOWN from ath10k_bss_disassoc() only when arvif->is_up is
true, and log when it is skipped. The next patch brings down a station
vdev that never came up after the stop in
ath10k_mac_op_unassign_vif_chanctx().

Normal disconnects are not changed. With this patch and the next one,
in a CONFIG_ATH10K_DEBUG build, no DOWN was skipped in 5 WPA3 cycles
(4 of them with an association rejection with status 30 first) and
5 WPA2 cycles, and each normal disconnect sent exactly one VDEV_DOWN
from ath10k_bss_disassoc(). The change is not specific to WCN3990, but
only WCN3990 was tested.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c10-00459-QCAHLSWMTPLZ-1

Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)
Signed-off-by: Shunsuke Nagashima <shunsuke@nagashi.ma>
---
Notes:

- This patch was run on the device only together with the next patch.
  The path it changes was run in a CONFIG_ATH10K_DEBUG build: a hardware
  restart through debugfs while an association was pending (waiting
  after a status 30 rejection). With only the next patch (the same code
  as in this series), the firmware asserted in the VDEV_DOWN from
  ath10k_bss_disassoc() 29 of 29 times. With this patch added, it did
  not assert (0 of 5), and the down was skipped each time. The debugfs
  restart path itself gives SMMU fault and IRQ warnings, with or without
  this patch.

- v2: rebased on ath-next after commit 0517d60096ee ("wifi: ath10k:
  reset TXBF before taking the vdev down on disassoc"), which moved the
  TXBF reset in front of the down. The lines this patch adds and
  removes did not change, only their context. For a vdev that is not
  up, the driver now sends the TXBF reset and no down: the same WMI
  commands as with v1, where the reset came after the skipped down.
  The device results above are from v1 on the test kernel below, which
  does not have 0517d60096ee. v2 was only build-tested.

- I tested only WCN3990 (hw1.0 SNOC, WLAN.HL.2.0.c10-00459). Michael
  Auer tested v1 of this patch and the next one on a OnePlus 6
  (WCN3990, WLAN.HL.2.0.c8-00050) with a 7.1-rc1 based kernel. TDLS,
  P2P client and multiple vifs were not tested.

- Test kernel: a v7.2-based kernel on a comma four (SDM845) that also
  carries three out-of-tree ath10k patches (MAC address, in-order rx
  A-MSDU, SET_KEY wait).

AI-assistance disclosure:

I worked on this with Claude (mainly claude-opus-5-5 and
claude-fable-5-1) and Codex (gpt-6-astra). They helped go through the
logs and sniffer captures, draft the code changes and the debug builds,
and write the English of the commit messages. I reviewed the code. All
device tests ran on my own comma four, and the results above come from
those runs. For v2, Claude (claude-opus-5-5) also did the rebase onto
ath-next and the build checks.
---
 drivers/net/wireless/ath/ath10k/mac.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 249d12216983..c10587b1a377 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -3203,10 +3203,21 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
 		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
 			    arvif->vdev_id, ret);
 
-	ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
-	if (ret)
-		ath10k_warn(ar, "failed to down vdev %i: %d\n",
-			    arvif->vdev_id, ret);
+	/* During hw restart reconfiguration, mac80211 replays disassociation
+	 * for a station with a pending connection attempt. The vdev is started
+	 * but not up, and the AP peer exists. A down then asserts at least
+	 * WCN3990 firmware.
+	 */
+	if (arvif->is_up) {
+		ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
+		if (ret)
+			ath10k_warn(ar, "failed to down vdev %i: %d\n",
+				    arvif->vdev_id, ret);
+	} else {
+		ath10k_dbg(ar, ATH10K_DBG_MAC,
+			   "mac vdev %i disassoc bssid %pM skip down (not up)\n",
+			   arvif->vdev_id, arvif->bssid);
+	}
 
 	arvif->def_wep_key_idx = -1;
 

-- 
Git-157)


