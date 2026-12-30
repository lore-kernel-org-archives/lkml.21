Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647042;
	b=lV15Pdg6JiNAtepvhJNkLhqa6utLn7uLY2LG/HaghLf2mo7Yr3RR3/rCtDr8VypGFo3l
	 CCjcGaQiBy/0P0Vn8nsH2MF55HirQfEpPEQIW9cWQiXT+p2JATxRyEJRRvK5+/S5bLeJw
	 WATU4oqpuQYDUXzZ4rBBNNeP12YrWzbK1pDuG1bBC2apfiHNRcU/bZ3xw4pRfrm8ksAnd
	 Czd6Xz6ZeCgr9y+EXW/VnW36/1uI0wnATxf5AzqUZqFL3t7Xsa2W9iItPxxDyXcMf/XW3
	 7X1WQQ2K/5gbAhFbRUySBfeqLjOtA4+ZAoXY1SntEaZWXzTuTh5cohwYUt9J8q39olQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y23/7JjnY7Drct0m+09XLrRPpH+nJprZI2w19sDZzzA=;
	b=uSeyZoP1eTTYxqLe6N6mPG3Xp8vC7inVupZ9fyw0YNoL+cgvYv12LFpTt3fd0BRngEEu
	 v4mXMopJSYvfRkshB4ae3j6q2yYFwzaRQ43VP4j7x2IElpBebDzPs0gdRm9A5lg/BZWsW
	 ++YjmshE7Wf1P2n3UfBJu+WETP3pEzZ4sxYsaocX7B3oSBWUNdjDNEzTFKbSO2psWgpM8
	 W+n51CDhy3Y3vjrjax7u8+OHvhv7hNPotL0+b39xAk14S5g/xkkXxIJl56BP94jgrfvCx
	 bAb0FJroqfcTahzI929hvWsFzrB5kweTy8GzvEpnYyCtsD9h6fi219QYbFjGjBI0iYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9BUDl9n;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045C0606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045C0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9BUDl9n
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so48874215e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647040; x=1799251840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y23/7JjnY7Drct0m+09XLrRPpH+nJprZI2w19sDZzzA=;
        b=t9BUDl9ne6JhB5KfeYxzIb4r9O/TLyRNcG8VZRQWTE5VWWFtO5x5TdA7jiW9KhmHL2
         G8Wkhz49OLv5vfPg86PII2c8xpb3z0e+8uVsvF1LYjoQafnYxFoqYvDGeLFUx0Tut897
         FA8VQqVHIXvO77WxqgDAvesqnhNX4QSqyeRiEF9HYljJmULDvNVC04s2UEJYdPbAy4pT
         4XgTRoz8fx+nE0ceUSb4Fd8TXnI23G1lhtx+QN7gvlQ68iy9KIlSGmoyicDRBIfLLRzR
         TEqPKC9rSTnkkdCoa1wQO7UqYhasSQ8jm2b9i+yQFUKHd+FG+GFqBUphVexkggWzxols
         kjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647040; x=1799251840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y23/7JjnY7Drct0m+09XLrRPpH+nJprZI2w19sDZzzA=;
        b=VhwjVGKLP9qUqJyIn2PO+tQYKph2UC2PWUjJM4ouypS5FlDTnyaAve3NLtqPivOnbA
         I92IkFlnoBIhahKi4oNNV85VGMgphdzfvka3zrCf2g4MA5vfp7niHSrdkEX7al92VWIz
         nMXiTnZYQq/u88YoWGeXd1T6C8Qe5qa5eJh47FE8zryPheJgT23qDLOdPP2nhlSRNWL8
         rkJsicyiHKBzwS0/gngD++K/cx1vf7cvyfw/4GcvhfRjSokJW0UB5Ydaspioy5DYfKU5
         mcKUjrBjaXFaTuE38DxS2+8RTh56ej/L1ZX4WS4Xk3TW2v4Li/0lpKoF0XOcItGCm0o+
         hUzQ==
X-Forwarded-Encrypted: i=1; AL+hErFtKdo2SOr12UlOPqAmsUkQwziCjqeM9Hrfh6NgxVEARqAQ+n4VA5kdlG5GjCLlccdsBsEqEHUku6yVYDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbzJIPJT7JRN2h0D2eJJXBkkqcyn7QDTWBvMvJm/q1SxGFWl85
	l3nNfuKfjpaxiiB4JfyBXYEwR8aX9le6OqtRHEF+eT8tXXDBHTwxKfgC
X-Gm-Gg: AZFdTZd9mXPlQXUEcCE6tV4QuQM3m4IMmYHuJ6A6PtLFEEf4DK+CZQgfEPCg2/pH1og
	Mv2fmqY+GhA5FoongDOpli3zyjATdRcR9sDzxyG7Q+OaOpV+fbW+7AgfvlBs8xos6XHNHL41+ms
	goPngMYz3Q+37k57grK4WN37vJemVHDByC5QgQ7hcSE3ts9qdHCwSMn78q7c0k0p1OnNzdlQhQP
	CO3tE9UtFRs8Vu9HtN5dTHVv9//NG/Xg050Xp2mMIOLrdeyvIT9H4jFEULELBTN1DHMF+j+NUVe
	9FhJwpEBhbiqBN6/S6vsv2ra78FFEJeqzjLYN28TDH/hxTbyeWHe7stT+zyyMFY/ARcwCPBGkFB
	Jz/WzXFX3aZ6mKynvGoCtegSM9zwWU4eAUdZuSaiU8nf++WQoXe+PPsCNavZJ8RviBNK2FIWtK8
	uW9bVoa9orfxlbrpAnOysTCvEiSlRwN0FK7Hhfusi2Y9wUF7qKP6rwGgAqPP0ozBJS1WF2HPE0h
	i7VRF71o157XEE8XM3mvQtiiecFwzrPoMsuwAxDe+2iwkMnukD9vR4jrSvXqDg5jqYHnmXtCj3r
	KCFa3889uDM1KmJnB6bjWROpatbwyOGgiALwROzXrxeRjQ019LblcZYcZ9opO+VxnO1njokwo4j
	Zm+fsfAh1W0s2w/mr5mw3S45Kt1k6z6PP5O1G5UP/mMvjXa7dZD4FbV75VXwbOKadeqf2ileEXK
	+P
X-Received: by 2002:a05:600c:a00c:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdcf8b88bfmr431489235e9.27.1798647040008;
        Wed, 30 Dec 2026 08:10:40 -0800 (PST)
Received: from kali ([95.86.72.2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm65682924f8f.37.2026.12.30.08.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:10:39 -0800 (PST)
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
Subject: [PATCH net v8] nfc: nci: stop queuing work when unregistering device
Date: Wed, 30 Dec 2026 18:10:02 +0200
Message-ID: <20261230161002.46874-1-naveh.me123@gmail.com>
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
nci_close_device"), concurrent callers in nci_send_cmd(), nci_send_data(),
nci_recv_frame(), nci_rsp_packet(), nci_core_conn_credits_ntf_packet(),
nci_hci_data_received_cb(), or expiring cmd_timer/data_timer can race
with destroy_workqueue() and insert new work after drain_workqueue()
completes, triggering the pwq_busy() warning. In addition, nci_cmd_work()
and nci_tx_work() running during teardown can re-arm cmd_timer and
data_timer, leaving pending timers when nci_free_device() frees ndev.

Use timer_shutdown_sync() on cmd_timer and data_timer and
disable_work_sync() on rx_work, hci_dev->msg_rx_work, cmd_work, and
tx_work in nci_unregister_device() after nci_close_device() completes.
This permanently prevents any further timer re-arming or work queuing
without touching the workqueues. Purge any remaining skbs from the
queues and wake up any late request waiter with nci_req_cancel() before
destroying the workqueues, and purge the queues again in
nci_hci_deallocate() and nci_free_device().

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v8:
- Replace the NCI_DESTROYING flag and per-callsite spinlock checks with
  timer_shutdown_sync() and disable_work_sync() in nci_unregister_device(),
  cancel any late request waiter via nci_req_cancel(), and purge any
  late-queued skbs in nci_unregister_device(), nci_hci_deallocate(), and
  nci_free_device().

Changes in v7:
- Avoid nesting tx_q.lock inside cmd_q.lock in nci_unregister_device() to
  prevent lockdep recursive locking warnings across sk_buff_head queues.
- Guard queuing rx_work in nci_recv_frame() and nci_data_timer() under
  ndev->rx_q.lock, and guard scheduling hci_dev->msg_rx_work under
  ndev->hci_dev->msg_rx_queue.lock in nci_hci_data_received_cb().
- Synchronously cancel rx_work and hci_dev->msg_rx_work and purge all
  remaining skb queues in nci_unregister_device().

Changes in v6:
- Check NCI_DESTROYING under ndev->tx_q.lock before updating cur_conn_id
  and enqueuing skbs in nci_send_data() and nci_queue_tx_data_frags(),
  freeing the skb(s) and returning -ENODEV on teardown.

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
 net/nfc/nci/core.c | 20 ++++++++++++++++++++
 net/nfc/nci/hci.c  |  4 ++++
 2 files changed, 24 insertions(+)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..f9dbfdbfb 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -1233,6 +1233,10 @@ EXPORT_SYMBOL(nci_allocate_device);
  */
 void nci_free_device(struct nci_dev *ndev)
 {
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+	skb_queue_purge(&ndev->rx_q);
+
 	nfc_free_device(ndev->nfc_dev);
 	nci_hci_deallocate(ndev);
 
@@ -1329,6 +1333,22 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_shutdown_sync(&ndev->cmd_timer);
+	timer_shutdown_sync(&ndev->data_timer);
+	disable_work_sync(&ndev->rx_work);
+	if (ndev->hci_dev) {
+		disable_work_sync(&ndev->hci_dev->msg_rx_work);
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
+	disable_work_sync(&ndev->cmd_work);
+	disable_work_sync(&ndev->tx_work);
+
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+	skb_queue_purge(&ndev->rx_q);
+	nci_req_cancel(ndev, -ENODEV);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd..bba546f31 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -801,5 +801,9 @@ struct nci_hci_dev *nci_hci_allocate(struct nci_dev *ndev)
 
 void nci_hci_deallocate(struct nci_dev *ndev)
 {
+	if (ndev->hci_dev) {
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
 	kfree(ndev->hci_dev);
 }
-- 
2.53.0

