Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317984;
	b=39UmArvoSJrqVnwa6oI5artNUt10K7C30UpbnLCtXbb8PhjF4mUZcAq5JpBVbc4HLAA7
	 3FaKX2ccA4cclnClY/p2N8kfQixXjEIGCWZh4qzqeQPElX5wbHTKy4Qo/cY7wkoFpXO9a
	 GhstfXRiYoVZ6Qs9x7rrfM5R6DXsrOk13x1ldsw/DJADben5uAYp9TIuA9VoybZe78deg
	 BMQC2696vT/xMztSj+crsRBtEqYefX87b/NJsNOMmQagFNKW+wVZpr9NGRyMjCLYyI/p0
	 RJ9El6wViJSjCjuuVO96TbN9ZddpgHWe4nEDEOvc2gt6/YJfc8WxFkm+8fnQLelE2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9hjuqTt8wKlT7FAkNDjXkCtpnfwOeRnBoNtNd1KMJy0=;
	b=m09NV7cehzE5z1teej0+fvZmypbfxJ5yLHnUC2/GtwduEwZrfrYrd7rPjPZRjMbrRt+p
	 lYjiO06t4Ubk0Yhf/O9oH0z5uBO+4shePbzhqk08MMkulKuvPQlcAeCsN6dPriIMa5X03
	 HlOAK8PNUnW4j4BnEmtHWfjDRqlPqaWSRT4nSo5s9X2w8YyiOEN/aRd0zgrbQFr849fVB
	 fhstVVP14F8YFzTe41QXlzI1ikbBqqDEBf69Qj6ehB6Rs4u99V7L9GJNF3LjqRrAPiKPA
	 EwhhI9iNdXKCYWKZfSnG4Ryf0SQU5ZUZrEyh5czRQNR9a5LKccAgrd7PUek+Ppnzg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEqXwavC;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B230606A32A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B230606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEqXwavC
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681e5bf3614so3719282d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317983; x=1798922783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hjuqTt8wKlT7FAkNDjXkCtpnfwOeRnBoNtNd1KMJy0=;
        b=qEqXwavC6Ohr03zOVCLb37JztRBl/GQLf8hp4mYUTsY+KnjQfMzvT5DA50fziQNx1j
         3UsmCgd130tB5bfEiPpiYb5W/QWOEHD9GRhppXz3CA3O8ojJatAvhu4tTgVBeyNr0R1m
         AFqgPXhEua0v2yfoWioaEBSRzpYPjXam/we5GY1SKAe5ZxXeTF3jfGiYsJCBzoq5cviP
         EAD2xNT7Bkpu193Q96iQBSq+ltQTtP23bJ/VIIi8CDBsIqG7wlfpebJE9dZtmNcki9Hh
         DG+jy0cFuI7QfyiuavkoJR29HcxBcS/fJFg805cYcDBGIUSCJvY412cU1nySmDpqg+ZP
         IwTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317983; x=1798922783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hjuqTt8wKlT7FAkNDjXkCtpnfwOeRnBoNtNd1KMJy0=;
        b=ev20wLX2r2thwYnM6O0DMCDyli5TSE+YNyU6fw6cUJq/1TXvTnJAE29D2oVBvBOwPq
         egMnE6Z0Dbo1GEAzy0N9RordnUEUMTb6MREGDvdH4ytSq8/QugdLCG3gTHH1HOrzxUm/
         hogqu6v6z2yXzA6leCAyb40dPAJKdnLT4XeyxVHfwXdHNnJLuzMzjXBr3sQ22+kXKC99
         L6qPP3BqAZz9zr+Liw7+xKe4HcyLUMXa4yjOWtHSCDphWNQrykqaPmjD7y351o24qYJD
         BQCQpNlNNUHCDO3adNHCzAr2GutmnA+Mq6kK2hDQj0aQmcSKK4pt5Kz8r7ocVYxqsGu8
         NJ1w==
X-Forwarded-Encrypted: i=1; AL+hErE02sKzXR1l/LfGmrG5SKRB8GqcxXhrI9WPSKlg9QCoYllEFXLNeElhcm8mqhLKXb4YPoDymB4zoIMv6hY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIMzOOtLkalenjqZFNZLLZUpoVjUCsnnK4bozHceO53WrINyjG
	9GAqOHppFH6y1oXPrKxXgKWF6wS1Jmizrtj+eVbWAgyihen8j2GoJGzJB08PBTUkKgf0vQ==
X-Gm-Gg: AZFdTZc8Alb1v/HWxAqzhV9/3cX3Qa+wJNBwV/Dk3L5yqVphBKQrF79VWKaiHOOPesj
	sCXqsGUCPGM0KxHC2NT17zjv/G6u0rC1WMq4535jGRuVtBeUwALGw2GOhO5tA79zac+qdjltaAh
	GUK9Rh19HfYz+c7dPsq1mrTszT0/IOTqXz+uKMRVfaaXEkWJ9e3xHQ3L65xMFdPnMEm52Z+SNX0
	c5GinRNlg1E8LeRrdARS52uwMo/Wtbnw28vm3kTWEJqw0tVr6X2MwPC0kjWxp+4m8lztt/HX40M
	6GELkPETrkrzEHUxs002uvLZbddfMWHeD3RfTZumxMgK/hUw9R/dsOcqWFV0z8TzzDSUiazX1wW
	EdZKmq3HzpEuMfnkzKma57uKmL2v/5Iu6wMen+YMlBIoO/eyI9DPgJwKzzXkqYZoXfwGJ5KlYoD
	/dcSySJxG+xARjwKsre9lfIryLvDfSQ4+R73Zq+bw6CIJzGReQ5cMdg6U2+p20uWUiSo+l7L77e
	f7zzWDbh6Uk06KKdfe1LP4OwCCjulIpuIaAk255vWwJ8yq3JBv8VmFkz096ScxvIr0KakaHB1W7
	2a5ScxML78gQ+W6uR2StnyPsW5GmOjR61GJVHf1JqTY8ie4Y+BsEeH4zWF8tBCBPlw==
X-Received: by 2002:a05:690e:4814:b0:680:57fb:609d with SMTP id 956f58d0204a3-6820eb2cc94mr2825211d50.50.1798317983163;
        Sat, 26 Dec 2026 12:46:23 -0800 (PST)
Received: from beelink ([187.13.208.246])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm10046712d50.10.2026.12.26.12.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:46:22 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] aoe: hold d->lock while aoedev_downdev() tears down the frame lists
Date: Sat, 26 Dec 2026 17:46:08 -0300
Message-ID: <20261226204609.1336984-2-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204609.1336984-1-qwe.aldo@gmail.com>
References: <20261226204609.1336984-1-qwe.aldo@gmail.com>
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

The retransmit timer used to call aoedev_downdev() with d->lock held.
Commit cffc873d68ab ("aoe: defer rexmit timer downdev work to
workqueue") moved that call to the device work item so that it may
sleep in blk_mq_freeze_queue(), and since then the function only takes
d->lock to clear DEVFL_UP and DEVFL_DEAD. It drops the lock before it
walks d->factive[], d->rexmitq, d->targets[] and d->rq_list, and
downdev_frame() puts every frame back on t->ffree through
aoe_freetframe().

The I/O paths touch those lists under d->lock, and nothing stops them
from running at the same time. A response that arrives while a device
that timed out is being taken down is still processed:
aoecmd_ata_rsp() looks the frame up with getframe() or
getframe_deferred(), unlinks it and calls aoecmd_work(), which takes
requests from d->rq_list; ktiocomplete() returns frames to t->ffree;
aoecmd_cfg_rsp() may reallocate d->targets through grow_targets(); and
the retransmit timer moves frames between the same lists.

With a target that stops answering while I/O is in flight and then
answers again, so that late responses meet the aoe_deadsecs timeout,
a KASAN kernel with CONFIG_DEBUG_LIST reports:

  list_add corruption. next->prev should be prev (ffff88800b35a010),
  but was ffff888003164500. (next=ffff888003164200).
  WARNING: lib/list_debug.c:29 at
  __list_add_valid_or_report+0xef/0x200, CPU#2: aoe_ktio0/128
  CPU: 2 UID: 0 PID: 128 Comm: aoe_ktio0 Not tainted 7.4.0+ #1 PREEMPTLAZY
  RIP: 0010:__list_add_valid_or_report+0xf6/0x200
  Call Trace:
   <TASK>
   aoe_freetframe+0xf3/0x1e0
   ktio+0x8da/0x1c90
   kthread+0x1b1/0x3b0
   ret_from_fork+0x3cf/0x820
   ret_from_fork_asm+0x1a/0x30
   </TASK>

Here ktiocomplete() and downdev_frame() add to t->ffree at the same
time. The walk in aoedev_downdev() can also go wrong itself when the
receive path moves the frame that it has cached as the next entry:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  Workqueue: aoe_wq aoecmd_sleepwork
  RIP: 0010:aoe_freetframe+0xd7/0x1e0
  Call Trace:
   <TASK>
   aoedev_downdev+0x206/0xcf0
   aoecmd_sleepwork+0x1b5/0x260
   process_one_work+0x917/0x1790
   worker_thread+0x62f/0x1020
   kthread+0x382/0x4a0

The second report needed a delay added inside the list walk to trigger
quickly; the first one came from an unmodified kernel.

Keep d->lock held across the whole list teardown, as the timer path
did before that commit, and release it before the part that sleeps.
The call from flush() gets the same protection.

Fixes: cffc873d68ab ("aoe: defer rexmit timer downdev work to workqueue")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
Testing (QEMU, base a79543c10b20, KASAN, PROVE_LOCKING, DEBUG_LIST; a
user space AoE target on a veth pair that stops answering under I/O and
then answers again):
 - unmodified kernel: the list_add corruption above in 1 of 5 runs,
   35 seconds into that run; the other four ran for 300 to 600 seconds
   without a report.
 - with mdelay(5) per frame added to the walk in aoedev_downdev(): the
   general protection fault above within 6 seconds.
 - with this patch: 2400 seconds without the delay (723 device-down
   events) and 902 seconds with it (248 events), no report and lockdep
   stays quiet.
Not tested: real hardware or a real AoE target.

 drivers/block/aoe/aoedev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/aoe/aoedev.c b/drivers/block/aoe/aoedev.c
index 4eb2e68..ff9b576 100644
--- a/drivers/block/aoe/aoedev.c
+++ b/drivers/block/aoe/aoedev.c
@@ -204,7 +204,6 @@ aoedev_downdev(struct aoedev *d)
 
 	spin_lock_irqsave(&d->lock, flags);
 	d->flags &= ~(DEVFL_UP | DEVFL_DEAD);
-	spin_unlock_irqrestore(&d->lock, flags);
 
 	/* clean out active and to-be-retransmitted buffers */
 	for (i = 0; i < NFACTIVE; i++) {
@@ -233,6 +232,7 @@ aoedev_downdev(struct aoedev *d)
 		blk_mq_start_request(rq);
 		blk_mq_end_request(rq, BLK_STS_IOERR);
 	}
+	spin_unlock_irqrestore(&d->lock, flags);
 
 	/* fast fail all pending I/O */
 	if (d->blkq) {
-- 
2.53.0

