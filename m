Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512663;
	b=PojqQJ6uTBBayzjWHfL7JFQn8yynPwajJMkMIq5VCYP5cPx9u55ZkGJxqeHGmkJ+krq+
	 fxEhuWo4CPUfJgX3cpXKYA0B5B5I4QtWa0JPwgN4eoSflcPX8vQqV04v9rnn3rFiSKdff
	 Y74wi0UxXhiDNDuzIcSfm7h2jGg3lsSPZRAZn5h5ashWXW1o0GXwk+vhX8q2naXOEVZbP
	 hha+VCRm4vQ4R5VcapV3FvFPsdALxorr7ZjKBH4baEB6MXJ7hfDwmuGTfamoE9+EXo09p
	 TZfwPGKiVUrTqVTUg5xG2DZXhPKN1afYWpEKoNjhgNSbAGF7JzSfROoVCLKKQgWieyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1gPaas7fOLDZhZnh1QlBQMNCTnZv1kzxHTNgA+MJTM=;
	b=vOd8/3Kh2RFPa2egPViqisvuyXXGca5Wq96KitIi3JUjuLf9UeTcSBQmHw9zYtYxwJ6H
	 JTL2QWQ2n46qdWQEIqjteSVXKuZ5+vO++SqgBvtlZSacjYGsJDy0hTCv7GKYP4mNV3VHp
	 JexVkTHSzIEgRxFTgoEixpnDBnEPTlHnHI52RJvylicY1YkX1G+T2TT5a1lAkJzAmm4oG
	 8lFq4FjTYQnnUHfJ5WXTKR4IHG1wNDO7S1RxGDhmRYdLKQnI89S6WzvXndpEaqeVNvWCh
	 NJ73v+pyvn6rOnGggk9xaVJm7Kyj3QAE2Qh+31Gk7ta/QeQ7DiwStL5c1Q1kItZjM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlLRVNBY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E5E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlLRVNBY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172051F00936;
	Thu, 17 Dec 2026 13:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512662;
	bh=f1gPaas7fOLDZhZnh1QlBQMNCTnZv1kzxHTNgA+MJTM=;
	h=From:To:Cc:Subject:Date;
	b=JlLRVNBYeVTLfEJPSnPqzBm75JaW0zhC931QdhhvqGxk0E1bgEHSi0URT6VVSGRkO
	 lgQF7pJT0nGTjFew97oFledtl+xejusdsbN5GVP+4mIt7vW+pYK+2BNHMobrW7cT6h
	 l1meEfJawUY3R+2gZl64b5UA63wRfBc8qHhXRtjFixeJTG9T+gEDToe3bUlynnRUlV
	 1iOeK81N0oF/lxgyvaZElm8nvyKYTldfgt/z+NOXIEWE3RFYhoszaJbQWAEUwDieWE
	 JmbNX0B0rbERPnBXR6pTO4lX3LoRTorjQqLu52cxgfjs2t7+eSo5jEAoKtvoJY4cbD
	 citl3L3kicMSA==
From: Sasha Levin <sashal@kernel.org>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] most: usb: fix AB-BA deadlock between enqueue thread and clear-halt work
Date: Thu, 17 Dec 2026 08:04:19 -0500
Message-ID: <20261217130421.2741545-1-sashal@kernel.org>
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

The enqueue kthread of a MOST channel holds the channel's nq_mutex while
it calls hdm_enqueue(), which takes the device's io_mutex. wq_clear_halt()
and hdm_suspend() take io_mutex first and then call most_stop_enqueue(),
which takes nq_mutex of the same channel.

A stalled bulk endpoint starts both sides at once: the URB completes
with -EPIPE, the completion handler schedules the clear-halt work, and
on a receive channel the core puts the buffer back on the channel's
queue and wakes the enqueue thread. If the thread holds nq_mutex and is
about to take io_mutex when the work takes io_mutex, the work blocks on
nq_mutex and the thread on io_mutex. The channel stops for good and a
system workqueue worker hangs. A system suspend that catches the thread
in hdm_enqueue() hangs the same way.

With a device that stalls its bulk IN endpoint while a cdev receive
channel streams, the first stall gives:

  WARNING: possible circular locking dependency detected
  kworker/6:1/90 is trying to acquire lock:
  ff110001015fd658 (&c->nq_mutex){+.+.}-{4:4}, at: most_stop_enqueue+0x6f/0xc0

  but task is already holding lock:
  ff110001030bd950 (&mdev->io_mutex){+.+.}-{4:4}, at: wq_clear_halt+0x85/0x360

  which lock already depends on the new lock.

  the existing dependency chain (in reverse order) is:

  -> #1 (&mdev->io_mutex){+.+.}-{4:4}:
         __mutex_lock+0x100/0x1450
         hdm_enqueue+0xca/0xcb0
         hdm_enqueue_thread+0x417/0x650
         kthread+0x316/0x3e0
         ret_from_fork+0x266/0x570
         ret_from_fork_asm+0x1a/0x30

  -> #0 (&c->nq_mutex){+.+.}-{4:4}:
         __lock_acquire+0x156b/0x2930
         lock_acquire+0xef/0x290
         __mutex_lock+0x100/0x1450
         most_stop_enqueue+0x6f/0xc0
         wq_clear_halt+0x98/0x360
         process_scheduled_works+0x90f/0x1130
         worker_thread+0x859/0xce0
         kthread+0x316/0x3e0
         ret_from_fork+0x266/0x570
         ret_from_fork_asm+0x1a/0x30

and the stream stops for good, with the worker blocked in
most_stop_enqueue(), the hdm_fifo thread in hdm_enqueue(), and the
reader in kthread_stop() when it closes the device.

Call most_stop_enqueue() and most_resume_enqueue() outside io_mutex.
most_stop_enqueue() still waits for an enqueue in progress through
nq_mutex and keeps the thread from submitting more URBs, so the anchored
URBs are killed afterwards under io_mutex as before.

Found with slockdep.

Fixes: c06b99e002d0 ("staging: most: usb: fix usb_disconnect race condition")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/most/most_usb.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/most/most_usb.c b/drivers/most/most_usb.c
index 6437733afee05..3a1b32553ca1d 100644
--- a/drivers/most/most_usb.c
+++ b/drivers/most/most_usb.c
@@ -734,8 +734,8 @@ static void wq_clear_halt(struct work_struct *wq_obj)
 	int snd_pipe;
 	int peer;
 
-	mutex_lock(&mdev->io_mutex);
 	most_stop_enqueue(&mdev->iface, channel);
+	mutex_lock(&mdev->io_mutex);
 	usb_kill_anchored_urbs(&mdev->busy_urbs[channel]);
 	if (usb_clear_halt(mdev->usb_device, pipe))
 		dev_warn(&mdev->usb_device->dev, "Failed to reset endpoint.\n");
@@ -759,8 +759,8 @@ static void wq_clear_halt(struct work_struct *wq_obj)
 		usb_clear_halt(mdev->usb_device, snd_pipe);
 	}
 	mdev->is_channel_healthy[channel] = true;
-	most_resume_enqueue(&mdev->iface, channel);
 	mutex_unlock(&mdev->io_mutex);
+	most_resume_enqueue(&mdev->iface, channel);
 }
 
 /*
@@ -1126,11 +1126,12 @@ static int hdm_suspend(struct usb_interface *interface, pm_message_t message)
 	struct most_dev *mdev = usb_get_intfdata(interface);
 	int i;
 
-	mutex_lock(&mdev->io_mutex);
-	for (i = 0; i < mdev->iface.num_channels; i++) {
+	for (i = 0; i < mdev->iface.num_channels; i++)
 		most_stop_enqueue(&mdev->iface, i);
+
+	mutex_lock(&mdev->io_mutex);
+	for (i = 0; i < mdev->iface.num_channels; i++)
 		usb_kill_anchored_urbs(&mdev->busy_urbs[i]);
-	}
 	mutex_unlock(&mdev->io_mutex);
 	return 0;
 }
@@ -1140,10 +1141,8 @@ static int hdm_resume(struct usb_interface *interface)
 	struct most_dev *mdev = usb_get_intfdata(interface);
 	int i;
 
-	mutex_lock(&mdev->io_mutex);
 	for (i = 0; i < mdev->iface.num_channels; i++)
 		most_resume_enqueue(&mdev->iface, i);
-	mutex_unlock(&mdev->io_mutex);
 	return 0;
 }
 
-- 
2.53.0

