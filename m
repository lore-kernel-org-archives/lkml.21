Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893581;
	b=4azJiiyx39ZfJTbwVdh15oHk+lxdEkUXq7XBZHhCj4lUDl544uApQlhUhVM/VpuhcihS
	 IvPHDiC+tW0Eeim/VPWzYnEk1NUt6LuYIP3QnaDFN2Gse8DweLYzhK7/nNheQ4inAn4U3
	 Gk2PJZyDVFyJy5AL3NqaM/tzjstRMSSYxyBzU4fOpxCdGWY7fA/5OYugbzuLsQVnt7RbP
	 +tpqHugYbVcGLV7wVI4fIDCEtWNyuuSOTU9POhezeHRzqzFtdYT8Kw6vG9Ve/PIlAlPV1
	 ZVgvf14BZh2GBoT8kv/CHsNCTy+Pt0eTFdId1ZxtxkURxfnf4bp5VbtN45avTvydQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893581;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dYZDHhInYHuSUkLZAhj2DwFSfer8Sm0p2bvmdPV+gw4=;
	b=A8rfreG0WV7KSsHPWz+Pv0IPF88aKjNojRhUk/EGpW/oMI2jy+piDVXd+s3zCGey7eL1
	 Nf1BAjlbEQDyiHVstxfnTBl6jiw7EWvOfT5vPkOM0WmdSDG7cFe7qF4k8VRIw0lsGSAVM
	 wn+zwzbfn4mPcNM+5RDlmt6yPfyT6cR0S5VM7quNZW8Z3SWiV/pkd3RM6UvfndI12jNNf
	 m2sczzwPUa80sqR7UIZ1QPkeMAN8H/iRlAS7o3vBpbYFhDfWzKe5XpPxc7KSyme+6zcov
	 ep6DzhE3WTDcWt+Ur/upuU5ZZ57skKjhlgtrnez6CJd1L58Q+9HaGHf+39lxh1drhuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PZgvdGhM;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1760A606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1760A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PZgvdGhM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=dYZDHhInYHuSUkLZAhj2DwFSfer8Sm0p2bvmdPV+gw4=;
	b=PZgvdGhMwAPHZuXvq/b/nQoNlmf9pbqW24PznU0yoGy3hc8frksEnBdQGggHaw
	QCIGwz1O4j5vZ560L+EjjDMQIeawOrT5kFFwgJ0NK8Fudzar5WFZ+1J73oxJMdnk
	qmVkfgDt//cbMzRNXLTRnGjOKAB/MsMNy/aEUO8a/Os+s=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAnGSHIrSlryGq_AA--.65171S2;
	Tue, 22 Dec 2026 06:52:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAH8unGrSlrTkYzAQ--.49981S2;
	Tue, 22 Dec 2026 06:52:56 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dave Penkler <dpenkler@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [BUG] gpib: deadlock between board->big_gpib_mutex / user_mutex and
 kthread_stop(autospoll_task) in iboffline()
Date: Tue, 22 Dec 2026 06:52:55 +0800
Message-ID: <179789357509.243262.8411818569422571828@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgAnGSHIrSlryGq_AA--.65171S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXrykXrW8WF4xtr4rJr15XFb_yoWrZFWrpF
	W3WF13Jr1UKr92vFWjq3W3ZrW09anrGFWUJ3s7Ca4rGF1q9Fy0vayqqa4rAryrArWUA3Wj
	yr18urW0gF4kZw7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij
	64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_
	JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa
	7IUejZX7UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGspRmUHWwAAs7

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock in the GPIB core when iboffline() stops board->autospoll_task
while board->big_gpib_mutex is held (as well as a related lock-ordering
hazard involving board->user_mutex).

I am sending this as a bug report rather than a patch because simply
dropping board->big_gpib_mutex around kthread_stop() does not resolve
the interaction with board->user_mutex or concurrent ioctl / driver
unregister paths.

1. Deadlock between ibioctl(IBONL) and autospoll_thread()
----------------------------------------------------------
In drivers/gpib/common/gpib_os.c:605, ibioctl() acquires
board->big_gpib_mutex at line 618 via mutex_lock_interruptible(), and
under case IBONL: (lines 631-633) calls online_ioctl() (gpib_os.c:1407),
which calls iboffline(board) at line 1442 while still holding
board->big_gpib_mutex:

  ibioctl() (drivers/gpib/common/gpib_os.c:618, acquires board->big_gpib_mutex)
  -> online_ioctl() (drivers/gpib/common/gpib_os.c:632, :1442)
  -> iboffline() (drivers/gpib/common/iblib.c:240)
  -> kthread_stop(board->autospoll_task) (drivers/gpib/common/iblib.c:250)

Meanwhile, autospoll_thread() (drivers/gpib/common/iblib.c:165) acquires
board->big_gpib_mutex in three places before checking
kthread_should_stop() or completing an iteration:

  - autospoll_wait_should_wake_up() (drivers/gpib/common/iblib.c:151-163),
    called from the wait_event_interruptible() condition at line 175,
    which calls mutex_lock(&board->big_gpib_mutex) at line 155;
  - the active-check after waking up (drivers/gpib/common/iblib.c:180);
  - autopoll_all_devices() (drivers/gpib/common/gpib_os.c:278-309), called
    at iblib.c:189, which acquires board->user_mutex (line 282) and then
    board->big_gpib_mutex (line 284).

If autospoll_thread() blocks on board->big_gpib_mutex while iboffline()
holds it and waits in kthread_stop(board->autospoll_task), both threads
deadlock.

2. Why simply dropping big_gpib_mutex is insufficient
-----------------------------------------------------
1) board->user_mutex vs. kthread_stop() deadlock:
   Userspace can acquire and retain board->user_mutex across ioctls via
   IBMUTEX -> mutex_ioctl() (drivers/gpib/common/gpib_os.c:672-673,
   :1701).  If a task holds board->user_mutex and issues IBONL (offline),
   iboffline() calls kthread_stop(board->autospoll_task) while
   autospoll_thread() may be blocked in autopoll_all_devices() at
   mutex_lock_interruptible(&board->user_mutex) (gpib_os.c:282).  Because
   kthread_stop() does not deliver a signal to wake an interruptible
   mutex wait, autospoll_thread() remains blocked on board->user_mutex
   while the holder waits in kthread_stop().  Introducing a separate
   online serialization mutex above big_gpib_mutex also creates a
   user_mutex -> online_mutex -> kthread_stop() -> user_mutex cycle.

2) Unsynchronized callers across IBONL and gpib_unregister_driver():
   Unlocking board->big_gpib_mutex for IBONL requires coordinating
   online_ioctl() (including board->config.init_data at gpib_os.c:1422-
   1446), gpib_unregister_driver() (gpib_os.c:2110-2111, which calls
   iboffline() and clears board->interface without big_gpib_mutex), and
   long-running I/O ioctls (IBCMD/IBRD/IBWRT/IBWAIT) that also drop
   board->big_gpib_mutex (gpib_os.c:744, :769, :800; iblib.c:652).

3. Possible fix directions
--------------------------
1) Signal or check a board-offline / stopping state before waiting on
   board->user_mutex in autopoll_all_devices() (or avoid holding
   user_mutex across IBONL offline transitions / use
   mutex_trylock(&board->user_mutex) when kthread_should_stop() is
   checked, or wake/interrupt the kthread cleanly).
2) Define a clear lock hierarchy between online/offline teardown
   (including drivers/gpib/include/gpib_types.h struct gpib_board),
   gpib_unregister_driver(), and board->big_gpib_mutex so kthread_stop()
   and board->interface->detach() are serialized without holding locks
   needed by autospoll_thread().

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred locking design
would be appreciated.

Thanks.

