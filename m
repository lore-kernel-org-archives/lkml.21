Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564146;
	b=5FQzTinU4oLQ9lxqmHp76DjrvelhvkBAsNagxWWfGahv0yqQbqO6yg64fOQdreAQEURS
	 nWAmJhlN6TGxyH/94YBaHrmMQfOb69Ir6nF5avWP+g0YEU/wXWupk86WZb4KWtiilWYAa
	 BgsNcv0WlkWdPhVf+F82YiusOsSUX+BX18H3FzoMs3yJhdx/DzyjwYPt7a+DFhcc5LAmI
	 UEZjWmET97HrRPphiPSs/cQx92UoL25eK4/EYh9fi65C5uc1dmRKUre29ynxBmDz2OXTX
	 hSzXU1FtE4LvYQesNaiSh3qjQuOw2F2ijKct/sOMxOzcdkMwzXc1b7+oqoAqwh3pKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564146;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Fp3mV4sqmFQFiq6BF7lWr60/4+ydlsixNUnm7Wra+0k=;
	b=gLQjpbRunzTIfmujXtIdxZ4QBFxujo7eiX/oRApF8d0fvi+OlpW9J8s9WP1W60NnbGWu
	 nueuecVru0V9NLBsOHwqmzrnofWwiX28gWpGNUBmePuXGkDMQgnIcgE9AH7b9ki3s9UsO
	 YWD0T66hsDJnaW5s7yKyVRxtDYpopyedANdhIgxfeFuQFPXfxsAgizFgtS3/qVBb2FgqE
	 r0PtKR4IpKwE5ycOiJ4VNustEB3fmEw35wsce2tEiExq+buwSvWsGUbV+NjcWfOF7ajcQ
	 jxKb1tXPIKV8X7HJ20D2C+0eZDIcq/acZlc32tSBj0M8bV5y5zcl4E9cIo3OqKBSq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fzGjESje;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84F3606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84F3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fzGjESje
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Fp3mV4sqmFQFiq6BF7lWr60/4+ydlsixNUnm7Wra+0k=;
	b=fzGjESje1klmw2ftCbF387AK5YReW110pv7/w/OdRYjjiTdUwagfLgIh+5II94qnl6nkPeuRk
	0Lsy5fEPAk+lpoIZgrGbPqNtEVbGdCUaErsLiTzs/dwhVqOFpCosFdaeulw1vCtWnsr1qbXP+Sb
	jQBRj3EaAvR69y0vqoxx0X0=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jrCbY20QQz1T4HL;
	Fri, 18 Dec 2026 11:20:57 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 9FB754057F;
	Fri, 18 Dec 2026 11:22:19 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 11:22:18 +0800
Message-ID: <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
Date: Fri, 18 Dec 2026 11:22:18 +0800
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
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: <clarke.li@hj-micro.com>, <james.morse@arm.com>, <ben.horgan@arm.com>,
	<andre.przywara@arm.com>
CC: <reinette.chatre@intel.com>, <fenghuay@nvidia.com>,
	<srivathsa.rao@oss.qualcomm.com>, <jonathan.cameron@oss.qualcomm.com>,
	<gshan@redhat.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261126020029.686144-1-clarke.li@hj-micro.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Hongnan, could the following patch solve your problem?

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..ba8386d4c06a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2959,30 +2959,19 @@ static irqreturn_t mpam_ppi_handler(int irq,
void *dev_id)
 	return __mpam_irq_handler(irq, msc);
 }

-/*
- * MMIO based MSC accesses must run in non-preemptible context, as they
- * might have affinity requirements to check.
- * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
- * can sleep.
- * So split the IRQ handling up, depending on the MSC access type.
- */
-static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
+/* MMIO based MSC accesses must run in non-preemptible context. */
+static irqreturn_t mpam_mmio_irq_handler(int irq, void *dev_id)
 {
 	struct mpam_msc *msc = dev_id;

-	if (msc->iface == MPAM_IFACE_MMIO)
-		return __mpam_irq_handler(irq, msc);
-
-	return IRQ_WAKE_THREAD;
+	return __mpam_irq_handler(irq, msc);
 }

-static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
+/* MPAM-Fb based MSC accesses can sleep, so run them in a thread. */
+static irqreturn_t mpam_fb_thread_irq(int irq, void *dev_id)
 {
 	struct mpam_msc *msc = dev_id;

-	if (msc->iface == MPAM_IFACE_MMIO)
-		return IRQ_HANDLED;
-
 	return __mpam_irq_handler(irq, msc);
 }

@@ -3018,10 +3007,17 @@ static int mpam_register_irqs(void)
 			smp_call_function_many(&msc->accessibility,
 					       &_enable_percpu_irq, &irq,
 					       true);
+		} else if (msc->iface == MPAM_IFACE_MMIO) {
+			err = devm_request_irq(&msc->pdev->dev, irq,
+					       &mpam_mmio_irq_handler,
+					       IRQF_SHARED,
+					       "mpam:msc:error", msc);
+			if (err)
+				return err;
 		} else {
 			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
-							&mpam_shared_hard_irq,
-							&mpam_shared_thread_irq,
+							NULL,
+							&mpam_fb_thread_irq,
 							IRQF_SHARED | IRQF_ONESHOT,
 							"mpam:msc:error", msc);
 			if (err)
-- 
2.43.0


在 2026/11/26 10:00, clarke.li@hj-micro.com 写道:
> From: Hongnan Li <clarke.li@hj-micro.com>
> 
> On our arm64 platform, 128 L3 cache MSCs share one error interrupt. The
> MPAM driver registers an IRQF_SHARED | IRQF_ONESHOT action for each MSC.
> On this 64-bit system the IRQ core has 64 ONESHOT thread-mask bits per
> IRQ, so registering the 65th MSC fails with -EBUSY and MPAM does not
> initialize:
> 
>   mpam_msc.195: error -EBUSY: request_irq(58) ...
>   mpam_enable_once: Failed to register irqs: -16
>   mpam_disable: MPAM disabled due to Failed to enable.
> 
> MSC 195 is the device identifier in the log; it was the 65th MSC
> requesting this shared IRQ.
> 
> Register one action per shared Linux IRQ and dispatch it across the MSCs
> protected by the existing SRCU list. Process MMIO MSCs in the hard
> handler and firmware-backed MSCs in the thread. Preserve the ONESHOT
> masking required by firmware accesses and release the shared actions
> after disabling the MSC interrupt sources.
> 
> On the test platform, running a kernel based on Linux 7.4-rc4, MPAM
> initialized and /proc/interrupts showed one MPAM action for the IRQ
> shared by 128 MSCs. Basic resctrl L3 allocation and occupancy monitoring
> also worked.
> 
> An error was injected into one of the MSCs sharing that IRQ. The driver
> reported the expected MSC and error, disabled MPAM, and released the
> shared IRQ actions. No IRQ storm or kernel warning was observed in this
> test. Error-path testing has so far covered one MMIO MSC; firmware-backed
> MSCs and all teardown scenarios have not yet been tested.
> 
> 
> Fixes: 453654684a0d ("arm_mpam: change MPAM-Fb error IRQ to use a threaded IRQ handler")
> Signed-off-by: Hongnan Li <clarke.li@hj-micro.com>
> ---
> We could not find a limit on the number of MSCs sharing an interrupt in
> either the MPAM MSC specification or the MPAM ACPI specification.
> 
> Should the driver support platforms where more than 64 MSCs share an
> interrupt? If so, does grouping the MSCs under one IRQ action look like
> a reasonable approach?
> 
>  drivers/resctrl/mpam_devices.c  | 125 +++++++++++++++++++++++++-------
>  drivers/resctrl/mpam_internal.h |   1 +
>  2 files changed, 100 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..e0f14f33868e 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2959,49 +2959,124 @@ static irqreturn_t mpam_ppi_handler(int irq, void *dev_id)
>  	return __mpam_irq_handler(irq, msc);
>  }
> 
> +/* One action per shared Linux IRQ, regardless of the number of MSCs. */
> +struct mpam_shared_irq {
> +	struct list_head list;
> +	int irq;
> +	bool requested;
> +	bool has_fb;
> +	atomic_t hard_handled;
> +};
> +
> +static LIST_HEAD(mpam_shared_irqs);
> +
>  /*
> - * MMIO based MSC accesses must run in non-preemptible context, as they
> - * might have affinity requirements to check.
> - * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
> - * can sleep.
> - * So split the IRQ handling up, depending on the MSC access type.
> + * The MSC list is protected by SRCU, including during device removal.
> + * MMIO accesses must run in hard IRQ context for the CPU affinity check;
> + * firmware accesses must run in the thread because they can sleep.
>   */
>  static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
>  {
> -	struct mpam_msc *msc = dev_id;
> +	struct mpam_shared_irq *shared = dev_id;
> +	struct mpam_msc *msc;
> +	irqreturn_t ret = IRQ_NONE;
> +
> +	guard(srcu)(&mpam_srcu);
> +	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
> +				 srcu_read_lock_held(&mpam_srcu)) {
> +		if (msc->error_shared_irq != irq || msc->iface != MPAM_IFACE_MMIO)
> +			continue;
> +		if (__mpam_irq_handler(irq, msc) == IRQ_HANDLED)
> +			ret = IRQ_HANDLED;
> +	}
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return __mpam_irq_handler(irq, msc);
> +	if (!shared->has_fb)
> +		return ret;
> 
> +	/* Preserve hard IRQ handling for the threaded spurious-IRQ accounting. */
> +	if (ret == IRQ_HANDLED)
> +		atomic_set(&shared->hard_handled, 1);
>  	return IRQ_WAKE_THREAD;
>  }
> 
>  static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
>  {
> -	struct mpam_msc *msc = dev_id;
> +	struct mpam_shared_irq *shared = dev_id;
> +	struct mpam_msc *msc;
> +	irqreturn_t ret = IRQ_RETVAL(atomic_xchg(&shared->hard_handled, 0));
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return IRQ_HANDLED;
> +	guard(srcu)(&mpam_srcu);
> +	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
> +				 srcu_read_lock_held(&mpam_srcu)) {
> +		if (msc->error_shared_irq != irq || msc->iface == MPAM_IFACE_MMIO)
> +			continue;
> +		if (__mpam_irq_handler(irq, msc) == IRQ_HANDLED)
> +			ret = IRQ_HANDLED;
> +	}
> 
> -	return __mpam_irq_handler(irq, msc);
> +	return ret;
> +}
> +
> +static int mpam_add_shared_irq(struct mpam_msc *msc, int irq)
> +{
> +	struct mpam_shared_irq *shared;
> +
> +	list_for_each_entry(shared, &mpam_shared_irqs, list) {
> +		if (shared->irq == irq)
> +			goto found;
> +	}
> +
> +	shared = kzalloc_obj(*shared);
> +	if (!shared)
> +		return -ENOMEM;
> +	shared->irq = irq;
> +	list_add_tail(&shared->list, &mpam_shared_irqs);
> +
> +found:
> +	msc->error_shared_irq = irq;
> +	if (msc->iface != MPAM_IFACE_MMIO)
> +		shared->has_fb = true;
> +	return 0;
>  }
> 
>  static int mpam_register_irqs(void)
>  {
> -	int err, irq;
> +	struct mpam_shared_irq *shared;
>  	struct mpam_msc *msc;
> +	int err, irq;
> 
>  	lockdep_assert_cpus_held();
> +	lockdep_assert_held(&mpam_list_lock);
> 
>  	guard(srcu)(&mpam_srcu);
> +	/* Complete every group before any shared IRQ can invoke its handler. */
> +	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
> +				 srcu_read_lock_held(&mpam_srcu)) {
> +		irq = platform_get_irq_byname_optional(msc->pdev, "error");
> +		if (irq <= 0 || irq_is_percpu(irq))
> +			continue;
> +		err = mpam_add_shared_irq(msc, irq);
> +		if (err)
> +			return err;
> +	}
> +
> +	list_for_each_entry(shared, &mpam_shared_irqs, list) {
> +		err = request_threaded_irq(shared->irq, mpam_shared_hard_irq,
> +					   mpam_shared_thread_irq,
> +					   IRQF_SHARED | IRQF_ONESHOT,
> +					   "mpam:msc:error", shared);
> +		if (err)
> +			return err;
> +		shared->requested = true;
> +	}
> +
>  	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
>  				 srcu_read_lock_held(&mpam_srcu)) {
>  		irq = platform_get_irq_byname_optional(msc->pdev, "error");
>  		if (irq <= 0)
>  			continue;
> 
> -		/* The MPAM spec says the interrupt can be SPI, PPI or LPI */
> -		/* We anticipate sharing the interrupt with other MSCs */
> +		/* The MPAM spec says the interrupt can be SPI, PPI or LPI. */
>  		if (irq_is_percpu(irq)) {
>  			if (msc->iface != MPAM_IFACE_MMIO) {
>  				dev_err(&msc->pdev->dev,
> @@ -3018,14 +3093,6 @@ static int mpam_register_irqs(void)
>  			smp_call_function_many(&msc->accessibility,
>  					       &_enable_percpu_irq, &irq,
>  					       true);
> -		} else {
> -			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
> -							&mpam_shared_hard_irq,
> -							&mpam_shared_thread_irq,
> -							IRQF_SHARED | IRQF_ONESHOT,
> -							"mpam:msc:error", msc);
> -			if (err)
> -				return err;
>  		}
> 
>  		guard(mutex)(&msc->error_irq_lock);
> @@ -3041,8 +3108,9 @@ static int mpam_register_irqs(void)
> 
>  static void mpam_unregister_irqs(void)
>  {
> -	int irq;
> +	struct mpam_shared_irq *shared, *tmp;
>  	struct mpam_msc *msc;
> +	int irq;
> 
>  	guard(cpus_read_lock)();
>  	guard(srcu)(&mpam_srcu);
> @@ -3062,13 +3130,18 @@ static void mpam_unregister_irqs(void)
>  			if (irq_is_percpu(irq)) {
>  				msc->reenable_error_ppi = 0;
>  				free_percpu_irq(irq, msc->error_dev_id);
> -			} else {
> -				devm_free_irq(&msc->pdev->dev, irq, msc);
>  			}
>  			msc->error_irq_req = false;
>  		}
>  		mutex_unlock(&msc->error_irq_lock);
>  	}
> +
> +	list_for_each_entry_safe(shared, tmp, &mpam_shared_irqs, list) {
> +		if (shared->requested)
> +			free_irq(shared->irq, shared);
> +		list_del(&shared->list);
> +		kfree(shared);
> +	}
>  }
> 
>  static void __destroy_component_cfg(struct mpam_component *comp)
> diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
> index 1f86cc158100..698632ee7859 100644
> --- a/drivers/resctrl/mpam_internal.h
> +++ b/drivers/resctrl/mpam_internal.h
> @@ -83,6 +83,7 @@ struct mpam_msc {
>  	bool			has_extd_esr;
> 
>  	int				reenable_error_ppi;
> +	int				error_shared_irq;
>  	struct mpam_msc * __percpu	*error_dev_id;
> 
>  	atomic_t		online_refs;
> --
> 2.43.0

