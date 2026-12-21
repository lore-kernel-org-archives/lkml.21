Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883443;
	b=kgZiDbTyfCJR5v5TlYcschOUrB1zMt9avAUuk33rv8HJp7iMPFN1Xxqyl9mcqnCXPFIp
	 qTzU1L/vUK83l16QZ4Jmws+ttqiQE8u1LtmrN2pbGbu3lyXcqCC/tvgx4tvo7yv/PXvGT
	 UiMYbjpt3LDRwrn7sMNTVO4BYoy4BYZhYwKefcXGFr/ytx0iCyD/lD8UTQQPbi8dreit4
	 OmP17RXBYK0YLhMHfhHHTw+G+1BzvOCHcXlHf1eqzULMqOcojkVhsbapN7Q/yPHHv7f9e
	 6RThzBxmxEpcTyHqI+010HCvmLoxx4gWyC1j3FI/y8380peH353ZkUJ3GGUMRUenB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883443;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qFwoNLXF2JlaMKxhKOwhI2y1P44GIMp88rmOeJ+1NTg=;
	b=HR+qHgpWSuwinATwfLbr/JfXgqy5ChqH4LLg5+LGaqgSPGE2JXvYFax5fT+KxTyBIUcG
	 K/CR17QWZvAc0qFuNt4RmZurcjJ0+C3/fydVJCfTt8qHPwEtDYzGs/7McfvfHppBWIZim
	 V7QqWEpAj5fs3ItdUbOj+Y0cyjkyHaQgwjkEkqL4PWKR6lRh/t/VRD0vknK2jYgq2DMlS
	 Sv3fLH6OSiRdiRivVKBVAlfBjzj4bno+vqhLnIsZDMd62M7xCbZ2sHhcblbgWcLt2AkqK
	 9ZKD1w/9gZmXxHLDqUIV/nbsDItQ8lNQMZi26wguI64OMw3L+uCZVtv7IGQQMG3W4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=M3UCK1z4;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68AE5606A334;
	Mon, 21 Dec 2026 20:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AE5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=M3UCK1z4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=qFwoNLXF2JlaMKxhKOwhI2y1P44GIMp88rmOeJ+1NTg=;
	b=M3UCK1z4kk5rri5MO5z+SKBPZJXmVnI0lIOx3PwQi0Vl2P5ey9xMbZoS39FopI
	cltHFWALM3tmhjSaGTxCxa6ilk2o35cBKoGIgraXf1KIICRHuBH1ertbF3QFeQvq
	XRZ4OTe7gnd0Dj1NXr9K5jroBtxqKe9dDc5z4hY4Z3Pfc=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBnnxouhilrNLeLAA--.48722S2;
	Tue, 22 Dec 2026 04:03:58 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wD34ekrhilr+NgyAQ--.48534S2;
	Tue, 22 Dec 2026 04:03:57 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Chris Snook <chris.snook@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] net: alx: deadlock on alx->mtx in __alx_stop()
Date: Tue, 22 Dec 2026 04:03:55 +0800
Message-ID: <179788343555.243262.10403007948040472898@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgBnnxouhilrNLeLAA--.48722S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXFW7KFWUGw47Zr17tFW7XFb_yoW5XF4rpa
	y3KFZrt3y0q34xZ3y7KF10yFy8A3y3trZrCrnxGFs5ZwnrZFZ0kr40y3Z5uFWDK392yF42
	vrsxXrW5Ar4DAF7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_JF0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUf0edUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGspRmUFcgAAsQ

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), __alx_stop() in
drivers/net/ethernet/atheros/alx/main.c calls cancel_work_sync() on
alx->link_check_wk and alx->reset_wk while holding alx->mtx, while both
work handlers unconditionally acquire alx->mtx.

1. Deadlock call paths
----------------------
Path A (interface stop / suspend holding alx->mtx):
  alx_stop()                         (drivers/net/ethernet/atheros/alx/main.c:1362)
  -> mutex_lock(&alx->mtx)           (main.c:1366)
  -> __alx_stop(alx)                 (main.c:1367)
    -> cancel_work_sync(&alx->link_check_wk) (main.c:1263)
    -> cancel_work_sync(&alx->reset_wk)      (main.c:1264)

  alx_suspend()                      (main.c:1901)
  -> rtnl_lock()                     (main.c:1908)
  -> mutex_lock(&alx->mtx)           (main.c:1911)
  -> __alx_stop(alx)                 (main.c:1912)
    -> cancel_work_sync(&alx->link_check_wk) (main.c:1263)
    -> cancel_work_sync(&alx->reset_wk)      (main.c:1264)

Path B (work handlers acquiring alx->mtx):
  alx_link_check()                   (main.c:1373)
  -> mutex_lock(&alx->mtx)           (main.c:1379)

  alx_reset()                        (main.c:1384)
  -> mutex_lock(&alx->mtx)           (main.c:1388)

If either link_check_wk or reset_wk is pending or has started running
before alx_stop() / alx_suspend() acquires alx->mtx, the worker blocks
on alx->mtx while __alx_stop() waits indefinitely in cancel_work_sync().
(Note also that alx_check_link() at main.c:1347 can queue reset_wk via
alx_schedule_reset() while holding alx->mtx.)

2. Why a minimal fix is non-trivial
-----------------------------------
Simply unlocking alx->mtx around cancel_work_sync() inside __alx_stop()
interacts with paths that do not hold rtnl_lock():
- The PCI AER callbacks alx_pci_error_detected() (main.c:1948),
  alx_pci_error_slot_reset() (main.c:1974), and alx_pci_error_resume()
  (main.c:2000) synchronize via alx->mtx without rtnl_lock(), so
  dropping alx->mtx mid-teardown in __alx_stop() exposes hardware reset /
  PCI disable / activate transitions unless coordinated with AER.
- Also in __alx_stop(), alx_halt() -> alx_netif_stop() (main.c:1113)
  only calls netif_tx_disable() and napi_disable() when
  netif_carrier_ok(alx->dev) is true, so care is needed around teardown
  ordering relative to cancel_work_sync() and alx_resume() error paths.

Possible fix directions:
- Introduce an outer serialization boundary (or refactor alx_stop() /
  alx_suspend() so alx_free_irq(), quiescing, and cancel_work_sync()
  complete before acquiring alx->mtx for alx_halt() / resource teardown,
  while coordinating PCI AER callbacks via rtnl_lock() or an explicit
  lifecycle state).

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.

Thanks.

