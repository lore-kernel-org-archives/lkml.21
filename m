Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308330;
	b=mJuLXZw85Lz1A7HVZRpJbNjfOCBuiTOw/reIMIdFZHpRzvfMgvZNRps+U6Fng/cOqlVF
	 3h6fK3wJdUGNhwetuveUn532XuWe3JIYbzB6cClrp5PyZ2SYFqQjCe8hnhJxd7xpF/j3E
	 wWXXO//+Eo6vgHunRXLDjvdJt6zCxVIYMla/gkpd4uIBGdXU2oYUuX3xJDXoPsi92wIhh
	 opcMjLyF6eSpSDUE0cHjJNuFMCMLr2GMAoSM/rTZi8Unn5DlyD0gPR7CT7UL2qMJqNiMY
	 wWAM3Nwydi788mGkShozHn+JmFR2la+pRM5OfAeks8YhDjLzR7ytCaOuxkS1Cq83Zfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308330;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1SYXm2mHWYsdQnqBl7pLrg/S8SMmwaQxAMP+mPYV99Y=;
	b=S2AwQTXnqD1nxBfpo56CLB3ASS0qZqaN3hoKi6MlZDGgyt0MV3F33C/jXy0/oEOCx3++
	 wupQ5wkBqVVn0SJjB2OJHFvHGh8PvcXb94Emp8Vf6wYEAEiMNzlf8lvmh28gtze3wRRKX
	 e18EdMmwBOaBzdge9xUlw+bM14P+EGHMOlbW2Xm+JCKiyaFMttcutEKNNKxAqO4K8fRNy
	 zCWkOOp9TwEjPMyxVJFiTPYNZeLweMfyiwH5Qq445Jwnz0wxe6rQXgKavbVacb7O9inGL
	 mzeXYps28m3b3ZTXupoNqaelXXJZLN3oaGAQ14kR/8c6jz595XsSIkwG+ErJp5SD9Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/IV/el4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B96606A31F;
	Sat, 26 Dec 2026 18:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/IV/el4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308330;
	b=RjbP4kAknRhqimyfkMmbY2IA3jvF6Qh54PQN7d3HUju7btL7v2D7pT2zaNXNXQGEDkXU
	 3C9mFpEKN3ZylahFuneVw8CAYhFWVN4MitoJuKwWH7x9m0TEFQjbS/AaxmojK5avIjNt9
	 /eKbJIjgk/MYGe5tkqsFZMy6Vrjv56XOGIA9XVG84McAYbVTukelNl8N4B2OOQV9i1EbX
	 QtY6aBB75XCWVd6c8BKUYt0aX9deho+xBo3IFqR81OQCwOv/JFDuq/W/i1JA7moPfMg/b
	 vJjhewVTUPVZK5ejyM2pIjZ9OIiVXA0Q9vXFxbOE5GF243WN6TzSbgDB83kW/30ksuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1SYXm2mHWYsdQnqBl7pLrg/S8SMmwaQxAMP+mPYV99Y=;
	b=TEdPfj9EipdSufPuGnuzzwl2zz28S9whrWEhpyq8qTbUhgiBnvg2fVm36NHy2DnzRejZ
	 B5xvoyLZkrICB0w7+OLpuNIt0tU+kX9L1KaByqd85+yVNjRPIu6S9+bFq1CBcuf3ITJUm
	 ZftKa+FGvGXFIrE+ciXluLLn1TwOm3XyVy3oOi9/LDZtmdsCH/EVG6BWOlIJ9fpyNl+Nl
	 KObZIbcVuTV7R5MCgU8R+n1gKMvPOpzrwyOzZzP6iDCPZ4ksC97vHvtlV7kV0u3A2nVG7
	 Mps2klOOPEFJ8MCxMkjOrXdU4OJJJDmJVfK6VaK1MohqGbdOqu41wfI3A8GG2mc+nYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB1F91F000DB;
	Sat, 26 Dec 2026 18:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308330;
	bh=1SYXm2mHWYsdQnqBl7pLrg/S8SMmwaQxAMP+mPYV99Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L/IV/el4Pi48VYhRv030zDqc1XTczAwmfKB0MxG6NYhBNLz9L1knJD++XExrx1OI4
	 MK8+AvsWxrI3posc3KbKjrn5XcvD2jjXsapAKGL3GDamw1AkVPpoRQ/egZteeMu7Ce
	 q0bQiOPrIcjfeET8R7QNb0IUqrx6ABcGFn8D/9UpppO+QMJJKER8kxNC4n4iK4mLtu
	 qMeJyGza965cb7sKAyzumc6IfWnx0rfWKSxbBfeDJRAOhHTwjkdNLAdCBOLzaBb/iX
	 iqRIUMYiWpbywIQk98BWT3tytJIgh6grRp3bybD9K7Qd1+l1fcgKkmdVRJvGFifgcf
	 FUqnwvdRAJvYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C13557DAB;
	Sat, 26 Dec 2026 18:05:29 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:05:27 +0800
Subject: [PATCH] wifi: wcn36xx: Use v0 STA and BSS config for WCN3660 fw
 0.1.1.0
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
Message-Id: <20261227-lumia-05-wcn36xx-v0-v1-1-92dd359fca5b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOYBMGsC/yXMyw6CMBBA0V8hs3aSPrQEfsWwKHWAMVBNy6MJ4
 d+tsDyLe3eIFJgi1MUOgVaO/PEZ8laAG6zvCfmVDUooI5UocVwmtigeuDmvTUq4ClTWaWm6e6V
 LDbn8Buo4nddnczku7Zvc/F/BcfwA9O9jhXcAAAA=
X-Change-ID: 20261207-lumia-05-wcn36xx-v0-2ac316f49373
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 wcn36xx@lists.infradead.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308328; l=2946;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=Kna6tEIWK6goBZt8q4Sn/bpfs2yUrYbl/UrJVjR6p10=;
 b=7VxS+JoWWeBxrb1TWuyh3ZD33n6uWDC2NiwGAtr8qpMbMDqpOmXHQB+ELokLdnQBZdr15eMMP
 qSap3Zt/EcxCf9S6k8ttuNmbgCSz1CHOc6bwtGz5g6yKREQanF886ml
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

WCN3660 firmware 0.1.1.0 shipped on MSM8960 Nokia Lumia devices uses the
v0 HAL STA and BSS configuration message layout rather than v1. Sending v1
messages causes STA/BSS configuration to fail during association.

Select the v0 STA and BSS helpers when RF_IRIS_WCN3660 is running firmware
0.1.1.0, in addition to firmware 1.2.2.24.

Tested on Nokia Lumia 1020 (MSM8960 / WCN3660 fw 0.1.1.0): 5 GHz WPA2
association and 48 MiB download with zero SHA-256 errors.

Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Note: wcn36xx_smd_missed_beacon_ind() also special-cases fw 1.2.2.24, but
was left unchanged as missed-beacon indication format on fw 0.1.1.0 has
not been verified.

Tool disclosure: an AI coding assistant assisted with debugging the
association failure and drafting this patch; the fix was verified on real
WCN3660 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and rebased
onto linux-next (next-20261221).
---
 drivers/net/wireless/ath/wcn36xx/smd.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/smd.c b/drivers/net/wireless/ath/wcn36xx/smd.c
index 32dec45db..317c55bf3 100644
--- a/drivers/net/wireless/ath/wcn36xx/smd.c
+++ b/drivers/net/wireless/ath/wcn36xx/smd.c
@@ -1494,6 +1494,13 @@ static int wcn36xx_smd_config_sta_v0(struct wcn36xx *wcn,
 	return wcn36xx_smd_send_and_wait(wcn, msg.header.len);
 }
 
+static bool wcn36xx_uses_v0_sta_bss(struct wcn36xx *wcn)
+{
+	return wcn36xx_is_fw_version(wcn, 1, 2, 2, 24) ||
+	       (wcn->rf_id == RF_IRIS_WCN3660 &&
+		wcn36xx_is_fw_version(wcn, 0, 1, 1, 0));
+}
+
 int wcn36xx_smd_config_sta(struct wcn36xx *wcn, struct ieee80211_vif *vif,
 			   struct ieee80211_sta *sta)
 {
@@ -1501,10 +1508,10 @@ int wcn36xx_smd_config_sta(struct wcn36xx *wcn, struct ieee80211_vif *vif,
 
 	mutex_lock(&wcn->hal_mutex);
 
-	if (!wcn36xx_is_fw_version(wcn, 1, 2, 2, 24))
-		ret = wcn36xx_smd_config_sta_v1(wcn, vif, sta);
-	else
+	if (wcn36xx_uses_v0_sta_bss(wcn))
 		ret = wcn36xx_smd_config_sta_v0(wcn, vif, sta);
+	else
+		ret = wcn36xx_smd_config_sta_v1(wcn, vif, sta);
 
 	if (ret) {
 		wcn36xx_err("Sending hal_config_sta failed\n");
@@ -1828,10 +1835,10 @@ int wcn36xx_smd_config_bss(struct wcn36xx *wcn, struct ieee80211_vif *vif,
 
 	mutex_lock(&wcn->hal_mutex);
 
-	if (!wcn36xx_is_fw_version(wcn, 1, 2, 2, 24))
-		ret = wcn36xx_smd_config_bss_v1(wcn, vif, sta, bssid, update);
-	else
+	if (wcn36xx_uses_v0_sta_bss(wcn))
 		ret = wcn36xx_smd_config_bss_v0(wcn, vif, sta, bssid, update);
+	else
+		ret = wcn36xx_smd_config_bss_v1(wcn, vif, sta, bssid, update);
 
 	if (ret) {
 		wcn36xx_err("Sending hal_config_bss failed\n");

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261207-lumia-05-wcn36xx-v0-2ac316f49373

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


