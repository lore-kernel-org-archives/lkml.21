Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527242;
	b=gp31W2xk5txlI6w83ACZIere2qXqExh8sI7lTc/nDS8agxlDlcxotaTdlCljH+VM2Fb3
	 WnWqxghD7tNqArR/4rdMnFN/ZM81w7BFQjpy3TqUCK5biT795/vzDTkIYnaI++PbHopT/
	 Y8+eWlDXkCL0UipreqX5QhzLOyDOOi2dni+pzJJ5Z/7FclxtdoS5a2ESfmRBtpyjdd3ZQ
	 j3zb4vLOeSo3P7X4x9keMaFuhFy0nA0sNK0BfgEucnNHLxA8B9rznJWb/H+gBUhaI5HRD
	 XLhE1y9qwa2HMXuPPppXOkbAs9tx05bMgOTsSIQNgWX4cQFpTbYz6xqZK+1M7jvCQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SPt3ECRezKd0UjrlLK+BwOILg+f45m9ca5s4M4qV+RQ=;
	b=kRhjBrx5eym2JkoN93pV29XI77FhPYaiLaAo30AswCTj4b7HUR/Cuk29xInS2AOMfb4Y
	 mOL8PEYD8QQSnK2WTTK8owAg3+zrIzu5Mt07tRFK4KtR5r0RlNIR25cRxUWhfMPFcbAG4
	 Gc5iRjGe92LthqFH6IJU30wypog1/otqGuK5KpgIMjFkxj4/lfhk9CdBSujmXr4AZA1ad
	 hu1B+9v8l70O07GakV7N/kCsnXg8+2Bnoi+eKsAwy5VvNeJr2hkzJBuF8E/IeKDBZCdUX
	 +r+mM6EuotQ5EV1eIeyY7mrHZko7aXan3gR1R3AUV0nMoEWsi2u+9NMzqWQ2s7UmPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8l7Q36g;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C92606A697
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C92606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8l7Q36g
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so559656f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527240; x=1798132040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPt3ECRezKd0UjrlLK+BwOILg+f45m9ca5s4M4qV+RQ=;
        b=a8l7Q36gEHVNuCnTEUF7fN4O1SdONKjwGjfuaKSNmYh2izKfijkxlE0+m0ftbPWDza
         NNc68Hp6g7iA48mhwVidUrDzr2Zw/Bmeqg21szkcvLZGYF3lM9l78PhDeX1IM3SttyeD
         MhrLYjXM/gODtQ9g5BbPn+cEUVFcX9bpiONS9xeobDa5eww3x2nccb1Pbv3Jn68dK9dN
         tJLW1d9iNMIDoX/Sa6r7x/Fku7WdXgrFn+HnyLY8RKtc9KOJ9SdiJss3x4MF6u38aFse
         fruM5LsxIM7rf/Mnhvm6+YYMzhWsFys+XCAKVIBcATxaotYYnwd964sadYrLGDMnDS0l
         RrDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527240; x=1798132040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPt3ECRezKd0UjrlLK+BwOILg+f45m9ca5s4M4qV+RQ=;
        b=b4CD4vPCGFQrNaPBnG5GLHUdjdZfTxTEeac6soPaxcUfeObvaRkAjqdFy0PykcoOU+
         +U7T/fskxzJGdK6UPXQ2wV5eyfAqhxz6qtpPXhPWLv/alaRoVqKNSLhPQdRsakYNpPkH
         ayrhbww1E2bUlaOF/LcI+ReuI6814U/qKMWoDjDbZtkx8+KvbqX6/J1nRjmhHRRJrqGW
         IvJi2DKxXpJMFi1qmHLqbTBKR/+Kh0fvT8srIz7yQPRowunpixq0Fd9/7df/++DQ3mps
         9j5/6qqjc8Pp9pPpEOCLk4jb01WmDvv6W+KXP9ZI9O2dVKCMVKKOwWAb5ei7+m3V64uU
         IU8w==
X-Forwarded-Encrypted: i=1; AL+hErHKcrTXnsIlWO4Pbo6kvB4rOjzu63FfWi5s2iavx4uW3NqbYEGeBCCnVhTeNA5pYiTxK5bwlH+1p8NGDsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRsR5KTdchnQZXg7mTtNe2liEFTt5Pfkxjf3gfcZWORX6zB43H
	70kZ3/JgnLn53/wC4PNXEP1V95Z1tCmlOPNOdp8ps9SFYCopOBsBQWXo
X-Gm-Gg: AZFdTZcphscf/iyfu94Y3l2WVL5IgfQdIRk+RcXoIKCWgxCY82feNnh2LuOwesGesCh
	2XrH6tOalJyAypkGfuApQpCOxZP0Od1O3Vm5IiBdeRGprvN3OvXxQeO6B5dVf1PBDT+u1/zRN2C
	ATHWJk6FlRgVv8U1tt/iBXkaMwaRa7XUgELBRMKJzjKl3I0OgvL4v249wqSm6iRX2Z6ohUdP+c5
	AU/XfqOkyeMiKYlQm9LyiMzPKkfGLHwXZBEdBh6qvXOywDwLNZEih8yP0NQ0pYv4vbLdzQXxAPD
	DCYDDp7pzwFaFyOBnE5HI1o/ZvVJP7OktC4hnwFC0y00ydd2ceI5mFJyy7L6PEBfKi4Ifm6wkaP
	vukskR83Q4DX65SoKwV4gNXyFYKUJHPOSSg++EyCHpQJqMBQDEXn7dZnCfLKC7KMRiNiVu7e450
	r1hzFqCidbfsBtr2hvTW4zKPiRy4PRBf+7fimVdslN3b4ReRtyuU6SoNeN4sZWDo0ReEkg6VS/H
	TPA82ZTZCu91pv8HxhOETsJVRIV4kUEHS+60X6vjtkzFU/So1MQX/HCNLptv8hrCWpz0TivQSOp
	dCKGL0/I+6aqPH3tAbyPd2/R10BGC8vUkuGSG4LctqXy2DI88ZQfONHUB/0oVJRH9gp1F4nlFf8
	teg4RPbSvGEbPOjIzBJhnik4QPgY5qx6jKvCiDIRXDx6XlhgIVfn/gX3H/+nZHy+/4UjFWkT0/q
	xPEw==
X-Received: by 2002:a05:6000:1445:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4ec1e7ff0c8mr4543427f8f.19.1797527239938;
        Thu, 17 Dec 2026 09:07:19 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm13232013f8f.43.2026.12.17.09.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:19 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v3] nfc: nci: stop queuing cmd_work when unregistering device
Date: Thu, 17 Dec 2026 19:02:38 +0200
Message-ID: <20261217170238.19271-1-naveh.me123@gmail.com>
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
 include/net/nfc/nci_core.h |  1 +
 net/nfc/nci/core.c         | 38 +++++++++++++++++++++++++++++++-------
 net/nfc/nci/rsp.c          |  8 ++++++--
 3 files changed, 38 insertions(+), 9 deletions(-)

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
index 73e3a9647..54e7b1559 100644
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
 
-		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+				nci_send_frame(ndev, skb);
+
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
index 02024c942..f356e26ef 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -454,8 +454,12 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 end:
 	kfree_skb(skb);
 
-	/* trigger the next cmd */
+		/* trigger the next cmd */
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

