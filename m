Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417851;
	b=QNWkH29cxtnNARUF/NYuMdxDw4czg/HXJY6HIRtF89BKzu3lmstWS6vjW032pk5ZEXUZ
	 91rtQQq65b3Pa1kZhrFE7rASfzmkw1XUGHADrlhJJ331F56Zu81hB9UC/I3MIOqAcO0Gw
	 t/V/pHmd6Tvkike4Xludg/QDpJIe8SjulTLKRTkEn7RmVS/nEsjJKZcNk2PwQM2LAslU7
	 uvtiEascQGivjWWsC3TqUmp0iDqXxx5znrHedfz407zZ5WbuePptekBzPhUBiDCjiHY5d
	 ExpXvGzHE5ZFlNNz4xPSr78pCPscLZPtPtvXdiQ8WTQx9PF03F+Ve6PuUcbS9gE0Evw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2KUoeK+rU2dA6FUIbtaaB2vUyJzCRJzZ+og2WYu+pQA=;
	b=ShZQD6Z68ezvKK884KimBLmPc/NYISjxeWlItyyBoqssb1kuVZ+UJwhxr0NGaZQZJulU
	 nhBYzh+zEzGDgC4PmYF4llE21ZplHbOsVc/Q8K7V2FNh+wDkJUaBAH7gtUN/hUyJtbTu5
	 lI3a2JFbzUhWzYXfVsQblpm67zDPgcqGHAFA5hlQIurQlZc8l/ig+OK+A/teAvpZAoRQs
	 1CREQW+MidVrOlME/npORWFqYP6IKipZY10y99B8UbtRNJPmm6Ci51JuTosAvEpm/Px/P
	 qAm4OAxP6pcfeHtNO+4IAqaA13WgpXl0VsC9PAxF1+2yfTcWV0m65Kq8k73ycOlppoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1YZ8eSc;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBD5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1YZ8eSc
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d1aec63541so807482b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417850; x=1798022650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2KUoeK+rU2dA6FUIbtaaB2vUyJzCRJzZ+og2WYu+pQA=;
        b=f1YZ8eScqx/XA5g8vugrfmZKPhZ8wpKJpVAHosAJYMh0LM8WmdYeYxsdzcHXi1ULDo
         vOUVNzOWknmrk091fmma8wSgsA/ShNekUr66U4JOxbMKb7mnbfFJv4a/6HrVmiFQpRvf
         R86MkV46eID1dQIpPMpVsNQ3diTG2CsMwQv+F9Tl2eYUPjEZHcvFOPcxp6OCA//IHB93
         0SlTggN3o/W32jbDZvvK4U6qGvcy+OTMgqNf7mXq5eAZ3yCVLl6pUw0FqkAMU44qgekr
         iRxgyBjLY+d2Ae+82WdIfXIhK7Pl2MolboeJlNrnfkX4e3K/9Bca96TGHpcQa8MuFvt/
         w3ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417850; x=1798022650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2KUoeK+rU2dA6FUIbtaaB2vUyJzCRJzZ+og2WYu+pQA=;
        b=MhnM9sNvGeeHvDyrZWhaWhSiAFAlWeHjvxbyJgDqtvSVlLollOuOBj+5SOmFDAjYaF
         Ctf4UuCpILoX2IS3pQM63Dd7iotpNANHznH+ZF+c/ALsUTorGVjvLvQdIVgYo9cqKEQj
         kXfuQtSZG4jKTYYsH4SRf7ZWqgBRP/kkcqbYoFhITRowKMo4kE6unx/DUnjlRusAVySU
         rFYtFEfGxt5T/N6xteGBGFBKQmNkT518JyqTUSbwAQ9dWPbOQT3z0oVnM9ni86cq9X8s
         YkCJVDBpaDrqGmxP9dqGOqUQMYoSGsHBw4YkRYN52PF3kpUDDZvaDQIIi37jj9uKd3v4
         pW0Q==
X-Forwarded-Encrypted: i=1; AL+hErFxk20LEqmMRR86HOHVVWkjL2sG3qwZhAbRGfRAmy2ds2Dg4Di30T6h//zsbq4KIqXFwrlpbBiza58Qcs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv2hLdijoTN6ewtMWnusVejnFr/JNveJOrzMXhZc8ztNl1dP5c
	jhIrlC3WISx3H0MHLTjycqjHsuRBdURaovAGrZgXWXtQDvobu8Q3LzUY0jXtHQ==
X-Gm-Gg: AZFdTZesHaLDrnhF7tICZe86oamJgIMCP1qfyKOIYi9fg9CgS72xm/0U0v0UfkaZ40p
	C2/PDAUR+U1L2rSBiqxjjibH4Q3q1/mE6rg6+vaqBrqSbtfPAbce9UtLWPlNuUdfuc0SrVDCLkQ
	/PJ48fMHCD+dyno99fP+VHpsE1GnM4U/kkz0+0ZIDsgwL7U+aJsHQW5xlCn2BUcQbhCpDtANgFV
	7wAJVRbxaQHFa7l/mhUgauQU8e4X7CP0njo4DVssRhA0NyfDUf3Wg7Ekd3HmXD6vFW1YADPlNr9
	tC5Y1Q/Dk7CQtiuMhr8yCJPmvaSsXkz83BNUwSNn3VWn4D6Py/5ke62z+hG9CYnMvf0qmw69y2g
	PvLXDXmh3/BZWjpeA2ZaeeaqhJ30KWhOpttGLBLa1RL7IwY+8EYQ8GsVIg87DcN5tISVwxqBN1N
	t6jLqbhoqwTcs6O+RYbXTR9R+oNI70Dpm7FUZ76/IVMROSq5LP1thdbLNz+0mdCMZqP7E1IwcSB
	L3E7T1WGsm49KOuzmvGxoKcljWmhGUkCCkYFqrYyUXx5l329QtkHsPLuG2iWn2TXu2t6L4Mchzi
	uOhzt47wbsd5opfRITOeFJEytGfy7LbLoYhk06z2
X-Received: by 2002:a17:90b:5403:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b94c93b4b7mr1519059a91.24.1797417849851;
        Wed, 16 Dec 2026 02:44:09 -0800 (PST)
Received: from iris.. ([39.183.161.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm2748623a91.1.2026.12.16.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:44:09 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH can v2] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Wed, 16 Dec 2026 18:44:01 +0800
Message-Id: <20261216104401.3326439-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

slcan_netdev_xmit() takes sl->lock in NET_TX_SOFTIRQ context, so the other
process-context callers (slcan_transmit() and slcan_close()) use
spin_lock_bh(&sl->lock).

slcan_transmit_cmd() is called in process context from slcan_netdev_open()
and slcan_netdev_close(), but uses plain spin_lock(&sl->lock). Even though
core netdev open/close prevents concurrent TX on the same device, taking
sl->lock with BH enabled triggers a lockdep IRQ lock inversion warning
when an slcan interface with a bitrate set is opened and transmits:

  WARNING: possible irq lock inversion dependency detected
  ksoftirqd/0/14 just changed the state of lock:
  (_xmit_NONE#2){+.-.}-{3:3}, at: sch_direct_xmit+0x11a/0x2d0
  but this lock took another, SOFTIRQ-unsafe lock in the past:
   (&sl->lock){+.+.}-{3:3}

  -> (&sl->lock){+.+.}-{3:3} {
     SOFTIRQ-ON-W at:
       _raw_spin_lock+0x2b/0x40
       slcan_transmit_cmd+0x2e/0x1c0
       slcan_netdev_open+0xa2/0x1d0

Use spin_lock_bh()/spin_unlock_bh() in slcan_transmit_cmd() to match the
other process-context callers and fix the lockdep warning.

Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
Changes in v2:
- Reframe commit message around the lockdep IRQ lock inversion warning
  rather than a reachable same-CPU deadlock, and remove the inaccurate
  "before netif_stop_queue()" wording.
- Drop Cc: stable@vger.kernel.org.

 drivers/net/can/slcan/slcan-core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/slcan-core.c
index 7439849..5ad5e47 100644
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -642,9 +642,9 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
 {
 	int ret, actual, n;
 
-	spin_lock(&sl->lock);
+	spin_lock_bh(&sl->lock);
 	if (!sl->tty) {
-		spin_unlock(&sl->lock);
+		spin_unlock_bh(&sl->lock);
 		return -ENODEV;
 	}
 
@@ -654,7 +654,7 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-	spin_unlock(&sl->lock);
+	spin_unlock_bh(&sl->lock);
 	ret = wait_event_interruptible_timeout(sl->xcmd_wait,
 					       !test_bit(SLF_XCMD, &sl->flags),
 					       HZ);
-- 
2.34.1

