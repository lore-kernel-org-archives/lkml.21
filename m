Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696303;
	b=NKQeUVFA+TUyUMFnV1VJjKx/sOZhaGJGMKXjiXLwTbz4vbz9oTQIAtmI+Oq//vrDwEc1
	 NUNTAOs7K8Nh4YB8haxY0BhLlPjNIBUhOS2ARahG+DW+EIBNSyyEzL4e05dF3WOsnYU/v
	 SMjZ46VtOE1EgydFn2EfKGniRFiN/kNtaZ0QewHj3KdEtdYDjiHuc/uz0r095m/SFXxVD
	 jCgukrtxcvJtC6yW2FGqhNSFETfhsoKdTeT7svuViNyy18emFkmy9NoInHE7AHyWG7OZ+
	 0I2+v/hsTJZtC/7GOTZq/AtTLOmvDRk209QdGCVUJJ2zcirXJp5zf/hy33b7KJ8EPlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfYl9tEPLEhQAwOWHrH3uIfbUz/J4if4UEi8cWqpouo=;
	b=KDXR1vKcUXeBsak8C7DH6ooGMSjjdKi0RG0ac2BeOo9ht/wZME5qX/sCa9YhsuLUGsro
	 9uvvpdFq4XN/o46qnjGWAsAZENRY4xIc+O6ZbeBPeMeeLmlsV3I8k5+tkpGbUcjWwsh18
	 a4quPi6qPB7hyT2CCdYkDBoQ2GbywHFXkb9pYlyvtnavMyDafThxcpo7pSH6aciifWam/
	 /Fz59H0jtL8dnjTPrN7+lhCkAXplPHJxy0xEARxwpzSLI5Ga+zZP0IWYiOehjI6zONYn1
	 NIRJU3+VQkunBzlDkb2sCB7CnsSzGnRCVfj/pQVlRITvvTxqia8l+O7CykKp84XHgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsCHde68;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7AF606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsCHde68
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so20406625e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696302; x=1798301102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfYl9tEPLEhQAwOWHrH3uIfbUz/J4if4UEi8cWqpouo=;
        b=gsCHde68Ed+nqLPzB3Iw26W7HDTLVGUhniLEaAc29weL+kUzQabhtYJNtwECU66IHK
         SzH9gla67gGKKfX/x5dLZGooqcgat97b7G/8vslOHRH6v35GxLYt4S7rlYzasfNsg8gY
         llXUz6HLxQqBhc/vw6bzsBowCvh+ygL01OON50VkJKCnHqr1wB+N4uCpWFbYJiMhIuUI
         8m4n2xqs9r+zuTCJmMQeL4Pi369n3oDZA4B4CdZahr/GEgQ3nN+SVRo1djba1ZK0dPOZ
         8DdEK5QGlStGK3Ebde8i3bbeE5RZCYnrhffDMtsJJw6vQzBa+FORQX+NvHYuxEKpmiJP
         B0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696302; x=1798301102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfYl9tEPLEhQAwOWHrH3uIfbUz/J4if4UEi8cWqpouo=;
        b=RA8moSKbZKvIQ1Dgy47qzSJTN+LwtGl6whtlZqS1N3rcL1OIEl2kFS3+YRh5ZX+Tpv
         6KscftlB7jzClTwA20V9I7Eu4OgX+3MF6a4TbyMg7zndIj8xZf4QnNgobUcpufN1tjf3
         aPf5bz+IhoKpC+v5PKLVfU0DZd4rH7zPJGAamf87C16oAenfZbj1pbZ+9jJKiliS+06h
         0MCTYNq1xcci88wJs8K2FmQuzl1Gds95ZBoAWte+53uNOL0CrXrEd+Z2paMgBjrGrXWm
         VWPWBitMQtIW2l2PLqdeGFBFJiWV/kE5uFJzahHN+EtwTvNGgUoVgRxx0PdFG64F0voO
         6aMQ==
X-Forwarded-Encrypted: i=1; AL+hErFurxSUzION7S7RGIPJ8KvDacb6IgVcMerDYFYNMV3GBp6FSw/FBJHKX3rPmNFXBy9XoEUb80WEBUgzfDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ531Ysm6pVFZNBj/rv6cRA24IeXUNzffbIDK7jqj7QrjbV2uh
	g6kODEYN6Fv79/ULBnQHXzU5DC/YTC/XxQ/TJpGy+kv0SymB0e41GKnl
X-Gm-Gg: AZFdTZeKHLb0iTt2YheEH899/hSI/EW6NHeNsU/prYd4UZ5zfaMII/Iv4UlLbfX+eeJ
	zt9Q0RPxSPqKoCFnW1iDW8FqIy9InZQje8ouplgs60g1OBDZ/5UzO8tmxtQI3fqYe0urm7bAkhg
	yA+KGgh2w6PWg17hUX1iJbNmAq92ndWTwJZzs1pKe0v53tQd3IJoHkmzsQbTq8b6rVmzfb6xNuM
	UsXcivX7yOa3zhUBaVAEjJuNStc1qXN474zRjizkndWLycv5XjwoUZTHM/SXaOl5NQZHXOYoy3+
	VSzbsbQlZn0GMrpUOaCM/lRmeW5woucV/QJS2G6ED/DM26waM3tvb/jc2lrZZJkpg6bOjdYS/Tc
	I8UfNIjvHLOLALTeAAuVOfz/Q9xJXWzQdcqwilZsMeXX7NB4Rk7JeUX9aUpFRR9VCmMMHCa1B5Q
	s7WIT1C4eDHTGGRRm4G3vu+E4G2TmrMrQEiENU5TADnWNx7RSRtmJ/JKQDQZarNtZmB3SjZLC28
	KXd9pGO5IVU0huad0b8VpFJlvaAgBKO5/cb/MXCI1OC2m+J11OcoU22J/GjuKKDlbOPnTrTDNgm
	UlGh9rXYI/qwezrjf1Q6v/Cok64Bu4OCQvkMHTFFwE1T9vr1Ka8nawidLGY7TJuJYIxKKlxw455
	v1aGDE1u9CjTFm5vJzLkhuRMU14R6TUnxh2Qh/rSlb0m/nLyEYnm9fzrf35nXFuDfUJqjUfgc0u
	KwbK3n
X-Received: by 2002:a05:600c:1d02:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdb2569145mr33964135e9.35.1797696301478;
        Sat, 19 Dec 2026 08:05:01 -0800 (PST)
Received: from kali ([95.86.64.115])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm73820765e9.15.2026.12.19.08.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:05:01 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v4] nfc: nci: stop queuing cmd_work when unregistering device
Date: Sat, 19 Dec 2026 18:04:39 +0200
Message-ID: <20261219160440.10945-1-naveh.me123@gmail.com>
X-Mailer: git-send-email 2.53.0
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

syzbot hit a "pwq busy" warning in destroy_workqueue() when removing an
NCI device in nci_unregister_device().

After commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device"), there is a small window where new work can still get
added to cmd_wq during teardown. Even after nci_unregister_device() sets
NCI_UNREG and nci_close_device() flushes cmd_wq, concurrent callers in
nci_send_cmd(), an expiring nci_cmd_timer, or incoming responses in
nci_rsp_packet() can still queue cmd_work before
destroy_workqueue(ndev->cmd_wq) runs. Also, nci_cmd_work() can restart
cmd_timer after teardown has started.

Add an NCI_DESTROYING flag set under ndev->cmd_q.lock in
nci_unregister_device() after nci_close_device() completes. Check this
flag under the same lock before queuing cmd_work in nci_send_cmd(),
nci_cmd_timer(), and nci_rsp_packet(), and before re-arming cmd_timer in
nci_cmd_work(). Finally, synchronously cancel cmd_timer and cmd_work and
purge any remaining skbs from ndev->cmd_q right before destroying cmd_wq.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://appspot.com
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v3:
- Replace early NCI_UNREG/NCI_UP checks with a dedicated NCI_DESTROYING
  flag serialized under ndev->cmd_q.lock after nci_close_device(), so
  nfcmrvl firmware downloads and device reset during close are not blocked.
- Also guard queuing cmd_work in nci_rsp_packet() and re-arming cmd_timer
  in nci_cmd_work() under ndev->cmd_q.lock.
- Purge ndev->cmd_q after cancel_work_sync() in nci_unregister_device() to
  avoid leaking queued command skbs.

---
Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().

---
Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().
---
 include/net/nfc/nci_core.h |  1 +
 net/nfc/nci/core.c         | 36 ++++++++++++++++++++++++++++++------
 net/nfc/nci/rsp.c          |  6 +++++-
 3 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/include/net/nfc/nci_core.h b/include/net/nfc/nci_core.h
index 664d5058e..6d560dcb3 100644
--- a/include/net/nfc/nci_core.h
+++ b/include/net/nfc/nci_core.h
@@ -31,6 +31,7 @@ enum nci_flag {
 	NCI_DATA_EXCHANGE,
 	NCI_DATA_EXCHANGE_TO,
 	NCI_UNREG,
+	NCI_DESTROYING,
 };
 
 /* NCI device states */
diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..c1a9d393c 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -622,11 +622,15 @@ static int nci_close_device(struct nci_dev *ndev)
 static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
+	unsigned long flags;
 
-	atomic_set(&ndev->cmd_cnt, 1);
-	queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_lock_irqsave(&ndev->cmd_q.lock, flags);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
+		atomic_set(&ndev->cmd_cnt, 1);
+		queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	}
+	spin_unlock_irqrestore(&ndev->cmd_q.lock, flags);
 }
-
 /* NCI data exchange timer function */
 static void nci_data_timer(struct timer_list *t)
 {
@@ -1329,6 +1333,14 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	spin_lock_irq(&ndev->cmd_q.lock);
+	set_bit(NCI_DESTROYING, &ndev->flags);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+	skb_queue_purge(&ndev->cmd_q);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1411,8 +1423,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	if (plen)
 		skb_put_data(skb, payload, plen);
 
-	skb_queue_tail(&ndev->cmd_q, skb);
+	spin_lock_irq(&ndev->cmd_q.lock);
+	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
+		spin_unlock_irq(&ndev->cmd_q.lock);
+		kfree_skb(skb);
+		return -ENODEV;
+	}
+	__skb_queue_tail(&ndev->cmd_q, skb);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_unlock_irq(&ndev->cmd_q.lock);
 
 	return 0;
 }
@@ -1630,10 +1649,15 @@ static void nci_cmd_work(struct work_struct *work)
 			 nci_opcode_oid(nci_opcode(skb->data)),
 			 nci_plen(skb->data));
 
+
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		spin_lock_irq(&ndev->cmd_q.lock);
+		if (!test_bit(NCI_DESTROYING, &ndev->flags))
+			mod_timer(&ndev->cmd_timer,
+				  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		spin_unlock_irq(&ndev->cmd_q.lock);
+
 		kcov_remote_stop();
 	}
 }
diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c942..e0250bee7 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -455,7 +455,11 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 	kfree_skb(skb);
 
 	/* trigger the next cmd */
+	spin_lock_irq(&ndev->cmd_q.lock);
 	atomic_set(&ndev->cmd_cnt, 1);
-	if (!skb_queue_empty(&ndev->cmd_q))
+	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
+	    !skb_queue_empty(&ndev->cmd_q))
 		queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
 }
-- 
2.53.0

