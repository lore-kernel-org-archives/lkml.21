Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502056;
	b=nu7m0fhR8FgfZJG4x2BH5uwjk6/zTdu0JLgdi0gloHs/3m68e7YdY/yQOuOQX/RZZsXu
	 Dl6Yb6jEmHDp7fk0qlAw++1PdxoszKRYvlVs69hNHQAWBnSVQp3mIqCk26J7LZdnG7a1m
	 DT6fQNj/MeJu/QbMb8F1Y173dxd+BPuYvE73S/PMonFZ91WJ6PFQ8WhmWOUPQc+BvIh7C
	 csrw7d1/dBmTudsQukHHJ7vWnEYD+EBjL9AIklisGRgXs/f7ZqN8P8GQC76amd+AnVWjv
	 WiVfV80Xy31vrKupNEIA2uBEsiSK9sFPNkW2C1/MYGTDJ2Sw0LKzS6q8o+n4l3cIIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502056;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=58CHBvapB9Kxu1JhqYGCNMDu6oBWy/76UQ/IFw9KsuQ=;
	b=qmUk3R/owhRpaTWBbHeVr7niVdLVzn9ty+ODQ5WvavTjjy+1HEVDKL9gqQ6ndHLoUuD7
	 29hronih9KBMBL2nFJMPkYaLRWYjqiANJmHYqM8xS5M/HyBXTRF6gqlO7Eh3IYBu5dJaX
	 fa9XN7YOqs1X/uk+viHHn8AQS3cz29yrRz1fhTw/x1yABAQr9eeltuNTvH+HCNKYKdNUp
	 usfb9GvvxyH5CmSFJnTaMNu8UsQUqb2vHufQegjdOCVoEoi14H4NtXyZD6MwRNIv+SqXE
	 fRsdWkvwV38Yja+gSKuTWtwSIVn5wD97fR4YRUfakyoZ7TGxM0B5oHsQqOHSwAUlGlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pi63OpJX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91363606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91363606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pi63OpJX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 302991476;
	Thu, 17 Dec 2026 02:07:32 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.171])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8E5ED3F628;
	Thu, 17 Dec 2026 02:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797502054; bh=vaq14Et6ZGahpPsq03ugND7Eh049LkwRveTM/2LOqrQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=pi63OpJXZ8PsWQQrxwQPET1lvh8jqoCKlaYYBctn75b+/HsPJAFg2YfgMFR2eD85e
	 iVmPLBTLJiqc+ygtn0InFexO+3Xit+WsDgdMAt8jFbNrHPoOrwHWdeoyAHkeAb17HT
	 KdPX+CVw7kNF9iDn8MU1QF1n2sjniSjH1Rz2MrrA=
Message-ID: <c7b274b1-1fe9-487e-aacc-9aeafb2ee8e2@arm.com>
Date: Thu, 17 Dec 2026 10:07:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: clarke.li@hj-micro.com, james.morse@arm.com, andre.przywara@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 srivathsa.rao@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
 gshan@redhat.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261126020029.686144-1-clarke.li@hj-micro.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Hongnan,

On 26/11/2026 02:00, clarke.li@hj-micro.com wrote:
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

I think the guidance is that you can use the interrupt sharing that is provided for the os. If you're asking about what
arm recommends to build then that's a question for support@arm.com. Do you have an existing platform that shares an
error interrupt with more than 64 MSC?

> 
> Should the driver support platforms where more than 64 MSCs share an
> interrupt?

The 64 MSC limit looks to come from an implementation detail of how the ONESHOT masking is done. Have you looked into
changing the oneshot mask to a reference count and allowing more shared ONESHOT interrupts in general?

 If so, does grouping the MSCs under one IRQ action look like
> a reasonable approach?

It doesn't seem terrible but I would like to know whether or not extending the general irq support is workable first.

Thanks,

Ben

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
> 

