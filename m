Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713551;
	b=2eDsJOYZjj+eQC27mQtwaoRPE51EbxazerRgUmjeEUNfkthbaILv0Lnr9w+dQaVUbebC
	 AqC/tRHQdLZO/8vSKjGzYezNFdsRy3UNchhvUctI/L68Qr+UCCB7rSIFXXLssXEo8rfXn
	 53Sk8odQ6DOGPJxD+Ql9wN4+a+xTpyqQj7/qs92O96A/MuCzaCMHXD/Iksei8CoJ4HNvA
	 bA2O6U28dGCZqUE1k70PkhbQNfXzOxclJSU3Bo4YaTTvum8Tl41gKF4X3WaOzrlkuQ11T
	 PenhMTqv4sPnXXzdI9ruJxnLtHlQO1qtKIG5AUCbTm8Zreye24aiKyjVjvNl0UfWR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713551;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bMbfdY1LkyqBL9VVKzHrUAjOIhMP8OBYVis++bB9lRg=;
	b=2um60LOnVOtsozL9xbeZRD2dglPyfaLRPLPZwBFri8Gn4Ia8Q5+DbdXwGSm/uOkxZQpH
	 /AizBdyrQUHv/e1JR3IHt4igTxYrNU1+o7A1orxqpR6MyncUuhYBkjsZ3qcYB5ITuuhZ3
	 LbDl9ND95fhdcpntmxC8HZQnkgwhekLjqDoUAZbRvI86RN3UG3kNb4B0dW0eQkhHyK64E
	 RiUKfnSnRxFfPPed3epyJI2Ro+XNn3b/AeHfPS4lm5ZiZ27Ia8cGJySGkJ+OVc4U6Rj6k
	 Y8SAHLZZnvN0eeKNuunMM/TYU52COBc4Pm/Ug7uGzMr4w06apF9NX33OtlCGFkjK3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UWXQtHg4;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3DE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UWXQtHg4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n4x7CFfHIMjVIy5s7WFs+LAkznrWO2gp3gX4NDiv/v8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796713548; v=1; x=1797318348;
 b=UWXQtHg4I9q18SLcO3i7cnF4WL/X/SZ+6allkw4QnJSCqOqZ6+GXtVLbAhVun1NCbokqdHAk
 tTOA5iy9Jg0qHHjXslA6lKXkH9oZKW6cPfyH638Sc7j9ZPZY4hj0NfIwrZEnAl1bFiTAQdyWZkS
 fl6PqqArzgYAts5EOwfYDlJ4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id fd44ee9ff32689de;
	Tue, 08 Dec 2026 07:05:48 +0000
X-Mizu-Trace-ID: fd44ee9ff32689de
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 15:05:45 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
Message-ID: <axesSbdHevp1Qe6p@fedora>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-8-srikar@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208062522.536576-8-srikar@linux.ibm.com>

On 12/08/26 at 11:55am, Srikar Dronamraju wrote:
> Some architectures (such as powerpc pseries) modify device-tree CPU nodes
> during dynamic partition reconfiguration (DLPAR) rather than on generic
> logical CPU online/offline transitions.
> 
> Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
> hook so architecture code can update the loaded crash kernel's FDT
> safely under crash_hotplug_lock() and kexec_trylock() without racing
> with kexec_load, kexec_file_load, unload, or panic.

Isn't it that it's added in ppc side, later can be made generic once
other arch has the same handling? I didn't go though the whole patchset
carefully, just a brief checking.

> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>  include/linux/crash_core.h | 29 +++++++++++++++++++++++++++++
>  kernel/crash_core.c        | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 66 insertions(+)
> 
> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
> index bc087124cd78..9c79eee0c721 100644
> --- a/include/linux/crash_core.h
> +++ b/include/linux/crash_core.h
> @@ -38,6 +38,19 @@ static inline void arch_kexec_unprotect_crashkres(void) { }
>  static inline void arch_crash_handle_hotplug_event(struct kimage *image, void *arg) { }
>  #endif
>  
> +#ifndef arch_crash_update_fdt
> +/**
> + * arch_crash_update_fdt - Update the loaded crash kernel's FDT segment.
> + * @image: Active crash kimage (kexec_crash_image).
> + * @arg:   Architecture-specific opaque context passed from crash_update_fdt().
> + *
> + * Called under crash_hotplug_lock() and kexec_trylock() with crashkernel
> + * memory temporarily unprotected. Overrides should only update the FDT
> + * segment and must not modify image->hp_action or image->elfcorehdr_updated.
> + */
> +static inline void arch_crash_update_fdt(struct kimage *image, void *arg) { }
> +#endif
> +
>  int crash_check_hotplug_support(void);
>  
>  #ifndef arch_crash_hotplug_support
> @@ -98,6 +111,22 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
>  static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
>  #endif /* CONFIG_CRASH_DUMP*/
>  
> +#ifdef CONFIG_CRASH_HOTPLUG
> +/**
> + * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
> + * @arg: Architecture-specific opaque context forwarded to
> + *       arch_crash_update_fdt().
> + *
> + * Acquires crash_hotplug_lock() (a mutex, so callers must be in a sleepable
> + * context) and kexec_trylock(), unprotects crashkernel memory, invokes
> + * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
> + * re-protects crashkernel memory before releasing the locks.
> + */
> +void crash_update_fdt(void *arg);
> +#else
> +static inline void crash_update_fdt(void *arg) { }
> +#endif
> +
>  #ifdef CONFIG_CRASH_DM_CRYPT
>  int crash_load_dm_crypt_keys(struct kimage *image);
>  ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf899..7d12157c1ce6 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -731,6 +731,43 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
>  	crash_hotplug_unlock();
>  }
>  
> +void crash_update_fdt(void *arg)
> +{
> +	struct kimage *image;
> +
> +	crash_hotplug_lock();
> +	/*
> +	 * kexec_load and kexec_file_load serialize on crash_hotplug_lock()
> +	 * before acquiring kexec_lock, so kexec_trylock() only fails if a
> +	 * kexec reboot or crash dump is already in progress.
> +	 */
> +	if (!kexec_trylock()) {
> +		pr_err("kexec_trylock() failed, unable to update crash FDT\n");
> +		goto out;
> +	}
> +
> +	image = kexec_crash_image;
> +	if (!image)
> +		goto unlock;
> +
> +	if (!image->file_mode && !image->hotplug_support)
> +		goto unlock;
> +
> +	/* Needed in order for the segments to be updated */
> +	arch_kexec_unprotect_crashkres();
> +
> +	/* Now invoke arch-specific FDT update handler */
> +	arch_crash_update_fdt(image, arg);
> +
> +	/* Change back to read-only */
> +	arch_kexec_protect_crashkres();
> +
> +unlock:
> +	kexec_unlock();
> +out:
> +	crash_hotplug_unlock();
> +}
> +
>  static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
>  {
>  	switch (val) {
> -- 
> 2.52.0
> 
> 
