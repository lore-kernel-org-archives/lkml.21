Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323752;
	b=z7/txn4gGi36JsWb/G/+Qzf+sNdYk4i+fBkfutYYqahakaGXlLUTqkgNlEt+CDtWB9JB
	 MdUnQTNSeANlKQ7s1IyAv3s8uOZR1stBSm+bBNOjrLQlaVKSAIf5CcfTJjIX7mmS7E6kA
	 fTZl1DoYvVS9uRgaLuKUBLKVyCBhcHjCVR5ztzIerILctvEjR5zEPuHVZB5vSyMETQSz+
	 EKqd0Me1XoBAkChxJEI9nmfFgtch9SaRCMV/WSFwuQKCkTGNH3CbmhG8fRorciC1Ndj9B
	 cgIye2MRIyFSysQZIDThyWaPTgryvTey0uC0BbIeOJg837SUW0FbGVdogb7DW6lQGEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSJtBruSQlsWTIRgGxKJfHKXRz1z+OBEVIP+9cMhKDc=;
	b=oIc0M92nWMcBO/0KFBEEu9VmWquGWMmBf7Uav0cCZKFT9hRwj0hIRdp+gKQvVpIqrkXY
	 /K0enJUJa8irvCGWfNoiYIr1N5ocaNWcRExDHdi+IRRu7czp3e+Wgru5tT65M77TECtQ0
	 eQRu+3kUSBcDAKLBsVDF4CP6JNn+2AulRURIvFBA1RcIurzaqjSqFGwLLNX69Gd3e9fMT
	 +t87xmoSvX/cLKxjmU7+ffX4UsbHLDOhAZrz2hSFS/P3I0bH+aBpQNSdiY6fgcPrMPvBc
	 WFGENf658UJnn6fRN8CZgPbqaS9wB0L6IqMtpIu3XBR6T8Yyd+6qe3odHVggiN6tW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4XeUaG8;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD15606A32A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD15606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4XeUaG8
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b92735a6a5so28863807b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323751; x=1798928551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSJtBruSQlsWTIRgGxKJfHKXRz1z+OBEVIP+9cMhKDc=;
        b=F4XeUaG835m2f11jWP6m3J9qRzKSrpu0CUys9YYlWOfT+6cs5WWjDR18+SY0MR1XgI
         FEAO3Ux/w7PrQJxVSccReJV8LGKobwJO82XSPi1mlZLvSYxoLDAPp/vXepCQ+KsVXJhs
         5snbArYTfEdSM4LqziZUPta+N2MrtEXSwj2D/PWBNw7cIwVd4SbMnftSlqjHHCZKvNdi
         dUA+LmdtnpOxToc5ayLXQiLC5KHD5HNNmDP8azUOqwsP+87b9AhgQrY5x4jVaLAtQhNN
         ikE+gIElZi7pd3FFs9I2XCNOtLXwMfs7QCKxmzTRGOx2raItlgOiHJsqW+oUUs4x4Z24
         pQ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323751; x=1798928551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSJtBruSQlsWTIRgGxKJfHKXRz1z+OBEVIP+9cMhKDc=;
        b=rdXLPQpxD7PEZJMUSLUVMHPlsnG0OYiwseBND7ZeVPqnEJDJS3wjMTdZtsu8vHrL59
         Aqs3eCtcf/RG7xZkSg1YdxpPZD8tfb/E1jxSvnZ5wznUajpiyIsNrDbk05rxR5tkWE/T
         tp8tMFo0/i1U2plNfvEzeqExnYhXYODXjWAK8uK006XiVjBdWsL/VWu4OCRWPwjWTyF3
         qg5KqpVaUlpyWb9+L+eZqZWL20knvTAwEwlWmOmUcHUMpBObKrlPPODLtN0q/HAUOpRo
         9UHq/ym6lw0UeJqsYuRLz/4KPw/ylrEl/P0xJ4xHvTJ4fWbiuHQpwyKiecV2CEQEfXUo
         W8qw==
X-Forwarded-Encrypted: i=1; AL+hErEjZcqvlHT37Qd0a9cC22mcIYsnSyRB9SBe0AyP45XNvHdzo89iNIAWXMZ/5uauYqPcV5yUwHXnFwOPPQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtqlAVyYKQ0HetlpMBQ6Q3pAtctiIpJGCzQNW6jiHb5flof8yY
	TG7lBKPWPR+h4qaLrD5dGFfZt/Y+dRJF/GDlx7Ti6gVQNiP439V+//EE
X-Gm-Gg: AZFdTZe6DKEED1Elu30YLh9kcwwBP6ZN+NNQ/Hd52KKI/gw2pTj+l0BBJt/CDoVsPuz
	qXk88ZIgbIeTgF75KRAodJOvHdSDyHHvDWJatQZ3XGnPO+waMf0MtVRcS6ibHEMeRRPhKzKot6R
	NgDWiqIt1IfRSvPOJSnIY+cxi0ufHGAPp6Dj8qq4tX1AIa6fEiOY8c/FVg/hlmdPB925YzlEkIy
	9tbVFjX4QXwdXg91GqowApEwIEtnYpaDVhxDLIVsZg7iZaga3QvfxZydclMxQAS9vl2KHs5O9Dj
	X8z75pqIVieVP3SOSfwnzFhLFcjo2X0XRSg1BMW36CNa3vCDpYaNb9z+QQEI6rxTgoVQM78uSm1
	pOo9vwU0iRB8kY4f/uoGXeKHuXaxp2O7y2ziA8gUfKr+PhIsYR0XGcR1nlJa3svGPCDAE597/Yq
	l3MqA0AT9KfVIkKum0iCN8h3P5mRS2tNlodCEeCDvSyf5mv3TM8YB55jVg40R76D2d5uZbIpiRY
	goDy/3qwbTgr6y4jqi6VkEo6PYDjsvLhElAqY/oVeS913JHOrMFeU2qICYEa1XPaKCSaXQsPHGC
	9rs8Rs92IwW2GpUUmc0n+C9s013sFBQYyjzcqcFSNQbvpG9fo9c0g9UAJ7Mvmf3zeA==
X-Received: by 2002:a05:690c:a404:20b0:8b5:6873:5294 with SMTP id 00721157ae682-8b91909aa25mr36840227b3.6.1798323751445;
        Sat, 26 Dec 2026 14:22:31 -0800 (PST)
Received: from beelink ([187.13.210.239])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm105043337b3.35.2026.12.26.14.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:22:31 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] aoe: hold d->lock while aoedev_downdev() tears down the frame lists
Date: Sat, 26 Dec 2026 19:22:22 -0300
Message-ID: <20261226222223.1613814-2-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226222223.1613814-1-qwe.aldo@gmail.com>
References: <20261226222223.1613814-1-qwe.aldo@gmail.com>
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
v2: no change.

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

