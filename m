Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436196;
	b=ODtvpKVnSeMLxegmmG4srfwjC7cb4c7zRYieqLwSyi/lS3WSrs69zJ+ZRWicY4cRem14
	 PJuCaT1dX8F4BURwrhwsIJSE8pEqOI+tOpK5KXCupfvonjqyDlGpXMfImqFI7k6kdbdqg
	 s2GQ6vtB+04ubvfxI/aqLnCODplwl1gv98W2kFxKTA66NT4X8NglBuOTAL2Xquv5ZbbzP
	 HhyHmQoqGwOhx8W/syLUL02piv63Rtys+j4qrm9ECX6fdJJcsU/pM65wf2f2wHd7JKSNe
	 PjZeX8qSZQQXuTUWhl+k6TdW3dR5KLvyXouryzwxjOq8pPsrOTzl4rSJweb4PR6VsMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hcpgQjroYUGad1OBVc8bHPPsB3F9c1+30vICULtPH2E=;
	b=df1ajIrT+Iy8blGPDstGy8A0408lDoSVZYfCeqUPF6cC4ARsUVqZcdTdGV5PR2SA1xUr
	 5OVZk2edRkB/R8MkXGVMYvv6cuUCZM1qvrlHfgWE9+4MrMMNwJytCytFRbj95KTOIoPiT
	 f2YLE9yy+Y1GgMdLgGULbBTADXpuw1JG7k5Fdmo1kuGBtpsmA3Ip7c1xbhvrYxJsBwh8R
	 g2/X+g/nBSmvwLET8l3zQmOeIc66JvlaQ/2OypgHOtXLzcCR4SzzUUFgJyCABjoaTfgGq
	 2kTv/HYTH2B5o7XXH+uLqJJVwRu/FDhSIBWV57WG0/04zGg1g9z7QpdL3Wdm37o9QpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STcOkNCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A414606A324;
	Wed, 16 Dec 2026 15:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STcOkNCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E5B1F01562;
	Wed, 16 Dec 2026 15:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436196;
	bh=hcpgQjroYUGad1OBVc8bHPPsB3F9c1+30vICULtPH2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=STcOkNCk9b0Lqz4YgaeYT7e0rFVzd55ViNX8sVswCqQ3SkD3HPkGjCfu9ytedAicp
	 bBDcI7dc1c0BQ2BT30bbJeWuZPPkBwP60PKSTZ/xsd1sMH176KO+eCai/gSimx5tMR
	 imQzWuuQrWp/+mn+N5wF3jZGOsKtS/+SOpmZlHMWAz3T/KSadIwpTWrIfb8Tl7vCww
	 QBYOhz/Xqfq+0RvRQF5rNGDR4Or/z+dQBJ+su/m8emo3WRdWpu8DnTswqNSO9AW5lx
	 zrrALcnvUiZEIt7rUzf8gkVOiLlmnqMCMQCPGckhdNAFvgvDY4pkiSTbC4snhYK3wN
	 rlCvG8kSvL2QQ==
From: Simon Horman <horms@kernel.org>
To: yuanfuxie@stu.pku.edu.cn
Cc: Simon Horman <horms@kernel.org>,
	shenjian15@huawei.com,
	shaojijie@huawei.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yangshuaisong@h-partners.com,
	kees+treewide@kernel.org,
	chenhao418@huawei.com,
	tanhuazhong@huawei.com,
	linyunsheng@huawei.com,
	lipeng321@huawei.com
Subject: Re: [PATCH net] net: hns3: shut down timer and work in hclge_state_uninit
Date: Wed, 16 Dec 2026 15:49:32 +0000
Message-ID: <20261216154932.1002112-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210080227.4194167-1-yuanfuxie@stu.pku.edu.cn?part=1
---
net: hns3: shut down timer and work in hclge_state_uninit

This commit changes hclge_state_uninit() to use timer_shutdown_sync() and
disable_delayed_work_sync() instead of timer_delete_sync() and
cancel_delayed_work_sync(). The goal is to stop an in-flight misc IRQ, or
hclge_reset_event(), from re-arming reset_timer or re-queuing service_task
after they have been drained during removal.

> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> index 67327ae6cd3cd..64ed14297f055 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> @@ -9220,9 +9220,9 @@ static void hclge_state_uninit(struct hclge_dev *hdev)
>  	set_bit(HCLGE_STATE_REMOVING, &hdev->state);
>  
>  	if (hdev->reset_timer.function)
> -		timer_delete_sync(&hdev->reset_timer);
> +		timer_shutdown_sync(&hdev->reset_timer);

[Severity: High]
This isn't a bug introduced by this patch, but the commit message says
"probe failure paths do not go through it". Can the probe failure path in
hclge_init_ae_dev() leave hdev->reset_timer pending?

If hw_err_reset_req is set because hardware errors already exist at init,
the timer is armed for HCLGE_RESET_INTERVAL (10*HZ). That happens before
the last step that can fail:

hclge_init_ae_dev() {
	...
	if (ae_dev->hw_err_reset_req) {
		...
		hclge_set_def_reset_request(ae_dev, reset_level);
		mod_timer(&hdev->reset_timer, jiffies + HCLGE_RESET_INTERVAL);
	}
	...
	ret = hclge_devlink_init(hdev);
	if (ret)
		goto err_ptp_uninit;
	...
}

hclge_devlink_init() can return -ENOMEM if devlink_alloc() fails. None of
the unwind labels from err_ptp_uninit down to out stop the timer, and
hclge_state_uninit() is never reached.

hnae3_register_ae_dev() and hns3_probe() then return the error, and devres
frees the devm-allocated hdev. About 10 seconds later the timer fires:

hclge_reset_timer() {
	struct hclge_dev *hdev = timer_container_of(hdev, t, reset_timer);

	if (!hdev->default_reset_request)
		return;
	...
	hclge_reset_event(hdev->pdev, NULL);
}

Would this read default_reset_request from freed memory and then call
hclge_reset_event() on freed state? If hclge is unloaded first, the
callback pointer would also refer to unloaded module text.

Should the unwind path after timer_setup() also call
timer_shutdown_sync(&hdev->reset_timer)?

>  	if (hdev->service_task.work.func)
> -		cancel_delayed_work_sync(&hdev->service_task);
> +		disable_delayed_work_sync(&hdev->service_task);
>  }

[Severity: Low]
The Fixes: tag points at 7be1b9f3e99f ("net: hns3: make hclge_service
use delayed workqueue"). Does that commit actually introduce the race
described here?

As far as I can tell, 7be1b9f3e99f only converted the periodic
service_timer and service_task into a delayed_work. At that point,
hclge_reset_task_schedule() still queued the separate
hdev->rst_service_task work_struct, not hdev->service_task. That
commit also did not touch hdev->reset_timer, or the ordering of the
misc vector teardown in hclge_uninit_ae_dev(). This change would not
fix anything on top of that tree, because the requeue path it closes
does not exist there yet.

The pieces this patch deals with seem to come from other commits:

  - The uninit ordering, where the work is cancelled before the misc
    vector is disabled, goes back to 466b0c00391b ("net: hns3: Add
    support for misc interrupt").
  - hdev->reset_timer was added by 65e41e7e6838 ("net: hns3: add
    error handler for hclge_reset()").
  - rst_service_task and mbx_service_task were folded into
    service_task by 1c6dfe6fc6f7 ("net: hns3: remove mailbox and
    reset work in hclge_main"). That is the point where
    hclge_misc_irq_handle() -> hclge_reset_task_schedule() starts
    re-queuing the delayed work that is being disabled here.

This is aimed at net and stable, and the backport tooling uses the
Fixes: tag to decide which trees need it. Could you recheck the
history and pick the right commit? That would be 466b0c00391b for the
ordering problem in general, or 1c6dfe6fc6f7 if you want to scope it
to the unified service_task path. Should the reset_timer half also
reference 65e41e7e6838?

[Severity: High]
This is a pre-existing issue, but is the VF version of this remove-time
race worse than the commit message suggests? The commit message says:

  The VF driver has the same pattern, with hclgevf_state_uninit() still
  using cancel_delayed_work_sync(); this patch does not change the VF
  driver.

In hns3vf/hclgevf_main.c, hdev->reset_timer does not seem to be stopped
anywhere:

hclgevf_state_uninit() {
	set_bit(HCLGEVF_STATE_DOWN, &hdev->state);
	set_bit(HCLGEVF_STATE_REMOVING, &hdev->state);

	if (hdev->service_task.work.func)
		cancel_delayed_work_sync(&hdev->service_task);

	mutex_destroy(&hdev->mbx_resp.mbx_mutex);
}

In hclgevf_uninit_hdev(), the misc IRQ stays live until after the
HCLGE_MBX_VF_UNINIT message has been sent:

	hclgevf_state_uninit(hdev);
	...
	if (test_bit(HCLGEVF_STATE_IRQ_INITED, &hdev->state)) {
		hclgevf_misc_irq_uninit(hdev);
		hclgevf_uninit_msi(hdev);
	}

	hclge_comm_cmd_uninit(hdev->ae_dev, &hdev->hw.hw);
	hclgevf_devlink_uninit(hdev);
	hclgevf_pci_uninit(hdev);

A HCLGEVF_VECTOR0_EVENT_RST interrupt in that window arms the timer
without checking HCLGEVF_STATE_REMOVING:

hclgevf_misc_irq_handle() {
	...
	case HCLGEVF_VECTOR0_EVENT_RST:
		mod_timer(&hdev->reset_timer,
			  jiffies + msecs_to_jiffies(HCLGEVF_RESET_DELAY));
	...
}

The same applies if the timer was armed just before remove started.

Later, hclgevf_pci_uninit() unmaps hw.hw.io_base and devres frees hdev.
After that, the callback can still run:

hclgevf_reset_timer() {
	...
	hclgevf_clear_event_cause(hdev, HCLGEVF_VECTOR0_EVENT_RST);
	hclgevf_reset_task_schedule(hdev);
}

Could this write HCLGE_COMM_VECTOR0_CMDQ_SRC_REG through the unmapped
io_base or through freed hdev memory? The timer_list is embedded in hdev,
so it could also stay linked in the timer wheel after the free.

Separately, hclgevf_reset_task_schedule() and hclgevf_mbx_task_schedule()
have the same unlocked check followed by mod_delayed_work() that this patch
fixes on the PF side:

	if (!test_bit(HCLGEVF_STATE_REMOVING, &hdev->state) &&
	    test_bit(HCLGEVF_STATE_SERVICE_INITED, &hdev->state) &&
	    !test_and_set_bit(HCLGEVF_STATE_RST_SERVICE_SCHED,
			      &hdev->state))
		mod_delayed_work(hclgevf_wq, &hdev->service_task, 0);

This means service_task could be re-queued after cancel_delayed_work_sync()
has returned. It would then run with mbx_mutex destroyed or hdev freed.

Would it make sense to use timer_shutdown_sync(&hdev->reset_timer) and
disable_delayed_work_sync(&hdev->service_task) in hclgevf_state_uninit()
too? If the VF driver stays out of this patch, could the commit message say
that the VF never stops reset_timer at all, not only that it still uses
cancel_delayed_work_sync()?

>  
>  static void hclge_reset_prepare_general(struct hnae3_ae_dev *ae_dev,
