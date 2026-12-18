Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573452;
	b=anAcH2XqLxLn+wv2b9MFiiVwgyH3pX/xwQnyM5Cyjvmi/l9dn7AMBglqutC4iVklFutG
	 6OuCAnTK2VkxQnuAbUdgQ0riHtlNuLQodqMkKfbfM/9iwrca2JRvV5u/YTXdkNVo+MVuL
	 DS5tjnZ7ZIAJ+YMWLlUQ/zMfe7lPVlUm/n1OMdDHVtLGFWIW7O1aR9KdjkJhfh8IN5T7Q
	 RCV0EcyoHUytqe2PVTJ29Pbul2vRfH2t/d85Geh6HggG2XxHv7iWEbWhPsMiy158UdDrR
	 +zBq7Qq7RdLhkUy9wj7aFW5zr+n+qYIeDEfB8tPLZY6e6B3WVVT8+vzZwct60mlRVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
	b=nR4vcUpTgUhDkOyMegEzOS8G9EwWpDEIfWOy25HLOYjYvlx6V8XQcVS5e8JTsC+H0+I+
	 5ITxdQoKLonQDV8yQu8vUYCxp5+yjhILDxfyXvlcqDzG31e0flh0J3wrvKKCM+IGSVWOF
	 VpA3+pdruvcyaHzx2+08i9cBoLiZGLtqGD1WKMWDttKLbbQBZ4qdpr0VYvv/vZ7l19t8C
	 cAkbDvSCVMtXEinIQyWQ7bl+mETfJAnHV3gmk4hXlkOT74tRFDniH7UKRZlEzfY1Qbwxm
	 0WN47DJbQzPzywg+Bi1QrBjDi2bGEvorCbmZhlTLN9KSetguVTnfgb2OzKhs1Trh1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq21gOQR;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4E4606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq21gOQR
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1671764c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573451; x=1798178251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
        b=eq21gOQRDr5hELBPGYTbMTgKauJ9O7jpAML7J+wsXPfcyLfP73cxuW7kA/valrkdCt
         BAkTR4uScbZu+pjGKHYpGcrhkXzRUixqku9XVzczXx2OZcbrzfxN8SjKSfvLRl59ABa/
         V/iOM+jEWusLam9b8jrJ1DC/FixGPsfg2FDpo/b8Nrl1YSfPEk8p+cYbYEcHbCLVkPYW
         DWfVjn/FNCfW9fJKU2KqipWhuD6axNI9N5Rx21u4LYxq/uUU0sUfXsnldxu+7FnsasxX
         QTwzmQCyo+8AMQPWhZxTdEtxVeeqRfcIkIETu2CL2bjDyXG0XxCdpdO/mNDWre+ZlUiz
         ZD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573451; x=1798178251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
        b=o/L9FEfKMsWIkrd5LCHOIgwWjTnsoMxzmVkcMlw9rSbIuCKDLHxy76xYEVljoOOxPu
         OQTiolZQ8nx/9iHtnldK9WM3rMMl9PbDi8F5JICLTdz7faf/HqfddvLFnkOZhApl05N6
         vYDFIIJkgeEKUHeHNQ3dGntt1NS1oDp+e/cHGj+Vn9yM5X5DhwUw/XbZ0XXK2u10pXeQ
         TzlD8w/hhY9KbaeJF0uFu8aXSnPFcrjmqbku1L3DgcjSJ4HAkqzpRpvn8mPFOveHr+vv
         Cv8cN6BJ/4IpOm6KQ1H1M5R9Y/hMvGzjr7Abg2eCXqjyl/+obC9AE0AN0NZYd+nL6fXq
         Htzw==
X-Forwarded-Encrypted: i=1; AL+hErE/dZp8IdlCNdVY0dEGML3PimZixiVFMrtH0Nm0dubMnS7+NWgbRmsqgAAFlIcX8nAS2XCKRTGq+zH0W3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7ABGNONohUhgk3K+WHwFMZST6nkVdQs11+IAZKLnBMAjZqFOP
	24OdGazG0mWz2jnq+0imuMWWxpY5exbIrLrXd3rm7ThX0Bo6tGdZh9LU
X-Gm-Gg: AZFdTZdgTSAXoGITZpKtjanesiLE2Ac+eA9WpW3BYQk74l9jNQgdJefJr5J9Z7jkhJX
	BFgI6gF3P1kwl03yLsYOIMRsBB/10zPwIcZVRcbCk/TkTI+prOD1n/v+fx1nxSkxZlE7S5yWPhO
	d8cfBr17xT60bJmfKee3loqWDAQNKCOp54ILOGBSfijqVMT5DZ0Gr2Y30W2uwXMAcCh6fydlkLU
	TxRkHNO8bk1yvUNWR2H2mWq1wxbWZN7reGWgGq7GLIZwpNp0jAfgzWEMcdT8VO5eKfehhOEZ752
	+jIBOjFPi37KhypxvR2uQkZxCt+Wx5Ym2hvqqBxcrdjquxnXELf0edMWJ3///rznpwkRc63jl9a
	jC6fMWdKkzcZqdNZgcdb6VQWagcLbZmdUegpdpFQfy9ahvNZNIBbnlZvVsebcEUQ9q6wiidLy/2
	Wc6bdGoxYPWHaQ2JvLwcb/+VtBpVR/DA7GaKklrKmL77GoNZ7oRDDx0yv6Apx6NEk+DBFMJi/ny
	JBlLkp4OHFetmfaBYGMvUDn612m47ZGk9afSpmtxRD4fJMiBTfE9zP1mTpFFVGVoQiKPAkJsu0W
	aPPY5+caughznLLvNVgmnuxD+pn+IcJXfn3xwbex8uf3g3uHTJViJhMs8vk=
X-Received: by 2002:a05:7300:d4c3:b0:389:a992:beeb with SMTP id 5a478bee46e88-38a725c2023mr5560746eec.14.1797573450956;
        Thu, 17 Dec 2026 21:57:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm16516745eec.3.2026.12.17.21.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:57:30 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] wifi: cw1200: avoid sleeping cancel_work_sync() under bss_loss_lock
Date: Fri, 18 Dec 2026 13:57:23 +0800
Message-Id: <20261218055723.49611-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

__cw1200_cqm_bssloss_sm() is always called under
spin_lock(&priv->bss_loss_lock) (via cw1200_cqm_bssloss_sm() and
cw1200_tx_confirm_cb()). Calling cancel_work_sync(&priv->bss_params_work)
and cancel_delayed_work_sync(&priv->bss_loss_work) while holding a
spinlock sleeps in atomic context:

  BUG: sleeping function called from invalid context at kernel/workqueue.c:4766
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 104, name: busybox
  preempt_count: 1, expected: 0
  ...
   #2: (&priv->bss_loss_lock){+.+.}-{3:3}, at: cw1200_stop+0xa8/0x260 [cw1200_core]
  Call Trace:
   <TASK>
   __might_resched+0x13f/0x250
   cancel_work_sync+0x53/0x80
   __cw1200_cqm_bssloss_sm+0x30/0x150 [cw1200_core]
   cw1200_stop+0xb6/0x260 [cw1200_core]
   drv_stop+0x6c/0x1f0 [mac80211]

In addition, callers such as cw1200_do_unjoin() and
cw1200_bss_info_changed() hold priv->conf_mutex while calling
cw1200_cqm_bssloss_sm(), whereas cw1200_bss_params_work() acquires
priv->conf_mutex, creating an AB-BA workqueue deadlock when
bss_params_work is active.

Use the non-blocking cancel_work() and cancel_delayed_work() helpers
inside __cw1200_cqm_bssloss_sm(). Interface stop already drains
priv->workqueue via flush_workqueue() in cw1200_stop(), and device
teardown drains it via destroy_workqueue() in cw1200_unregister_common().

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/net/wireless/st/cw1200/sta.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 111111111111..222222222222 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -151,7 +151,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 	int tx = 0;
 
 	priv->delayed_link_loss = 0;
-	cancel_work_sync(&priv->bss_params_work);
+	cancel_work(&priv->bss_params_work);
 
 	pr_debug("[STA] CQM BSSLOSS_SM: state: %d init %d good %d bad: %d txlock: %d uj: %d\n",
 		 priv->bss_loss_state,
@@ -173,7 +173,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 		if (!priv->vif->p2p && !atomic_read(&priv->tx_lock))
 			tx = 1;
 	} else if (good) {
-		cancel_delayed_work_sync(&priv->bss_loss_work);
+		cancel_delayed_work(&priv->bss_loss_work);
 		priv->bss_loss_state = 0;
 		queue_work(priv->workqueue, &priv->bss_params_work);
 	} else if (bad) {
@@ -181,7 +181,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 		if (priv->bss_loss_state < 3)
 			tx = 1;
 	} else {
-		cancel_delayed_work_sync(&priv->bss_loss_work);
+		cancel_delayed_work(&priv->bss_loss_work);
 		priv->bss_loss_state = 0;
 	}
 
-- 
2.34.1

