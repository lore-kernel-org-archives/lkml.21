Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886624;
	b=JOwk6QY5PJv8bf7DvJ9TwrZsvSjo1UgBGG68Fmeu3tBpdMLifGvs1QAAraB6pqP/NeKn
	 BYOkHUg/VWj6rU745u3jcc3c+ssdH2HQxzQK2qV6TZ5GYB0PapIdlYnHWnisueF4i+uRQ
	 19JDGC1mFYPzUsxKkS9znTILhkYoXqkcRMB5BB6FFsoMYdmJ59Qkh3Q8RCLkwX1mdtKqy
	 3c/gcdc7ZNUhZbV95xJRFgeEEt7THfPwCBZeaUHcuUm+W6Ibo1sbEjkHCq/dPUywPaSvm
	 yHGhib8VFG8olvkB/gMkI9EOOe6AOj0qd7q7ruEVpD25swGQRIG0w8MKAyBOV20chzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886624;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=P4WK1O+iXbh1PvhkrFVKqLkBlJ9ZkoeT69BWFCFsFTM=;
	b=bcWekr4JBVlw1CrWnJj5gj6xbzCtNgQh9nqFS6F/6f+5iktDFNsHQyaemG1qY2sJlgja
	 ebLz6RztTVnINX7P5XPrcGXqlBbdb2/sTcYX6Apy5a/IoewqmStnpeiwqstCyZRoKlSvn
	 jzQey9k1FCiIPLnHXq4O3bazzvRE45pKBPyYgrQgfgASbiLR8v/q669Z8kr2JSFdMFD94
	 gxmkO4lMEeFxGfn0vpHfk5HSm4NWuITPCgvYTFZzL6I+J+YhAECo/EkyAE4rUs8eWhn+h
	 t58F1CJRCUBhEvrattv2N0o5mNdO4PRd+HpkyuTWf1AteTVa2cQAzYJdn4eQAb6VzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mQ7b1Dfh;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9529A606A31A;
	Mon, 21 Dec 2026 20:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9529A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mQ7b1Dfh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=P4WK1O+iXbh1PvhkrFVKqLkBlJ9ZkoeT69BWFCFsFTM=;
	b=mQ7b1DfhumVjOpP2nLWaj/5LtGlPikYJnIQ6eDe500QE+lvqx0mPjjUh8yu/Hy
	aO1n8wvFv0ZK1anG07TcwH/WftEi+8AxDmh5MsirBhWDgCqv51eeFZGBy6LvVifQ
	bGbOI8K6DqBKm7RVzsrTGWfEJaRpXSy7T2sl199HUSUSM=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA35BuZkilrRki_AA--.13056S2;
	Tue, 22 Dec 2026 04:56:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wA3IVuVkilr2_kyAQ--.47490S2;
	Tue, 22 Dec 2026 04:56:55 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: convert dfs_chan_sw_work to wiphy_delayed_work
Date: Tue, 22 Dec 2026 04:56:54 +0800
Message-ID: <179788661457.243262.17590930452956896664@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgA35BuZkilrRki_AA--.13056S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Xw4fAw1ktF1Duw1UZFy8uFg_yoWxCFy3p3
	98Ary8Gw48Jr4UK3yDJ3W8ZFyagw15K3W2kr4Iyw1F9w1fAwn8Ww10ga4F9FW5JrWvgr1Y
	yFWvqFZrJF1vvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07U83ktUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcICGspRzUF1AAAsk

mwifiex_del_virtual_intf() is called with wiphy_lock(wiphy) held (both
from cfg80211 and mwifiex_uninit_sw()) and calls
destroy_workqueue(priv->dfs_chan_sw_workqueue), which flushes any
pending or running mwifiex_dfs_chan_sw_work_queue().  Meanwhile,
mwifiex_dfs_chan_sw_work_queue() acquires wiphy_lock(priv->wdev.wiphy)
around cfg80211_ch_switch_notify(), causing a deadlock on wiphy->mtx
during interface teardown or driver removal.

Convert priv->dfs_chan_sw_work from a dedicated workqueue and
delayed_work to wiphy_delayed_work, which runs with wiphy_lock() held
and can be cancelled safely under wiphy_lock() via
wiphy_delayed_work_cancel() before unregistering the netdevice.

Fixes: 076fc8775daf ("wifi: cfg80211: remove wdev mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/wireless/marvell/mwifiex/11h.c    |  8 +++---
 .../net/wireless/marvell/mwifiex/cfg80211.c   | 27 +++++--------------
 drivers/net/wireless/marvell/mwifiex/main.h   |  6 ++---
 3 files changed, 13 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/11h.c b/drivers/net/wireless/marvell/mwifiex/11h.c
index 032b93a41d99..1c55dbbda8fa 100644
--- a/drivers/net/wireless/marvell/mwifiex/11h.c
+++ b/drivers/net/wireless/marvell/mwifiex/11h.c
@@ -263,10 +263,12 @@ int mwifiex_11h_handle_radar_detected(struct mwifiex_private *priv,
  * bss config structure, restart AP and indicate channel switch success
  * to cfg80211.
  */
-void mwifiex_dfs_chan_sw_work_queue(struct work_struct *work)
+void mwifiex_dfs_chan_sw_work_queue(struct wiphy *wiphy,
+				    struct wiphy_work *work)
 {
 	struct mwifiex_uap_bss_param *bss_cfg;
-	struct delayed_work *delayed_work = to_delayed_work(work);
+	struct wiphy_delayed_work *delayed_work =
+		container_of(work, struct wiphy_delayed_work, work);
 	struct mwifiex_private *priv =
 			container_of(delayed_work, struct mwifiex_private,
 				     dfs_chan_sw_work);
@@ -288,7 +290,5 @@ void mwifiex_dfs_chan_sw_work_queue(struct work_struct *work)
 
 	mwifiex_dbg(priv->adapter, MSG,
 		    "indicating channel switch completion to kernel\n");
-	wiphy_lock(priv->wdev.wiphy);
 	cfg80211_ch_switch_notify(priv->netdev, &priv->dfs_chandef, 0);
-	wiphy_unlock(priv->wdev.wiphy);
 }
diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index a30fd0c936e1..c2b924dacc74 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -3167,17 +3167,8 @@ struct wireless_dev *mwifiex_add_virtual_intf(struct wiphy *wiphy,
 
 	INIT_DELAYED_WORK(&priv->dfs_cac_work, mwifiex_dfs_cac_work_queue);
 
-	priv->dfs_chan_sw_workqueue = alloc_workqueue("MWIFIEX_DFS_CHSW-%s",
-						      WQ_HIGHPRI | WQ_UNBOUND |
-						      WQ_MEM_RECLAIM, 0, dev->name);
-	if (!priv->dfs_chan_sw_workqueue) {
-		mwifiex_dbg(adapter, ERROR, "cannot alloc DFS channel sw queue\n");
-		ret = -ENOMEM;
-		goto err_alloc_chsw;
-	}
-
-	INIT_DELAYED_WORK(&priv->dfs_chan_sw_work,
-			  mwifiex_dfs_chan_sw_work_queue);
+	wiphy_delayed_work_init(&priv->dfs_chan_sw_work,
+				mwifiex_dfs_chan_sw_work_queue);
 
 	mutex_init(&priv->async_mutex);
 
@@ -3200,9 +3191,6 @@ struct wireless_dev *mwifiex_add_virtual_intf(struct wiphy *wiphy,
 	return &priv->wdev;
 
 err_reg_netdev:
-	destroy_workqueue(priv->dfs_chan_sw_workqueue);
-	priv->dfs_chan_sw_workqueue = NULL;
-err_alloc_chsw:
 	destroy_workqueue(priv->dfs_cac_workqueue);
 	priv->dfs_cac_workqueue = NULL;
 err_alloc_cac:
@@ -3245,6 +3233,8 @@ int mwifiex_del_virtual_intf(struct wiphy *wiphy, struct wireless_dev *wdev)
 	if (netif_carrier_ok(priv->netdev))
 		netif_carrier_off(priv->netdev);
 
+	wiphy_delayed_work_cancel(wiphy, &priv->dfs_chan_sw_work);
+
 	if (wdev->netdev->reg_state == NETREG_REGISTERED)
 		cfg80211_unregister_netdevice(wdev->netdev);
 
@@ -3252,11 +3242,6 @@ int mwifiex_del_virtual_intf(struct wiphy *wiphy, struct wireless_dev *wdev)
 		destroy_workqueue(priv->dfs_cac_workqueue);
 		priv->dfs_cac_workqueue = NULL;
 	}
-
-	if (priv->dfs_chan_sw_workqueue) {
-		destroy_workqueue(priv->dfs_chan_sw_workqueue);
-		priv->dfs_chan_sw_workqueue = NULL;
-	}
 	/* Clear the priv in adapter */
 	priv->netdev = NULL;
 
@@ -4086,8 +4071,8 @@ mwifiex_cfg80211_channel_switch(struct wiphy *wiphy, struct net_device *dev,
 	       sizeof(priv->beacon_after));
 
 	chsw_msec = max(channel_sw->count * priv->bss_cfg.beacon_period, 100);
-	queue_delayed_work(priv->dfs_chan_sw_workqueue, &priv->dfs_chan_sw_work,
-			   msecs_to_jiffies(chsw_msec));
+	wiphy_delayed_work_queue(wiphy, &priv->dfs_chan_sw_work,
+				 msecs_to_jiffies(chsw_msec));
 	return 0;
 }
 
diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index 5dd01bacc7cb..5564abb093b9 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -673,8 +673,7 @@ struct mwifiex_private {
 	struct cfg80211_chan_def dfs_chandef;
 	struct workqueue_struct *dfs_cac_workqueue;
 	struct delayed_work dfs_cac_work;
-	struct workqueue_struct *dfs_chan_sw_workqueue;
-	struct delayed_work dfs_chan_sw_work;
+	struct wiphy_delayed_work dfs_chan_sw_work;
 	struct cfg80211_beacon_data beacon_after;
 	struct mwifiex_11h_intf_state state_11h;
 	struct mwifiex_ds_mem_rw mem_rw;
@@ -1647,7 +1646,8 @@ struct sk_buff *
 mwifiex_clone_skb_for_tx_status(struct mwifiex_private *priv,
 				struct sk_buff *skb, u8 flag, u64 *cookie);
 void mwifiex_dfs_cac_work_queue(struct work_struct *work);
-void mwifiex_dfs_chan_sw_work_queue(struct work_struct *work);
+void mwifiex_dfs_chan_sw_work_queue(struct wiphy *wiphy,
+				    struct wiphy_work *work);
 void mwifiex_abort_cac(struct mwifiex_private *priv);
 int mwifiex_stop_radar_detection(struct mwifiex_private *priv,
 				 struct cfg80211_chan_def *chandef);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

