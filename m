Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744533;
	b=ds2zaMSk+fHXLV6ClLurtpTdSG3JjBMO7Ma/eJQo9oD+oJ5hrTQPV/Eh8nsgzmvmbG7x
	 Y1mRa0jLZUcn0s3SUEKGfP//Nb1poP85/OM7SpsnLlaxEqVP4SAIjI+v9m1FG80q48mw6
	 glCzc82oVUnG10koc+aU6GENs6ZWfoESM4SSfsuD+lldpYBkpPk1GAH7/w2vCq1sl5FUh
	 VuNrX5iOwwGNsijPZL71CgT6BHrrc6t7+NDVMYkvIo0Bexg0Ox66JhH9SwK59owevTtMc
	 WjuTt7q19PSQM4exyuy7hZ+g1Sou9UvEJcKULpX+JmsaWSvrl7LvrRU8yjAB5fvFRpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xSl35So6CbZhtC81ojH31x8geOjN6gNAsIIVe/OadUI=;
	b=vlJGwhcbH5C22QO5tCMfR7SS/REs34NRKyu5VQRfwEQZn+/QP8KsX95nkbbxn7hpHs08
	 zHYxFtioSRfX+ozYGZ1oiLvZN5a3ZbXyyhZyeW7S3uFXF6UbcWdM9kv4m1AlpcR7cpfs1
	 5vGg91xHt7D2hoWjl3of7nz5ZVrZt/guoIcnxcxnpmZmZHP5IfKsybeFvAiOL4KYU2pC/
	 ExfG6iOzKMI2Hc/vJWjjFSBXWN0b1zhFd/KyhyoWS4ilXyqhaYJI55FH59Pren3YYLV4k
	 vuGypKcf2Au4XCZL2fgc7uVk5d0tsygSl8ayER5moS++67fNc94lD9pWsrCxujRy++Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hovaCjYF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484BE606A693;
	Tue,  8 Dec 2026 15:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hovaCjYF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744533;
	b=y54gArdRH4IutRoLclj1PSQxBgJLxXmXyASRun+sHHsDsooa6OybEM+witmWCsGNQc7j
	 j/SscqnMR9jAtKKOTb9xl0/ybAUCQV/w/NZPmaP6ZjyiKhXPjJxh+/3MKxVd2C63iVhpM
	 3kHCU3zxOz3LmYrhuaTiqe1yaLTBKSKPSRUc1xF6R6CX9FCHv7UxfLUpgNs1Vy7ymkhxJ
	 WFdmiFMsxkT1owww4MzW4yQTnO+mQgzRd9nVf1tGccDyDs3DsKIPFPRsj0UPvt0vj5w5b
	 vypGUYdUihDIsSsjGCHxqYf8dwdSaRZtio20eeXkcO0NgWTwGVeZI3brUz1OYdJk0PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xSl35So6CbZhtC81ojH31x8geOjN6gNAsIIVe/OadUI=;
	b=pnFXCse32kyVnV0I46VNwlCQm05+5d/xWUhLJIG67UxRckgoMOhzByO8ON9sg5LJy1d9
	 5I0X21cxVGClY/y6B83QBKLfqv9iOzJYdEj+lUFTzRF362XX817rg6zpDZUwV1aQNZ2AW
	 wwdLhdDmcz73yDLmdtQQsSHBW4SYVb+q8zcXVe0KqOTt+KiGTp57StiyCVbo26vkvuBvl
	 pdd3y3PcMSl6aHTf0Pu7FCpVq56uEB8vDHDA7YiKqBrqyDeImOsVqzdTXBEN8cMlpAU7U
	 cBkL5pLxqF/jGsh15LoCZgHdQKruf5ZtRWHanop9MX2CeqxH7HKMoBHLEovB5OwBWXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1F61F00A15;
	Tue,  8 Dec 2026 15:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744533;
	bh=xSl35So6CbZhtC81ojH31x8geOjN6gNAsIIVe/OadUI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hovaCjYFwzKNpcKUUTebVEMe7Bj70SDX5ew11BeliD6TjryJvrbE+IDghCw0iBN0L
	 whGnFYdgYaFvs5OXSTNGNnaI4limzOMAM8FdnaU+Bnq6mWv30pF80ZFCfPJX4Wj2fw
	 W4w8zr4CMVRsQefxmkeIqwG3dNJ+KABBPy4cADYxuSNmnzxdebOkNjUyy+D3ZGqpeE
	 MyE3ZsJ3dxBrbrr2IrzRpfX+xdfTzujaHnNlCbQTAkhDy5+sbuxIKovab6zUK3zGZK
	 /RgIGD3meDZHQzwie9AU2WQvDGafi0u5d4UlCa3MIXJ0Q2W2Mq8eedIse/M6vOihcd
	 ysnxXqHW5VQYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E366513C7;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:41:32 +0100
Subject: [PATCH wireless-next 5/7] wifi: mwifiex: don't queue work on
 workqueues being destroyed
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
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-5-ed6d16639549@gmail.com>
References: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
In-Reply-To: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=8528;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=2fGZHLHZXet4AELJU8FgbBrbdZmx+haCfkIE34vibBg=;
 b=gD0ARpn2gQ5IUMJr9VaEsx1SHx6IyhfkqKzA0bZUJzmiob8nrkPF9vut47XkUKsFyXwRoeHV7
 j/COLCgFFCbAyJJflIXAZ2nJBJfmrrdoAwC6hLs0FoH7atnut/Bddeo
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

From: Sebastian LUCAS <sebastian.lucas@actia.fr>

mwifiex_terminate_workqueue() destroys the main, rx and host MLME
workqueues and then clears the pointers, without any synchronization
with the code paths queuing work on them. During teardown, e.g. when
hostapd sends a deauth while the AP interface is being shut down, a
TX / event / command path can call queue_work() on a workqueue that is
being destroyed or with a NULL workqueue, leading to a NULL pointer
dereference in __queue_work().

Detach the workqueue pointers under main_proc_lock / rx_proc_lock
before destroying them, and make the queuing helpers check, under the
same locks, that the workqueue still exists and that the adapter is not
being removed. Add mwifiex_queue_host_mlme_work() for the host MLME
workqueue and convert the remaining open coded queue_work() calls to
the helpers.

Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
 drivers/net/wireless/marvell/mwifiex/cfg80211.c  |  3 +-
 drivers/net/wireless/marvell/mwifiex/cmdevt.c    |  4 +-
 drivers/net/wireless/marvell/mwifiex/main.c      | 67 +++++++++++++++++-------
 drivers/net/wireless/marvell/mwifiex/main.h      |  1 +
 drivers/net/wireless/marvell/mwifiex/scan.c      |  2 +-
 drivers/net/wireless/marvell/mwifiex/sta_event.c |  3 +-
 6 files changed, 53 insertions(+), 27 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 0eaa92f6b..8004401d6 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -4548,8 +4548,7 @@ mwifiex_cfg80211_associate(struct wiphy *wiphy, struct net_device *dev,
 	if (priv->assoc_rsp_size) {
 		priv->req_bss = req->bss;
 		adapter->assoc_resp_received = true;
-		queue_work(adapter->host_mlme_workqueue,
-			   &adapter->host_mlme_work);
+		mwifiex_queue_host_mlme_work(adapter);
 	}
 
 	cfg80211_put_bss(priv->adapter->wiphy, req->bss);
diff --git a/drivers/net/wireless/marvell/mwifiex/cmdevt.c b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
index 6e04d7da6..81b64a80b 100644
--- a/drivers/net/wireless/marvell/mwifiex/cmdevt.c
+++ b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
@@ -194,7 +194,7 @@ static int mwifiex_dnld_cmd_to_fw(struct mwifiex_adapter *adapter,
 			    "DNLD_CMD: FW in reset state, ignore cmd %#x\n",
 			cmd_code);
 		mwifiex_recycle_cmd_node(adapter, cmd_node);
-		queue_work(adapter->workqueue, &adapter->main_work);
+		mwifiex_queue_main_work(adapter);
 		return -1;
 	}
 
@@ -663,7 +663,7 @@ int mwifiex_send_cmd(struct mwifiex_private *priv, u16 cmd_no,
 		mwifiex_queue_scan_cmd(priv, cmd_node);
 	} else {
 		mwifiex_insert_cmd_to_pending_q(adapter, cmd_node);
-		queue_work(adapter->workqueue, &adapter->main_work);
+		mwifiex_queue_main_work(adapter);
 		if (cmd_node->wait_q_enabled)
 			ret = mwifiex_wait_queue_complete(adapter, cmd_node);
 	}
diff --git a/drivers/net/wireless/marvell/mwifiex/main.c b/drivers/net/wireless/marvell/mwifiex/main.c
index c8df3edff..9de2a59d9 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.c
+++ b/drivers/net/wireless/marvell/mwifiex/main.c
@@ -152,23 +152,36 @@ void mwifiex_queue_main_work(struct mwifiex_adapter *adapter)
 	spin_lock_irqsave(&adapter->main_proc_lock, flags);
 	if (adapter->mwifiex_processing) {
 		adapter->more_task_flag = true;
-		spin_unlock_irqrestore(&adapter->main_proc_lock, flags);
-	} else {
-		spin_unlock_irqrestore(&adapter->main_proc_lock, flags);
+	} else if (adapter->workqueue &&
+		   !test_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags)) {
 		queue_work(adapter->workqueue, &adapter->main_work);
 	}
+	spin_unlock_irqrestore(&adapter->main_proc_lock, flags);
 }
 EXPORT_SYMBOL_GPL(mwifiex_queue_main_work);
 
+/* Queue the host MLME work unless the workqueue is being torn down.
+ * Serialized against mwifiex_terminate_workqueue() via main_proc_lock.
+ */
+void mwifiex_queue_host_mlme_work(struct mwifiex_adapter *adapter)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&adapter->main_proc_lock, flags);
+	if (adapter->host_mlme_workqueue &&
+	    !test_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags))
+		queue_work(adapter->host_mlme_workqueue,
+			   &adapter->host_mlme_work);
+	spin_unlock_irqrestore(&adapter->main_proc_lock, flags);
+}
+
 static void mwifiex_queue_rx_work(struct mwifiex_adapter *adapter)
 {
 	spin_lock_bh(&adapter->rx_proc_lock);
-	if (adapter->rx_processing) {
-		spin_unlock_bh(&adapter->rx_proc_lock);
-	} else {
-		spin_unlock_bh(&adapter->rx_proc_lock);
+	if (!adapter->rx_processing && adapter->rx_workqueue &&
+	    !test_bit(MWIFIEX_SURPRISE_REMOVED, &adapter->work_flags))
 		queue_work(adapter->rx_workqueue, &adapter->rx_work);
-	}
+	spin_unlock_bh(&adapter->rx_proc_lock);
 }
 
 static int mwifiex_process_rx(struct mwifiex_adapter *adapter)
@@ -509,20 +522,34 @@ static void mwifiex_free_adapter(struct mwifiex_adapter *adapter)
  */
 static void mwifiex_terminate_workqueue(struct mwifiex_adapter *adapter)
 {
-	if (adapter->workqueue) {
-		destroy_workqueue(adapter->workqueue);
-		adapter->workqueue = NULL;
-	}
+	struct workqueue_struct *workqueue, *rx_workqueue, *host_mlme_workqueue;
+	unsigned long flags;
 
-	if (adapter->rx_workqueue) {
-		destroy_workqueue(adapter->rx_workqueue);
-		adapter->rx_workqueue = NULL;
-	}
+	/* Detach the workqueues under the locks used by the queue helpers
+	 * before destroying them, so that concurrent TX / event / command
+	 * paths (e.g. hostapd sending a deauth during teardown) cannot call
+	 * queue_work() on a workqueue that is being destroyed.
+	 */
+	spin_lock_irqsave(&adapter->main_proc_lock, flags);
+	workqueue = adapter->workqueue;
+	adapter->workqueue = NULL;
+	host_mlme_workqueue = adapter->host_mlme_workqueue;
+	adapter->host_mlme_workqueue = NULL;
+	spin_unlock_irqrestore(&adapter->main_proc_lock, flags);
 
-	if (adapter->host_mlme_workqueue) {
-		destroy_workqueue(adapter->host_mlme_workqueue);
-		adapter->host_mlme_workqueue = NULL;
-	}
+	spin_lock_bh(&adapter->rx_proc_lock);
+	rx_workqueue = adapter->rx_workqueue;
+	adapter->rx_workqueue = NULL;
+	spin_unlock_bh(&adapter->rx_proc_lock);
+
+	if (workqueue)
+		destroy_workqueue(workqueue);
+
+	if (rx_workqueue)
+		destroy_workqueue(rx_workqueue);
+
+	if (host_mlme_workqueue)
+		destroy_workqueue(host_mlme_workqueue);
 }
 
 /*
diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index 5dd01bacc..451439f41 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -1668,6 +1668,7 @@ void mwifiex_upload_device_dump(struct mwifiex_adapter *adapter);
 void *mwifiex_alloc_dma_align_buf(int rx_len, gfp_t flags);
 void mwifiex_fw_dump_event(struct mwifiex_private *priv);
 void mwifiex_queue_main_work(struct mwifiex_adapter *adapter);
+void mwifiex_queue_host_mlme_work(struct mwifiex_adapter *adapter);
 int mwifiex_get_wakeup_reason(struct mwifiex_private *priv, u16 action,
 			      int cmd_type,
 			      struct mwifiex_ds_wakeup_reason *wakeup_reason);
diff --git a/drivers/net/wireless/marvell/mwifiex/scan.c b/drivers/net/wireless/marvell/mwifiex/scan.c
index bdd4b8465..6bbad1ace 100644
--- a/drivers/net/wireless/marvell/mwifiex/scan.c
+++ b/drivers/net/wireless/marvell/mwifiex/scan.c
@@ -1553,7 +1553,7 @@ int mwifiex_scan_networks(struct mwifiex_private *priv,
 			list_del(&cmd_node->list);
 			spin_unlock_bh(&adapter->scan_pending_q_lock);
 			mwifiex_insert_cmd_to_pending_q(adapter, cmd_node);
-			queue_work(adapter->workqueue, &adapter->main_work);
+			mwifiex_queue_main_work(adapter);
 
 			/* Perform internal scan synchronously */
 			if (!priv->scan_request) {
diff --git a/drivers/net/wireless/marvell/mwifiex/sta_event.c b/drivers/net/wireless/marvell/mwifiex/sta_event.c
index fecd88967..0c311688a 100644
--- a/drivers/net/wireless/marvell/mwifiex/sta_event.c
+++ b/drivers/net/wireless/marvell/mwifiex/sta_event.c
@@ -753,8 +753,7 @@ int mwifiex_process_sta_event(struct mwifiex_private *priv)
 			if (adapter->host_mlme_enabled) {
 				adapter->priv_link_lost = priv;
 				adapter->host_mlme_link_lost = true;
-				queue_work(adapter->host_mlme_workqueue,
-					   &adapter->host_mlme_work);
+				mwifiex_queue_host_mlme_work(adapter);
 			} else {
 				mwifiex_reset_connect_state(priv, reason_code,
 							    true);

-- 
2.39.5


