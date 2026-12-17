Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524862;
	b=gz6np0zl1FI3d6w70hsWpbj1ICow/tgR/CAqIU2P7/VPiyNzX0ARJzhZpesibDKFhle5
	 iLdUUHcJIQkYNmjWvYWMOa7FVzfRjUOmf9d4GMwWWa8SZBJhfvY2Uu8jTnzh0yv/28LpX
	 9GX4hDK7MxBOUFuJ8edNE9hcF5T1kEYkocSho77/49AZRNQXuhZ5Ef4yRBjxYK3voA49V
	 GRi4kx3lpFW+wMOyQMle5KhGHo/UmLD/fTmXeXszCGniDrpxdOtXHnCC2hyUaskb49cHR
	 NBJTPRabLsKi5dlunV5AXEbjhyMjZj/xbGJp5sOkW9a2HmUSsIhOnNBllM5AuoRlZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zV1twpbXDDuyQa1uqxg7HMMmLTIqpXwepJxgdpyP2FM=;
	b=VaiWzUvFRovEAI+TEon8Hyeyyqvc2PNhssW/bc6t0e2PYK3kQRfS/f+YZ0MLRL3upFQ/
	 IrzAsKdrcUrpgxoknKhZlFoH+uxN/ftEyZJdwjoRGRBJBK6GdjPqSQw12i567SxupTiDG
	 e/m/Wu1H+1FgQ+7C/fjDTlo7Ws+E3tmK6sgJO0wZY67f48zukcDuOE08XFOIKY0B5M8h+
	 n6hbO36V70pNFMwl3MGQ3VXODlilxm2/Uk6pUMNNELoXdVsx0pYxMF60KMVkbSVP3RCvh
	 ADfLq/qEpgisSGiNv8iH95+zCrzRFrOTGRv/X6WpkdDNvES23oLQu0EenSEBy1YJTuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoPonjX8;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D33606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D33606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoPonjX8
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f52b18e6d0so4985015ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524861; x=1798129661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zV1twpbXDDuyQa1uqxg7HMMmLTIqpXwepJxgdpyP2FM=;
        b=eoPonjX8P/beojK+/bD9ro1F5iYU79swcHc0R4j3s3hzBEFlmWh8Ete/dqSsAqjxpm
         HJeVpN9m4bxTPicKOsSkztWyL4HRIbwlSroCRaCPwdpO0uculLxgv6EBgPDXuL6Ttjw0
         u29ntLfO8kjaYy/3rSQ4xs6U+J1kT0xgs2aZiv+nyCG6p86o7qnHUw0ZRjo2iNnGMI0Q
         im6AoayGCZlt4JHCqBrWpun79T109eYDG6bHRVVjhLdF+3T3wG/KKeayDdKZCR/HyuGw
         Kaa2C6zuQyrnOZ+8fII3eQNVJADa1VAXXLhP7/zjvdBdVRnhG8Dcstrlcvu/PrcNkYfG
         Df/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524861; x=1798129661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zV1twpbXDDuyQa1uqxg7HMMmLTIqpXwepJxgdpyP2FM=;
        b=ekIYNxQZNYm2QAN/QCsECOJJW3fXOU8flh/htAc3seHsad69gQQe/RYVl/UMgJwOoK
         2Kt232GEy/1BjYMF9dfh4oFz9YCFUiuvrO5LnB+XfIxLu12wwHZC7M5ej9BJVFnk2Fwx
         jMZ1BjUQS0UcgVOuPn8Ah1GdWYZfpfOpG5S7sybVVqsqT2waUBw7XDI82DYv1IHMZms6
         0n2RilOfvgRoiQzIfQJaqzgC5M5JUH9pQjMgur3zGgZZ5R8MBPprzaUX+KknQx2Z6Jco
         P0XuFdylNXhCcwjm3rOQh9E5CwpBVAK/QNMW3Xq7peqjsJ4YEVrrkj3KGATaG1jMeI8B
         bgOw==
X-Forwarded-Encrypted: i=1; AL+hErGgbgO5vR7XU+E9NtyG8jzOcGsmDBxYED7HTJniBTUfnPWRL16pT7lsvF7ZrqcyDycxN2Nant7zstjeZLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMi4v7aq9E0StWpu+4wTlXmryuK1IMbOcrJRSg8OZ2pR+SKHH7
	wmNOb57/86JVzE54GCoy5KuorTiTYwd/OWfcsTAz23L20B+ecosYFYe8
X-Gm-Gg: AZFdTZfP++EOqgqU0B142PbtiyM4jQgK2zpCynGM/idiXHZLm3RRtvzbuxIRGcXBWpX
	tRB2OaG32VcwtlZA59NJmDwSR4HKxXNPOaXFeL3BR8gwim8esI547ZRct46tb3KA0QLXRu/LBzG
	OFbpkh/60rtzuJGxpXHxrcdKVaXTRgdEPFJXLvsSj6OooRM79+xOo+WXto12xOEeC87kUIk3jrW
	XTKX/+KFz+pNDbEgF4rgxAXR4OKzY0kcnbObnOQQZMvOKiUe0wtd57yTkngX5UbCZPO35UFBXb0
	8Z2b7FJ1vR9/fOW7EHF7p6bHRj+8dvdY6m1mIQ6BVT4WKQ9VNO2KT54/7cNmlzamxpstKLoQ//2
	rLTh76Rjq/QG9trHvGsW5vE9bLjc8qM4oi0KKaM2uJzfQR/wUY5Yg59JSkpnzyWLcJQ8fFBPR8K
	+H5l758kCuR0BRtrfpWRUoVmeO0zcL341H3DyyZrMGhIo6ok/m7BOJ8514Uta+gfSuTSSeYKdkD
	MHP2d2DRk8PmL8bGtRwKNBdFhRpgxkCoXEbD4QyPrVnSMHv5jBBxz4ZIV1hJnJeg6kDNL8xitwM
	NvqLHtix8ZF+AHAwCJJjUUwLgWJvIf5CnTNEUy9bMInx91KhaMNDwhI=
X-Received: by 2002:a17:902:ea0e:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f549027826mr22859795ad.34.1797524860748;
        Thu, 17 Dec 2026 08:27:40 -0800 (PST)
Received: from localhost ([2602:feda:f398:6557:47c8:5283:50f6:e3d9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b998d3sm79582115ad.41.2026.12.17.08.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:27:39 -0800 (PST)
From: Jiaming Liu <jimmy233lau@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: mvm: quiesce and flush snif_sta before removing it
Date: Fri, 18 Dec 2026 00:27:37 +0800
Message-ID: <20261217162737.5208-1-jimmy233lau@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Bringing up a managed interface after monitor injection (which invokes
ieee80211_del_virtual_monitor()) triggers a firmware assert in
SCD_QUEUE_CONFIG_CMD on Intel AX201 (8086:a0f0, QuZ-a0-hr-b0-77.ucode),
failing bring-up with RTNETLINK EIO:

  iwlwifi 0000:00:14.3: 0x0000125F | ADVANCED_SYSASSERT
  iwlwifi 0000:00:14.3: FW error in SYNC CMD SCD_QUEUE_CONFIG_CMD
  Call Trace:
   iwl_mvm_mld_disable_txq+0xad/0xc0 [iwlmvm]
   iwl_mvm_mld_rm_snif_sta+0x49/0xb0 [iwlmvm]
   __iwl_mvm_mld_unassign_vif_chanctx+0x10c/0x150 [iwlmvm]
   __iwl_mvm_mld_unassign_vif_chanctx+0x46/0x90 [iwlmvm]
   drv_unassign_vif_chanctx+0xe8/0x1c0 [mac80211]
   ieee80211_assign_link_chanctx+0x29c/0x4d0 [mac80211]
   __ieee80211_link_release_channel+0x14f/0x2e0 [mac80211]
   ieee80211_del_virtual_monitor+0x61/0xe0 [mac80211]

Two issues interact here. First, iwl_mvm_mld_rm_snif_sta() passes
flush = false to iwl_mvm_mld_rm_int_sta(), leaving queued frames in
snif_queue when removing the queue (reproduces 5/5 even after
injection stops). Second, mac80211 publishes local->monitor_sdata before
channel assignment and releases the channel before clearing it and
calling synchronize_net(), so concurrent monitor TX can race with
snif_sta setup/teardown. Flushing alone still hits 0x0000125F /
0x20101F15 (8/10 under active ACK TX), and iwl_mvm_tx_skb_non_sta()
only checks `queue < 0`, missing u16 IWL_MVM_INVALID_QUEUE (0xffff).

Publish mvm->snif_queue with smp_store_release() after adding snif_sta
and check smp_load_acquire() against IWL_MVM_INVALID_QUEUE before
reading snif_sta.sta_id in iwl_mvm_tx_skb_non_sta(). On teardown,
invalidate mvm->snif_queue, wait for in-flight RCU-protected TX with
synchronize_net(), flush the station before removing its queue, and
guard iwl_mvm_mld_disable_txq() against IWL_MVM_INVALID_QUEUE so an
invalid queue ID cannot reach iwl_trans_txq_free().

Fixes: 006c152ac9e5 ("wifi: iwlwifi: mvm: add support for the new STA related commands")
Signed-off-by: Jiaming Liu <jimmy233lau@gmail.com>
---
Testing (ThinkPad X1 Nano Gen 1, AX201 8086:a0f0, QuZ-a0-hr-b0-77.ucode,
7.3.8-arch1-1 without KCSAN/lockdep, 2.4 GHz HT20, no other changes):
- Stopped ACK + wlan0 up: 10/10 ok (150 TX, 0 asserts/WARN/EIO)
- Active ACK + wlan0 up: 10/10 ok (2226 TX, 91 dropped, 0 asserts/WARN/EIO)
- Active NOACK + wlan0 up: 10/10 ok (2221 TX, 168 dropped, 0 asserts/WARN/EIO)
- Active TX across 12 monitor channel switches: 12/12 ok (2887 TX, 425 dropped)
- Active TX + monitor delete/recreate: 10/10 ok (2235 TX, 0 asserts/WARN/EIO)
- Continuous TX across 10 wlan0 up/down rebinds: 10/10 ok (2443 TX, 332 dropped)
Ftrace confirmed 0 monitor TX after iwl_mvm_flush_sta() until rebind and
0 invalid queue frees across all 76 add/remove cycles.

Note: iwl_mld_remove_mon_sta() in iwlmld and legacy iwl_mvm_rm_snif_sta()
in mvm/sta.c also omit flushing; left out here since I only have AX201
(iwlmvm MLD FW API) available for testing.

 .../net/wireless/intel/iwlwifi/mvm/mld-sta.c  | 32 +++++++++++++++----
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c   |  8 ++++-
 2 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c b/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c
index da7ed46..9f8d660 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c
@@ -263,13 +263,23 @@ int iwl_mvm_mld_add_snif_sta(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	struct iwl_mvm_vif *mvmvif = iwl_mvm_vif_from_mac80211(vif);
 	struct iwl_mvm_vif_link_info *mvm_link =
 		mvmvif->link[link_conf->link_id];
+	u16 queue = IWL_MVM_INVALID_QUEUE;
+	int ret;
 
 	lockdep_assert_held(&mvm->mutex);
 
-	return iwl_mvm_mld_add_int_sta(mvm, &mvm->snif_sta, &mvm->snif_queue,
-				       vif->type, STATION_TYPE_BCAST_MGMT,
-				       mvm_link->fw_link_id, NULL,
-				       IWL_MAX_TID_COUNT, NULL);
+	ret = iwl_mvm_mld_add_int_sta(mvm, &mvm->snif_sta, &queue,
+				      vif->type, STATION_TYPE_BCAST_MGMT,
+				      mvm_link->fw_link_id, NULL,
+				      IWL_MAX_TID_COUNT, NULL);
+	if (ret) {
+		WRITE_ONCE(mvm->snif_queue, IWL_MVM_INVALID_QUEUE);
+		return ret;
+	}
+
+	/* pairs with smp_load_acquire() in iwl_mvm_tx_skb_non_sta() */
+	smp_store_release(&mvm->snif_queue, queue);
+	return 0;
 }
 
 int iwl_mvm_mld_add_aux_sta(struct iwl_mvm *mvm, u32 lmac_id)
@@ -291,6 +301,9 @@ static int iwl_mvm_mld_disable_txq(struct iwl_mvm *mvm, u32 sta_mask,
 	int queue = *queueptr;
 	int ret = 0;
 
+	if (WARN_ON_ONCE(queue == IWL_MVM_INVALID_QUEUE))
+		return -EINVAL;
+
 	if (tid == IWL_MAX_TID_COUNT)
 		tid = IWL_MGMT_TID;
 
@@ -391,10 +404,17 @@ int iwl_mvm_mld_rm_mcast_sta(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 
 int iwl_mvm_mld_rm_snif_sta(struct iwl_mvm *mvm, struct ieee80211_vif *vif)
 {
+	u16 queue;
+
 	lockdep_assert_held(&mvm->mutex);
 
-	return iwl_mvm_mld_rm_int_sta(mvm, &mvm->snif_sta, false,
-				      IWL_MAX_TID_COUNT, &mvm->snif_queue);
+	queue = mvm->snif_queue;
+	WRITE_ONCE(mvm->snif_queue, IWL_MVM_INVALID_QUEUE);
+	if (queue != IWL_MVM_INVALID_QUEUE)
+		synchronize_net();
+
+	return iwl_mvm_mld_rm_int_sta(mvm, &mvm->snif_sta, true,
+				      IWL_MAX_TID_COUNT, &queue);
 }
 
 int iwl_mvm_mld_rm_aux_sta(struct iwl_mvm *mvm)
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index d3c2fe8..b9e2256 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -827,7 +827,13 @@ int iwl_mvm_tx_skb_non_sta(struct iwl_mvm *mvm, struct sk_buff *skb)
 							   &mvmvif->deflink,
 							   &info, skb);
 		} else if (info.control.vif->type == NL80211_IFTYPE_MONITOR) {
-			queue = mvm->snif_queue;
+			/*
+			 * pairs with smp_store_release() in
+			 * iwl_mvm_mld_add_snif_sta()
+			 */
+			queue = smp_load_acquire(&mvm->snif_queue);
+			if (queue == IWL_MVM_INVALID_QUEUE)
+				return -1;
 			sta_id = mvm->snif_sta.sta_id;
 		}
 	}
-- 
2.50.1

