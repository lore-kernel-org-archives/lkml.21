Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211097;
	b=A8tVESt8hWKCj76LuU0uU/e/FDBM9CTtd5NOzP4pRA07httHPDxtoPsdlWCelctkeIU7
	 1VlDhfctj0TSct8ywhViALlCqYytHSQQ9yHQPn9V62BmOQs70vr884tnt2ViwWJuJ68Z+
	 d0xk23oaCIge+SNR0eqh6++S7uL8tiH76KWGvrKIsGSeDVQz07SbofK1GjStWw2vExZC9
	 ScY1WcKIwvhpLMWMuODBPLNuI6ImOgQWQy5OOfkKbCWVSLMwrY5Iokn6iWH9PX0IljKWq
	 zWzDE22mxNlMLQCEA1yfrs6xs8x2Lvz14xsidMup+5iACQnF1NVWq9kK6Mxw8/1dJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
	b=V2ne8nc8qDy7Mvrvn2Ar2EU1LZA2z5RngQ0eGIt/S+pVmUdtMTsdLonH/4qKn+7xtoTm
	 LngSjQFrnZR3IfoRyyIpF4VeoW7XAoE2p0Fh594I+Uts3+Sm9+gvIzkjIqBiczMzm8ztU
	 kCFAK7m5sMBJh7IEC08d/dscDW+ojHXbYmVj5YKkT6OBgCQnWxUPHCKzHQV37SVf2fGrp
	 RqNmG48yxGAOq1Cgn9qUinOUptbIooMmhudWCq6YAl7EOk7uTLG8gSz6o4eST9Rvh0QZf
	 ZTSd9Gi/nItMWwANaCiaq/YxQggORRjt+RjsMvRK4GXiu4R5LP37lNSn1yxlHpznNMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0+Y52v+;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44915606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44915606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0+Y52v+
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1833267a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211096; x=1797815896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
        b=V0+Y52v+5TxQdPwv4kMYB2W3tDrwhoF/89WwB+edzA//ZXffyeopu1yoNtJVXQoeaB
         5DNrwnVvbEv5nibHPDZTvntUNqg2rPL9AlKZ87dWZ3ZDDxdIqEV6oVkhPrW7sj9ZcvPp
         crWBeTgLPSlqvGN8NV2owZCNHwk5PZ3byNJiJqxPOtvX2+f81ns/8cqw6ZvKXkFAwjBq
         LTqJbnERZBkNsQ23TdtCNx8t8zXyKG7w9Y4+oryb+pHj4Cm6f749VNLht7q8uT5+s926
         4jQ3yG2ZXgrEqbBnLn4wYlJ19TJo1sybf1693pxXXNeRqKS+IkyiWJK/1uOvyQnZSnoL
         yIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211096; x=1797815896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZgN+IB9ZjUqCyGpL7fHujTV7iYkYHMRF09/Ih1FOS8=;
        b=UZDP49Lujf2gV2EtZ4UXGCT+dtje3ABgtrQ4xBVMO8mK1GHMxHgD31ahVV8zeHutfK
         VI/26zio2rdVGxr0bBXdFD5xigs/uGi0vbE2pxPSrAnO8bd6f2nhPIKHB4VnVdZ0/4t2
         YswKnZ2lB3vPIbqEYbKJsFlUzNanHNhyhruf7Jw4hKMgNOGTxbJGqyeYzA66QX07XZjj
         QstZdESRdCXm4QFSzGIk/L84x5Enr2ppAt1QC+HYND6xNSQBytCG+pr7aImDeiKebpBc
         ErdVYRWZZwQWeSogdn98WySbNQwVXybU7ZmGQq+D23oOO0qUg58TCrFDyOd+dosw5GSS
         QmBQ==
X-Forwarded-Encrypted: i=1; AL+hErEZKhez22BF4AcMhkPHFPrFHF0qEiI6hugo+OOf6H7bdrx5EeSsx4tteDMGtFsyKc2a7w8D01LHMjB4DzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JUce2bDKRHhprAG0vgYTxjzjvadzgLFgGorDuFw5ApCpzFkWj
	Ii9VvrFrlsDtGsQf4hhfibAi2wuAsecmzCg1TWGYd+L+oTcxOq2ZrmW8+pKEnux2Zt0=
X-Gm-Gg: AZFdTZd2mm6BfC9AfmY0iFUrAAIr9A88o+jjNcSdz0+oJpJWWoB97jXr2FPryljH+dc
	Q63opkJKL+oSWTgKPqaMp/EEnueCs9eQm0aH51Q42FniQ24ZAG5RG+Q4LLffAPUe/0onPQ6gF4V
	twOceKmO4YzJM5ZO9sVoTfApdkpdcPLmHSAeHTMxycNzjl87PJHVk28v6hdPNlyL/edapzXhwJ7
	ob2e7tvG2aEBP1nGUOoSrieB4cOGK9Umkx3lOX9c47mqG1vF3s8J5NGc8yeiw/FB/uqykzxPmAy
	AKW2eKbNlx5tsiQxm/ydConiZGS/BcF+84iSnP+n3SnW82TrH3456EkPIuTd0JpvLfZFlhKt5OH
	Umr5OG9zxrTG7yRiGLM98QiMG/RVwmD3fMdijJqYWvhaWzYlxjH2H15VKQgukA98qBTcpH++ep/
	DzWBpvOV8F2y19JxCycRF9fqPcrSAbCdg1EETajXCZlvvO1MKW29VK65G6FiSuPYuJj12Hr3q6M
	YEBVGrmTOf4EFepI+t8M4fYX0tCJgMsO2CnwMhPrZ4V4NKXAMLw4Hew2tbNNWp9FIZxgJfZtzLo
	4JMm6PomoWTGdjMsAQneyypQjPt2vRlaulCF0A+5xg==
X-Received: by 2002:a05:6a21:4ea1:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-42341e11e42mr3924286637.57.1797211096225;
        Sun, 13 Dec 2026 17:18:16 -0800 (PST)
Received: from iris.. ([115.204.250.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf116bsm1851034a12.23.2026.12.13.17.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:18:15 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Mon, 14 Dec 2026 09:18:07 +0800
Message-Id: <20261214011807.1295292-1-xyangxi5@gmail.com>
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

slcan_netdev_xmit() takes sl->lock in NET_TX_SOFTIRQ context, so
process-context callers (slcan_transmit() and slcan_close()) use
spin_lock_bh(&sl->lock).

slcan_transmit_cmd() is called in process context from slcan_netdev_open()
and slcan_netdev_close(), before netif_stop_queue(), but uses plain
spin_lock(&sl->lock). If NET_TX_SOFTIRQ interrupts slcan_transmit_cmd() on
the same CPU and runs slcan_netdev_xmit(), it deadlocks on sl->lock:

  WARNING: possible irq lock inversion dependency detected
  ksoftirqd/0/14 just changed the state of lock:
  (_xmit_NONE#2){+.-.}-{3:3}, at: sch_direct_xmit+0x11a/0x2d0
  but this lock took another, SOFTIRQ-unsafe lock in the past:
   (&sl->lock){+.+.}-{3:3}

  Possible interrupt unsafe locking scenario:
        CPU0                    CPU1
        ----                    ----
   lock(&sl->lock);
                                local_irq_disable();
                                lock(_xmit_NONE#2);
                                lock(&sl->lock);
   <Interrupt>
     lock(_xmit_NONE#2);
   *** DEADLOCK ***

  -> (&sl->lock){+.+.}-{3:3} {
     SOFTIRQ-ON-W at:
       _raw_spin_lock+0x2b/0x40
       slcan_transmit_cmd+0x2e/0x1c0
       slcan_netdev_open+0xa2/0x1d0

Use spin_lock_bh()/spin_unlock_bh() in slcan_transmit_cmd() to match the
other process-context callers.

Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -641,9 +641,9 @@
 {
 	int ret, actual, n;
 
-	spin_lock(&sl->lock);
+	spin_lock_bh(&sl->lock);
 	if (!sl->tty) {
-		spin_unlock(&sl->lock);
+		spin_unlock_bh(&sl->lock);
 		return -ENODEV;
 	}
 
@@ -653,7 +653,7 @@
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-	spin_unlock(&sl->lock);
+	spin_unlock_bh(&sl->lock);
 	ret = wait_event_interruptible_timeout(sl->xcmd_wait,
 					       !test_bit(SLF_XCMD, &sl->flags),
 					       HZ);
