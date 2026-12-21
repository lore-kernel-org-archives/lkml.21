Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870784;
	b=RBDqEag9F1ue+XibG9BawyY9A/eZ+3+eqBjfnhTYr6WjJNKFYWabc5+tW2RYGB4WxzA8
	 c2ZGbs5Tx9XVl5nRuiwZyRyQrtuunlYWygn8f92SiWOJdMoQ3uT+QxCrTl1pRRzpP9BoW
	 Bk67V2FsRzA3ACrJEKQShvWq3D9jYaUaDOwwU1oNS/AH3aNtNPvC8Jc8tWp3EO/hunnzP
	 EjCkoM124LLtkc1rR0RHAzBIW+/w6/2gP6ClXGRL2+i8VoBnKiWATLUiwtKeFQDsMTJom
	 P+favYqQCos5BsGY4ppRWfadTr3fnnqCwobtuwnGiTT9wwXM+x61h+g+RyNoq80UbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870784;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HmVaIOaCWUv/+lqRrfe1g0LVImDu96I+ER0lbM/+E/Q=;
	b=t47eoYfgpDntspQIAv2JqVm31KlvAA+e/JjH5p82MsxXag6x8xxPbmL080UfnrOWPus6
	 mFDmaTMhhK2KhdMp9eEAbloB7Icqtxtt6Hnemf0YLofiCBGdaQZN7HWwPwAY30NNoOsUE
	 ospNnkChUBx+w9CFq0pfj0uglquZ6akbGh02BoabUcTKYUwla4f5OAcpn5y4RNKwglQsY
	 Jayy+xHEvaIpPiBxRY/i7Sdi3Wljc85tXtWBKu7M0vK/jefGHoZyVtQk32WtQoUHwz07+
	 HIPGsikTRgF/yCC49SEC+RpClgwgdfK8Q4KMfb7BDS9sgbPOv8Ih6WHpDLOm8nDRd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UqqnyA4f;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A400F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A400F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UqqnyA4f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=HmVaIOaCWUv/+lqRrfe1g0LVImDu96I+ER0lbM/+E/Q=;
	b=UqqnyA4fVCx31i3AEKyG1YEMfc/4vvUAfIZDiXbMEP4dgykA1pJ3Jkl3T4xRD0
	rh8WpboApQvf6/aoHMLnAG4+1mqUis23qq0fMPQcXJoGyPVQ8ATl4NXBaCNPysOa
	7+dLKUkKhYrsYlyf65ZGTdLrV8/evCVR5y51cRFvGr710=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgD36xa6VClrOYKLAA--.52756S2;
	Tue, 22 Dec 2026 00:32:58 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wDHz1u3VClreTQyAQ--.47131S2;
	Tue, 22 Dec 2026 00:32:57 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Matthew Brost <matthew.brost@intel.com>,
 "Thomas Hellström" <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject:
 [BUG] drm/xe: lock inversion and g2h_worker deadlock on pf master_lock
Date: Tue, 22 Dec 2026 00:32:56 +0800
Message-ID: <179787077604.243262.4858162840456206693@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgD36xa6VClrOYKLAA--.52756S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxtryftrWktFW3AF17uF4kJFb_yoW7GF1kpF
	4SgrnxGr48XFnrXFW7Z3WUZrWDuw1rtrZxXrs3tryxCryqyF1UtFZ8Jw4Fyry7ur9ruF4q
	qr4UWa1jvr1DA3JanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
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
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGspRzUB1gAAsg

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
lock-ordering inversion between xe_gt_sriov_pf_master_mutex(gt)
(xe->sriov.pf.master_lock) and ct->lock, as well as a potential
workqueue-flush deadlock on ct->g2h_worker.

I am reporting this for design feedback rather than sending a patch
directly because resolving it cleanly depends on whether G2H adverse
event handling can avoid taking master_lock or run outside ct->lock
and g2h_worker.

1. Lock order A: master_lock -> ct->lock and LNL_FLUSH_WORK(g2h_worker)
-----------------------------------------------------------------------
SR-IOV PF configuration helpers hold xe_gt_sriov_pf_master_mutex(gt)
across blocking GuC CT requests:

  xe_gt_sriov_pf_config_restore()
      (drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:3312)
  -> mutex_lock(xe_gt_sriov_pf_master_mutex(gt))
      (xe_gt_sriov_pf_config.c:3333)
  -> pf_send_vf_cfg_reset() (xe_gt_sriov_pf_config.c:61, :3334)
  -> guc_action_update_vf_cfg() (xe_gt_sriov_pf_config.c:44, :66)
  -> xe_guc_ct_send_block() (xe_gt_sriov_pf_config.c:55)
  -> xe_guc_ct_send_recv() (drivers/gpu/drm/xe/xe_guc_ct.c:1527)
  -> guc_ct_send_recv() (xe_guc_ct.c:1400, :1531)
    -> guc_ct_send() (xe_guc_ct.c:1231, :1418)
      -> mutex_lock(&ct->lock) (xe_guc_ct.c:1238)
    -> wait_event_timeout(ct->g2h_fence_wq, ..., HZ) (xe_guc_ct.c:1444)
      -> [on timeout] LNL_FLUSH_WORK(&ct->g2h_worker) (xe_guc_ct.c:1446)
         (defined as flush_work(wrk__) in xe_device.h:300)
    -> mutex_lock(&ct->lock) (xe_guc_ct.c:1460)

The same master_lock -> guc_ct_send_block() pattern occurs in
xe_gt_sriov_pf_config_release() (xe_gt_sriov_pf_config.c:2994 -> :2969),
xe_gt_sriov_pf_config_push() (:3096 -> :430), and other PF provisioning
paths.

2. Lock order B: ct->lock (in g2h_worker_func) -> master_lock
-------------------------------------------------------------
In the reverse direction, the G2H worker holds ct->lock while
processing GUC_ACTION_GUC2PF_ADVERSE_EVENT, which calls
xe_gt_sriov_pf_config_get_threshold() to format a debug log line and
acquires master_lock:

  g2h_worker_func() (drivers/gpu/drm/xe/xe_guc_ct.c:2108)
  -> receive_g2h() (xe_guc_ct.c:2060, :2112)
    -> mutex_lock(&ct->lock) (xe_guc_ct.c:2093)
    -> dequeue_one_g2h() (xe_guc_ct.c:2036, :2094)
      -> process_g2h_msg() (xe_guc_ct.c:2053)
        -> [GUC_ACTION_GUC2PF_ADVERSE_EVENT]
           xe_gt_sriov_pf_monitor_process_guc2pf()
            (xe_guc_ct.c:1787;
             drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c:78)
          -> pf_handle_vf_threshold_event()
              (xe_gt_sriov_pf_monitor.c:44, :105)
            -> xe_gt_sriov_pf_config_get_threshold()
                (xe_gt_sriov_pf_monitor.c:60)
              -> mutex_lock(xe_gt_sriov_pf_master_mutex(gt))
                  (xe_gt_sriov_pf_config.c:2912)

Notice that xe_gt_sriov_pf_config_get_threshold() is evaluated
unconditionally as an argument to xe_gt_sriov_dbg() at
xe_gt_sriov_pf_monitor.c:59-61, even when dynamic debug is disabled.

3. Why this deadlocks
---------------------
1) AB-BA lock inversion: Path A holds master_lock and acquires ct->lock,
   while Path B (g2h_worker_func) holds ct->lock and acquires
   master_lock. Because master_lock is device-wide across all GTs
   (xe_sriov_pf_master_mutex(gt_to_xe(gt))), this can also invert
   against any GT's ct->lock.
2) Workqueue flush deadlock: If wait_event_timeout() in
   guc_ct_send_recv() times out while Path A holds master_lock,
   LNL_FLUSH_WORK(&ct->g2h_worker) synchronously waits for
   g2h_worker_func() to complete. If g2h_worker_func() is processing
   or dequeues a GUC_ACTION_GUC2PF_ADVERSE_EVENT, it blocks on
   master_lock held by Path A, preventing ct->g2h_worker from draining
   and stalling the PF config operation indefinitely.

4. Questions and possible fix directions
----------------------------------------
Could maintainers advise on the preferred boundary between CT/G2H
processing and PF config locking?

Possible directions:
1) Avoid taking master_lock inside pf_handle_vf_threshold_event()
   (e.g., maintain a lockless/atomic or separate-lock mirror of the
   configured threshold values for event reporting, or defer the
   xe_gt_sriov_pf_config_get_threshold() lookup and logging to a
   dedicated work item queued by pf_handle_vf_threshold_event()).
2) Evaluate whether process_g2h_msg() in dequeue_one_g2h() needs to be
   executed while holding ct->lock, or if releasing ct->lock around
   event dispatch is safe (note that even if ct->lock were released,
   LNL_FLUSH_WORK(&ct->g2h_worker) in guc_ct_send_recv() would still
   deadlock if g2h_worker_func() acquires master_lock synchronously, so
   decoupling threshold lookup from master_lock or deferring it off
   g2h_worker seems safer).

I have not reproduced this on hardware; it was found by code
inspection against v7.4-rc4.

Thanks.

