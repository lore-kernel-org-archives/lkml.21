Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882104;
	b=YUHN5/uzi60e0KsJdqXTinpxXFyZmIdaDOcZGGnIhrBGUMwj3vSNg4Z1YzOpHxW7pXSJ
	 9RWWQQgRP3rcETjcVbEIVbY5PQBoWr5lpPvQzCkSBOJas3uQtBxR9bYK6CB8dIGC3bbiL
	 g2UmsyeiEzQKwmZ96yiP1l0uu+C7SydAnzEVM6YNE3XpytwzXpl81mXowc208HUPUHUsX
	 6/Zc513kEJwOoVycBWojJ2LQUfTVmw6dFcEyzAYss5x/Xebj0Ych9/15orlS9FpunTniM
	 MPbayxO/S57rE4gn+qdAXt1cOI0ogEJPtpYFe6ZIidQF+4daZFh+BIOx9raQebxthmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882104;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XgMjPnUwqhd+8kDvc4PCv/UANg8nhPxLTNvgnwwwvkE=;
	b=UFlwtNu7394p1quEdq6OJpfWBZWjIARkKqDYp+8Ma57lI+SrAs7Z+p39KdqWSeJ/B7wg
	 ohK8afzeHYlWZF4lv1wYkgfS2PfGj/R+1ppEGplvHtJqfh6DcLasrEDrFQuzcJNyRRV+c
	 1Vzew30kJGo//S0UtPW1VDTpuvti/Zdf1QTrH5QKexvU0JdsczxfBmTMt1wVXKNVK+Tc6
	 wy5ZjzIaPiS2rZE5AYDltq9R7wre3IKMoEi+2FQxM+K8g9D+4FZ201XInzDnaTgJmq7UJ
	 6yXUzJP2O4Xmw9x5nhC2efV7jenViQoCbzxRoNOUTLpE+iscSTGVKWdTADVCj0GoUpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DpaScyS0;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A4AB606A31A;
	Mon, 21 Dec 2026 19:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DpaScyS0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=XgMjPnUwqhd+8kDvc4PCv/UANg8nhPxLTNvgnwwwvkE=;
	b=DpaScyS0SqvE+jkAhJ2CI9OfqtYrhaSjG4L/+xRvKejZrqe1IsYgF/wwPQJ0Oz
	8jHGsEUNgSgUlWAz3lRB1nS0cmx1hePCnwX+C/aai7mk3MBLNvbV6VVWB3A9SNpP
	taNx1GNhAqoNzV4G4Xv5g/PxJt8Hkq4s+mNYU6Rk9x9cw=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgC3Zh7ygClrPzO_AA--.44409S2;
	Tue, 22 Dec 2026 03:41:38 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnwgClrZsoyAQ--.47429S2;
	Tue, 22 Dec 2026 03:41:37 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [BUG] wifi: ath12k: ag->mutex/core_lock deadlock in
 ath12k_core_hw_group_create()
Date: Tue, 22 Dec 2026 03:41:36 +0800
Message-ID: <179788209634.243262.4974251892845813877@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgC3Zh7ygClrPzO_AA--.44409S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCw48CFW8XrWDJrykAFyUAwb_yoWrAw48pF
	Z3WFsFya48ua18Wr4DXw4xZ34xXa48CFZ5Xr15J3W8CFn8CF13ta1ftF1vvFZrKFW2y3Z0
	9w45ZrW8Ary7JaUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij
	64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_
	Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUfeTYUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUE-AABsc

Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and wanted to report it for your confirmation.  Please let me
know if you need any further details or if you have a preferred fix
direction.

Thank you very much for your time.

Best regards,
Keqin Zhang

While auditing probe and teardown synchronization in
drivers/net/wireless/ath/ath12k/core.c and
drivers/net/wireless/ath/ath12k/qmi.c, we found a deadlock between
ath12k_core_init() / ath12k_core_hw_group_create() and the asynchronous
QMI event worker ath12k_qmi_driver_event_work() (verified on v7.4-rc4,
commit 7cd8495c0f16).

Summary
-------
ath12k_core_init() holds ag->mutex across ath12k_core_hw_group_create(),
which also acquires ab->core_lock around ath12k_core_soc_create() and
its rollback loop calling ath12k_core_soc_destroy().  Both paths invoke
ath12k_qmi_deinit_service() -> cancel_work_sync(&ab->qmi.event_work).
Meanwhile, ath12k_qmi_driver_event_work() handles
ATH12K_QMI_EVENT_FW_READY by calling ath12k_core_qmi_firmware_ready(),
which acquires ag->mutex and then ab->core_lock.

Call Paths
----------
Path A (probe / group creation error rollback):
  ath12k_core_init()                  [core.c:2246]
    -> mutex_lock(&ag->mutex)         [core.c:2262]
    -> ath12k_core_hw_group_create()  [core.c:2165, called at :2268]
      -> mutex_lock(&ab->core_lock)   [core.c:2177, 2197]
      -> ath12k_core_soc_create()     [core.c:852] (err_qmi_deinit: :879)
         or ath12k_core_soc_destroy() [core.c:883] (:888)
        -> ath12k_qmi_deinit_service() [qmi.c:4155]
          -> cancel_work_sync(&ab->qmi.event_work) [qmi.c:4161]

Path B (QMI firmware-ready worker):
  ath12k_qmi_driver_event_work()      [qmi.c:4044]
    -> ATH12K_QMI_EVENT_FW_READY      [qmi.c:4081]
      -> ath12k_core_qmi_firmware_ready() [core.c:1348, called at qmi.c:4094]
        -> mutex_lock(&ag->mutex)     [core.c:1371]
        -> mutex_lock(&ab->core_lock) [core.c:1372, 1403]

How Deadlock Triggers
---------------------
1. Single-device group: ath12k_core_soc_create() starts QMI via
   ath12k_qmi_init_service() (core.c:861) before ath12k_hif_power_up().
   If FW_READY arrives on ab->qmi.event_work before ath12k_hif_power_up()
   returns an error, event_work blocks on ag->mutex (core.c:1371) while
   err_qmi_deinit calls cancel_work_sync(&ab->qmi.event_work) with both
   ag->mutex and ab->core_lock held.
2. Multi-device group: once device 0 succeeds ath12k_core_soc_create(),
   its QMI worker can reach ath12k_core_qmi_firmware_ready() and block
   on ag->mutex.  If device 1 then fails ath12k_core_soc_create(), the
   destroy: loop (core.c:2191-2200) calls ath12k_core_soc_destroy(ab[0])
   while still holding ag->mutex (and ab[0]->core_lock), deadlocking in
   cancel_work_sync(&ab[0]->qmi.event_work).

Why This Is Non-Trivial
-----------------------
Simply dropping ab->core_lock in ath12k_core_hw_group_create() is
insufficient because ath12k_core_init() still holds the outer ag->mutex
across the entire call (core.c:2262-2276), and
ath12k_core_qmi_firmware_ready() acquires ag->mutex first.  Furthermore,
dropping ag->mutex around soc_create/soc_destroy rollback without group
lifecycle synchronization could race with concurrent ath12k_core_deinit()
/ ath12k_core_hw_group_destroy() / ath12k_core_hw_group_unassign() on a
partner device in a multi-device group, and setting
ATH12K_FLAG_UNREGISTERING does not unblock an event_work instance that
already passed the check at qmi.c:4059.

Possible Fix Directions
-----------------------
1. Perform QMI deinit / cancel_work_sync(&ab->qmi.event_work) strictly
   outside both ag->mutex and ab->core_lock (for example, marking the
   group as tearing down or unassigning/detaching under ag->mutex first
   and destroying SoC resources after dropping ag->mutex).
2. Alternatively, decouple QMI service registration from
   ath12k_core_soc_create() under ag->mutex so event_work cannot run
   before group creation completes.

Could the maintainers advise on the preferred locking and group-teardown
design here?

