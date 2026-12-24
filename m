Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096176;
	b=prjXmwGwWa40FY8KhEtj2kbkSpKl4pkS4eHqDi2/s7WY0NZsQ44c2WGdRQbWHfSYtgm8
	 Zdk8Spw4vExjwdaVj9/97JUYQLBRR1vmT0vgc2KogcCLyyVZgqPr3PwtGCEaTCBgmA+/l
	 P++5KJg79TjsTWqF3L5XREY5B6EtHmRBWUgxnzU95XuP910bpZ2sN0STP4Ty2O1rriuOc
	 frTFkvLzbNoug+y18apBQA9hfsFF6Gc6UHL/4EcLuSSIZVOmXShWZqe6pWcKZ8vafDkPt
	 0hJrriAO5YITC/xXZUFnmllzCheczTCNtliIbMpu3bTHBId7HNUfAuObInx/sKdmcng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CKFfLfWp7TPS1uoXNjvoMTPdbBBkfEacwefKox7W4yo=;
	b=nsgovduUJruWfskLE+4R1vebtPRt36RMr6R8BjpwDW775YPKE+79ZOmDNDk5lz07Wulb
	 qt+xWs66+9ZyROLk5EhEIGRDfADIkVWtoWggu3QMga7ZVTZb+kNcIUReBISnXHc5fmFD4
	 jJJFofARtpqF79Y2dXfn34QMS87H0crFhlAxaCeVfKeIvKwLwc56YILLJeUvQ/dE0rUgx
	 SvswMLubbizYXZ+q7Y88btvtgZjnbgyjdCVQBGWEBFFBXYauyy/5qv4+UCJroYeZ9hSUl
	 N7euvGr+9U1fn6Ydw8bquphJMFlcvHKUfQDujSPXyI4krsyA8yShPjq5Tm/XuZJQNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLxBgRtl;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97E3606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLxBgRtl
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f262056765so1339295b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096175; x=1798700975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKFfLfWp7TPS1uoXNjvoMTPdbBBkfEacwefKox7W4yo=;
        b=gLxBgRtlA1xnFCbk3HJFzcUa9t0LmoezfkEJlvNqZMj4scD6+K1tubyiZFZ1LQTfmm
         Hg2PbiEsmIluvQ3BwFyzZrYP3yKZ94woEp73NWTVg1rLpfSr66C/NwvwfL9NOUwxhALq
         Jc404HZ2XRO8MS9GazzHGoqSwgpKmgl59Zxp33mUWElJhxOaXhus1RCdREBiqo4y0/PL
         A+02Hh2Sw3OZGfb/m84p0thzHhzQeQlJfnH6o/K8ebXVaLX0mySEJz8o547hMImZgRzb
         im+nsx1JnrN3Qmc6jQhW6WLH8Dn1m+Kkrf+kCl1xGyk+FBJYdaoNErZz+OcGZ3WGpQD3
         nS3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096175; x=1798700975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CKFfLfWp7TPS1uoXNjvoMTPdbBBkfEacwefKox7W4yo=;
        b=IDXt/7uvUaJiFgOA8LI4LHCE/wblZ0yH4kzIb6JfGrHbWSmaVUsbJH54bP21yzEwgk
         SUM1C5atQxwpAU39+gLYTwA1YPCZuYcTiV6Bw4LYb9qRRrKotgS8cRYVVBbeIsf3dbUH
         2Pg7fWqeksgMN0cOqI+jiYuds9aHUjL9P0HMoMXlxnlGTAZcOoYVkybTOZiC8uGlzKe2
         2nRPNN36AGMvt28YhbDgFhT87dasMb+6XwfWc9LC/txq3fbDY/rW7xlKlxsy4CwAUBDG
         qZg7/clP10QQRrk/GUobo4QnTtkf6xnpB7iQmh1QHBhWAM6melu4QFSDhJbwNu1ra2O4
         RBpQ==
X-Forwarded-Encrypted: i=1; AL+hErEDKbl54JqcTC8jALYrt0VqMRji5JXJj4aMR7CWWXvgJnA6PKzwntdeoQVDIEWL6JXCKcf0S+HaNUgAO5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS+pVSFQ/QGTOWqG213LQd2wXNP+q1IMowJLnjFgXPw8qcXZjf
	Swk4yJZ8IUtYfsGEXvXoCkEmLgO4LTdJ4GniUBfUdJBdyNtMXD2DlhT0
X-Gm-Gg: AZFdTZdqCRErMs69uVaQhc6kxIbFXOEb6FWeEAG+W5ksLCHgIHNkUgFP9jo4yOef5We
	qSQxqsq4Fclea49RrbhK2h9yCJcmid3lLY//UyTO9TZHPv/YehIBeEtW2ttfVJ85lM1dNYN663I
	7Ji8IGyl6FiZI+nV3Ufe26Tw+Pw/VRdFHoAEuLLEzQfaKOt25JSXzMsJkEeYC2fYiKLq+jOfYhy
	Y9JVSVMgbe0NNzKm3piMqFW1d3XTm0YbEyAxfWoyhyc0lxJjIWwJC5HlqBkiINqkM94vNSwb8hf
	XAT670V8LcL9RfoxH4vQoldWab6myW2PwqZy+TYYjLFRzdoXEJLxV94cBS+HmivsQCns5F6h0rU
	MU6k0MUu98yozTdns/RLOMHYEeg9RYXzQh0qSctDUkkZ7ZGSQ1i2joWbhn8dp4cGei+VwBxO7cq
	6DR5xtNWN4rw9DbiyWvwje5XfJWav+5HLE21vORAw6yam7ptb1MzYFGpKtqo9uVsaSDxOFNoFjq
	WJ0i5rOn5+tfxEzWgaDCiaI3LOtSrRyFZEPXxejDFQjTeWghA7D2Gh3apjlMW0z7cSxh0j0O6c/
	02X4TZgQYlvgLMHxSDlTJBDS4t9K1ImgFkMg9u5gZKj68rpFv51kJuiZQuSxTn4dtEyAfGiaiyb
	UZGGZ0W4oWTcZ
X-Received: by 2002:a05:6a00:951a:b0:8e3:c5fc:8de1 with SMTP id d2e1a72fcca58-8f274dc5aafmr6046591b3a.21.1798096175204;
        Wed, 23 Dec 2026 23:09:35 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12520087b3a.25.2026.12.23.23.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:09:34 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] most: cdev: don't use the interface after it was removed
Date: Thu, 24 Dec 2026 12:39:21 +0530
Message-ID: <20261224070922.153945-3-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224070922.153945-1-danishkhateeb03@gmail.com>
References: <20261224070922.153945-1-danishkhateeb03@gmail.com>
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

c->iface and c->cfg point into objects owned by the MOST core, which are
freed when the interface is removed. A file that is still open can
outlive them, but some paths use them without checking c->dev first.

comp_poll() reads c->cfg->direction:

  BUG: KASAN: slab-use-after-free in comp_poll+0x6e/0x120 [most_cdev]
  Read of size 4 at addr ffff888008a274d8 by task all/79
   comp_poll+0x6e/0x120 [most_cdev]
   do_sys_poll+0x3c6/0x6a0
  Freed by task 79:
   device_release+0xbb/0x100
   kobject_put+0xd4/0xf0
   most_deregister_interface+0x140/0x190 [most_core]

A writer waiting for a buffer calls ch_has_mbo() when the removal wakes
it up:

  BUG: KASAN: slab-use-after-free in channel_has_mbo+0x77/0x120 [most_core]
  Read of size 8 at addr ffff88800444c4f0 by task all/89
   channel_has_mbo+0x77/0x120 [most_core]
   ch_has_mbo+0x38/0x40 [most_cdev]
   comp_write+0x24f/0x430 [most_cdev]
   vfs_write+0x121/0x2b0
  Freed by task 87:
   device_release+0xbb/0x100
   kobject_put+0xd4/0xf0
   most_deregister_interface+0x140/0x190 [most_core]

comp_open() has the same problem when it races with the removal, as it
checks the direction before it takes io_mutex.

In comp_poll(), derive the direction from the file mode, which
comp_open() has already matched against the channel. In comp_write(),
check c->dev first and hold c->unlink while using the interface, so that
it cannot be removed in between. In comp_open(), check the direction
under io_mutex and after c->dev.

Fixes: 9bc79bbcd0c5 ("Staging: most: add MOST driver's aim-cdev module")
Fixes: aac997dfdd58 ("staging: most: add poll syscall to AIM cdev")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in the same way as patch 1. With only patch 1 applied, poll()
    after the removal hits the first report, and removing the interface
    under a blocked writer hits the second one within 5 rounds. With this
    patch there are no reports in 60 rounds. poll() was tested on RX and TX
    channels.
    
    The comp_open() race was found by reading the code, I did not reproduce
    it.
    
    An LLM was used to help with this patch.

 drivers/most/most_cdev.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/most/most_cdev.c b/drivers/most/most_cdev.c
index 7177eb53f60e..afd8470a68fb 100644
--- a/drivers/most/most_cdev.c
+++ b/drivers/most/most_cdev.c
@@ -55,6 +55,20 @@ static inline bool ch_has_mbo(struct comp_channel *c)
 	return channel_has_mbo(c->iface, c->channel_id, &comp.cc) > 0;
 }
 
+/*
+ * Condition for a writer to stop waiting. c->iface may only be used while the
+ * channel is connected, and holding c->unlink keeps it that way.
+ */
+static bool ch_tx_ready(struct comp_channel *c)
+{
+	bool ready;
+
+	spin_lock_irq(&c->unlink);
+	ready = !c->dev || ch_has_mbo(c);
+	spin_unlock_irq(&c->unlink);
+	return ready;
+}
+
 static inline struct mbo *ch_get_mbo(struct comp_channel *c, struct mbo **mbo)
 {
 	if (!kfifo_peek(&c->fifo, mbo)) {
@@ -126,17 +140,18 @@ static int comp_open(struct inode *inode, struct file *filp)
 	c = to_channel(inode->i_cdev);
 	filp->private_data = c;
 
+	mutex_lock(&c->io_mutex);
+	if (!c->dev) {
+		mutex_unlock(&c->io_mutex);
+		return -ENODEV;
+	}
+
 	if (((c->cfg->direction == MOST_CH_RX) &&
 	     ((filp->f_flags & O_ACCMODE) != O_RDONLY)) ||
 	     ((c->cfg->direction == MOST_CH_TX) &&
 		((filp->f_flags & O_ACCMODE) != O_WRONLY))) {
-		return -EACCES;
-	}
-
-	mutex_lock(&c->io_mutex);
-	if (!c->dev) {
 		mutex_unlock(&c->io_mutex);
-		return -ENODEV;
+		return -EACCES;
 	}
 
 	if (c->access_ref) {
@@ -194,7 +209,7 @@ static ssize_t comp_write(struct file *filp, const char __user *buf,
 
 		if ((filp->f_flags & O_NONBLOCK))
 			return -EAGAIN;
-		if (wait_event_interruptible(c->wq, ch_has_mbo(c) || !c->dev))
+		if (wait_event_interruptible(c->wq, ch_tx_ready(c)))
 			return -ERESTARTSYS;
 		mutex_lock(&c->io_mutex);
 	}
@@ -287,7 +302,8 @@ static __poll_t comp_poll(struct file *filp, poll_table *wait)
 	poll_wait(filp, &c->wq, wait);
 
 	mutex_lock(&c->io_mutex);
-	if (c->cfg->direction == MOST_CH_RX) {
+	/* c->cfg is gone after a disconnect, but open() matched it to f_mode */
+	if (filp->f_mode & FMODE_READ) {
 		if (!c->dev || !kfifo_is_empty(&c->fifo))
 			mask |= EPOLLIN | EPOLLRDNORM;
 	} else {
-- 
2.98.0

