Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916026;
	b=LTDDnUW+vbPFiKub2jYDSIO01hLssaSyNvr0oenJ9AjcJ4aF5SFv8UShlVs3qONAo/VZ
	 cP4oT38Kk62VT6lZmoLCMVfzXMLGH/cLrIP1kscvPAM9BACS4+SLLwo70QD0ik5nCTIk9
	 aO7Pn8VgFNi5BSLzg857WynNaXpJURLEmnHPxO9YZ7NPLLh6kJQqAGwAmfpcH5EZp5oXJ
	 gOsoGAe/vqcseL3Fi65sb0msPkONOH8d4Cip6eyU+8wpfPIWLYzmtMUkm88wP6n4G69Ax
	 B508dh5GGGi0XDh4ljC4qxA1HSaTdle5GBSQmafIrOXwxeMmoZSv4H5kBaQ2CydSDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916026;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gc9HPezDGsPvzCnzYit9qIcAhYkvN6+eWd6Bh64Q/dE=;
	b=dl/bvBJrMhf4eYeuCi89T28Bvafng5rWEHiR/PnV1KgZpbHcVY3pPM2Ash+4K23UT0X+
	 C4bpphl3tgcqzMFCW2jQQmdTMMbq+BLdFkX1lDdNakHKdhUQXSFaBwUPGOvjIn7b+jVvN
	 zLy903npdYbS+zTcB2lO1n95RdXpzQYwyz3x5fyqrt2mmWz2j8tOnoVY8DXbIOAreRUnO
	 vVAmnOHAGv6DDIvcxLIt+dDt8TtmlgPKhWJdFN45tSMwEqDEo7S+65KUxR6G+yKbYW5vW
	 XRSoOXNOkFVKuO3vrncNmyo9jS5WiD0sRSnS6DassiN1s7tgnRGXACTtou3LpjGxELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lWjQQfzc;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26A4A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lWjQQfzc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=gc9HPezDGsPvzCnzYit9qIcAhYkvN6+eWd6Bh64Q/dE=;
	b=lWjQQfzcCJJqfmYGkgRdvT+J2eBnCdNxFQPchOz6dK1JAgDySICxya4mFLm4qp
	Vm+TU4NGCyIFtqzAYGJQ1FHj6ayM+mo/gCqIgeX5c118BdxECB4E6ka9fVCKxJuP
	SueOpPxOM8sTWCgaA9hUEsFk/S9apkzpMW4br2YLz9rag=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCnnBduBSprBUyMAA--.31448S2;
	Tue, 22 Dec 2026 13:06:54 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wAXDl1sBSpraFkdAQ--.39121S2;
	Tue, 22 Dec 2026 13:06:54 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [BUG] HSI: ssi_protocol: cancel_work_sync() under spin_lock_bh() and
 softirq/reset races in ssip_reset()
Date: Tue, 22 Dec 2026 13:06:53 +0800
Message-ID: <179791601344.243262.7839839534328005311@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgCnnBduBSprBUyMAA--.31448S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXryDXrW7Xw1rZFy3Gw13XFb_yoWrZw4kpr
	y3G343Xw48Jr9FyrsrXF47AF1rWr1rKa47Jr47Gr1fAFn0yFy7KF10qF4FyFW7GFy7Aa4I
	9w47XwsxuF4qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8x
	CEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0U
	Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E
	87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcJCGspRmUbYwAAse

Hi,

During code inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock and sleeping-in-atomic bug in drivers/hsi/clients/ssi_protocol.c
where ssip_reset() calls cancel_work_sync(&ssi->work) while holding
spin_lock_bh(&ssi->lock) and while executing in timer/completion
contexts.

I am sending this as a bug report rather than a patch because simply
replacing cancel_work_sync() with cancel_work() inside ssip_reset() leaves
state-machine and HSI submission races open against concurrent
ssip_xmit_work() and ssip_pn_xmit() execution.

1. Deadlock and atomic-context hazard in ssip_reset()
-----------------------------------------------------
In drivers/hsi/clients/ssi_protocol.c:385, ssip_reset() acquires
spin_lock_bh(&ssi->lock) at line 400 and calls
cancel_work_sync(&ssi->work) while holding that spinlock:

  ssip_reset() (drivers/hsi/clients/ssi_protocol.c:385)
  -> spin_lock_bh(&ssi->lock) (ssi_protocol.c:400)
  -> cancel_work_sync(&ssi->work) (ssi_protocol.c:404)

Meanwhile, the work handler ssip_xmit_work() (ssi_protocol.c:961) calls
ssip_xmit() (ssi_protocol.c:967), which acquires spin_lock_bh(&ssi->lock)
at lines 578 and 594.  If ssip_xmit_work() is running or pending when
ssip_reset() runs, cancel_work_sync() both sleeps in atomic spinlock
context and AB-BA deadlocks with ssip_xmit() waiting on ssi->lock.

In addition, ssip_reset() is called via ssip_error() (ssi_protocol.c:442,
line 448) from timer softirq callbacks and HSI completion callbacks:

  - Watchdog timers: ssip_rx_wd() (ssi_protocol.c:481 -> 487) and
    ssip_tx_wd() (ssi_protocol.c:490 -> 496)
  - HSI completion paths: ssip_rx_data_complete() (line 648),
    ssip_rxcmd_complete() (line 823), ssip_tx_data_complete() (line 883),
    ssip_rx_bootinforeq() (line 669), ssip_rx_waketest() (line 740),
    ssip_rx_strans() (line 811)
  - External reset event: ssip_reset_event() (line 1045)
  - Network device stop: ssip_pn_stop() (line 954)

2. Why replacing cancel_work_sync() with cancel_work() is unsafe
----------------------------------------------------------------
Replacing cancel_work_sync(&ssi->work) with cancel_work(&ssi->work) in
ssip_reset() avoids sleeping in atomic context, but does not prevent an
already-running ssip_xmit_work() -> ssip_xmit() from racing with the
reset and port teardown:

  - In ssip_xmit() (ssi_protocol.c:572), ssi->lock is dropped at line 586
    after dequeuing dmsg, reacquired at line 594 to update ssi->txid and
    call ssip_set_txstate(ssi, SENDING) (which arms ssi->keep_alive and
    ssi->tx_wd), and dropped again at line 599 before calling
    hsi_async_write(cl, msg) at line 604.
  - If ssip_reset() runs concurrently (either via ssip_error() or from
    ssip_pn_stop() before any post-reset cancel_work_sync()), it does not
    wait for an in-flight ssip_xmit_work().  As a result, ssip_xmit() can
    re-arm timers or submit hsi_async_write(cl, msg) after ssip_reset()
    has already called hsi_flush(cl), hsi_stop_tx(cl), deleted timers,
    and reset main_state/send_state/txid to 0 (or after ssip_pn_stop()
    has started releasing the port).
  - Likewise, ssip_pn_xmit() (ssi_protocol.c:970) checks
    ssi->main_state under ssi->lock (line 1001), drops ssi->lock at line
    1021, and calls schedule_work(&ssi->work) outside the lock at line
    1022, which can re-queue ssi->work after cancel_work() in
    ssip_reset().
  - On module/device removal, ssi_protocol_remove() (ssi_protocol.c:1150)
    calls unregister_netdev() and immediately frees cmds and ssi without
    synchronously stopping timers or ssi->work if the netdev was not
    active when ssip_reset_event() ran.

3. Possible fix directions
--------------------------
1) Schedule a dedicated reset work item from ssip_error() (synchronizing
   reset/error work, ssip_xmit_work(), and timers under a consistent
   state flag and draining them in ssip_pn_stop() / ssi_protocol_remove()
   outside ssi->lock).
2) Guard hsi_async_write() and schedule_work(&ssi->work) consistently with
   an active/resetting state check or serialization so no HSI transfers
   or timers can be started once reset/stop begins.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred synchronization
design would be appreciated.

Thanks.

