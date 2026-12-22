Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929316;
	b=gkMYg74jZ2ALjkf5iN5H+H6tPiyFi6GLLyA1PFiEZAOc1MFWW3YV+WvJwrC/2qrqcWps
	 8dh7uGXhgOtfUIHcqQXTuAcquWvLbu8pakG19jVubI8IsiAReUa/++SGVZkMO4jxZn9RO
	 iRKxc204V1PeekFT39vFeQhfdVPwq834LfEmQe1lPkN1zcpkvC0Dn5xgb3mGp5ke4Bn4y
	 VBjMCWOC/DTc2+YfRiGJTSL+OfHT4t+ozTJzUOHJ/hBBKv6tBMIAW8EgZsB9vDlczuGI5
	 C9ceYx5iyrFakZwh0u3Xj+bxX2DON3Z3AXOxPtD7VUJpbX6+ucH26D7N9lX8HBVJJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=89Y8jGp24RSR8NBdqblQmiFrM8p5R7U67VzAlFoZjRA=;
	b=BZc/bl/GE76vmjR6fNyWq209mXQbAzxZpyQKnaIjMAommbZ8Jy/aWiOqBPjS3OdUcsqx
	 hHycS+LL7pljlcUSF+d7E/CQJ4em4yR0dffSMH+msGAlU3JLR4LilrGiFaU9hq8or3PAD
	 fMzs/ejCeHsMJlH3HwcExGTcPM1CuVDbW4VSEOeM1j9XHRzHMtYSOdp1dGfH6XzLSsTaD
	 nMOhTSACrZqDsNF7rEiDwOyRVVb6cvy8W2RomtfHKKJQYLDMieDsIryTQkfX9VYxfN7V2
	 odPwuj05FrO1zlSU3B3fHs8mWKb6ySmC6s/kW/h7FW+or8ZDgjf6DrW6Jy5yz0F+lEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqpLAzgP;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8844F606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8844F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqpLAzgP
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f596345d15so3341405ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929316; x=1798534116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89Y8jGp24RSR8NBdqblQmiFrM8p5R7U67VzAlFoZjRA=;
        b=DqpLAzgPRZUS2PkerNV/82CxdigsUGY8pZ5WSmiPGbSwU6JUrjbY7v1+X2DWPEZKqk
         RqViXCqIVZYL84xywRWRmBKfYHcSZc7kWsz/kcYVkLnm/88KwedVsAKPYA1XJPJe6VrA
         jOW2YYIB0be5rl1eqRqD31GzY3k46dKKKuxKA/+aXoHUOQNUZqNmPH+hlOxSwICspu/c
         D6wpNOYF0tCiUKqnirlz7CO+OASKi4Lu4fVEwafGSt3/lSX7KxW52+oA9ZRFAtethAyg
         JCLRFdmB6WYGWWzGh1TWdPj9CdcEHMDJ61264ybLvwOJuJd9asM1GtfF8KEtd6H3adqE
         zMPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929316; x=1798534116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=89Y8jGp24RSR8NBdqblQmiFrM8p5R7U67VzAlFoZjRA=;
        b=F4VtRRGMsbtDsiGZGEopwLugB9FBwCnvPcKyWbMKlqc8HfxUToi4c9kpF22hzl/9Hi
         kkslL4URtnvvoyZUKSuxQlkUGQOVVHot/McAb7hNDmzog6ogDJvxBxXLpmnpi0gq7GrI
         MfDnyvByXJmkaAqOWl6KsNd5ksl+qqGhgh2TgZXItSM8fTvjpIkNo+J4ZGhvWbX5uj95
         7z85rhNmES5AJGiFVxu04AuZ3Iblzbre4BJfORwE813IBusC+pyT9l7B/ZNnpsS012Uy
         RWC0NtZkGUnIwtyK/FT2CZimgXaVatCI/iC7zt6Yw/Zf/a5mxnNh0zwy6E3KZo7beLG3
         XlEg==
X-Forwarded-Encrypted: i=1; AL+hErF8+RBjUzUntMfPozhvAnxKVEU13ZtrF4+BSnrdJLVraHXLcRHjEIrAdQP/puwAwmPdc79yX96bPlWwEcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1weefn28on0YV2c+Rt5DnWmyJqg+f0NOinRyZBgFKmBiTyvbD
	PO+jDxSsBgj5dilj9oThoL6Ds7pS3ElwjeNhSODa9DyYaYy78extVykn
X-Gm-Gg: AZFdTZfJP3G2/rHePEHbbJEYlaRtJ+1ISL2OhqUNwsLTy1ft+qZBI1ZyyvTfb6pcLKM
	ORY3KAx9V+crvOEravEyp0muKSl1gXuke3qRVbwZPbX3JgnQp4oDqftgobqcmyJ+E5vVgEbv3kF
	0s33K3drSKQRUiqbUURCnSnk2Rn2ONBMvzCsnB9YMozPm2xzDv4Sc/UrJf3DmVje1mdyt8nil19
	WRC42CspkAersO1LPIWKWpXrTdIDoO0L3GBEBlxvzDyZwq8qj0iEsaJTwUgJHUYY9S7Z6kFuNhf
	A8iy06qVfwvp4mR2QevxklgRO/K6MGILADDpA3OTPQCfL61sSoRG9yPQ7hqelIStTQyFTx+AzwK
	4U/54meXGgguKwAJIvcscxhuMl9EEGwF1mMbP2R/zUBrl+x6R9EYu7Rcy/Lc/2oUnuMstnOrClO
	2xU31a10/aSLtUY14VWKcgNFoZyPB41mEjblEurLdH183QIO/00lsZXQDtgGQ+D+9z3UKbTXQb1
	DpSpkmGct5FJ8ss9kHoNu7nNXDNQvXOJbTpK35/XZSJHPSYr8S0JqS5N00Nkikj0iwAed9pwuz1
	un1s8W65Z5rReSg9REKtqn0kZi9oAoPf5LGKtx1kIKtjROO14CSPV4XFfoABNfKQZ5PL8FRSydy
	PCJipQI3Ss92blbyyyDlfs9Iy630RhXOz8dJwn1/eZ5sqhVEMwnYH1A31nYhYjX1PDiv0
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr12967905ad.24.1797929315715;
        Tue, 22 Dec 2026 00:48:35 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm49963965ad.58.2026.12.22.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 3/3] net: usb: usbnet: terminate URBs and drain work before unbind on disconnect
Date: Tue, 22 Dec 2026 16:48:16 +0800
Message-Id: <20261222084816.1993819-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222084816.1993819-1-shunsheng1218@gmail.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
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

Several teardown gaps remain in usbnet_disconnect() and
usbnet_terminate_urbs():

1. For FLAG_AVOID_UNLINK_URBS drivers (aqc111), a normal usbnet_stop()
   skips usbnet_terminate_urbs() and cancels dev->bh_work, leaving active
   RX/TX URBs and possibly completed skbs on dev->done while the interface
   is down.  On disconnect (whether up or already down), those URBs and
   queued skbs must be terminated and drained before unregistration and
   free_netdev().  Because defer_bh() only queues dev->bh_work on the
   0-to-1 dev->done.qlen transition, waiting on dev->done after an earlier
   usbnet_stop() cancelled bh_work can hang forever unless
   usbnet_terminate_urbs() kicks dev->bh_work when dev->done is non-empty.
2. usbnet_disconnect() calls usb_kill_urb(dev->interrupt) only after
   ->unbind().  In two-interface CDC drivers where the status endpoint
   lives on the control interface, unbinding the data interface first only
   disables the data interface's endpoints in usb_unbind_interface(), so
   dev->interrupt can still deliver ->status() callbacks concurrently with
   ->unbind().
3. usbnet_disconnect() only cancels dev->kevent once without cancelling
   dev->delay or dev->bh_work, and without repeating
   cancel_work_sync(&dev->bh_work) after cancel_work_sync(&dev->kevent)
   (usbnet_deferred_kevent() can still queue dev->bh_work if it passed the
   !usbnet_going_away() check before disconnect started).  Similarly,
   subdriver workers stopped only inside ->unbind() (such as
   sierra_net_kevent or phylink callbacks in asix) can call
   usbnet_link_change() -> usbnet_defer_kevent() if they passed
   !usbnet_going_away() right before disconnect began, and paused RX skbs
   on dev->rxq_pause are not purged on a down-state disconnect.

Close these disconnect teardown gaps:
- In usbnet_terminate_urbs(), kick dev->bh_work if dev->done is non-empty
  before wait_skb_queue_empty(&dev->done).
- In usbnet_stop(), set terminate_urbs when usbnet_going_away(dev) is set
  even for FLAG_AVOID_UNLINK_URBS (evaluating the boolean once so
  usbnet_terminate_urbs() and netdev_reset_queue() stay paired without a
  TOCTOU race against concurrent disconnect), and update the
  FLAG_AVOID_UNLINK_URBS comment in include/linux/usb/usbnet.h.
- In usbnet_disconnect():
  - Under rtnl_lock(), call netif_device_detach(net) (clearing
    __LINK_STATE_PRESENT so concurrent opens fail with -ENODEV and RX
    refill stops), call usbnet_terminate_urbs(dev) when
    !netif_running(net), and call unregister_netdevice(net).
  - Kill dev->interrupt before ->unbind(), then drain dev->delay,
    dev->bh_work, dev->kevent, and dev->bh_work again, and purge
    dev->rxq_pause via usbnet_purge_paused_rxq(dev).
  - After ->unbind(), cancel dev->kevent and dev->bh_work once more to
    drain any work queued by a subdriver worker racing with
    usbnet_mark_going_away() before ->unbind() stopped it.

Found by code inspection with AI assistance (with the dev->done kick and
repeated bh_work cancel reported by Sashiko AI review on v1) and verified
in QEMU over dummy_hcd (KASAN + lockdep + DEBUG_OBJECTS; no physical USB
Ethernet hardware tested).

Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/usb/usbnet.c   | 25 ++++++++++++++++++++++---
 include/linux/usb/usbnet.h |  3 ++-
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 8b862e9913..406d873288 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -22,6 +22,7 @@
 #include <linux/init.h>
 #include <linux/bitops.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ctype.h>
 #include <linux/ethtool.h>
@@ -838,6 +839,8 @@ static void usbnet_terminate_urbs(struct usbnet *dev)
 	/* maybe wait for deletions to finish. */
 	wait_skb_queue_empty(&dev->rxq);
 	wait_skb_queue_empty(&dev->txq);
+	if (!skb_queue_empty_lockless(&dev->done))
+		queue_work(system_bh_wq, &dev->bh_work);
 	wait_skb_queue_empty(&dev->done);
 	netif_dbg(dev, ifdown, dev->net,
 		  "waited for %d urb completions\n", temp);
@@ -874,7 +877,8 @@ int usbnet_stop(struct net_device *net)
 				   info->description);
 	}
 
-	terminate_urbs = !(info->flags & FLAG_AVOID_UNLINK_URBS);
+	terminate_urbs = !(info->flags & FLAG_AVOID_UNLINK_URBS) ||
+			 usbnet_going_away(dev);
 	if (terminate_urbs)
 		usbnet_terminate_urbs(dev);
 
@@ -1720,9 +1724,20 @@ void usbnet_disconnect(struct usb_interface *intf)
 		   dev->driver_info->description);
 
 	net = dev->net;
-	unregister_netdev(net);
 
+	rtnl_lock();
+	netif_device_detach(net);
+	if (!netif_running(net))
+		usbnet_terminate_urbs(dev);
+	unregister_netdevice(net);
+	rtnl_unlock();
+
+	usb_kill_urb(dev->interrupt);
+
+	timer_delete_sync(&dev->delay);
+	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
+	cancel_work_sync(&dev->bh_work);
 
 	while ((urb = usb_get_from_anchor(&dev->deferred))) {
 		dev_kfree_skb(urb->context);
@@ -1730,10 +1745,14 @@ void usbnet_disconnect(struct usb_interface *intf)
 		usb_free_urb(urb);
 	}
 
+	usbnet_purge_paused_rxq(dev);
+
 	if (dev->driver_info->unbind)
 		dev->driver_info->unbind(dev, intf);
 
-	usb_kill_urb(dev->interrupt);
+	cancel_work_sync(&dev->kevent);
+	cancel_work_sync(&dev->bh_work);
+
 	usb_free_urb(dev->interrupt);
 	kfree(dev->padding_pkt);
 
diff --git a/include/linux/usb/usbnet.h b/include/linux/usb/usbnet.h
index bbf799ccf3..47fb29a9ba 100644
--- a/include/linux/usb/usbnet.h
+++ b/include/linux/usb/usbnet.h
@@ -117,7 +117,8 @@ struct driver_info {
 
 #define FLAG_FRAMING_AX 0x0040		/* AX88772/178 packets */
 #define FLAG_WLAN	0x0080		/* use "wlan%d" names */
-#define FLAG_AVOID_UNLINK_URBS 0x0100	/* don't unlink urbs at usbnet_stop() */
+/* don't unlink urbs on normal usbnet_stop(); still unlinked on disconnect */
+#define FLAG_AVOID_UNLINK_URBS 0x0100
 #define FLAG_SEND_ZLP	0x0200		/* hw requires ZLPs are sent */
 #define FLAG_WWAN	0x0400		/* use "wwan%d" names */
 
-- 
2.43.0

