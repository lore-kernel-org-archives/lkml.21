Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235465;
	b=rRSEJA9JVPjugFmFzeAp+WP71Tu3g87pp0ToxTphgRCXniy5YkYVG6bXoZscjqCl9BXc
	 IgVwCt/lkN7y7d6JiCqYRME0CaHmHOZUhZagPx7hc/lhrveCrYvV7XRMOAs3uvWXDakQv
	 I17rx9S3WtSq2VSG7Z/SPrGHH8OlDK6OCQCvUwHqjnB9OhYT/rd3435u2s0H+/Utd3wo3
	 5YmKcLNx6Djihv0oymDqxPvK58n6PtS7VkCYnFKWjmB8ekv811LxQJJcxHyFeBmAxlWtw
	 aHG1pEzgFNzY32MZDs6jxFoihCf5PqpRRFdwy/xN7qoIRXQy79fGbSGmDIY8R3vIiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235465;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=N+DhgHfOesSmIm9/PgpP8uLXGQJhEM2ebbEppajIxq4=;
	b=gme8haQoJWDEwkoxjb1bEABXrxExs7lcacHeaIsESlGjtz52J2XoZrnzSW13BmHWlA03
	 TvDAVFSxjDw9sT+9hIKIiDyoB0vYpHEB7OauREuEtFzC2FBIDuDnCdsLq+/MNFXvx3bCe
	 32KnUxzzSHRamR1lQLezYDDSAZeTwQ7oNTSFRLRRmCDemSIiYiYKWJAq+PVxIWOJ2laLu
	 Kq1Q9ueOFVc1cjMLl9tQzGylirglKG+U1dEBOSnIsyyQFmvH57qB+UQPxkR9dWhMsl6Kb
	 a3PHFSkq8VHznpbD3w9rrQGc5oyevqpPH6K6MHCeqEjWoQYjmMV3iU32rDWq43sVcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TD7nGwyb;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2F4606A32F;
	Mon, 14 Dec 2026 08:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TD7nGwyb
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=N+DhgHfOesSmIm9/PgpP8uLXGQJhEM2ebbEppajIxq4=;
	b=TD7nGwyb67S5nyCS8zq2o7sngmJdf0AmsV7Ivith1uwL3f2McHjcxq7xTXO/0jHdDS56eTzep
	Hb/zmB9fCBbHhkeLFRSDME79NYJGDGKz0KJizDyNvP/HvOagifYRenVsPaIMxdwhNpbI4wNlDQ1
	nayBSFlIPGrsG0PyBEvoMek=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jnt2X2mgczKm6C;
	Mon, 14 Dec 2026 16:02:44 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id CD1974057A;
	Mon, 14 Dec 2026 16:04:16 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:04:14 +0800
Message-ID: <4a6433b6-b0bf-4d3a-9b97-93c4d14a3732@huawei.com>
Date: Mon, 14 Dec 2026 16:04:14 +0800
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
Subject: Re: [PATCH v9 05/11] riscv: kexec_file: Load the extra segments with
 common helpers
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<ben@cressey.dev>, <leitao@debian.org>, <mpilaniy@redhat.com>,
	<yeoreum.yun@arm.com>, <coiby.xu@gmail.com>, <Yeking@Red54.com>,
	<prudo@redhat.com>, <bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>,
	<blum@kernel.org>, <hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-6-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-6-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Paul, Guo Ren,

Do you agree with this rework? As Mike pointed out, your acked-by and
reviewed-by are very much needed.

Thanks,
Jinjie

在 2026/11/27 18:09, Jinjie Ruan 写道:
> Use the common segment helpers to load the elf core header, the initrd
> and the DTB instead of open coding them.  The initrd and the command line
> come from the image.
> 
> Cc: Palmer Dabbelt <palmer@rivosinc.com>
> Cc: Alexandre Ghiti <alexghiti@rivosinc.com>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/riscv/include/asm/kexec.h         |  4 +-
>  arch/riscv/kernel/kexec_elf.c          |  3 +-
>  arch/riscv/kernel/kexec_image.c        |  3 +-
>  arch/riscv/kernel/machine_kexec_file.c | 79 +++++++-------------------
>  4 files changed, 24 insertions(+), 65 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/kexec.h b/arch/riscv/include/asm/kexec.h
> index e218835eb10c..34da4d0e2cdc 100644
> --- a/arch/riscv/include/asm/kexec.h
> +++ b/arch/riscv/include/asm/kexec.h
> @@ -70,9 +70,7 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image);
>  #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
>  
>  int load_extra_segments(struct kimage *image, unsigned long kernel_start,
> -			unsigned long kernel_len, char *initrd,
> -			unsigned long initrd_len, char *cmdline,
> -			unsigned long cmdline_len);
> +			unsigned long kernel_len);
>  #endif
>  
>  #ifdef CONFIG_CRASH_HOTPLUG
> diff --git a/arch/riscv/kernel/kexec_elf.c b/arch/riscv/kernel/kexec_elf.c
> index ca5abbad59e5..2071a22b846c 100644
> --- a/arch/riscv/kernel/kexec_elf.c
> +++ b/arch/riscv/kernel/kexec_elf.c
> @@ -126,8 +126,7 @@ static void *elf_kexec_load(struct kimage *image, char *kernel_buf,
>  	if (ret)
>  		goto out;
>  
> -	ret = load_extra_segments(image, image->start, kernel_len,
> -				  initrd, initrd_len, cmdline, cmdline_len);
> +	ret = load_extra_segments(image, image->start, kernel_len);
>  out:
>  	kexec_free_elf_info(&elf_info);
>  	return ret ? ERR_PTR(ret) : NULL;
> diff --git a/arch/riscv/kernel/kexec_image.c b/arch/riscv/kernel/kexec_image.c
> index 963a25f5b55b..010a84085cf8 100644
> --- a/arch/riscv/kernel/kexec_image.c
> +++ b/arch/riscv/kernel/kexec_image.c
> @@ -83,8 +83,7 @@ static void *image_load(struct kimage *image,
>  	pr_info("Loaded kernel at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
>  		kbuf.mem, kbuf.bufsz, kbuf.memsz);
>  
> -	ret = load_extra_segments(image, kbuf.mem, kbuf.memsz,
> -				  initrd, initrd_len, cmdline, cmdline_len);
> +	ret = load_extra_segments(image, kbuf.mem, kbuf.memsz);
>  
>  out:
>  	return ret ? ERR_PTR(ret) : NULL;
> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
> index 1d67fb42617a..a8b6767cbf6a 100644
> --- a/arch/riscv/kernel/machine_kexec_file.c
> +++ b/arch/riscv/kernel/machine_kexec_file.c
> @@ -236,53 +236,37 @@ int arch_kexec_apply_relocations_add(struct purgatory_info *pi,
>  
>  
>  int load_extra_segments(struct kimage *image, unsigned long kernel_start,
> -			    unsigned long kernel_len, char *initrd,
> -			    unsigned long initrd_len, char *cmdline,
> -			    unsigned long cmdline_len)
> +			unsigned long kernel_len)
>  {
> -	int ret;
> -	void *fdt;
> +	struct kexec_buf kbuf = {
> +		.image = image,
> +		.buf_min = kernel_start + kernel_len,
> +		.buf_max = PFN_PHYS(max_low_pfn),
> +	};
> +	char *cmdline = image->cmdline_buf;
>  	unsigned long initrd_pbase = 0UL;
> -	struct kexec_buf kbuf = {};
>  	char *modified_cmdline = NULL;
> -
> -	kbuf.image = image;
> -	kbuf.buf_min = kernel_start + kernel_len;
> -	kbuf.buf_max = PFN_PHYS(max_low_pfn);
> +	void *fdt = NULL;
> +	int ret = 0;
>  
>  #ifdef CONFIG_CRASH_DUMP
>  	/* Add elfcorehdr */
>  	if (image->type == KEXEC_TYPE_CRASH) {
> -		void *headers;
> -		unsigned long headers_sz;
> -		ret = crash_prepare_headers(true, &headers, &headers_sz, NULL);
> -		if (ret) {
> -			pr_err("Preparing elf core header failed\n");
> +		ret = kexec_prepare_elf_core_header(image, true, NULL);
> +		if (ret)
>  			goto out;
> -		}
>  
> -		kbuf.buffer = headers;
> -		kbuf.bufsz = headers_sz;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		kbuf.memsz = headers_sz;
>  		kbuf.buf_align = ELF_CORE_HEADER_ALIGN;
>  		kbuf.top_down = true;
> +		kbuf.memsz = image->elf_headers_sz;
>  
> -		ret = kexec_add_buffer(&kbuf);
> -		if (ret) {
> -			vfree(headers);
> +		ret = kexec_add_elf_core_header(image, &kbuf);
> +		if (ret)
>  			goto out;
> -		}
> -		image->elf_headers = headers;
> -		image->elf_load_addr = kbuf.mem;
> -		image->elf_headers_sz = headers_sz;
> -
> -		kexec_dprintk("Loaded elf core header at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      image->elf_load_addr, kbuf.bufsz, kbuf.memsz);
>  
>  		/* Setup cmdline for kdump kernel case */
>  		modified_cmdline = setup_kdump_cmdline(image, cmdline,
> -						       cmdline_len);
> +						       image->cmdline_buf_len);
>  		if (!modified_cmdline) {
>  			pr_err("Setting up cmdline for kdump kernel failed\n");
>  			ret = -EINVAL;
> @@ -311,46 +295,25 @@ int load_extra_segments(struct kimage *image, unsigned long kernel_start,
>  #endif /* CONFIG_ARCH_SUPPORTS_KEXEC_PURGATORY */
>  
>  	/* Add the initrd to the image */
> -	if (initrd != NULL) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = kbuf.memsz = initrd_len;
> +	if (image->initrd_buf) {
>  		kbuf.buf_align = PAGE_SIZE;
>  		kbuf.top_down = true;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out;
>  		initrd_pbase = kbuf.mem;
> -		kexec_dprintk("Loaded initrd at 0x%lx\n", initrd_pbase);
>  	}
>  
>  	/* Add the DTB to the image */
> -	fdt = of_kexec_alloc_and_setup_fdt(image, initrd_pbase,
> -					   initrd_len, cmdline, 0);
> -	if (!fdt) {
> -		pr_err("Error setting up the new device tree.\n");
> -		ret = -EINVAL;
> -		goto out;
> -	}
> -
> -	fdt_pack(fdt);
> -	kbuf.buffer = fdt;
> -	kbuf.bufsz = kbuf.memsz = fdt_totalsize(fdt);
>  	kbuf.buf_align = PAGE_SIZE;
> -	kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
>  	kbuf.top_down = true;
> -	ret = kexec_add_buffer(&kbuf);
> -	if (ret) {
> -		pr_err("Error add DTB kbuf ret=%d\n", ret);
> -		goto out_free_fdt;
> -	}
> +	ret = of_kexec_add_fdt(image, &kbuf, initrd_pbase, cmdline, &fdt);
> +	if (ret)
> +		goto out;
> +
>  	/* Cache the fdt buffer address for memory cleanup */
>  	image->arch.fdt = fdt;
> -	kexec_dprintk("Loaded device tree at 0x%lx\n", kbuf.mem);
> -	goto out;
>  
> -out_free_fdt:
> -	kvfree(fdt);
>  out:
>  	kfree(modified_cmdline);
>  	return ret;

