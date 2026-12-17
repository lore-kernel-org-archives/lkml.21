Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512663;
	b=OGGRS9RTDbed96futrhmQYqe/AlU5NNhvdeLwPs5DNHKMwNcr2mMNOXFkD6zFgFp4yuC
	 dYQY5krRmLmTM+Cj2pzR5lDT6+QUMFB4KDEdoPaZihy4HJho3W3UGjrx+SmIF5IwfYCE/
	 ZMIURDDixdgb9oUY5o+EHmYnZemsoedp0JfwCu5z6U3Vy+yWQZwPo0Nrxhu0tvhbrKaAE
	 7vIVOIRw9YPg8D0ZgpJpIBm0Y30AByBJkQ9ahrK1rah1l6kF4AblX2l1c4OHTaOLeP7xl
	 muHNuMwPDtSaf6v0mqx5CGxV74wprgTWqfurrlwwWdwR9ctyDWzNRkXp6XRXpD1DiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iwOWCqMTNofiiGh7ssQYxU/yltgHiuE6yT99YnK2xno=;
	b=hOozYffzNKzajm70WwrxN3YFtHaW6jcTTFMPUAQ0LUGqgltm2IYodhYWGTmPiPzQlFY9
	 VAwA9l8PZuNwZ8aq8rABQBpQgs+IbhhC77kp0uIay2ldDHj/me1jpTCaZL0CFlqw15uYS
	 FUHYuLpCO6DBgAJ2ot+XR8TqX1bczfucWhZBZUuTxRuUakQXGqdLq6oGGbgbNirLeZNZl
	 PIxrVikKGCj+QgzEIV43t00KEpP3wPCH552V1rmVEHSiLTJ7Sd6ZuHodGOPsC7Z1x+L+k
	 voZpBZ0rKZmSHuXU2IqIbHW9VCU/H38/TWgRgJj3YK5OJz28b69tw9/QmXeHsBYrAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muduTaaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7100E606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muduTaaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD16E1F01567;
	Thu, 17 Dec 2026 13:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512663;
	bh=iwOWCqMTNofiiGh7ssQYxU/yltgHiuE6yT99YnK2xno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muduTaaJeXo0VLYOaLoi8GUAV7X8DixO08yVgbRjaifzsCi/z08khkM6uHEFDYr/W
	 xowDoHefs6O24EF5nhtK6MONjZQI6Ckj8xtS0LYtpcjNMXmrviE8vVXPrbSZZH6hib
	 0HCmybd+Nb8jAXIXFEGC1kMyJxUA2fYCOb02305lkpKOx5rA1/x/60m1sb7L+DbaPa
	 jUI+Tuo6b651Qq5iN4wOQis7V7WtoKzcXUHQxkD+OuURmLLqbXLuc26sJ8YybR4LfN
	 5hJfTTVxCOR86ryw/xh8xSLpYMw4gX88gyT7CZKGmf7zPTZjzBEYTGlpAtrpeumiol
	 P1cw29XDCmzOw==
From: Sasha Levin <sashal@kernel.org>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] most: cdev: take the unlink lock with interrupts off in process context
Date: Thu, 17 Dec 2026 08:04:20 -0500
Message-ID: <20261217130421.2741545-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130421.2741545-1-sashal@kernel.org>
References: <20261217130421.2741545-1-sashal@kernel.org>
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

comp_rx_completion() takes c->unlink from the URB completion of a MOST
USB receive channel, which can run in softirq or hardirq context,
depending on the host controller. comp_close() and
comp_disconnect_channel() take the same lock with plain spin_lock()
while URBs of the channel are still in flight. If a completion for the
channel arrives on the same CPU while they hold the lock, the CPU spins
on it forever. Closing a MOST receive device while data is streaming is
enough:

  WARNING: inconsistent lock state
  inconsistent {IN-SOFTIRQ-W} -> {SOFTIRQ-ON-W} usage.
  dd/296 [HC0[0]:SC0[0]:HE1:SE1] takes:
  ff1100010e547068 (&c->unlink){+.?.}-{3:3}, at: comp_close+0x65/0x230
  {IN-SOFTIRQ-W} state was registered at:
    lock_acquire+0xef/0x290
    _raw_spin_lock+0x2c/0x40
    comp_rx_completion+0x17c/0x250
    most_read_completion+0x131/0x360
    hdm_read_completion+0x7a0/0xc80
    __usb_hcd_giveback_urb+0x223/0x370
    dummy_timer+0xb57/0x3d10
    __hrtimer_run_queues+0x474/0x940
    hrtimer_run_softirq+0x186/0x440
    handle_softirqs+0x263/0x810
  [...]
  Call Trace:
   <TASK>
   dump_stack_lvl+0x54/0x70
   print_usage_bug+0x26b/0x280
   mark_lock_irq+0x3ce/0x3e0
   mark_lock+0x10e/0x130
   __lock_acquire+0x941/0x2930
   lock_acquire+0xef/0x290
   _raw_spin_lock+0x2c/0x40
   comp_close+0x65/0x230
   __fput+0x309/0x780
   fput_close_sync+0x91/0x110
   filp_close_sync+0x18/0x30
   put_files_struct+0x25a/0x290
   do_exit+0x55a/0x1b80
   do_group_exit+0x19e/0x250
   get_signal+0xe79/0xf10

Use spin_lock_irq() in comp_close() and comp_disconnect_channel(), which
run in process context, and spin_lock_irqsave() in the completion.

Found while reading the code around a lockdep report from slockdep.

Fixes: fa96b8ed9cc5 ("staging: most: fix race conditions")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/most/most_cdev.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/most/most_cdev.c b/drivers/most/most_cdev.c
index 5df508d8d60ad..9dc72c2646f4d 100644
--- a/drivers/most/most_cdev.c
+++ b/drivers/most/most_cdev.c
@@ -162,9 +162,9 @@ static int comp_close(struct inode *inode, struct file *filp)
 	struct comp_channel *c = to_channel(inode->i_cdev);
 
 	mutex_lock(&c->io_mutex);
-	spin_lock(&c->unlink);
+	spin_lock_irq(&c->unlink);
 	c->access_ref = 0;
-	spin_unlock(&c->unlink);
+	spin_unlock_irq(&c->unlink);
 	if (c->dev) {
 		stop_channel(c);
 		mutex_unlock(&c->io_mutex);
@@ -329,9 +329,9 @@ static int comp_disconnect_channel(struct most_interface *iface, int channel_id)
 		return -EINVAL;
 
 	mutex_lock(&c->io_mutex);
-	spin_lock(&c->unlink);
+	spin_lock_irq(&c->unlink);
 	c->dev = NULL;
-	spin_unlock(&c->unlink);
+	spin_unlock_irq(&c->unlink);
 	destroy_cdev(c);
 	if (c->access_ref) {
 		stop_channel(c);
@@ -354,6 +354,7 @@ static int comp_disconnect_channel(struct most_interface *iface, int channel_id)
 static int comp_rx_completion(struct mbo *mbo)
 {
 	struct comp_channel *c;
+	unsigned long flags;
 
 	if (!mbo)
 		return -EINVAL;
@@ -362,13 +363,13 @@ static int comp_rx_completion(struct mbo *mbo)
 	if (!c)
 		return -EINVAL;
 
-	spin_lock(&c->unlink);
+	spin_lock_irqsave(&c->unlink, flags);
 	if (!c->access_ref || !c->dev) {
-		spin_unlock(&c->unlink);
+		spin_unlock_irqrestore(&c->unlink, flags);
 		return -ENODEV;
 	}
 	kfifo_in(&c->fifo, &mbo, 1);
-	spin_unlock(&c->unlink);
+	spin_unlock_irqrestore(&c->unlink, flags);
 #ifdef DEBUG_MESG
 	if (kfifo_is_full(&c->fifo))
 		dev_warn(c->dev, "Fifo is full\n");
-- 
2.53.0

