Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878716;
	b=R7RvC3e9pdjNTyZPkGnWTWrSl7/WphcQPSNRQQpe1fyU3bYAQaKI1NcE/22YNQaDgzv9
	 44LbxOKVvg5QUuE0IbfbLnj6qS05JAJu5h+N6ZqPx0DxFU4+9AtMueg5BpPlYgKOEAE7J
	 uGFLKgHjMPQ4CIpDeGZStOTw0aiNCxaqshFeqUY/QUGnS98ijLuNEW9YTYJnuRxPG6wx9
	 gOm+OjH7vqpg0DJBUprNe31GKK3N79QkBj72/0CSGlU81gU0cxkyjBz7YnyhbOIeQ/SD/
	 hQj5KLNwLVOiDW/pJviJAjLLKnHR9pqsyrRcSP1BcOypDNworU7OLTGQTAiFtMk7ROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878716;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jLvHFrUi6Xlon/HXs6Mcq52+4uDyLaoFC9MwE/f1yN4=;
	b=2Ve4f9Eh6t4D/m/rbUcloGaN9jsvrrHIi4LIOlyUWzpDw+2Id28+GrA7QE5Xsaat9yI2
	 YA2N7wjNTIP2edaMbxlTTvYoZBxrMQ3W7o78asnMHCh9i+3YSquzEev/MeNzE1pCmr5rc
	 AzuILIKvTJM614Rs9WUitl+AZ0svcRqEyl52MPyEEslJJ7EsIewq2X9nRh5DV9iaLwAFH
	 6yR8GAEnH1wwDxUBg9Qto87oavwWqQtjRoYUNQ+KboIo7rjcGvBKyOdL25s1IhkW2NsKv
	 NCoCzzT6//GawJQCtshETaUewqAs1jtI+NfwVwXulE1E5gTF+LATW4w+6NpXMmYNDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Xsu0NFvZ;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B4EF6073521;
	Mon, 21 Dec 2026 18:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4EF6073521
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Xsu0NFvZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=jLvHFrUi6Xlon/HXs6Mcq52+4uDyLaoFC9MwE/f1yN4=;
	b=Xsu0NFvZwdziazXd+Q17YDk2dh+c4JRB43T95+B7ypHyWnz8hPfp1UVZM0fhkN
	7ntiitpldkzDsuYOdpU8D11v8STWV8Q7k5J2tNGweuutAyTFVFDEQyNm1my2zKaw
	Na1134l4k/uErYfoNhBMczecSUCa4Wldyai68S5JVG01I=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA3KCCxcylrGCG_AA--.62630S2;
	Tue, 22 Dec 2026 02:45:05 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wA3mFCucylrH6AyAQ--.36473S2;
	Tue, 22 Dec 2026 02:45:03 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Steffen Klassert <klassert@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] net: 3c59x: deadlock and hardirq sleep in HostError reset path
Date: Tue, 22 Dec 2026 02:45:02 +0800
Message-ID: <179787870277.243262.12678886014666142801@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgA3KCCxcylrGCG_AA--.62630S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGF17tr4UXr4UCFy8Zr1xGrg_yoW5XFykpr
	sag3sIyw4DXw1UKr4UX3WUuFyDAr1fKryDGF4rJw4xCa1qyF4UtF1IyF9Ygayq9r9rJw1F
	yr4rt395Can8ZFUanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_JF0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jJxhJUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGspRmUEZwAAsF

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), vortex_error() in
drivers/net/ethernet/3com/3c59x.c
performs a full adapter reset via vortex_down() -> timer_delete_sync()
and vortex_up() from hardirq context while holding vp->lock, causing an
AB-BA deadlock against vortex_timer() as well as sleeping-in-atomic bugs.

1. Deadlock call paths (vp->lock <-> vp->timer)
------------------------------------------------
Path A (interrupt handler holding vp->lock):
  vortex_boomerang_interrupt()       (drivers/net/ethernet/3com/3c59x.c:2503)
  -> spin_lock_irqsave(&vp->lock, flags)        (3c59x.c:2510)
  -> _boomerang_interrupt() / _vortex_interrupt() (3c59x.c:2370, :2254)
    -> vortex_error(dev, status)                (3c59x.c:2470, :2331)
      -> if (status & HostError)                (3c59x.c:2002)
         if (vp->full_bus_master_tx)            (3c59x.c:2008)
         -> vortex_down(dev, 0)                 (3c59x.c:2017)
           -> timer_delete_sync(&vp->timer)     (3c59x.c:2694)

Path B (media selection timer acquiring vp->lock):
  vortex_timer()                                (3c59x.c:1784)
  -> if (!ok)                                   (3c59x.c:1835)
     -> spin_lock_irq(&vp->lock)                (3c59x.c:1838)

If vortex_timer() is running on another CPU when HostError triggers
vortex_boomerang_interrupt() -> vortex_error() -> vortex_down(),
vortex_timer() blocks on spin_lock_irq(&vp->lock) while
timer_delete_sync(&vp->timer) waits for vortex_timer() to complete.

In addition, vortex_error() invokes vortex_up(dev) (3c59x.c:2019) from
hardirq context with vp->lock held; vortex_up() calls
pci_set_power_state() / pci_enable_device() (3c59x.c:1556-1559) and
mdio_read()/issue_and_wait() under irq-disabled spinlock context.

2. Why a minimal fix is non-trivial
-----------------------------------
Deferring the HostError full reset out of vortex_error() into a
work_struct interacts with several paths that currently lack a unified
outer serialization lock:
- vortex_close() (3c59x.c:2726) and vortex_suspend() (3c59x.c:848) run
  under rtnl_lock() / PM lock and must drain any pending reset work
  before freeing IRQs or suspending the device; taking rtnl_lock() in a
  reset worker would invert with vortex_close() calling
  cancel_work_sync().
- Conversely, running vortex_down() / TotalReset / vortex_up() in a
  worker without rtnl_lock() or equivalent synchronization races with
  vortex_tx_timeout() (3c59x.c:1882), ethtool/MII operations, and
  set_rx_mode() accessing hardware windows and ring state.
- vortex_error() also runs RxReset/set_rx_mode() when fifo_diag & 0x3000
  (3c59x.c:2022-2031) immediately after the full_bus_master_tx reset
  branch.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.

Thanks.

