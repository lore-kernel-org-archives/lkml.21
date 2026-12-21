Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887727;
	b=cfdPfK1Ugja59piKP0eVHC0BpfjfCYjToXWcF/F4OftSKKq9gIkCdogPAuWM9bNU7z5/
	 jgGbI8YUzOvUaKL9SD1XzsNSISHxzHCf29WggEJUVyIGZ5J/vYombpxqAHEz0MctVDARP
	 WakzmFdbH9yQAMCswvI4SL5XNK/tTHjKWiUgRowdKSvHxqDErIZAGrfw/ZOdPibeb7YzQ
	 0w7/RRJ6mQml2Zn4TwuEfl5eednxlNi0R2wNLW2x0Ks3ZqZdYEMBezCWJx5ltIiLYpa4z
	 V8KfmVYc6dpxc5vGc/BITli4YbnYcd6Lx8WhzjQDK5xLBdtMe5fKGwqxvzLs8/MEVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887727;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=U7efO9gN+HfewMeV7oqPRU+7YWMu6OGk36857SXTFes=;
	b=ISSm+DmvmwDuYbQY1gc0NMyY/5UfsmE/6r4cAJedG6q0FuryHqtLjmA7QY7FbUMrbEnB
	 WAmAdaediEZfrjSvvcazBgRTCIH0cA4HxiOiUlM+MQoRSBzeFSK2wThe3qAl2aPWV0uoL
	 Czzfh2B1YOyYpmdwS/t6BaoZ8Wfafakb4PCBNpfUgp9rkloRqEgcV6QWGO9J+u66UgyH9
	 FKjCMDKjSQwYWrVO1x8cTAIwXt3cXb2FyEugsCfezlKUYN9Q3yej4jM76yyYnrlQgAYtR
	 mLC171wfHvAYUUlgL7OF77S/yaAhJHeeF7zrBp3BLIcUrMBK4SB0GPPwJKLyNNERmGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=MeD5FxW6;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88820606A31A;
	Mon, 21 Dec 2026 21:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88820606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=MeD5FxW6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=U7efO9gN+HfewMeV7oqPRU+7YWMu6OGk36857SXTFes=;
	b=MeD5FxW6aNrgygytYK+9+oZYqZ0n7TEleU3uP0sGIMGL/rPFrJfl+e6GHONOyp
	g6FJcdVMqOMgBziR8T22LmLU/lw6UjQtgHIN4NdiheGFBdWGiN1JHPEVUxVcHcnU
	6HBg2GBcDN4Jlj3kkYNLuY0ZZ3bqKwxRK5UHJXGtJOZzk=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAHtx7olilrR06_AA--.44716S2;
	Tue, 22 Dec 2026 05:15:20 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDHsOjllilr8gYzAQ--.48090S2;
	Tue, 22 Dec 2026 05:15:18 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Pavan Chebbi <pavan.chebbi@broadcom.com>,
 Michael Chan <michael.chan@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] tg3: rtnl_lock deadlock in tg3_reset_task()
Date: Tue, 22 Dec 2026 05:15:17 +0800
Message-ID: <179788771749.243262.15216793041515259081@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgAHtx7olilrR06_AA--.44716S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1UKw4UGr45uFy5WF1fCrg_yoW5Gry7p3
	W3tFy3Ka45Xr1qvFWIg3WrAr1UJa1Fk3y7Gr1xtFsYka1jyr4UKF1IkFyxuFW3Gry3AF9I
	qw1jg3yUuF4UJFUanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_JF0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnuOJ7UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUGVwAAs0

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), tg3_stop() and tg3_suspend() in
drivers/net/ethernet/broadcom/tg3.c call tg3_reset_task_cancel() ->
cancel_work_sync(&tp->reset_task) while holding rtnl_lock(), whereas
tg3_reset_task() unconditionally blocks on rtnl_lock().

1. Deadlock call paths
----------------------
Path A (close / set_channels / suspend holding rtnl_lock):
  tg3_close()                        (drivers/net/ethernet/broadcom/tg3.c:11872)
  / tg3_set_channels()               (tg3.c:12830) [both under rtnl_lock()]
  -> tg3_stop(tp)                    (tg3.c:11780)
    -> tg3_reset_task_cancel(tp)     (tg3.c:7249, :11784)
      -> cancel_work_sync(&tp->reset_task) (tg3.c:7252)

  tg3_suspend()                      (tg3.c:18207)
  -> rtnl_lock()                     (tg3.c:18212)
  -> tg3_reset_task_cancel(tp)       (tg3.c:18217)
    -> cancel_work_sync(&tp->reset_task) (tg3.c:7252)

Path B (reset worker acquiring rtnl_lock):
  tg3_reset_task()                   (tg3.c:11275)
  -> rtnl_lock()                     (tg3.c:11280)

If tg3_reset_task() is queued or begins executing before tg3_stop() or
tg3_suspend() acquires rtnl_lock(), tg3_reset_task() blocks on
rtnl_lock() while tg3_reset_task_cancel() waits indefinitely in
cancel_work_sync(&tp->reset_task).

2. Why a minimal fix is non-trivial
-----------------------------------
- Simply replacing rtnl_lock() in tg3_reset_task() with a
  rtnl_trylock() / usleep_range() polling loop is fragile, and note also
  that tg3_stop() (tg3.c:11784) and tg3_suspend() (tg3.c:18217) invoke
  tg3_reset_task_cancel() *before* tg3_netif_stop() and
  tg3_timer_stop(), meaning TG3_FLAG_RESET_TASK_PENDING can be cleared
  while tg3_timer() (tg3.c:11106) or tg3_tx_timeout() (tg3.c:7312) can
  still call tg3_reset_task_schedule() and re-set the flag / re-arm
  reset_task.
- Furthermore, tg3_reset_task() uses rtnl_lock() to synchronize with
  dev_close() on failure (tg3.c:11318), netdev_lock(tp->dev), and
  ethtool/interface state transitions across multiple call sites
  (tg3_remove_one, tg3_shutdown, tg3_io_error_detected).

Possible fix directions:
- Replace the raw rtnl_lock() + cancel_work_sync() pattern with
  wiphy/netdev-style trylock/requeue or a dedicated reset serialization
  state that cancels/stops timer and NAPI before cancelling reset_task
  (or moves reset_task cancellation outside rtnl_lock() where
  applicable, while ensuring tg3_reset_task_schedule() cannot re-arm
  after teardown begins).

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.

Thanks.

