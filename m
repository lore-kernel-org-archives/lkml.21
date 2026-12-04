Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378237;
	b=QfVlJxMRWfCazws9RDc56HRi9H/bj8jV/VW5M2XrJxcp7YnmsxYVJJHprL2dJWRTtIFY
	 OJOhUfCYD7LIcsdOQqqeLR6sHQzqX2hAe+yATt3IkHMUjNqMM7amBTbQtw9H5xU1fHR7U
	 t/JRoXLkc6ze2ovsx5bDYxiUmgIudKwgNBtxpcVilbRe+V1L7qGvd8w7hWxgYIzqsAmLA
	 ujamfb9MPA0SgNE2l8+fycs7ySDNuubbxTG7udc/w07KoNhIeMDUu//3wqkrYo4qvsCRa
	 80rfCIsij6dZ5z2L9gp7CT47+ZjrfmpZLogTRp6yZzc/DfU/oVOR9rt0GmSSBsUJmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378237;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0SdbOMPRyx8QTMw8Lhq7Hp0pzqs6ZN7w2N0rJ3xFqsk=;
	b=SiQak89vbvRjDsSwwoBrgpI0m1qNUO3wJ2wzFPZIkHY/EQeuzOIBZNCx1H4o1Wq0dZTQ
	 utbAz8rWCWm1nnpw5aHFc3XGzqxhh8KCf/4oIetMk6xX3QYE5XgcuxgWrbKAA2xMa3gbu
	 3h233+20IvabOfR8EPOaMgF499LGSAfEmlyqGOqANOh2JhocTjOwrdRcm86Rga6liqIv6
	 ZMP+yLwnuxWMTnydsDPrbqyiFbJFfRThNY9jYary/8jvfOvkLUN+cxN6pH2pJJ32chceI
	 LDUTT5rpZqUEtfU2aFlzcCksSS3eRhGhIxUddaWGKqz3g7Q04M40BrECeOsPkJyaz0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ft9Iz3wn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96202606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96202606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ft9Iz3wn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D1E5E14BF;
	Fri,  4 Dec 2026 01:57:12 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0EEE23F632;
	Fri,  4 Dec 2026 01:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796378235; bh=7rqrKkZwXYBraCurzolq0opQHeZZZ1udwuKibqetmbI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ft9Iz3wnN4ojgXW+86AdcsWtatdujlybYhkMxKwbrl6xdM0/iRNWLOnP8s33VmmNA
	 lYSpvGeNkTh644g5Uh0kmU2VvMPKxK4ELqEiEMtk4eaOzeWEaNjK/KLaHOxdz6MPsa
	 q1t3tAQefR9N3ZAo2WdWBOlAeIYcFhuqq54nEtwE=
Message-ID: <9894b893-3911-4cb3-9ff5-3bcecca020ab@arm.com>
Date: Fri, 4 Dec 2026 09:57:10 +0000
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
Subject: Re: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
 linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, catalin.marinas@arm.com, will@kernel.org,
 sudeep.holla@arm.com, maz@kernel.org, aneesh.kumar@kernel.org,
 gshan@redhat.com, jonathan.cameron@oss.qualcomm.com, kvmarm@lists.linux.dev,
 oupton@kernel.org, linux-coco@lists.linux.dev, alpergun@google.com,
 sdonthineni@nvidia.com, lpieralisi@kernel.org
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
 <20261203190500.429721-2-suzuki.poulose@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261203190500.429721-2-suzuki.poulose@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 03/12/2026 19:05, Suzuki K Poulose wrote:
> Right now, we configure and activate the RMM at boot. This is not ideal
> if there are no users for it (e.g, KVM is not enabled in CCA mode with
> kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
> hibernation. Delay the RMM activation and leave it to a user (KVM or
> PCI TSM which may use RMM as the TSM for IDE setup). Use an rmm_mutex
> to serialize the activation requests.
> 
> Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> ---
>  drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
>  include/linux/arm-rmi-cmds.h   |  1 +
>  2 files changed, 54 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
> index 77255a90e0a6..8e53d4ff9ade 100644
> --- a/drivers/firmware/arm_rmm/rmi.c
> +++ b/drivers/firmware/arm_rmm/rmi.c
> @@ -15,9 +15,12 @@
>  
>  /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
>  static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
> +static bool rmm_ready_for_activation;
>  static bool arm64_rmm_active;
>  static bool arm64_rmi_is_available;
>  
> +static DEFINE_MUTEX(rmm_mutex);
> +
>  /* is_rmm_active: Returns if the RMM is ACTIVE */
>  bool is_rmm_active(void)
>  {
> @@ -804,7 +807,7 @@ static int rmi_rmm_config_set(unsigned long cfg_ptr)
>  	return regs.a0;
>  }
>  
> -static int rmi_configure(void)
> +static int __init rmi_configure(void)
>  {
>  	unsigned long granule_feature;
>  	unsigned long granule_size;
> @@ -1081,23 +1084,10 @@ static int rmi_init_memory(void)
>  	return register_memory_notifier(&rmi_memory_nb);
>  }
>  
> -static int __init arm64_init_rmi(void)
> +static int rmm_do_activate(void)
>  {
>  	int ret;
>  
> -	/* If we can't agree on the RMI ABI version, don't proceed further */
> -	ret = rmi_check_version();
> -	if (ret)
> -		return ret;
> -
> -	ret = rmi_read_features();
> -	if (ret)
> -		return ret;
> -
> -	ret = rmi_configure();
> -	if (ret)
> -		return ret;
> -
>  	/* Activate the RMM */
>  	struct rmi_sro_state *sro __free(kfree) = kmalloc_obj(*sro);
>  	if (!sro)
> @@ -1123,6 +1113,54 @@ static int __init arm64_init_rmi(void)
>  	/* Mark the RMM is usable */
>  	WRITE_ONCE(arm64_rmi_is_available, true);
>  	pr_info("RMI configured\n");
> +	return 0;
> +}
> +
> +
> +/*
> + * rmm_activate - Activate the RMM if it is usable.
> + *
> + * Returns 0 on success. i.e., when the RMM has been activated (or is already
> + * ACTIVE).
> + */
> +int rmm_activate(void)
> +{
> +	int ret;
> +
> +	guard(mutex)(&rmm_mutex);
> +
> +	if (!READ_ONCE(rmm_ready_for_activation))
> +		return -ENXIO;
> +	if (READ_ONCE(arm64_rmi_is_available))
> +		return 0;
> +	if (READ_ONCE(arm64_rmm_active))
> +		return -ENXIO;

Since we've now got the rmm_mutex, why do we need these READ_ONCE() calls?

 * rmm_ready_for_activation is used only in this function and
arm64_init_rmi() both of which hold rmm_mutex. The write also doesn't
use WRITE_ONCE() which makes this look extra dodgy.

 * The other two have some minor justification because we have the
functions is_rmm_active()/is_rmi_available() which use READ_ONCE() and
hence pair with WRITE_ONCE() when setting. Although AFAICT those
WRITE_ONCE() calls are protected by rmm_mutex (they are set in the
rmm_do_active() call below), so there's no actual need for the
READ_ONCE() here. My preference would be to switch to the helpers rather
than encode the READ_ONCE here.

Thanks,
Steve

> +	ret = rmm_do_activate();
> +	if (ret)
> +		rmm_ready_for_activation = false;
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rmm_activate);
> +
> +static int __init arm64_init_rmi(void)
> +{
> +	int ret;
> +
> +	guard(mutex)(&rmm_mutex);
> +	/* If we can't agree on the RMI ABI version, don't proceed further */
> +	ret = rmi_check_version();
> +	if (ret)
> +		return ret;
> +
> +	ret = rmi_read_features();
> +	if (ret)
> +		return ret;
> +
> +	ret = rmi_configure();
> +	if (ret)
> +		return ret;
> +
> +	rmm_ready_for_activation = true;
>  
>  	return 0;
>  }
> diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
> index a84e50ac851c..1aa3a293af11 100644
> --- a/include/linux/arm-rmi-cmds.h
> +++ b/include/linux/arm-rmi-cmds.h
> @@ -65,6 +65,7 @@ static __always_inline void rmi_smccc_invoke_once(struct arm_smccc_1_2_regs *reg
>  	arm_smccc_1_2_smc(regs, regs);
>  }
>  
> +int rmm_activate(void);
>  unsigned long rmi_feat_reg(unsigned int index);
>  
>  int rmi_delegate_range(phys_addr_t phys, unsigned long size,

