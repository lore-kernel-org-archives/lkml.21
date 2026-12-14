Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278307;
	b=LbNT7EYjUjvSxJCVgIJKGQiRXsb+VlGEcxYxhp5i8G0c2r1CmO7Odx8INF678gI+Hcx9
	 18bHMRYjil5mGya8RXm9fSqvJKY9XcCYKYw7hze9BewyAmHwnKBTktIWTzNRcbx0vUd+U
	 ZQtjZdcz8Snu+KkzJarDqXTXN+dQ6vdopW/4OrZw0rZfs2TOFxNztn0BIBsJI8ju0/Jev
	 FHe68cooQzRq/aK63JKlWb2oLACXC5g1RPVCjGiwIwSe5fxxTcNcjKrIUzLquA+GtZYPD
	 JDDjTHBzxHtoZJdj8eFQMpmmI8jPErDzFlaaSsTy+9MGuatIyQQ7s9dv/lYH5J96bZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RNaEmCsDP2dbwQ7n9w6HUCPahvHsQ/8p/2tu7oJM3o8=;
	b=fLTocptdW3swQPndV7xqLeCEtQVMg7T3fJhs+zMDZmfd74fJ8kcumErhxfNRWVe76JFx
	 34SiskBnKR8qd2W+k14KOdwnkbUrVCuzkWQKeLzB8pRb1eB8tnoWp9ci3JuTWZaDyfML5
	 H/U+Lc/g11URPaWoX+SxXePEnh2/k0hqJg5vJQHWVgOTdwkEoJIXX8Y7pF4iEsKiUhBe5
	 jJq4yL8YlVGK9Pt7CjAqN4t+nSO/SFb7Yk+2WHB8q3eI4sK/m6G+JLucYv8q97IClHcfD
	 inbVFeKg2Z7m6WyOnMz1s6rLcaZ/+qEiNZ7m/ojJcDXFvHg/2HJWGVlvisfNocuvOVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s59Xsg9u;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133E7606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s59Xsg9u
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so239175e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278305; x=1797883105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RNaEmCsDP2dbwQ7n9w6HUCPahvHsQ/8p/2tu7oJM3o8=;
        b=s59Xsg9uWFO0xIIpeWgptzEpN0mFM54+pKmLQBLxmKllGw/SMvV8uGZ4sDrhr7E8v/
         T0sXHchG9tmScMwE8266Pgq6PERXC5f2YUY1mNDcxQ+AaDe+W4OKeXaQ9GsetSZy5qrD
         6OHqvDHstoGS5qXfiXMA1UvEhlriSqljAQQZBGovV/1hztMqbQQ1gA4SERasymN3gxlW
         SHN4eh6uza0oarJ3Tk8S2vEay5PS1on+ZvC/D4mqDEc6XHsKCAdHjmV0g2vIDT1jHeFm
         tDhaktmDej8+/6bsYXThtoHhwM/7K9AoIOXSY+gZcSw7G4UBQG4GwqpNiR5XEQqVImTe
         GpAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278305; x=1797883105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNaEmCsDP2dbwQ7n9w6HUCPahvHsQ/8p/2tu7oJM3o8=;
        b=E4efy4O39FfCIAQkRd2dnZnqMyuTXcrPJYq+/ZRpJoKHvdWpO8/IgaRWWp047n/oND
         cGoDCCrN5JWx7UYj1xxlIjFKkTtPBgzD3wSX4nuquvxfz13ThJc/+WyCcvvsOOhj/u3f
         TOOGUPrRpeGERZTZjkXW/fvo9YCVAQ04aw/OH74YGZNcJP3tyoGQCpZVsOEdPgfnuegu
         g6KAZCZm6PiU2plADMeIWkY3C2btzP+VZvUFu3xgh9idbN6905A5BLJCsw87M56XnqXi
         tCxbxNmqxO5AGEec7gGWm2ofEjRyJVvzY0ZqFfYrrkY/YgA01Og85/KC7blyucqMmyca
         PSCw==
X-Forwarded-Encrypted: i=1; AL+hErEiPMPBxMqXFwswuLniZLyh3EolfSy8Ep7ao3L6Qx+42Q5bBTBbVo8g/yOvNHKbF4AfxTyJLzSElH9uuIQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z88S1JNvvSoTXWzEOobiF1GCOVq6U6OIh/zDfC69OANx1Ad4gA1
	s85VagInwdtCOMyCTqd9GLDY9rBlZIvWL+mLvtjVycQSDe3mCm0aQ4Wd
X-Gm-Gg: AZFdTZedOuHNsWAKM5MjQ7xRVcjc8A3E7J8Hwm03ODBtaqV3DytfGtMCX0ydx6XI/E/
	l0931iSm/zE/GyW43s6tPhugaJ4x+pn/HH9HFKJEtTMKlzFy0g3VUZX5VbD1WXJ5qJe2EtdfXNU
	oBulkgcdqGM1R4oORVQYfgXKpOhPRO0QsYJYgVpafC5J4jRq9K6xFBvKRKw4PGQQaSP6tQ8OHmL
	qHfp1srmzAY0iJnzvL3P4c7ujAoD0P2SrEMDTTCUnuAsVCMF6fqjSjAS0OWqwOwOmVo21OVjWj4
	ARM8U/Bs/+1goj6ChRtgAUruxnHwIqbZjEXB+MMgD5y/Yr7EYaV4SDlw1NBFKbmk1uqTI2yqC2I
	9YhHxa4VDFj4mIb9MYYaJnwG1rNcW06btqAfam7c1ovFfKhAiCE/+oBdSMGSDGnxw0GHreSjZrn
	PwM67naifpoeiEzR+0PeE7TUZpw/y4XqN7ImalWcDlB/Xn3t4uGsLJKm5dZNhT7J6U0aC78QYQ9
	TssT91xpixHeKfLBB8sZ/X+3ymj1KNlk1s7oCaQteqnq7RMReFLrCDXF44/lWDDKuDC+SMj/FIB
	XCygxriERtBKmIO7sFozlP+NahEBI0TAHwf4fFk7yyU503wp+8UGXkGZVyXtYCYIp7zNJx44vEU
	TMJjrlAk3OwXsnETrXg8UhApAEJ3RsZKFrGtbX1QEQcPcjhP2tZNrDgi6
X-Received: by 2002:a05:600c:83c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc368cadf5mr119375915e9.33.1797278305261;
        Mon, 14 Dec 2026 11:58:25 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043ac881sm65762f8f.36.2026.12.14.11.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:58:24 -0800 (PST)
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
Subject: [PATCH] nfc: nci: stop queuing cmd_work when unregistering device
Date: Mon, 14 Dec 2026 21:57:37 +0200
Message-ID: <20261214195737.105090-1-naveh.me123@gmail.com>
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
NCI_UNREG and nci_close_device() flushes cmd_wq, another thread calling
nci_send_cmd() or an expiring nci_cmd_timer can still queue cmd_work
before destroy_workqueue(ndev->cmd_wq) runs. Also, nci_cmd_work() can
restart cmd_timer after the device is already closing.

To fix this, check that NCI_UNREG is not set and the device is active
(NCI_UP or NCI_INIT) in nci_send_cmd(), nci_cmd_timer(), and before
restarting cmd_timer in nci_cmd_work(). Finally, cancel cmd_timer and
cmd_work in nci_unregister_device() right before destroying cmd_wq.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Nave <naveh.me123@gmail.com>
---
 net/nfc/nci/core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..a0a404e34 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -623,6 +623,10 @@ static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) && !test_bit(NCI_INIT, &ndev->flags)))
+		return;
+
 	atomic_set(&ndev->cmd_cnt, 1);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
 }
@@ -1329,6 +1333,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1392,6 +1399,10 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	struct nci_ctrl_hdr *hdr;
 	struct sk_buff *skb;
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) && !test_bit(NCI_INIT, &ndev->flags)))
+		return -ENODEV;
+
 	pr_debug("opcode 0x%x, plen %d\n", opcode, plen);
 
 	skb = nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERNEL);
@@ -1632,8 +1643,9 @@ static void nci_cmd_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		if (!test_bit(NCI_UNREG, &ndev->flags) &&
+		    (test_bit(NCI_UP, &ndev->flags) || test_bit(NCI_INIT, &ndev->flags)))
+			mod_timer(&ndev->cmd_timer, jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
 		kcov_remote_stop();
 	}
 }
-- 
2.53.0

