Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618833;
	b=kCggA9FSwdmx9gLTFiXZ8zuX/ikPRB1kDD0fQGB4VfGLmumg/CoodzCtj9cLKY4zQfyK
	 TypvhGTrxJDLz8a8iGGX6ykl6mA7DtLQAnwPzjhZvDEmPkh2YMcN84iISpTDdZOIaG7cy
	 t1cexH/plLXuQmW8G6eu8zJueL+TuXxVxm6C9QwQktcoaVBKEolvAp6IgNK+bM4+xnLp2
	 E4UsKcMotdy4k0kH6jGYxv0TnPNdzEELugrXLo9LufKY7srb4bqFDCdJPriNGHqt3jCih
	 yj8+oBkXqimtAgbYmnEQ2CQi6YYhIt1Prmnz7bu2t5psddAijEYcmwhRN3LWQXQcYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kLL+0zFOwfVxQXuzRWHQzZESXv3VEhPBzPz7H2EQqxM=;
	b=gFxfm1qkkevOf1NT11HU+OPk0ltJKq/NEH9EGMYqhRCmFU9kBwnFILyPmRi0VO6egyZs
	 yWsu391xAtNZZuu7PFnzkMptKu/udC+OuVCgWnHnP9uqTZ7Xwof5CydZ08ZcnIxetUZKg
	 nXQXzUHlvZgkH/ldyvroOnpTPDIqbPcIF3aPGJ9ccNi0vY4tndqpPk+zZR5ThktoU60UU
	 wWVax2IaCEvTRsjvFus7SbcGtSwOOxN4d5VhqwUFC5kI065xD4RD27kPLg20azP++J+Uu
	 OFYtoM690zCqez2CwUCeT2C1yqPm/ThXUNAS1az5tTggBpmUQNwrtdFZimF1h2GsOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxRPkSWY;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBFA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxRPkSWY
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso1057066a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618832; x=1799223632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLL+0zFOwfVxQXuzRWHQzZESXv3VEhPBzPz7H2EQqxM=;
        b=jxRPkSWYrug1iDAvhuQ3c+mKaqU9VQtQp9mOuXRb2wapaayiihRcaoZ+LFI3bxpHb/
         6rnkpAcQhchE2O+Y8p+OVyRBO+gXqu3j+wehoogqZzrTfjsxKngkjM2Sn9g8evhT/lMh
         xkTcbXNO/fs6eyK0PM/ZXJZNFPpCoYqPEpx4DZH3BwU5zVFa5+mMI7tALbWxZSUpqCxL
         5fKLNT/HTZu2/j+c5Vv3BUZs+UGhZ248I7Fc7b6rH+WreONHeGwOhKzQKzMXqOup2O0t
         Gw6itMINkgsCr5y9SyGSugS8vU8yh6L0MrgUW5LgT+x9ak9vPJQNxjwW1AEp8XF6UDW9
         y5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618832; x=1799223632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLL+0zFOwfVxQXuzRWHQzZESXv3VEhPBzPz7H2EQqxM=;
        b=KIsu7Feh9yUBlDQ6FPX55/4NLwe+4pZenBlZzlkYYXnGmr3fWaVLaye1hvH8tHM2Gp
         F8AZ3xXoLoKTb3Gbi/sLW+4R2STm/krTkYLStr99szGSF3BwWv8IjL6WPi1HrJ/S2gDG
         GegPv1touhfSi964iXxFiU65OwqLowjPXWCmhig93O8++FfVqdgG75/RHqBpsPGtHxP3
         z2BPwZp1t0P3dRUlH6DwPnDJpo+1ZUJN7vKV71VGEJQu+cUiAbnFSyiYTLtXnZR2WmPR
         7iVoxIAc6UyJ1yzRItKa4F+s4PkPnJHjFT/cgaKD9ITLXSiBPy4rXXfU4HHtrViv+sJ8
         EMgA==
X-Forwarded-Encrypted: i=1; AL+hErESW7V0ajzHnLnGCpWdb1NOeTaSUkQl/YHEerCcgz3KpSs2Fpzy6WYcWTo1GpCzXkst1cB4+Ehs61DFrdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIW3a5UtxllNlOIvtj5zw1P5dbgmf+beUa86joFaEJ0f9ORB/+
	DldWtLHL8vZHMKqtnQELB7G/pPnNl0aEJ1BMaLh+SmJ2HOaaXT6KoJp+
X-Gm-Gg: AZFdTZdkd+RWTPQuba+QV6nEB2HqafAYAzblI43QB/AFBFtAXyN6WuEC5Izu5Nf6IOt
	v4UbvccInt7rxkTQ2yZ5SsKiyr9ABJNPp8JPQX+5iI46aaGCsFpyLfJL+7vJKlLqmr/JHQYTU2t
	mXd/F7bWimQumJCnOPSapyEAcDCB1IUG6GP9ERrojVklsZlG0TUNk4XQZYpJkf9FDRdiVkA++1S
	nf9puWPHdH//xuc2AxSv/4X6b+yaiyPM3/nD4r8UkhP4Th41vfGMqoqY7M4rXn3mN3z6ufFENmn
	3P0T8H0dM3cu3efmm5zzawwrFKqWr8nr4OTp1qILrAIFD9fUKGeN2ZUb0sR5V+KYgpmkfrxUUDJ
	vkOQ24qUGN/Hb8lgFTqeDraKvkfcvzbyn2vDcLFGnXpG8NDg3A736jkRw2Nj28fCS73ojFBwjJP
	KiTSsdp45PYIsjMVnLMWz5hLIhnEYwS1xyNPfyTYxnL0gLPgY2ykjr8kEaYZoMZgeSgFm7Lo67+
	hX4UbOSxbdL4Bo7r87l+FqO1zlUYjgZ14whFFX1EOJGquUkB3FAseLPjK2OQO96Yaw6pqMswVRz
	m3iITwgQTSEgwBYKVEoJSnZ4Q30oz0Yrou8ke63KygkBuo1+pwZf90hFCjsnEQ==
X-Received: by 2002:a17:90b:1b0e:b0:3bb:c9da:5225 with SMTP id 98e67ed59e1d1-3bbc9da546cmr33244933a91.5.1798618832239;
        Wed, 30 Dec 2026 00:20:32 -0800 (PST)
Received: from gmail.com ([36.112.189.216])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm14948904a91.12.2026.12.30.00.20.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:20:31 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Potnuri Bharat Teja <bharat@chelsio.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Divy Le Ray <divy@chelsio.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH net] cxgb3: Avoid RTNL deadlock in cxgb_down()
Date: Wed, 30 Dec 2026 16:19:47 +0800
Message-Id: <20261230081947.83439-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

cxgb_close() holds rtnl_lock() and calls cxgb_down(adapter, 0), which
invokes flush_workqueue(cxgb3_wq) to wait for ext_intr_handler_task.
However, fatal_error_handler_task runs on the same global single-thread
workqueue cxgb3_wq and acquires rtnl_lock() in fatal_error_task(). If a
fatal error is queued on cxgb3_wq while cxgb_close() holds rtnl_lock(),
both deadlock:

  cxgb_close()                       fatal_error_task() [on cxgb3_wq]
  ------------                       --------------------------------
  [holds rtnl_lock]
  cxgb_down(adapter, 0)
    flush_workqueue(cxgb3_wq)        rtnl_lock() <-- blocks

Because t3_intr_disable() and free_irq_resources() have already stopped
new interrupts before this point, replace flush_workqueue(cxgb3_wq) in
cxgb_down() with cancel_work_sync() on ext_intr_handler_task and the
doorbell tasks (db_full_task, db_empty_task, db_drop_task), none of
which acquire rtnl_lock().

To ensure fatal_error_handler_task cannot outlive the adapter during
PCI removal, cancel it synchronously in remove_one() after
unregister_netdev() drops rtnl_lock() and before freeing SGE resources
and the adapter. The remaining cxgb3_wq items are already cancelled
individually (qresume_task in t3_sge_stop() and adap_check_task in
__cxgb_close()).

Fixes: 20d3fc11505a ("cxgb3: reset the adapter on fatal error")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c b/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c
index 3bee82bc0680..e6774b6eb5ed 100644
--- a/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb3/cxgb3_main.c
@@ -1328,8 +1328,12 @@ static void cxgb_down(struct adapter *adapter, int on_wq)
 	free_irq_resources(adapter);
 	quiesce_rx(adapter);
 	t3_sge_stop(adapter);
-	if (!on_wq)
-		flush_workqueue(cxgb3_wq);/* wait for external IRQ handler */
+	if (!on_wq) {
+		cancel_work_sync(&adapter->ext_intr_handler_task);
+		cancel_work_sync(&adapter->db_full_task);
+		cancel_work_sync(&adapter->db_empty_task);
+		cancel_work_sync(&adapter->db_drop_task);
+	}
 }
 
 static void schedule_chk_task(struct adapter *adap)
@@ -3425,6 +3429,7 @@ static void remove_one(struct pci_dev *pdev)
 		    if (test_bit(i, &adapter->registered_device_map))
 			unregister_netdev(adapter->port[i]);
 
+		cancel_work_sync(&adapter->fatal_error_handler_task);
 		t3_stop_sge_timers(adapter);
 		t3_free_sge_resources(adapter);
 		cxgb_disable_msi(adapter);
-- 
2.34.1

