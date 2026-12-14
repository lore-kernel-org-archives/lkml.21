Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220981;
	b=Z+c993pOu8u+uHGwiPktRP8ScLYZlFsdPd8W8CfYPwY/Ybm7fQlODc0Y9eqLa52Fa/X1
	 Sl0RpDCaC7cxcwGgCmCbE5SIshG/Ql8+QqvUWE/iubHz365FYmZZX0XU28uVfNKhiCgG1
	 tE3+e+IGh7ShP9za3/1rqunmH2DTTrCaQe9qq7dCwk4o1yXL5ZStJuD2MdfSl0SV4TcnI
	 Sa+oDddhipBKwmZ7sVKaMqaIHNS9yW36qJK8/mV9E66kJmgANQnrd3W0SOqwQXmiDH+WW
	 +ootA1bAvjZnUMyp9V2KnAJ6TNXL+nSfnpkf4dGsbeI+lG+Bp4h54p2UdaBjxVNIaCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220981;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:CC:Subject:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=dByYJ8F1zPbSMorJyOtZzYCmFmMqOBHH1jx0tdXXx54=;
	b=xJ9si3GL9CGGu+sxmIcmVEr1GCA7412GIKtfawR0eHLw+lNS48WzsDdP334NdKfyQ9ed
	 Jctgj+L0mjcwg7lzB0AkQF+dtrx06JNjVB+CUsE8jDBzk5VJBjFHDtssAIYXqUeE8yKCo
	 i4pivQUn9Xo2n7G7KHBfiow62HSNrryyDb+QPl8T5DwsuiEzVf4cDZ5b9dVLrAF649ExM
	 IHTP9xduilfh3JdsF2xl/fvy4mUOzWJEh0551YND8IHwrJ4T1wEmlXS8bpCHuc+jTzCYw
	 2Xq/9XXw6WGc1qOwD0OTgSZp/ll7jiQrMDN2IucZZYUPbJlCDZNbeQ7HvsRidmaEsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QXL3ETvr;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F5D606A31D;
	Mon, 14 Dec 2026 04:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QXL3ETvr
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=dByYJ8F1zPbSMorJyOtZzYCmFmMqOBHH1jx0tdXXx54=;
	b=QXL3ETvrZZZhSeLG24Bbu+O4lmYkpsbbMzKXHM3F2h2kOg1rEoS4zYoiN67PuhwinHXMaSyOD
	yriGeV8EOD8WBUXSI8G9SkcjbpY4I5Y2fu6xb7324Pm5Uj4FyIEgd8BmhGzwok9as/KWXdBrGYK
	q/Cma7YRkSyON9rCkjZ5XXc=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jnmgy0XD3zLlTP;
	Mon, 14 Dec 2026 12:01:18 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 875CA40563;
	Mon, 14 Dec 2026 12:02:55 +0800 (CST)
Received: from [10.67.121.233] (10.67.121.233) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 12:02:54 +0800
Message-ID: <60fff1cd-1cbe-4b1b-8a76-a8f6703c6eaf@huawei.com>
Date: Mon, 14 Dec 2026 12:02:53 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <shaojijie@huawei.com>, <linux-kernel@vger.kernel.org>, Shuaisong Yang
	<yangshuaisong@h-partners.com>, Kees Cook <kees+treewide@kernel.org>, Hao
 Chen <chenhao418@huawei.com>, Huazhong Tan <tanhuazhong@huawei.com>, Yunsheng
 Lin <linyunsheng@huawei.com>, Peng Li <lipeng321@huawei.com>
Subject: Re: [PATCH net] net: hns3: shut down timer and work in
 hclge_state_uninit
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Jian Shen <shenjian15@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, <netdev@vger.kernel.org>
References: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
From: Jijie Shao <shaojijie@huawei.com>
In-Reply-To: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo500018.china.huawei.com (7.202.195.199)


on 2026/12/10 16:02, Yuanfu Xie wrote:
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
>    BUG: kernel NULL pointer dereference, address: 0000000000000070
>    Workqueue: hclge hclge_service_task [hclge]
>    Call Trace:
>      hclge_reset_service_task+0xff/0x760 [hclge]
>      hclge_service_task+0x5d/0xb70 [hclge]
>      process_one_work+0x5a7/0xcf0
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


Thanks,

For VF, you can send another patch to make the changes, or I can send a patch from my side.

Reviewed-by: Jijie Shao <shaojijie@huawei.com>
Tested-by: Jijie Shao <shaojijie@huawei.com>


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
>   drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> index 67327ae6cd3c..64ed14297f05 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> @@ -9220,9 +9220,9 @@ static void hclge_state_uninit(struct hclge_dev *hdev)
>   	set_bit(HCLGE_STATE_REMOVING, &hdev->state);
>   
>   	if (hdev->reset_timer.function)
> -		timer_delete_sync(&hdev->reset_timer);
> +		timer_shutdown_sync(&hdev->reset_timer);
>   	if (hdev->service_task.work.func)
> -		cancel_delayed_work_sync(&hdev->service_task);
> +		disable_delayed_work_sync(&hdev->service_task);
>   }
>   
>   static void hclge_reset_prepare_general(struct hnae3_ae_dev *ae_dev,
