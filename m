Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839118;
	b=YugtamiqgtE5B8yCg5apEiXZuaxqh64h+9PLsfAxvn9KE7HI4e05A2sjLYcIpaa6t5m9
	 UIeKWTOqyeh6bBw0WmmFLPfEq73uk0y38DTlgB7lTb2zMJ4QlzNzka7wL4g2EL2YDvRqX
	 2DF0Z4j0QghxIn7n7zimt7cbhSPU/G5Z62qSiDc5uzyzLGH8iyvku3V3xm3ip1LBNCiyP
	 l+J8K1KLHblxKJChtnrWdDE6zoRbmZBzSdiQYPRnI3HxtmDk3yS5faVjXfe98K4aMpd//
	 CoZtK3BQ6tObvZr5o/dMzYGB8fP6G9gNxW5Iuhh2HoYPhlsY2w8KYda95hm/wErH5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VUeAwryLzoAe/HlLeVC2LPJfWuOnUV7XvOqQiI4GdEQ=;
	b=PSmZ/yJEGOlfAYCD/dTclHzjhV+iMixg9sYPW2Lonzc7vaONVdRzmcqPYF2Eg7VNe3Zf
	 9jUaWD032Rq2siyafiX1Apztso1y9rJo2QPeryj+4IkQvh5ao17st1rYbcMnd7haaO7Ob
	 z0h7qXpIOIErbqLG4sXfMyivOqA0tqFAXUmofsc5RSuZ3u+BdzDws4la+vhtaAkzjcYtS
	 ymMT7wVoDLEsHk9yMlOzoZdbngcJ5GiasOyoUqVs0qF6bcPSw2x1MhAN8zhxQPv9X/GZg
	 Bb2jxH0zAA5TZI4EpDFxMZtjbDTMGrh7SMktiOAbKHBrv6wU47Bl+eNMlMeXf9QoARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YSHFcMTq;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843F6606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843F6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YSHFcMTq
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa726c156so108164f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839117; x=1798443917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUeAwryLzoAe/HlLeVC2LPJfWuOnUV7XvOqQiI4GdEQ=;
        b=YSHFcMTqFGTfdKy/oP3sGMU7c1oadBzUca1BrSiBwDMHMkzmpoAJt0m+kflW5yfYfV
         IVHaAPT00jXJwzTCiq9s1Mb4h+1CgaKhnTIB04YvNYFTXfVUeHT6tr+Q/qXQ0WAvAA7J
         C27j2FZWsf6/Y1SON9oA6NasYcdESEtZUQb/n8GsG/OtWlYe92bl/eWJI7UI7d+CF0Bu
         S/TJ7zFYZt5cPIEbPdN0Xa13VGxA2l3ehQcXrb5IJS51LDL2yoH5WDPI/Bmf65QLxa8p
         n8aAo7DvSjA2FrNifHgYTZizOaHZ0WtU3h41cjWZGQf2ijJAVBeIoExMbz18cnw+kqwu
         hWSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839117; x=1798443917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VUeAwryLzoAe/HlLeVC2LPJfWuOnUV7XvOqQiI4GdEQ=;
        b=qHbdp+TvSll30+DWUNOWsSlb+CJ1SJ76TUMgZ/iGqcziatzX8XwkJXitCquV9Za34C
         HwgvfW53YsGoCH10eOdXcEPbsgQuXBDeZuQDM9JH5FLZejeg0OQZRzJmtscBxkOwt7Ia
         UZZE+oMquRDRyWOtr3VnR7/HWMgE3HvhKQ1Vc75oZ9zphHCKCMFWeWSAPqr3VbEqd4nz
         eI9emyeCcnIciBYYe3o5pSg7tHi9+svDAa9fE9nHemDv2Baf9TiYyoFQ/ohYeNkx8WyM
         Om1hVN+twLQwUpYKsiVhTHi2dEf+a8pWfczOenuu0uD8tp3Ho0XMYLnJAU/51inLIdzY
         85hA==
X-Forwarded-Encrypted: i=1; AL+hErG/Kb2E+/YOLerDyyI/lre2ZGOqnOS+ZKpFY6pV06/HeTOueXsHA1T7vKFlbAB+ytadPRzf2AQU9HRfpVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGmnBgQBXKRBfdUYzxBxLuvFsjo2Iubr2K6AGIVmsTrlDbxgNW
	Kiq1GeizJub/Wl010yV/yvhVowFmm4MnMPc+klcRjhpmlRvJHK0etFx1HckSese6NBI=
X-Gm-Gg: AZFdTZda3W2H8MfCzZotrt7Dw0adaRRBwLjtOrQRojqjRsQV6x1+tkah6gx7VJ5qvK1
	MvyEbi2rlqnMB0ZCgMRcUZYtCvc7wpFuEC4UDzKTA0NHedIFCOPtd3QmOCQu1XBl3ABOvYVq90q
	2cgWoGOHOqM1rBm4EIMwutBYxVjZbwvB3Eowh5U6sMXsukEi8O9vcLZ6jEaK+S2ayUA7bKKtjvN
	D/78zSSdC9JSk/DN3H5umgK70rpK6rmV3KPx0anAaV5oIxsr+7V7Aqsk0E3NXlDj7NePEwg4iRI
	38SvwMHG/q+JPxWl1jKCdgWwIFkyUEb3OTkLiOl4sY9V4OCRLQppIjCE3Z/4YXIivyIjQlJDjfn
	lS4qJkrAUlDuU9dBrHz4x1GS4yGCy6dYfMrWT/JsrD70k+TsRK2K5L7pBRWsiddNzDpvvbo897d
	zEu0vs0Cxkd6lAxFU9iBWmdB1aY10q+pnsyrKbAXfgXORieiyurrEbOw4JndIfbfQsGdmSVCwWH
	xCCr41GS6oRUyJHHus66zt5vq0VmcG3F0rr0lgZ3t3ZzCxBaZADtk3ZD7xTcxXIONUrT8nVRxg1
	f1PIdlR8Nx3oJuaiB1YyTQjjle+o/xP1v00p/JclmYoWBt5H3IPKZrknYPJRIeCGhxqavtNUeos
	RuIwZIpCQ9l2g10mn81x9WehKYp/YbrkD2mYobGBfW5ChgZdVFdGqxx68XTqBTyj05rosWdBf+y
	t/iQrbovYHQbBe7gVjnddzTQYoEkZKi4zMr61MH/ITqHvIFP1CvW4VSI47rbE7qLe/UAgnFQfge
	vwhaF+MEfPQaMMKGrOa
X-Received: by 2002:a05:600d:82c6:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdbc3dd068mr54666415e9.2.1797839116874;
        Sun, 20 Dec 2026 23:45:16 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:15 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 3/6] wifi: mwifiex: retry and time out an unanswered authentication
Date: Mon, 21 Dec 2026 16:45:06 +0900
Message-ID: <20261221074510.27297-4-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When a laptop returns to an access point it has just left, reconnecting
sometimes takes 5 seconds or more.

With host MLME the firmware sends an authentication frame once. When the
AP does not answer, the driver neither repeats it nor tells cfg80211, so
wpa_supplicant waits for its own timeout. This patch sends the frame up
to 3 times, 200 ms apart (1 s for SAE, all within the 2.4 s the firmware
listens on the channel), and reports cfg80211_auth_timeout() when the
firmware stops listening, as mac80211 does.

Tested on a PCIe 88W8897: returning to the AP just left after an upload
on a WPA2 network, the login failed in 9 of 19 tries before, 2 of 50
after. An unanswered SAE confirm is not answered on retry either, but
the timeout report cut the time offline from 8.2 s to about 5.5 s.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 .../net/wireless/marvell/mwifiex/cfg80211.c   | 64 +++++++++++++++++++
 drivers/net/wireless/marvell/mwifiex/decl.h   |  7 ++
 drivers/net/wireless/marvell/mwifiex/main.h   |  5 ++
 .../net/wireless/marvell/mwifiex/sta_event.c  |  5 ++
 drivers/net/wireless/marvell/mwifiex/util.c   |  2 +
 5 files changed, 83 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 61ef682a3fd0..de09876961fd 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -2181,6 +2181,53 @@ static int mwifiex_cfg80211_start_ap(struct wiphy *wiphy,
 	return -1;
 }
 
+/* The firmware sends an authentication frame only once */
+static void mwifiex_auth_retry_work(struct wiphy *wiphy,
+				    struct wiphy_work *work)
+{
+	struct mwifiex_private *priv =
+		container_of(work, struct mwifiex_private,
+			     auth_retry_work.work);
+	struct sk_buff *skb;
+
+	if (!priv->auth_waiting ||
+	    test_bit(MWIFIEX_SURPRISE_REMOVED, &priv->adapter->work_flags))
+		return;
+
+	/* The firmware does not listen on the channel any more */
+	if (!(priv->auth_flag & HOST_MLME_AUTH_PENDING)) {
+		priv->auth_waiting = false;
+		mwifiex_dbg(priv->adapter, MSG, "auth: timeout with %pM\n",
+			    priv->auth_bssid);
+		cfg80211_auth_timeout(priv->netdev, priv->auth_bssid);
+		return;
+	}
+
+	if (priv->auth_tries_left <= 0)
+		return;
+
+	skb = skb_copy(priv->auth_retry_skb, GFP_KERNEL);
+	if (!skb)
+		return;
+
+	mwifiex_dbg(priv->adapter, MSG, "auth: no answer, sending it again\n");
+	mwifiex_queue_tx_pkt(priv, skb);
+
+	if (--priv->auth_tries_left > 0)
+		wiphy_delayed_work_queue(wiphy, &priv->auth_retry_work,
+					 priv->auth_alg == WLAN_AUTH_SAE ?
+					 MWIFIEX_AUTH_TIMEOUT_SAE :
+					 MWIFIEX_AUTH_TIMEOUT);
+}
+
+static void mwifiex_stop_auth_retry(struct mwifiex_private *priv)
+{
+	wiphy_delayed_work_cancel(priv->wdev.wiphy, &priv->auth_retry_work);
+	priv->auth_waiting = false;
+	kfree_skb(priv->auth_retry_skb);
+	priv->auth_retry_skb = NULL;
+}
+
 /*
  * CFG802.11 operation handler for disconnection request.
  *
@@ -2196,6 +2243,8 @@ mwifiex_cfg80211_disconnect(struct wiphy *wiphy, struct net_device *dev,
 	if (!mwifiex_stop_bg_scan(priv))
 		cfg80211_sched_scan_stopped_locked(priv->wdev.wiphy, 0);
 
+	mwifiex_stop_auth_retry(priv);
+
 	if (mwifiex_deauthenticate(priv, NULL))
 		return -EFAULT;
 
@@ -3168,6 +3217,8 @@ struct wireless_dev *mwifiex_add_virtual_intf(struct wiphy *wiphy,
 	}
 
 	INIT_DELAYED_WORK(&priv->dfs_cac_work, mwifiex_dfs_cac_work_queue);
+	wiphy_delayed_work_init(&priv->auth_retry_work,
+				mwifiex_auth_retry_work);
 
 	priv->dfs_chan_sw_workqueue = alloc_workqueue("MWIFIEX_DFS_CHSW-%s",
 						      WQ_HIGHPRI | WQ_UNBOUND |
@@ -3237,6 +3288,8 @@ int mwifiex_del_virtual_intf(struct wiphy *wiphy, struct wireless_dev *wdev)
 	if (priv->sched_scanning)
 		priv->sched_scanning = false;
 
+	mwifiex_stop_auth_retry(priv);
+
 	mwifiex_stop_net_dev_queue(priv->netdev, adapter);
 
 	skb_queue_walk_safe(&priv->bypass_txq, skb, tmp) {
@@ -4446,6 +4499,17 @@ mwifiex_cfg80211_authenticate(struct wiphy *wiphy,
 	mwifiex_dbg(priv->adapter, MSG,
 		    "auth: send authentication to %pM\n", req->bss->bssid);
 
+	mwifiex_stop_auth_retry(priv);
+	priv->auth_retry_skb = skb_copy(skb, GFP_KERNEL);
+	priv->auth_tries_left =
+		priv->auth_retry_skb ? MWIFIEX_AUTH_MAX_TRIES - 1 : 0;
+	ether_addr_copy(priv->auth_bssid, req->bss->bssid);
+	priv->auth_waiting = true;
+	wiphy_delayed_work_queue(wiphy, &priv->auth_retry_work,
+				 auth_alg == WLAN_AUTH_SAE ?
+				 MWIFIEX_AUTH_TIMEOUT_SAE :
+				 MWIFIEX_AUTH_TIMEOUT);
+
 	mwifiex_queue_tx_pkt(priv, skb);
 
 	return 0;
diff --git a/drivers/net/wireless/marvell/mwifiex/decl.h b/drivers/net/wireless/marvell/mwifiex/decl.h
index 84603f1e7f6e..46e17b7f1e22 100644
--- a/drivers/net/wireless/marvell/mwifiex/decl.h
+++ b/drivers/net/wireless/marvell/mwifiex/decl.h
@@ -44,6 +44,13 @@
 #define MWIFIEX_AUTH_BODY_LEN     (AUTH_ALG_LEN + AUTH_TRANSACTION_LEN + \
 				   AUTH_STATUS_LEN)
 
+/* Like mac80211: 3 tries, 200 ms apart. An AP may need longer to answer an SAE
+ * frame, but all tries have to fit in AUTH_TX_DEFAULT_WAIT_TIME.
+ */
+#define MWIFIEX_AUTH_MAX_TRIES       3
+#define MWIFIEX_AUTH_TIMEOUT         (HZ / 5)
+#define MWIFIEX_AUTH_TIMEOUT_SAE     HZ
+
 #define HOST_MLME_AUTH_PENDING    BIT(0)
 #define HOST_MLME_AUTH_DONE       BIT(1)
 
diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index a4255253402d..ce5eba776fe5 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -527,6 +527,11 @@ struct mwifiex_private {
 	u8 bss_started;
 	u8 auth_flag;
 	u16 auth_alg;
+	struct wiphy_delayed_work auth_retry_work;
+	struct sk_buff *auth_retry_skb;
+	int auth_tries_left;
+	bool auth_waiting;
+	u8 auth_bssid[ETH_ALEN];
 	u8 frame_type;
 	u8 curr_addr[ETH_ALEN];
 	u8 media_connected;
diff --git a/drivers/net/wireless/marvell/mwifiex/sta_event.c b/drivers/net/wireless/marvell/mwifiex/sta_event.c
index ab9f5a97dfcb..022051fb4cfa 100644
--- a/drivers/net/wireless/marvell/mwifiex/sta_event.c
+++ b/drivers/net/wireless/marvell/mwifiex/sta_event.c
@@ -1006,6 +1006,11 @@ int mwifiex_process_sta_event(struct mwifiex_private *priv)
 		    (priv->auth_flag & HOST_MLME_AUTH_PENDING)) {
 			priv->auth_flag = 0;
 			priv->auth_alg = WLAN_AUTH_NONE;
+			/* No answer can arrive any more, report it */
+			if (priv->auth_waiting)
+				wiphy_delayed_work_queue(priv->wdev.wiphy,
+							 &priv->auth_retry_work,
+							 0);
 		} else {
 			cfg80211_remain_on_channel_expired(&priv->wdev,
 							   priv->roc_cfg.cookie,
diff --git a/drivers/net/wireless/marvell/mwifiex/util.c b/drivers/net/wireless/marvell/mwifiex/util.c
index b3258c281c0c..266b2e9d4e3f 100644
--- a/drivers/net/wireless/marvell/mwifiex/util.c
+++ b/drivers/net/wireless/marvell/mwifiex/util.c
@@ -484,6 +484,8 @@ mwifiex_process_mgmt_packet(struct mwifiex_private *priv,
 				return 0;
 			}
 
+			priv->auth_waiting = false;
+
 			mwifiex_dbg(priv->adapter, MSG,
 				    "auth: receive authentication from %pM\n",
 				    ieee_hdr->addr3);
-- 
2.56.1

