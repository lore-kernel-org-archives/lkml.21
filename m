Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492811;
	b=nKRWjn5UhiKOC2EHUJiiMZ9OF9vTiILT3Kp/ZBu5se9fuTg/CP5CioPUxNx5Gv1An1+e
	 XDrxEek6JYYxnAJJNKylEH2qCvA+wIBRGjjhlahLdviALqpDiQAKBO2QPKtsLlLgNmS99
	 OxxDzA/QhYZpWDx7TUupMbqK+T4Oabg1azjEpA4NQOtI55Jb+tepbz6uy383L6exlNQ8Z
	 Hx+T5WKgD9bWcFnEsTiuiEHwjc3kk5xqEYyJaagmFZzauZ0dOyGbM2BA0nSa/0/bza7r3
	 UOo0T3BSem2TJ/VCRrI+VA57eZ6+6wnNp7qcMcdxhH+lEnzMlBiDSlF+eOIb+64Hz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492811;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JfQ1dim0PvzAKd3yF7k6FgKj7Grg9+nZ0sVEn4xNQLw=;
	b=ms9LgP6aOIJOvrBL/1KEDoHW1IIv8m/NC/OFhPYa7Jz1FkMIbIaQLlp2b0UF6BFBQWr+
	 065BmdcqZt/VTE27LnxBX2vXzochf9HI7mRcuHueLmor+7UBOC2OruoMjtUwBnGawbr4O
	 gc9n9/21pyz21oqUpfJ5yK2azStRLXKwGq6wZSlRP/1ymr/BQPrrM+fkcwUKRRlDMRtmJ
	 aJgnaLJwf4pNi107JlJJxMlAkCF1AH9b1jE7hD/XQvuXLtoBG+5r7kA/L6mJdnomdlPAy
	 HY8k6ajp+abr+BCCanOmdm7YHIqSi8IpCaY5li2Sz758epKj1v9UrtvhGgcItmubOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PgTaMS7V;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43368606A31F;
	Mon, 28 Dec 2026 21:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43368606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PgTaMS7V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=JfQ1dim0PvzAKd3yF7k6FgKj7Grg9+nZ0s
	VEn4xNQLw=; b=PgTaMS7VXuBavPlOBUgZhirkQyON3sBnDG41F1gioeROt5+ymK
	SZ6HQtaWoFqLXg7XcftuLjYABusAdIhM7rpzBHRoG/tv30UDbiXBLQq2IaMO/DOW
	vfxo2nft1WENNHTc4D1aE3n1gTmj12F0bThrIGhdKgcKtrlK1oHYmu96g=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQC3iDyB0jJr0VpEAA--.33375S2;
	Tue, 29 Dec 2026 05:20:01 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: Chris Snook <chris.snook@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Zekun Shen <bruceshenzk@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: alx: Cancel link and reset work after dropping the mutex
Date: Tue, 29 Dec 2026 05:19:58 +0800
Message-ID: <20261228211958.71065-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179849128850.3287.14240660377418107112@kernel.org>
References: <20261228205033.69420-1-wang-p23@mails.tsinghua.edu.cn> <179849128850.3287.14240660377418107112@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQC3iDyB0jJr0VpEAA--.33375S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGFWkCr1rJFyDGw43uryrXrb_yoW5Zr1Upa
	9xW3yIyr4UXryavF1jyrs7ur15Ja1UJryUGFn5Gr95Xa1rAr17Kryrt3W8tFyDG393Aa12
	kr4jq342yr1DAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUspB-DUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

On Mon, Dec 28, 2026 at 08:54:48PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue was discovered by a static concurrency/deadlock analysis tool
scanning for synchronous work cancellation under held locks, followed by
manual code inspection of drivers/net/ethernet/atheros/alx/main.c.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

On hardware, alx_intr_handle() and alx_tx_timeout() can schedule
link_check_wk or reset_wk before alx_stop() or alx_suspend() acquires
alx->mtx and reaches alx_free_irq() inside __alx_stop().

Since QEMU does not emulate an Atheros alx NIC, we triggered and verified
the deadlock at runtime in a 5-vCPU x86_64 QEMU SMP VM (with
CONFIG_PROVE_LOCKING=y) using a small out-of-tree kernel module that
schedules alx->link_check_wk concurrently with alx_stop() on an
initialized alx_priv instance.

Before this patch, alx_stop() and alx_link_check() hang permanently in a
mutual wait and produce the following lockdep circular locking report:

  ======================================================
  WARNING: possible circular locking dependency detected
  7.4.0+ #2 Tainted: G           O
  ------------------------------------------------------
  exp4_run/99 is trying to acquire lock:
  ffff888004a65070 ((work_completion)(&alx->link_check_wk)){+.+.}-{0:0}, at: __flush_work+0x62/0x460

  but task is already holding lock:
  ffff888004a65188 (&alx->mtx){+.+.}-{4:4}, at: alx_stop+0x2a/0x120

  which lock already depends on the new lock.

  the existing dependency chain (in reverse order) is:

  -> #1 (&alx->mtx){+.+.}-{4:4}:
         __mutex_lock+0xb8/0xd10
         mutex_lock_nested+0x16/0x20
         alx_link_check+0x22/0x240
         process_scheduled_works+0x38b/0x730
         worker_thread+0x240/0x370
         kthread+0x108/0x130
         ret_from_fork+0x143/0x260
         ret_from_fork_asm+0x11/0x20

  -> #0 ((work_completion)(&alx->link_check_wk)){+.+.}-{0:0}:
         __lock_acquire+0x1804/0x3090
         lock_acquire+0xdf/0x280
         __flush_work+0x32a/0x460
         cancel_work_sync+0x5d/0x80
         alx_stop+0xc8/0x120
         ...

  other info that might help us debug this:

   Possible unsafe locking scenario:

         CPU0                    CPU1
         ----                    ----
    lock(&alx->mtx);
                                 lock((work_completion)(&alx->link_check_wk));
                                 lock(&alx->mtx);
    lock((work_completion)(&alx->link_check_wk));

   *** DEADLOCK ***

With this patch applied, the same concurrent test completes cleanly with
no hang and no lockdep warning.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

The change was tested in the x86_64 QEMU SMP virtual machine setup
described above; it was not tested on physical Atheros alx NIC hardware.

Best regards,
Pei Wang

