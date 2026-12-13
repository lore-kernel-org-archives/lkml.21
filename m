Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183074;
	b=M89FjgGXLONIP8GHUpJmTbvxMgXyS3NSzpDV0MoBRsUDCWTr+B95XoeeSV5Xxr0reTuY
	 qUPlo9hXQxDw/X5V0Dc2ltc9P/K8V/wPG4SSicx0NGSnxXZlUplTjd/77L20ZQsMfKVLq
	 16bHt1UFo6OLDbZDyK0B7OLnJXIQ7s7WcDoItlp+ldnWnuVqYV2Kft0nXmU9Fz/M9LUEI
	 1PKuT200ccfefKwgVJ0EvI45gIuJ1DN7vEDkaRGo/aLF+fVWiMQLeRvoZGQdpl8g/xBj/
	 t8tP6Rfq8/B17Pnhj15gf3m3FB7DKUPNlKx2MV0Y8D9pvi7O8e26tlAdKOrvkxiaqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WsyYlfK0Tdu0elywaPQn9Qx0Az964/rMASsq3Jbn224=;
	b=tYEmoOswlBfMtJD1v8sbkrbJGt2sNG++ELtLFKYrxvG36MsULg0NzelS95voCmHgIot5
	 ZLh7zhBXAsnzrKQL5dWeHTvCvCa19TcAPgyTV+BL1tgqzyq9nIFq0hI//5/6f2LdEn971
	 f4Pbn5tHFaLm32Ip76+mqwGKJEFfIjfLgfQ27O3sbPKxusIS5Bn4wlgonyWHYyUbIFxH+
	 NlagvdJDkwb6Hscbo2vib4U8f3zZ+SX1p0WiloCzYZyrFjQIFJuURzdZW0Xwxi0VVnHB+
	 TOS4EeKStPumP4Q+laTI4GKckcyuI2ENphxAWSxSo7peoeuJugaS/DA2dkwDmETbOdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mE8CuvxK;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0213606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0213606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mE8CuvxK
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so10579735e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797183072; x=1797787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WsyYlfK0Tdu0elywaPQn9Qx0Az964/rMASsq3Jbn224=;
        b=mE8CuvxK9dN7uLjPs/qk81weHJmFbl68AN9AhdNeqmtH8Q34Ke5dM0h/rk3aZ3n2L6
         BJqxZuU92iDInTBAuXvWoIz2LitpmLI4w7C9dMh+cOsJavc+/5XcB6seGflp6KCM/+B1
         UQiYkF+lQoJ3E0IAlw+EgAU7hpKXadeKgydp388JIycNsHqz/t77GiIygwPE5ULsSTtS
         q4vXHITnZOjIg2Qp8puTwhO82nGcxVpmM6r/Xv03NU1JzvuvF4hvIijkxwWNP2a8y4P4
         7YOEe0LUArTibmHW4jrYq3U/vu7oAv3N/+md2RuG2xuGCEMNq7DJX0oxm/jMuRkZ3gRY
         IIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797183072; x=1797787872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsyYlfK0Tdu0elywaPQn9Qx0Az964/rMASsq3Jbn224=;
        b=yzxm67krONNBcJB/fFUAON5bS+6qhWijXQYWmQXHyvmXwm6KqJBT/XWtuZJmAoo0dm
         RsZjJATkLXhF4wqnF02NAD0OnY3XdxSXaKsuKGF5Vv40ep1qLeSpPU+9P0LLmEXc/zxa
         FsxyZfCEUZXi6yvqi/E4A/OM7aPna6m015RyUUOjLMVoMTBrF7Bep5e2aYC1p9eQ0x7C
         sipr6oPCS/qhmFr6CLUxjobo+WTBfrCabwYkhEakL2q2kWg7WsmjSbRlG6RVMonJHj/G
         a231jcSWqQ1FGSH7udWf7DBufVZkG/to3+XIMIz4UmghsSeoKZE9vWOEhSSmVpIhNEUq
         6iVA==
X-Forwarded-Encrypted: i=1; AL+hErGxVgHarYq3lqB74npG345MHuDMK+EsYicuzTQGuZFUzkePUCihVFPbxb1ScpVJwpZcAGncSK4iH4QL5s0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+koYSPWm+EUN9wcYRiKtWr7i9T6WCulcxXHT0Ec5v5oQoi3s65
	hTQ22LsuTn+XcLbH4dyIPc1Gv/0aNUCMfMCBjLZXzW/GzYRDa4SYqX/djYkiIOS5x+XfUw==
X-Gm-Gg: AZFdTZe6ejLu9y1GrNEIgIwMi+XI7WiNQPbjY4xdDz9ZdCARSmentoel0vDancNxM1T
	VTPfkaHmuzUMxz1LXzqIKtkTIDZLJBuiJDVzsc8e4kqWNzO3ze4wyW9c0Jha8HAokIRwpLVwgfc
	/H6uzbMra8/vt0nNzBU1Kv93HSd2Rusun7k9GNOEjk1X0FvMVdFI7/QEAUv8JrfC1axwyhjYlBK
	jnKUu0RjMC2mnY+rJL01BDiC8hZqHdMPUS/WIs9YLisIN+8Q/2hbtWkXOXXokx7Yc30d4ERKNeE
	GT07brnEhcCKQkTFa9Owu+GkxHpNEExTsO4J+/ymxAmQtW1/LRy9fYChbxktVcy2H+NU6iGSyhh
	dOsR+LHBwDP3h/kFhyAgUgD7KQjzsdkVQRAPVmj8wG2H/M/n4gfv2LVzZmaM0KeWwWVY0dHW6Ao
	J4qrsVFcDY7TrUNGqc0dkMZAkKCupLjZ9GSKRxN6+Pk61QfT9LUXayZ6HnQueeou38AWSTF/XVa
	2W8//EvHFNHVd4wosJUmaEfdja3p29EQv5e2/77FV1wwxJ2nlFD7gJj5IOb7xbPrDRlWE9UDAma
	xmJMgF/Rtuv2vlQbyH/aEWVu
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr84729505e9.12.1797183072213;
        Sun, 13 Dec 2026 09:31:12 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm213321725e9.1.2026.12.13.09.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:31:11 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Duoming Zhou <duoming@zju.edu.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH net] ptp: ocp: fix an uninitialized timer in ptp_ocp_detach()
Date: Sun, 13 Dec 2026 18:30:56 +0100
Message-ID: <20261213173056.3774835-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Since commit 8bf935cf7898 ("ptp: ocp: fix use-after-free bugs causing
by ptp_ocp_watchdog") ptp_ocp_detach() deletes the watchdog timer
unconditionally. But the timer is set up only in ptp_ocp_init_clock(),
and only if the board has a pps_to_clk resource.

So detach deletes a timer that was never set up if the board has no
pps_to_clk (the ART card), or if probe fails before
ptp_ocp_init_clock(). The timer is zeroed memory then.

A debug kernel reports it and turns lockdep off:

  INFO: trying to register non-static key.
  The code is fine but needs lockdep annotation, or maybe
  you didn't initialize this object before use?
  turning off the locking correctness validator.
  ...
  Call Trace:
   <TASK>
   dump_stack_lvl+0x110/0x1a0
   register_lock_class+0xe4a/0x1330
   __lock_acquire+0x822/0x43f0
   lock_acquire+0x1e0/0x660
   __timer_delete_sync+0x185/0x1e0
   timer_delete_sync+0x18/0x30
   ptp_ocp_detach+...
  ...
  ODEBUG: assert_init not available (active state 0) object: 00000000205e608d object type: timer_list hint: 0x0
  WARNING: CPU: 1 PID: 7171 at lib/debugobjects.c:514 debug_print_object+0x1b9/0x300
  ...
  Call Trace:
   <TASK>
   debug_object_assert_init+...
   __try_to_del_timer_sync+0x77/0x180
   __timer_delete_sync+0x102/0x1e0
   timer_delete_sync+0x18/0x30
   ptp_ocp_detach+...

Set up the timer in ptp_ocp_probe(), before the first error path that
calls ptp_ocp_detach(), and only arm it in ptp_ocp_init_clock().

Fixes: 8bf935cf7898 ("ptp: ocp: fix use-after-free bugs causing by ptp_ocp_watchdog")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a 6.12.y backport of 8bf935cf7898.

I do not have a Time Card, so I tested it with a small test module
that calls ptp_ocp_detach() of the loaded ptp_ocp on a zeroed
struct ptp_ocp, set up the way probe leaves it when
pci_alloc_irq_vectors() fails (the traces above are cut below
ptp_ocp_detach()). Tested on a 6.12.88 debug kernel with lockdep and
debugobjects. Without 8bf935cf7898 nothing is reported; with it both
reports appear; with the timer set up first, as this patch does,
there are none.

 drivers/ptp/ptp_ocp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 625a85b2dc7..68648e22103 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1919,10 +1919,8 @@ ptp_ocp_init_clock(struct ptp_ocp *bp, struct ptp_ocp_servo_conf *servo_conf)
 	}
 
 	/* If there is a clock supervisor, then enable the watchdog */
-	if (bp->pps_to_clk) {
-		timer_setup(&bp->watchdog, ptp_ocp_watchdog, 0);
+	if (bp->pps_to_clk)
 		mod_timer(&bp->watchdog, jiffies + HZ);
-	}
 
 	return 0;
 }
@@ -5986,6 +5984,7 @@ ptp_ocp_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	bp->cpld_i2c_adap_nr = -1;
 
 	INIT_DELAYED_WORK(&bp->sync_work, ptp_ocp_sync_work);
+	timer_setup(&bp->watchdog, ptp_ocp_watchdog, 0);
 
 	/* compat mode.
 	 * Older FPGA firmware only returns 2 irq's.
-- 
2.43.7

