Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744533;
	b=wQxDFc4cU4mJEarIdzTNLymUcZCwXM73heKblp2uF/vBsOtCHyq+iolX/6gGEjeYLovR
	 xYbajh9M6sFbZSKGowyoyJHVCXueik3eQ7xa502LSUdb1Y92eMQLdlNgnZP+Jr7TNn5KM
	 zpy4SU7P9NYrj/Up8Uk7hZF9fVjQadrpBUKyCgXaaDuZkyEIZrlz1bZBs9AmelwxKPq4V
	 2PdxqrfYuED70mz4JBl8Cm20NcftWaPZusTLhiwMqZdlSxgMxKJ7DKfjqNwIavAPHkODm
	 vW2bQMcBRYH/20lXhTC3+oRsRpM7oFIRSCThRbpo4v3UEKVKBFs+FgSFZAmD+IRE8sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EDvoCIIlGSPo/M6SilWc7fT/TBGpkta+kXP4Aa2cC08=;
	b=FNk21qXXApoICSNJSqrN4hTs6UXyh6l2mhzpEpCVuqA5QaRFQn6SKx+Es6z3rjuS26qQ
	 +/LoX1/6plJBYG3vhZBa9qzFF1Q7YUwsnEA1h6aFvbLRclC5PO9LFsWG5Fhgv6KUeDJ9S
	 UBq11KzFDTvifynkWDDuj6E5eGhKQocHqZR6kf5XN3SM4W8D3p2un34rgK0VneBL/dKFh
	 fy1q/u+lCz3WVE1GmEu1ZBptQZN1awWzPPbg3r33eg3RZML88s0CR/AYDg6DQXmQTj+xf
	 LWefxcV1+ML/Vh7QkqFwVqc1NDtlY4VH9A/UjK4mGqqTQSd+EAAckzo8e5x6CgVfo7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjT4xF02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858F0606A696;
	Tue,  8 Dec 2026 15:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjT4xF02
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744533;
	b=Af40eFlPYeH8aUy6AHpBTYUyS0Vx9wGMD0qovcd75nmJv6IAhm1uumDtNfuP7b4sDoDl
	 +KABhWtD0qUaBJguo6VprCeif0uTDzbuHXiQBpbdqolT2+ZhYsVt/crJZRSwtlMO0mItW
	 nUcNRqMvtjPJZQ0NFK4G7LjJsom/FPkfzoV+gstO+WrNgkdHZKs88zGuG/b8JE43tRHZ+
	 cgVMKApEsvD85todq2CBxIC4G2wdoQrk99fCEcZBTMUHo5NwHZuCvKdQzvd+z5XeoiAfP
	 AUbZ+q7I8d36uSaamDEWCD0WbSjsnr0REeO1EWEONBcjY4NQYwlh8eVbTy3OgqrN6Jg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EDvoCIIlGSPo/M6SilWc7fT/TBGpkta+kXP4Aa2cC08=;
	b=w0SWxDCzuUTNQLolg+iTxZkhhwhOgnqao99mnlCM9DhhcsFbmbcmHS9G3nVNlkiTCxSw
	 3Qv8HpgGwDerDn72o+Fwd7szmvk9RhwNShA/PKZWMDUIP8yiwfO61QOuthZ3NyaC3g1y5
	 Ob+gJv3cMmb018YkuvZO/ShDpO5jW8jjH4EF53+mfno84tkA5VwEorcIbADVUGSIc1AU+
	 tFo2CYLhiLzZgtYoOVjBdb4lkgaHAc4pBwxpxmKEGyz20XYGVZKAyLnDYncBOSc46iHgi
	 jyZeF1n2HjQhLRHSIeYR2UCGB+/AAu9ystU2KZA/eB2tDsbSVxI5GQCEiq8DFR5vJhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D4451F00A04;
	Tue,  8 Dec 2026 15:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744533;
	bh=EDvoCIIlGSPo/M6SilWc7fT/TBGpkta+kXP4Aa2cC08=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LjT4xF02/ry3rUmjX9NvghS2ksy8YNMLI/D8QyrblChVFWEicp2+1od037DmEYEXX
	 ddtpFCtHYlDhhov9Ju9tescQp9A8+FDHJElAX867c4UIqSog2PQhjwitxhBujG1MDA
	 HLSTwlebsi6FhEy3ddXu+WHIarMObdpHYQLtf+3lJYmnzYo+JpaAjOPn2Aq4mDHAAp
	 yWm6Qi2MWwPAUSqNAGWBj4GmLmz2b5d++d/EU59GNKmvK+V8MY1OhL0Uw8ukkfCjmj
	 2/QjzwXe47axoNF3GN1bfsjDsEIht4H+gMrivsRWfdby3PHXRqvqFeQPOcwBxrFfkB
	 kNyzMx0lrUIVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87488513CB;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:33 +0100
Subject: [PATCH wireless-next 6/7] wifi: mwifiex: fix host MLME STA
 disconnect handling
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
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-6-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=9215;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=KPHU1xxDap4d13psYDFWgFlYgVL5hh0Ak+4Zum38T/Q=;
 b=asdo0k+IF+U4xvdzCRieRiP0JUDFUBTvXumppKPJ2jTbseWaUeNEtuZGM6eUn5mLTuhXh+JwD
 H0271V2Pg6VAlyc9ROhIeWSb3oapdV5y29NQqyGWX7u6J4s2hnx/jLW
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

With host MLME enabled, the STA side has two issues when the AP
deauthenticates or disassociates the station:

- Received auth/deauth/disassoc frames are passed to
  cfg80211_rx_mlme_mgmt() directly from the rx path, i.e. from
  mwifiex_main_process(). cfg80211 then calls back into the driver,
  which issues synchronous firmware commands (e.g. to delete the keys).
  Those commands can only be sent by mwifiex_main_process() itself, so
  they time out after 12 seconds each and the disconnection is stalled.

- On EVENT_LINK_LOST / deauth / disassoc events, the host MLME path
  only uses the adapter wide priv_link_lost / host_mlme_link_lost
  state from the host MLME work, which can be lost or applied to the
  wrong interface, and reports WLAN_REASON_DEAUTH_LEAVING instead of
  the reason code received from the firmware.

Queue the frames destined to cfg80211_rx_mlme_mgmt() on a new
host_mlme_rx_q and deliver them from the host MLME work, under the
wiphy lock. Frames for a link that has been torn down in the meantime
are dropped. AP initiated disconnections now go through
mwifiex_reset_connect_state() and are reported to cfg80211 as a deauth
frame with the received reason code, since cfg80211_disconnected() is
not handled by wpa_supplicant when the driver uses host MLME
(auth/assoc). This makes priv_link_lost and host_mlme_link_lost unused,
so remove them.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/init.c      |  3 +-
 drivers/net/wireless/marvell/mwifiex/main.c      | 39 +++++++++++++++++-------
 drivers/net/wireless/marvell/mwifiex/main.h      |  3 +-
 drivers/net/wireless/marvell/mwifiex/sta_event.c | 14 ++-------
 drivers/net/wireless/marvell/mwifiex/util.c      | 33 ++++++++++++++++----
 5 files changed, 60 insertions(+), 32 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/init.c b/drivers/net/wireless/marvell/mwifiex/init.c
index e8a5f9b75..929e9e73b 100644
--- a/drivers/net/wireless/marvell/mwifiex/init.c
+++ b/drivers/net/wireless/marvell/mwifiex/init.c
@@ -225,8 +225,6 @@ static void mwifiex_init_adapter(struct mwifiex_adapter *adapter)
 	adapter->event_received = false;
 	adapter->data_received = false;
 	adapter->assoc_resp_received = false;
-	adapter->priv_link_lost = NULL;
-	adapter->host_mlme_link_lost = false;
 
 	clear_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags);
 
@@ -446,6 +444,7 @@ int mwifiex_init_lock_list(struct mwifiex_adapter *adapter)
 
 	skb_queue_head_init(&adapter->rx_data_q);
 	skb_queue_head_init(&adapter->tx_data_q);
+	skb_queue_head_init(&adapter->host_mlme_rx_q);
 
 	for (i = 0; i < adapter->priv_num; ++i) {
 		INIT_LIST_HEAD(&adapter->bss_prio_tbl[i].bss_prio_head);
diff --git a/drivers/net/wireless/marvell/mwifiex/main.c b/drivers/net/wireless/marvell/mwifiex/main.c
index 9de2a59d9..4be36fb22 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.c
+++ b/drivers/net/wireless/marvell/mwifiex/main.c
@@ -550,6 +550,8 @@ static void mwifiex_terminate_workqueue(struct mwifiex_adapter *adapter)
 
 	if (host_mlme_workqueue)
 		destroy_workqueue(host_mlme_workqueue);
+
+	skb_queue_purge(&adapter->host_mlme_rx_q);
 }
 
 /*
@@ -1400,26 +1402,41 @@ static void mwifiex_host_mlme_work_queue(struct work_struct *work)
 {
 	struct mwifiex_adapter *adapter =
 		container_of(work, struct mwifiex_adapter, host_mlme_work);
+	struct mwifiex_private *priv;
+	struct ieee80211_mgmt *mgmt;
+	struct mwifiex_rxinfo *rx_info;
+	struct sk_buff *skb;
 
 	if (test_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags))
 		return;
 
-	/* Check for host mlme disconnection */
-	if (adapter->host_mlme_link_lost) {
-		if (adapter->priv_link_lost) {
-			mwifiex_reset_connect_state(adapter->priv_link_lost,
-						    WLAN_REASON_DEAUTH_LEAVING,
-						    true);
-			adapter->priv_link_lost = NULL;
-		}
-		adapter->host_mlme_link_lost = false;
-	}
-
 	/* Check for host mlme Assoc Resp */
 	if (adapter->assoc_resp_received) {
 		mwifiex_process_assoc_resp(adapter);
 		adapter->assoc_resp_received = false;
 	}
+
+	skb = skb_dequeue(&adapter->host_mlme_rx_q);
+	while (skb) {
+		rx_info = MWIFIEX_SKB_RXCB(skb);
+		priv = mwifiex_get_priv_by_id(adapter, rx_info->bss_num,
+					      rx_info->bss_type);
+		mgmt = (struct ieee80211_mgmt *)skb->data;
+		if (priv && priv->netdev) {
+			wiphy_lock(priv->wdev.wiphy);
+			/* The link may have been torn down since rx */
+			if (ieee80211_is_auth(mgmt->frame_control) ||
+			    (priv->wdev.connected &&
+			     ether_addr_equal(priv->wdev.u.client.connected_addr,
+					      mgmt->bssid))) {
+				cfg80211_rx_mlme_mgmt(priv->netdev, skb->data,
+						      skb->len);
+			}
+			wiphy_unlock(priv->wdev.wiphy);
+		}
+		dev_kfree_skb_any(skb);
+		skb = skb_dequeue(&adapter->host_mlme_rx_q);
+	}
 }
 
 /*
diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index 451439f41..a42552534 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -877,6 +877,7 @@ struct mwifiex_adapter {
 	struct work_struct rx_work;
 	struct workqueue_struct *host_mlme_workqueue;
 	struct work_struct host_mlme_work;
+	struct sk_buff_head host_mlme_rx_q;
 	bool rx_work_enabled;
 	bool rx_processing;
 	bool delay_main_work;
@@ -909,8 +910,6 @@ struct mwifiex_adapter {
 	u8 event_received;
 	u8 data_received;
 	u8 assoc_resp_received;
-	struct mwifiex_private *priv_link_lost;
-	u8 host_mlme_link_lost;
 	u16 seq_num;
 	struct cmd_ctrl_node *cmd_pool;
 	struct cmd_ctrl_node *curr_cmd;
diff --git a/drivers/net/wireless/marvell/mwifiex/sta_event.c b/drivers/net/wireless/marvell/mwifiex/sta_event.c
index 0c311688a..ab9f5a97d 100644
--- a/drivers/net/wireless/marvell/mwifiex/sta_event.c
+++ b/drivers/net/wireless/marvell/mwifiex/sta_event.c
@@ -222,9 +222,8 @@ void mwifiex_reset_connect_state(struct mwifiex_private *priv, u16 reason_code,
 		    priv->cfg_bssid, reason_code);
 	if (priv->bss_mode == NL80211_IFTYPE_STATION ||
 	    priv->bss_mode == NL80211_IFTYPE_P2P_CLIENT) {
-		if (adapter->host_mlme_enabled && adapter->host_mlme_link_lost)
-			mwifiex_host_mlme_disconnect(adapter->priv_link_lost,
-						     reason_code, NULL);
+		if (adapter->host_mlme_enabled && from_ap)
+			mwifiex_host_mlme_disconnect(priv, reason_code, NULL);
 		else
 			cfg80211_disconnected(priv->netdev, reason_code, NULL,
 					      0, !from_ap, GFP_KERNEL);
@@ -750,14 +749,7 @@ int mwifiex_process_sta_event(struct mwifiex_private *priv)
 		if (priv->media_connected) {
 			reason_code =
 				get_unaligned_le16(adapter->event_body);
-			if (adapter->host_mlme_enabled) {
-				adapter->priv_link_lost = priv;
-				adapter->host_mlme_link_lost = true;
-				mwifiex_queue_host_mlme_work(adapter);
-			} else {
-				mwifiex_reset_connect_state(priv, reason_code,
-							    true);
-			}
+			mwifiex_reset_connect_state(priv, reason_code, true);
 		}
 		break;
 
diff --git a/drivers/net/wireless/marvell/mwifiex/util.c b/drivers/net/wireless/marvell/mwifiex/util.c
index 71305efb7..b3258c281 100644
--- a/drivers/net/wireless/marvell/mwifiex/util.c
+++ b/drivers/net/wireless/marvell/mwifiex/util.c
@@ -359,6 +359,31 @@ mwifiex_parse_mgmt_packet(struct mwifiex_private *priv, u8 *payload, u16 len,
 	return 0;
 }
 
+/*
+ * cfg80211 handles auth/deauth/disassoc frames by issuing synchronous
+ * firmware commands (e.g. key deletion), which only mwifiex_main_process()
+ * can send. Hand STA frames over to the host mlme work instead.
+ */
+static void mwifiex_queue_host_mlme_rx(struct mwifiex_private *priv,
+				       const u8 *buf, u16 len)
+{
+	struct mwifiex_rxinfo *rx_info;
+	struct sk_buff *skb;
+
+	skb = dev_alloc_skb(len);
+	if (!skb)
+		return;
+
+	skb_put_data(skb, buf, len);
+	rx_info = MWIFIEX_SKB_RXCB(skb);
+	memset(rx_info, 0, sizeof(*rx_info));
+	rx_info->bss_num = priv->bss_num;
+	rx_info->bss_type = priv->bss_type;
+
+	skb_queue_tail(&priv->adapter->host_mlme_rx_q, skb);
+	mwifiex_queue_host_mlme_work(priv->adapter);
+}
+
 /* This function sends deauth packet to the kernel. */
 void mwifiex_host_mlme_disconnect(struct mwifiex_private *priv,
 				  u16 reason_code, u8 *sa)
@@ -387,9 +412,7 @@ void mwifiex_host_mlme_disconnect(struct mwifiex_private *priv,
 	}
 
 	if (GET_BSS_ROLE(priv) != MWIFIEX_BSS_ROLE_UAP) {
-		wiphy_lock(priv->wdev.wiphy);
-		cfg80211_rx_mlme_mgmt(priv->netdev, frame_buf, 26);
-		wiphy_unlock(priv->wdev.wiphy);
+		mwifiex_queue_host_mlme_rx(priv, frame_buf, 26);
 	} else {
 		cfg80211_rx_mgmt(&priv->wdev,
 				 priv->bss_chandef.chan->center_freq,
@@ -484,9 +507,7 @@ mwifiex_process_mgmt_packet(struct mwifiex_private *priv,
 			}
 		}
 
-		wiphy_lock(priv->wdev.wiphy);
-		cfg80211_rx_mlme_mgmt(priv->netdev, skb->data, pkt_len);
-		wiphy_unlock(priv->wdev.wiphy);
+		mwifiex_queue_host_mlme_rx(priv, skb->data, pkt_len);
 	}
 
 	if (priv->adapter->host_mlme_enabled &&

-- 
2.39.5


