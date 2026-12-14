Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=t3+ASOcyh/er8FK1F/O11JhdwaqJ5DtkvaPHKR4kAS2YjjJW5oOLe8zw9htxgkDWfoDn
	 +e8z8r8O8FZu9ZJpn3uN0NIztLfvrM20iwr+C6504Dc3+oyxQfhalsviaZGoALCA7RRfX
	 e5IqifAXfJsL3AWAB1/ErPX5bqGtQTvFTArfNaJqXkqJ4WYF3/CYpLpRxlojpjcFI+ryZ
	 F4ICX1hnlxuRPJVDMQmqUQALKYAD9O+6L4Z5VChh9lzXcKNZNmHlp9uVtVyObLGLJQqDy
	 5XVzh1FfC4tnyNWx4zy/Opcm7wAQKECrRoQdnT6rMSTYr93R4xVOQQ/eMIhgCx0FIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NXMrWEbmdR9mOB7PoEORcatgA2jAOPvtWmtS9d/zxjo=;
	b=qmOAirRHGlNkNwS0VLzfgwy10p72ADKdtH88epVywVu++BLaifofmFh7BCFsx13QofUf
	 4LlQYWjsqBFSGWPSnv+oIU8VWABbwc5H7B/0JaGcA1hSVcK9koj4jzNarpBdbBbjVXCe0
	 jnWc6CisNsipQ65nBme51g8cxUibD+oszi3QOL1/5ZWy3Mrm86kFcyAsveAy04YjPZKv2
	 PdcA8MSGruDx5nOw527ugjNVmaDAJ8R0otdb/KIPl9kFd7YKAH72zqZLLKBdaxZAvmjN/
	 s50h3NVRUHxxGgg2dCuC66OLFUc/jxLWGjbuNzqvE3PDtBaPGHiA7CEGEW9RG7I7GSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVeGw6CL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0724560A5BC7;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVeGw6CL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E5A1F01801;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=NXMrWEbmdR9mOB7PoEORcatgA2jAOPvtWmtS9d/zxjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iVeGw6CLwerjj3z0pqof/Ev4wG0M9DvDecr0whCKnn2o8/OdsWmvUtqW/N+UuZEr5
	 BsSHbQt5ouXBxwjxbISKNtYjBV11QSSLGHebDQ9dtQRBcb2srsLH/TbyramarP3VOq
	 RY+NIZg191cQS/AhaLaHRdXXZZwOjFPtvbY3u1X/e+3jdCawerHlpe+1kwria7wPYt
	 G2XH2+eniMMu9X5ZbDct0CsouuqOyXRXuv8FxrT9Zt8zWvWebISwXwYT7hobf8ANiT
	 tvVCglRfXb9YRtd/3ZqKxKdGEjF6gn35QCaNVCbhrr6mRGELf08CV86bKo3oIfOy/C
	 /dkmmJNVMlcdQ==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Huazhong Tan <tanhuazhong@huawei.com>, 
	Jakub Kicinski <kuba@kernel.org>, Shuaisong Yang <yangshuaisong@h-partners.com>, 
	"David S. Miller" <davem@davemloft.net>, Jijie Shao <shaojijie@huawei.com>, 
	Hao Chen <chenhao418@huawei.com>, Yunsheng Lin <linyunsheng@huawei.com>, 
	Peng Li <lipeng321@huawei.com>, linux-kernel@vger.kernel.org, 
	Kees Cook <kees+treewide@kernel.org>, netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jian Shen <shenjian15@huawei.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: hns3: shut down timer and work in
 hclge_state_uninit
Message-ID: <20261214-humorous-sambar-of-finesse-905aa2@quoll>
References: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 16:02:26 +0800, Yuanfu Xie wrote:
> hclge_uninit_ae_dev() calls hclge_state_uninit(), which sets
> HCLGE_STATE_REMOVING and then drains hdev->reset_timer and
> hdev->service_task with timer_delete_sync() and
> cancel_delayed_work_sync().  The misc vector interrupt is only disabled
> later in hclge_uninit_ae_dev(), so an in-flight hclge_misc_irq_handle()
> can still run while this is going on.  On the HCLGE_VECTOR0_EVENT_RST
> path it calls hclge_reset_task_schedule(), which passes its unlocked
> !test_bit(HCLGE_STATE_REMOVING) check and then re-queues the work with
> mod_delayed_work(hclge_wq, &hdev->service_task, 0).  Nothing stops that
> rearm once cancel_delayed_work_sync() has already returned, so the
> cancelled work is queued again.
> 
> The requeued hclge_service_task then runs while hclge_uninit_ae_dev() is
> unmapping the device registers and destroying hdev->vport_lock, or after
> hdev has been freed, and faults in hclge_get_reset_level():
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000070
>   Workqueue: hclge hclge_service_task [hclge]
>   Call Trace:
>     hclge_reset_service_task+0xff/0x760 [hclge]
>     hclge_service_task+0x5d/0xb70 [hclge]
>     process_one_work+0x5a7/0xcf0
> 
> Found by a static analysis of remove() ordering in network drivers.
> Reproduced in QEMU on a stand-in PCI device with stub modules that fake
> the device register page and firmware responses, pausing
> hclge_reset_task_schedule() in a kprobe to widen the window.
> 
> Fix this by using the shutdown variants in hclge_state_uninit():
> timer_shutdown_sync() for hdev->reset_timer and
> disable_delayed_work_sync() for hdev->service_task.  Both mark the
> object so that any later attempt to start the timer or re-queue the work
> is ignored, which closes the window without reordering the interrupt
> shutdown.  hdev->reset_timer has a second unguarded rearm path that gets
> the same treatment: hclge_reset_event(), wired up as .reset_event,
> re-arms it with mod_timer() and no HCLGE_STATE_REMOVING check.
> hclge_state_uninit() has a single caller (hclge_uninit_ae_dev), so the
> change covers all remove paths; probe failure paths do not go through
> it.  The VF driver has the same pattern, with
> hclgevf_state_uninit() still using cancel_delayed_work_sync(); this
> patch does not change the VF driver.
> 
> Fixes: 7be1b9f3e99f ("net: hns3: make hclge_service use delayed workqueue")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Environment: Linux 7.4-rc6 (292ac9b693fa) in QEMU with a debug kernel
> config (KASAN, lockdep, CONFIG_DEBUG_OBJECTS).  hnae3, hclge_common,
> hclge and hns3 were built unchanged as modules from that tree.  No hns3
> hardware is present, so the PCI device is a virtio-net-pci stand-in
> bound to hns3 through driver_override.  Three stub modules provide the
> rest: one fakes the pci_match_id result for the stand-in, the device
> register page, firmware command responses and the interrupt status bits
> so hclge_init_ae_dev() completes; one kprobes
> hclge_reset_task_schedule() and pauses there (2.5 s or 5 s) to widen
> the race window; one invokes hclge_misc_irq_handle() directly in
> process context.
> 
> Before: with the unmodified hclge.ko, the failure appeared in 4 of 6
> runs with the pause in hclge_reset_task_schedule() (2.5 s or 5 s):
> ODEBUG warnings on the service_task objects, the workqueue warning in
> __queue_delayed_work(), and the NULL pointer dereference in
> hclge_get_reset_level() from hclge_service_task (excerpt below, from a
> 5-second run).
> 
> After: with only hclge.ko rebuilt with this change and the same
> procedure otherwise, hclge_service_task no longer ran; the ODEBUG
> deactivate warning, the workqueue warning and the oops disappeared.
> Two reports remain in that run and belong to the stubbed timing: a
> caller-side KASAN use-after-free in hclge_reset_task_schedule() and one
> ODEBUG assert_init warning, because the artificial 5-second pause
> pushes the rearm call past the hdev free, where it writes freed memory;
> under real interrupt timing the misc vector is disabled before hdev is
> freed.  Driver probe and unbind completed normally in the patched run.
> 
> The patched module builds and loads; checkpatch.pl --strict is clean.
> The fix was not tested against kernel selftests.
> 
> A reproducer is available privately on request.
> 
> 	...
> [   17.755136] ODEBUG: assert_init not available (active state 0) object: 00000000637475e2 object type: timer_list hint: hclge_service_task+0x0/0xb70 [hclge]
> [   17.808787] WARNING: kernel/workqueue.c:2715 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: insmod/111
> [   17.862062] ODEBUG: deactivate not available (active state 0) object: 00000000bdcfd6e2 object type: work_struct hint: hclge_service_task+0x0/0xb70 [hclge]
> 	...
> [   17.880204] BUG: kernel NULL pointer dereference, address: 0000000000000070
> [   17.883676] Workqueue: hclge hclge_service_task [hclge]
> [   17.889122] Call Trace:
> [   17.889272]  <TASK>
> [   17.889404]  hclge_reset_service_task+0xff/0x760 [hclge]
> [   17.890025]  hclge_service_task+0x5d/0xb70 [hclge]
> [   17.890329]  process_one_work+0x5a7/0xcf0
> ---
>  drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




