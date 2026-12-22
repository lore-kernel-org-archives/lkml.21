Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927183;
	b=2JfYacr1N2/zMwQt0VPJitv2AZGbB3HzHqQjG7vEr21TQ8FY54HoVWrGycRPE6wih1mV
	 Q4r8XW6IVEcAT0GDqOW9Rqpp0DG1JbPfZuU5U1/ag7mAiu9I6E4zmMSkRmYzxFfRl5jUC
	 lsfTO+j9lxPZLcfrZiljt4AevC/TQe2ZB8BbsU2+h+u9mMcuH0Ou72Jr1K1ka+THazl/E
	 nLLHhbPt/CCZgzz/JHXj5zPyD6HYB26zwrEKFniTDnHBnsJQVzB6XVXG11cLHdbkWDO2l
	 tyFIKosb3XsLFWM39raNKOQT/uZKRxKEpFCUL0xyWwB6cEe73hDoA5kTm/T5KnrdC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927183;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fBvJ1GQV3pNKRTAIG9lx7V5xU6q/DVPei1k7KW29Nlo=;
	b=IhP7xQRfZDaT/CGosP5p1XHrr6s7NcwEZQNaP1Md6ZjMCQ64bv3DCVCe72D4etZPQWwa
	 tcKEqDwE5yXM4eMwxXwyNgV14maxQcPcSgqHrkbWQq/5+jIERS3Zn819By8rl9qaxkO3F
	 3S+eS/8VUsZDfVGEa4tFzYfCCQ7Jx4kbNcfQUDirnmxA8GzTir++EGB+2a17rFr7iQf7+
	 IfVctF6fTPG63btEGvTwsKvR72hdr8MntqLARxPLxwbWaOyaiKciAO2UvaTrMqQd5jKUT
	 DEdbGf/bWzVJ2OmiAZw06CLJc+HaZ/LObgU9A9x6dvB5vPyPrk/4PoWPSs8kGeT/X9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kytp6JC2;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBD30606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kytp6JC2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=fBvJ1GQV3pNKRTAIG9lx7V5xU6q/DVPei1k7KW29Nlo=;
	b=kytp6JC2TOfOcZDElzl/lj21MP2Vej0JH8WT//kEJ4Xn6VkbYfbo+hYPcDO2wF
	3oc9vLP95a0D4MObyxgNvqvIAO2OKB0NxbIGKuSCPe7VZrRfA437CHHDnmFvjBxl
	7LoP929I0qj5mBNqG4gSckJ1Yl2CCHrug96CnTMbxnLWA=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnXxoKMSprQ4OMAA--.50547S2;
	Tue, 22 Dec 2026 16:12:58 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBXXl4HMSprprUdAQ--.2293S2;
	Tue, 22 Dec 2026 16:12:57 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [BUG] xen/pvcalls: deadlock in backend_disconnect() holding
 socket_lock across destroy_workqueue()
Date: Tue, 22 Dec 2026 16:12:56 +0800
Message-ID: <179792717634.243262.9598188321358830915@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAnXxoKMSprQ4OMAA--.50547S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXrykAFyrAr1UCFy8GFy7trb_yoWrKw4DpF
	y3Gr43tr4kArn3Zr9rAa1xWryUZw47Kw13Gw1UGF9ayrsFkr4Yq3yjya1FyrWUKF9rAF4U
	Jw4xKry7CFnFk3JanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUf0edUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzUlQQAAsR

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock in the Xen pvcalls backend driver when backend_disconnect()
tears down passive socket mappings while holding fedata->socket_lock.

I am sending this as a bug report rather than a patch because simply
dropping fedata->socket_lock around teardown while fedata->irq is still
bound opens concurrent request-ring races, whereas moving
unbind_from_irqhandler() earlier conflicts with work items still calling
notify_remote_via_irq(fedata->irq).

1. Deadlock between backend_disconnect() and __pvcalls_back_accept()
--------------------------------------------------------------------
In drivers/xen/pvcalls-back.c:1003, backend_disconnect() acquires
fedata->socket_lock via down(&fedata->socket_lock) at line 1014 and
iterates fedata->socketpass_mappings (lines 1020-1032), calling
pvcalls_back_release_passive() (line 1030) while still holding
fedata->socket_lock:

  backend_disconnect() (drivers/xen/pvcalls-back.c:1014, holds fedata->socket_lock)
  -> pvcalls_back_release_passive() (pvcalls-back.c:467)
  -> destroy_workqueue(mappass->wq) (pvcalls-back.c:478)

Meanwhile, pvcalls_back_accept() (pvcalls-back.c:754) queues
mappass->register_work (__pvcalls_back_accept) onto mappass->wq.
__pvcalls_back_accept() (pvcalls-back.c:522) calls
pvcalls_new_active_socket() (line 567), which attempts to acquire
fedata->socket_lock:

  __pvcalls_back_accept() (drivers/xen/pvcalls-back.c:567)
  -> pvcalls_new_active_socket() (pvcalls-back.c:316)
  -> down(&fedata->socket_lock) (pvcalls-back.c:372)

If __pvcalls_back_accept() is pending or running on mappass->wq when
backend_disconnect() calls pvcalls_back_release_passive(),
destroy_workqueue(mappass->wq) waits for __pvcalls_back_accept() while
__pvcalls_back_accept() blocks on fedata->socket_lock held by
backend_disconnect().

Note also that backend_disconnect() currently drains
fedata->socket_mappings (lines 1015-1018) before
fedata->socketpass_mappings (lines 1020-1032), so any active
sock_mapping created by __pvcalls_back_accept() during passive
teardown would be added to fedata->socket_mappings after active sockets
were already drained.

2. Why a simple lock-drop in backend_disconnect() is unsafe
-----------------------------------------------------------
In backend_disconnect(), unbind_from_irqhandler(fedata->irq, dev) is
called at line 1035, after the socket teardown loops and up(&fedata->socket_lock)
at line 1033.

1) Dropping fedata->socket_lock while fedata->irq is still active:
   Releasing fedata->socket_lock around pvcalls_back_release_passive() /
   pvcalls_back_release_active() allows the threaded IRQ handler
   pvcalls_back_event() (pvcalls-back.c:896) -> pvcalls_back_work()
   (pvcalls-back.c:868) to run concurrently and call pvcalls_back_bind()
   (line 667), pvcalls_back_connect() -> pvcalls_new_active_socket()
   (line 372), pvcalls_back_accept() (line 734), or pvcalls_back_poll()
   (line 782).  New entries can be inserted into socketpass_mappings or
   socket_mappings after backend_disconnect() finishes draining them and
   before kfree(fedata) (line 1039), causing leaked sockets/workqueues
   and use-after-free of fedata.

2) Moving unbind_from_irqhandler(fedata->irq, dev) before teardown:
   Simply unbinding fedata->irq before draining passive sockets is also
   unsafe because __pvcalls_back_accept() (pvcalls-back.c:584-591) and
   pvcalls_pass_sk_data_ready() (pvcalls-back.c:612-624) write to
   fedata->ring and call notify_remote_via_irq(fedata->irq) before
   mappass->sock is released and mappass->wq is destroyed.

3. Possible fix directions
--------------------------
1) Quiesce incoming frontend requests first (e.g. disable_irq(fedata->irq)
   or mark fedata as disconnecting under socket_lock so pvcalls_back_event()
   stops dispatching new commands), then tear down passive sockets
   (releasing socket_lock around pvcalls_back_release_passive()) before
   active sockets (releasing socket_lock around
   pvcalls_back_release_active()), and finally call
   unbind_from_irqhandler(fedata->irq, dev) before unmapping the ring and
   freeing fedata.
2) Ensure pvcalls_back_accept() / pvcalls_back_poll() / pvcalls_back_listen()
   also do not race with sockpass_mapping lookup-then-unlock against
   pvcalls_back_release() while the event IRQ is active.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred teardown order
would be appreciated.

Thanks.

