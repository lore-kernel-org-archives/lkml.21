Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125098;
	b=3JQx9ZVwvhaAphLfBrrCICfWZ2NueRWVA22sQkLDOPME4w8eS0gQ8F3Dwkfl45nXDBVS
	 8jMZUUL2ULQnfIEcyBgCh9gvkXZC5xw521yqvFR491rzyQ2a4RnjNSp+eXJtUpTaGpmBL
	 CM17rY/3/xi/xw0PFHi0uFL09xyOGM9TcfSrkQDL+JVcexU/Ncn7zYVJ2+H6fuBP85wUG
	 6FKggrEKw5v0YUMLjNSzU5j1x7wC0e0hArKOdRoDV4KWuNmG9126bZCZ35Y49SpMwKrR9
	 f2R7mc1k/MJDFX6wdr2G7NgjvC6RfkabRXwoOkq9wtYMBPIG7vgSk0HwE4L4FtHfpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BtlNzjd2eECPOHKw1T3xZXfj+xXd6wuHaImhMKIe4zY=;
	b=iSX//ZAD/k39+skoD3qRQVjocGffLzLXcm/pRsginnFBPPtSk8KpeTZlh/FqVVWT/mBR
	 AhV3+7CBhSLPjLnAwT/tI4kBHBUrlhmiSW8tZapW6hRMz96NZ2LLrhEQk1FPe394mhxhX
	 r5AC1f8VXIrpWhsoKjCIFuhJYgtlmZTOS5jNdFnFm44DNtzZ5AM5m6VCOqfk3GdIHAfxK
	 JVr7Tt2WK+oH0BYseTsgI4SxrrnOlr8pFbIbDZ9+uShJyRp+aj2zH3XQMsabnBdb209sa
	 JH+ofXa0q8KvtB25PA4y0x4oU8ALsu8EWH7pI53g5k0FMXSM4cYva/PrfALZLtNE5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTVk7fAk;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64C1606A693
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64C1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTVk7fAk
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1889371f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125096; x=1798729896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BtlNzjd2eECPOHKw1T3xZXfj+xXd6wuHaImhMKIe4zY=;
        b=MTVk7fAkcSOY+dW8NAoeRgz0JQDYMLKSXq/7wdR/sldTN5ddE/rJr1VMBBCiC0+ROk
         TQO69YeHpzY7tfLZsgle2wksJLic6EYxjBZawflxqCBSC5dT9tJ4CYikRjej5kyKE7TU
         Hd+tScniaY/8D0z5LMQZtqyE/PT2yGU4rcQpkhbZSCgP+OCrx6KrtViSSeLDHTfmMGNE
         hpigQvaD8LIhTqWv2y4vd3HI+NqEiR7VlsfhZ7HisxkUtRTuToDqy6MvpuIqc0PJdWBS
         0mM1PIt5hfbrkFgqJWVkgvK97hljAEbxrjuwtpBwI+F6G/zo4kzMUWsStuxSqbi3eTil
         HU0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125096; x=1798729896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtlNzjd2eECPOHKw1T3xZXfj+xXd6wuHaImhMKIe4zY=;
        b=BcE5plb8k/04c7rdbxP6Xb1Czi/wgX6bPjUY19x5/tDk6BqywSgbZlNgbejHuQwrAx
         YQxcviXCiCJj81qBt1vtVY1DqmxRWNKcNg6GJbFIOCOyut1L7e8vr87VD0FHVC+z5ZMR
         ZolAMw3XlReLlMwQ/Djxida8ZqCLmxo8iJCrHSRv52hbE46rQN4qEH6ALkUlJJce7QFi
         V6H8Ll9VmVG6Cjr6+Jw7y4A75Wl4bck48EO5sLH30g50xfXYQ9l5Eg9HzWIySAPglexb
         KNM37scgydFzH76q0ePnO49MTdBwQM11JQ0+hK4DDhRVrRAIuGgV+ILszIaxbvAd/B6t
         S6mQ==
X-Forwarded-Encrypted: i=1; AL+hErFSSAcViGugqwvM9XkSkcmcRzadW3RrV+mAuHO1SGxYpAcd5k9jJi87gDnKDiknPK+M4gU3tb8urdnV/D0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+LrLLZn8voBLnpxhacDvUlu0RXxmel7rsyFsVyn0MrtrDAvYp
	55ljjxvxhpRcmhplpedIbG/94wGTKWZDubR4lSrAvZPsrO3ePvztlViP
X-Gm-Gg: AZFdTZeiRWocC1erTQEvou+aeVQZX+Bww0+UBvQ/sc7LMANO99xr183Zn5YOjPAqmH5
	fZ1yHs9bpk+wi0bmTHQ93DJad8pETOzCbkmqwxr2ypcKUd4IdkokpEdKpIQWsuGl5t2T2UHaTHN
	s53m2OAe3QNkh6vhgdmJmj5s+L4N6AS7heF4Zc580SMHssgc49gBZYZ3a2XbcSxCF5gow8gW45a
	wlW7iArEtJio6q5IHs3arfwWC/JQxNLvPFn0RQ6PKF0U5SEQ2mYftf+477PoY8//7Yc7eh7svu7
	/ZrtYd1T54yikWTPU6AnpHlJjPJ+SoUoMyAaR6i6HaabM/zj9a6iwvXxX9XrZxet+sqeam5OSZF
	VMgTnfhQR/9z/Kluwv/urBjuT8Wl8uYNujZhksieS/XeLr/5tmA/gGPZsEDmiInlmzl88P9QDn0
	QYHX2fdI/OG6cgIwCdCTsir1Bu/IjLYC/X7Lsdg8wK49U17IfAIvcCx7wI43RdiGAofSXGN3u31
	Ly2mZIDZoMV8+e0iv7rxBAxTHqKveY4luHty4I+HH7eHHeTjVbeR2YCDH3rG0SN7BX1IXt1rD1p
	VAoqlkMIa4sSxEhIjDUQ+4INwaqdycDdlzjCyRZhCYXK3L/+iJJOVSm9k2KSNbWJKZlXQCUfaAg
	K+wnu8OkYDJzHh8DaBhhN0hX5G8iVgp3WZLxzA8pknsM3mZ7VDkSa9v38T2/hKcfWZspEgvkShG
	SzFcQ=
X-Received: by 2002:a05:6000:2384:b0:4ef:fae8:75bd with SMTP id ffacd0b85a97d-4effbcc95e7mr15486668f8f.34.1798125095763;
        Thu, 24 Dec 2026 07:11:35 -0800 (PST)
Received: from kali ([95.86.77.223])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm11575550f8f.11.2026.12.24.07.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:35 -0800 (PST)
From: Naveh Medalion <naveh.me123@gmail.com>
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
	Naveh Medalion <naveh.me123@gmail.com>
Subject: [PATCH net v5] nfc: nci: stop queuing work when unregistering device
Date: Thu, 24 Dec 2026 17:11:04 +0200
Message-ID: <20261224151104.21180-1-naveh.me123@gmail.com>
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
added to cmd_wq, tx_wq, or rx_wq during teardown. Even after
nci_unregister_device() sets NCI_UNREG and nci_close_device() flushes the
workqueues, concurrent callers in nci_send_cmd(), nci_send_data(),
nci_rsp_packet(), nci_core_conn_credits_ntf_packet(), or expiring
cmd_timer/data_timer can still queue work before destroy_workqueue()
runs. Also, nci_cmd_work() and nci_tx_work() can restart cmd_timer and
data_timer after teardown has started.

Add an NCI_DESTROYING flag set under ndev->cmd_q.lock and ndev->tx_q.lock
in nci_unregister_device() after nci_close_device() completes. Check this
flag under the respective lock before queuing cmd_work, tx_work, or
rx_work and before re-arming cmd_timer or data_timer. Finally,
synchronously cancel both timers and work items and purge any remaining
skbs from ndev->cmd_q and ndev->tx_q right before destroying the
workqueues.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v5:
- Guard the data path (nci_send_data(), nci_core_conn_credits_ntf_packet(),
  nci_data_timer(), and nci_tx_work()) with NCI_DESTROYING under
  ndev->tx_q.lock, and cancel/purge data_timer, tx_work, and tx_q in
  nci_unregister_device().
- Fix whitespace and blank line formatting issues in core.c and rsp.c.
- Fix Closes: URL and sender name consistency.

Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().

Changes in v3:
- Replace early NCI_UNREG/NCI_UP checks with a dedicated NCI_DESTROYING
  flag serialized under ndev->cmd_q.lock after nci_close_device(), so
  nfcmrvl firmware downloads and device reset during close are not blocked.
- Also guard queuing cmd_work in nci_rsp_packet() and re-arming cmd_timer
  in nci_cmd_work() under ndev->cmd_q.lock.
- Purge ndev->cmd_q after cancel_work_sync() in nci_unregister_device() to
  avoid leaking queued command skbs.
---
 include/net/nfc/nci_core.h |  1 +
 net/nfc/nci/core.c         | 55 +++++++++++++++++++++++++++++++-------
 net/nfc/nci/data.c         |  5 +++-
 net/nfc/nci/ntf.c          |  5 +++-
 net/nfc/nci/rsp.c          |  5 +++-
 5 files changed, 59 insertions(+), 12 deletions(-)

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
index 73e3a9647..e4d9abd29 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -622,18 +622,28 @@ static int nci_close_device(struct nci_dev *ndev)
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
 
 /* NCI data exchange timer function */
 static void nci_data_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, data_timer);
+	unsigned long flags;
 
-	set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
-	queue_work(ndev->rx_wq, &ndev->rx_work);
+	spin_lock_irqsave(&ndev->tx_q.lock, flags);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
+		set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
+		queue_work(ndev->rx_wq, &ndev->rx_work);
+	}
+	spin_unlock_irqrestore(&ndev->tx_q.lock, flags);
 }
 
 static int nci_dev_up(struct nfc_dev *nfc_dev)
@@ -1329,6 +1339,19 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	spin_lock_irq(&ndev->cmd_q.lock);
+	spin_lock(&ndev->tx_q.lock);
+	set_bit(NCI_DESTROYING, &ndev->flags);
+	spin_unlock(&ndev->tx_q.lock);
+	spin_unlock_irq(&ndev->cmd_q.lock);
+
+	timer_delete_sync(&ndev->cmd_timer);
+	timer_delete_sync(&ndev->data_timer);
+	cancel_work_sync(&ndev->cmd_work);
+	cancel_work_sync(&ndev->tx_work);
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1411,8 +1434,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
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
@@ -1548,8 +1578,11 @@ static void nci_tx_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->data_timer,
-			  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
+		spin_lock_irq(&ndev->tx_q.lock);
+		if (!test_bit(NCI_DESTROYING, &ndev->flags))
+			mod_timer(&ndev->data_timer,
+				  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
+		spin_unlock_irq(&ndev->tx_q.lock);
 		kcov_remote_stop();
 	}
 }
@@ -1632,8 +1665,12 @@ static void nci_cmd_work(struct work_struct *work)
 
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
diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
index 4253edea5..1527a3a72 100644
--- a/net/nfc/nci/data.c
+++ b/net/nfc/nci/data.c
@@ -197,7 +197,10 @@ int nci_send_data(struct nci_dev *ndev, __u8 conn_id, struct sk_buff *skb)
 	}
 
 	ndev->cur_conn_id = conn_id;
-	queue_work(ndev->tx_wq, &ndev->tx_work);
+	spin_lock_irq(&ndev->tx_q.lock);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags))
+		queue_work(ndev->tx_wq, &ndev->tx_work);
+	spin_unlock_irq(&ndev->tx_q.lock);
 
 	goto exit;
 
diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..39b19a08d 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -91,8 +91,11 @@ static int nci_core_conn_credits_ntf_packet(struct nci_dev *ndev,
 	}
 
 	/* trigger the next tx */
-	if (!skb_queue_empty(&ndev->tx_q))
+	spin_lock_irq(&ndev->tx_q.lock);
+	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
+	    !skb_queue_empty(&ndev->tx_q))
 		queue_work(ndev->tx_wq, &ndev->tx_work);
+	spin_unlock_irq(&ndev->tx_q.lock);
 
 	return 0;
 }
diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c942..d24646290 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -455,7 +455,10 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 	kfree_skb(skb);
 
 	/* trigger the next cmd */
+	spin_lock_irq(&ndev->cmd_q.lock);
 	atomic_set(&ndev->cmd_cnt, 1);
-	if (!skb_queue_empty(&ndev->cmd_q))
+	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
+	    !skb_queue_empty(&ndev->cmd_q))
 		queue_work(ndev->cmd_wq, &ndev->cmd_work);
+	spin_unlock_irq(&ndev->cmd_q.lock);
 }
-- 
2.53.0

