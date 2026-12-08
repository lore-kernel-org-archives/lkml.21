Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744531;
	b=e/dbBSnpR6WGYZgNq4rgkEUYEjjiJWDYig/l3ccPowpLbJmsnBr/YJZ2dnCGz1a+Ndp+
	 gB1/M5DrFsjvoLSj7K/AadsE+V4hfUL4Y0I1FxdoLl9hJAMAGQtzYhAxOaplSR2XuBS00
	 v7dt5w7bUIy5T6KCi48l6acYWWk1F2Bw7yMGJrbpIT0flFoyIg46ZhMBhnb7L/R7XMwct
	 GrnjafY54t6AZrOhsr6oEhoc87edHgSCNC4bsuNKV8Pa/W1BIFEGar5IZqCTchCUUnfHs
	 GXDyNW9xojR9VI9BfnbgSA6ro/mYaF0GRe7YVQzy//eZF1GOszbmR/NjtTIYQEZbdkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Fsllnip9lG2RYoh/zSUYt8GgKRJnrDFw4W9CLKkIqG0=;
	b=jVuCfLr0wUVO+k1JbPMB2s/YsAoD8Fp43XpPB7wrR6GBrJ0GS9+5/pWWNcPzNOjjUhb4
	 1uCHFn0fOXmDf3xbnACiesLnq38LdAaerR1Yf6YnmgKK7kmO2TqWRR99gdNq1qoTk9+Fv
	 F4FJQk6iBxR6O0s8XaY4Jc8KRFTCZCnUpXwwErZebari+KrhWV4LsF3piaJhhwZferj0x
	 jzT2n2jOOcnyhD75VltG3vGmdYQ+cLhBHr2DaTF9H1jUn01+0WEnxVDqjFQRc3LcZr0u4
	 wU/fb8OshrZnnq/WqxEO6I7tevTR+5R7NAsmjHzYKPyZvInEtMWkFkeVSnk1+Tg54Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUptwZoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0AC606A31D;
	Tue,  8 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUptwZoP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744531;
	b=Vlr7qrmf0QnFCObi7dQBr6TD6driOU3IBnCAhxcFBIL20mD9H4YY+AnPVAM9QmXv5d9a
	 ViySftGQZWbfzEizVmVwG91nZuVJA4g1/iGO+i/5XFnAfMBHjvtqxGKWciYJTRAOhyfgQ
	 bZZ87QGJ0/PwxGgbmlB4q61+T15r2Cf2J5S6GdaCUh8e9dgrzsfU2yCroKeZ8eAjtNcyU
	 JHiFxFGL10qC6vM/YRDvTr8zU9lEVRguG7VfSDX0KznbJJ92Am0xA7xxlRcP/qNBXeb/Y
	 +QLnuSgXc6UBkMluh8BjdpNGePgkCSqy3MJBK0X2bz5hEpSJZ1KRI67v3wfYxzibZwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Fsllnip9lG2RYoh/zSUYt8GgKRJnrDFw4W9CLKkIqG0=;
	b=pA+E0N/iKFWhvKtvROY4Nh8wGytYs4BXofDNvvsmxAW/QU/eUByobUgxRgmUEmAo62JM
	 ZD+Uu11HV2rjeM+iHHuxudg+mJ54mka41um5nR4T6iUNke+WWxMQ56ugVDEnBudiG4wJY
	 hs2Y4E1kAIFfTCRWtFhHoMtV5FPHv33FAyT0xUPfsxy2DzeMbbNzbxCavIwxFC1gK78Ef
	 FeJtCamEhuOMZjVphSJ66VlB8v3lJKxDjaQO9wVZc2vjUbE4y21mjP7VnlBk0FaRQroo7
	 UaUvLyuJ+hz9do5IOIv2wlT1SEeTGJRYVHrZfKAWECtBP4diI1ADbWz47ueFUm6I2rA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D2231F00A10;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744531;
	bh=Fsllnip9lG2RYoh/zSUYt8GgKRJnrDFw4W9CLKkIqG0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FUptwZoPtQkpM+LSMMgQm0v0KjCI6pca74QMvaqCUKwCEplkpk5JR+FQXisIxQpvk
	 LlvLssg3KT18DFwcoi4SX1AS7B5SLGi5ov0X1Yv6V2wNcL2eLslhNVCVPOUIPx83MG
	 303RM6FuFEsPinI0czHJhhvjqwAE15zUWUaylVsEnvnh4Js1Uh/3QWrwOFWI9ssCnM
	 IvHNfOMm2/NdHxkyTUyWfaF2fIkVOhxN/4ggX13CcfnamGpeirVGgjQtbnzZ0dqWyk
	 wybYVExG6mGOQyrOUglF+1ga27fVZ6gvfvs3PGKgemrScxIZcpNnCU9boA5KVwDKvC
	 h4R00fcNbZe6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0952D513BF;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:30 +0100
Subject: [PATCH wireless-next 3/7] wifi: mwifiex: use the requested reason
 code when deauthenticating a station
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-3-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=3590;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=vNq+6BsUzdBoGtMVMA+7EgIDSV/vRTNztcQKaJmsFdE=;
 b=7biV39tJQj5jvrDjGQ1AW2m7j/+6WpuPZjAke++uZ4t1JKpZAM2sV7b6Wbylvr2c1TZavi5+u
 AYpBbx8yQOhCe186F/1Hz4rXAFm9gij2UYjZGEPHJulPWUzKcgdi78o
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

mwifiex_cfg80211_del_station() only passes the station MAC address to
HostCmd_CMD_UAP_STA_DEAUTH, and mwifiex_cmd_uap_sta_deauth() always
sends WLAN_REASON_DEAUTH_LEAVING. The reason code requested by user
space (e.g. hostapd disconnecting a station after an EAP failure or
an inactivity timeout) is lost.

Pass a struct host_cmd_ds_sta_deauth to the command preparation so that
params->reason_code is propagated to the firmware. Keep
WLAN_REASON_DEAUTH_LEAVING when no reason code is given.

Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 12 +++++++-----
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c  | 11 ++++++-----
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 19bc7ec45..0eaa92f6b 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -1910,7 +1910,7 @@ mwifiex_cfg80211_del_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	struct mwifiex_private *priv =
 		mwifiex_netdev_get_priv(wdev->netdev);
 	struct mwifiex_sta_node *sta_node;
-	u8 deauth_mac[ETH_ALEN];
+	struct host_cmd_ds_sta_deauth deauth;
 
 	if (!priv->bss_started && priv->wdev.links[0].cac_started) {
 		mwifiex_dbg(priv->adapter, INFO, "%s: abort CAC!\n", __func__);
@@ -1926,18 +1926,20 @@ mwifiex_cfg80211_del_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	mwifiex_dbg(priv->adapter, INFO, "%s: mac address %pM\n",
 		    __func__, params->mac);
 
-	eth_zero_addr(deauth_mac);
+	memset(&deauth, 0, sizeof(deauth));
 
 	spin_lock_bh(&priv->sta_list_spinlock);
 	sta_node = mwifiex_get_sta_entry(priv, params->mac);
 	if (sta_node)
-		ether_addr_copy(deauth_mac, params->mac);
+		ether_addr_copy(deauth.mac, params->mac);
 	spin_unlock_bh(&priv->sta_list_spinlock);
 
-	if (is_valid_ether_addr(deauth_mac)) {
+	if (is_valid_ether_addr(deauth.mac)) {
+		deauth.reason = cpu_to_le16(params->reason_code ?:
+					    WLAN_REASON_DEAUTH_LEAVING);
 		if (mwifiex_send_cmd(priv, HostCmd_CMD_UAP_STA_DEAUTH,
 				     HostCmd_ACT_GEN_SET, 0,
-				     deauth_mac, true))
+				     &deauth, true))
 			return -1;
 	}
 
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
index 3ddcf0fa3..1bca4c8e5 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
@@ -769,17 +769,18 @@ static void mwifiex_cmd_uap_bss_start(struct mwifiex_private *priv,
 	cmd->size = cpu_to_le16(size);
 }
 
-/* This function prepares AP specific deauth command with mac supplied in
- * function parameter.
+/* This function prepares AP specific deauth command with the mac address
+ * and reason code supplied in function parameter.
  */
 static int mwifiex_cmd_uap_sta_deauth(struct mwifiex_private *priv,
-				      struct host_cmd_ds_command *cmd, u8 *mac)
+				      struct host_cmd_ds_command *cmd,
+				      struct host_cmd_ds_sta_deauth *param)
 {
 	struct host_cmd_ds_sta_deauth *sta_deauth = &cmd->params.sta_deauth;
 
 	cmd->command = cpu_to_le16(HostCmd_CMD_UAP_STA_DEAUTH);
-	memcpy(sta_deauth->mac, mac, ETH_ALEN);
-	sta_deauth->reason = cpu_to_le16(WLAN_REASON_DEAUTH_LEAVING);
+	memcpy(sta_deauth->mac, param->mac, ETH_ALEN);
+	sta_deauth->reason = param->reason;
 
 	cmd->size = cpu_to_le16(sizeof(struct host_cmd_ds_sta_deauth) +
 				S_DS_GEN);

-- 
2.39.5


