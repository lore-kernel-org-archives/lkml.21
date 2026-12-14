Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235660;
	b=v6hzG0mhKn8nEYFija0MKJnHuxQAdIn6+8hV2WoCA7nI7dKKYy8MJvz04XWsLj2o418j
	 rQDRb+GqdHC+k5jz4Su2NiOp5sQbfLl7FrRtFxLk6ItYdzgdjHllNQllZNc8XEBC0OWrN
	 qGnuNBXJhQkjFytXzBi2L8VMHidYrWF3xQ/8mrb4YbywbVtU3pVeXNPBKhto9oIsZq/ra
	 fINjXJKiDaAV2A4iHE5Fur19n4K0jGjocCkvTXCzkvbWekl9PnG7flS4buPxknw2eWr4W
	 WmjyaIWZfqGMyzK9D4+xwPGO7KJ3GWLVt1Jp00itpSVryDu7FFtC0D5jV11aRvf8j/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235660;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=b9sXD0S/dYTqlCKlf44fx+beh6jbC8RRMEvL7+GmQWk=;
	b=KC9Wq0P16F0+cQlOQcDjvGTU84gxZumYabOGqb+DdG0ytO+ksx3lqCcY27poMTE+y/Yv
	 9xH81hsZLTvGRpqWalDS3mjInUE4YXjt8KGCV1XJ80TslEX0cMid34sZlhuhr6axyn9kx
	 nLE1MfbLe8l6iElKrOdF619n1DUjK8pcGpoApjJqJYcOqB51sF5Tn+8NfhmXgtVu78tGv
	 U4wuvGwuwmxlqBW7kAZiW4/12qE7h4fQ7lsAMVtIsfRgtoXEdqx8sr7xH6fJHjMMQLbWm
	 ZszPmd36SO6S8AHvy1tTunIC/jhQVWm+l9AxWgmPLeQukvEebygJTw8QTf19ATStANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YPI6vfpA;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A07D606A31D;
	Mon, 14 Dec 2026 08:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A07D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YPI6vfpA
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=b9sXD0S/dYTqlCKlf44fx+beh6jbC8RRMEvL7+GmQWk=;
	b=YPI6vfpAcW9BC4E97yL7UxcsK/0N8X+ZoiZfc5DS9tYWKHbKgU1GEm0i5BO/kkU1aF/4O8RNC
	aRqbrlS/CU7HKhLwt5dtpMYLEX8Ayuh0v0CDmrylE3H+uJeND3rtymBp8nwaPUtENxvQ3tkwoio
	CSWXqLsbCYmOcxco8ivCliI=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jnt6Z5KX7z1T4H7;
	Mon, 14 Dec 2026 16:06:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 9EF1F4057F;
	Mon, 14 Dec 2026 16:07:31 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:07:29 +0800
Message-ID: <e46a1558-b0e0-4002-8186-cdb7f1d27d19@huawei.com>
Date: Mon, 14 Dec 2026 16:07:28 +0800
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
Subject: Re: [PATCH v9 06/11] x86: kexec_file: Use the common segment helpers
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
 <20261127100925.3019877-7-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-7-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Borislav, Ingo,

Do you agree with this rework? As Mike pointed out, your acked-by and
reviewed-by are very much needed.

Thanks,
Jinjie

在 2026/11/27 18:09, Jinjie Ruan 写道:
> crash_load_segments() open codes the elf core header loading: it builds
> the header, accounts for crash hotplug and places the segment.
> 
> Use kexec_prepare_elf_core_header() and kexec_add_elf_core_header()
> instead.  The crash hotplug reserved size is still computed and recorded
> here, as the VMCOREINFO, kernel map, CPU and memory range accounting is
> x86 specific.
> 
> bzImage64_load() also loads the initrd by hand, use kexec_add_initrd()
> for it.
> 
> Cc: Thomas Gleixner <tglx@linutronix.de>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: H. Peter Anvin <hpa@zytor.com>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/x86/kernel/crash.c           | 34 ++++++++++++++-----------------
>  arch/x86/kernel/kexec-bzimage64.c |  8 +-------
>  2 files changed, 16 insertions(+), 26 deletions(-)
> 
> diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
> index e6f23933a6df..94c0dde6070a 100644
> --- a/arch/x86/kernel/crash.c
> +++ b/arch/x86/kernel/crash.c
> @@ -348,20 +348,20 @@ int crash_setup_memmap_entries(struct kimage *image, struct boot_params *params)
>  
>  int crash_load_segments(struct kimage *image)
>  {
> -	int ret;
> -	unsigned long pnum = 0;
>  	struct kexec_buf kbuf = { .image = image, .buf_min = 0,
>  				  .buf_max = ULONG_MAX, .top_down = false };
> +	unsigned long hotplug_sz;
> +	unsigned long pnum = 0;
> +	int ret;
>  
>  	/* Prepare elf headers and add a segment */
> -	ret = crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &kbuf.buffer,
> -				    &kbuf.bufsz, &pnum);
> +	ret = kexec_prepare_elf_core_header(image, IS_ENABLED(CONFIG_X86_64),
> +					    &pnum);
>  	if (ret)
>  		return ret;
>  
> -	image->elf_headers	= kbuf.buffer;
> -	image->elf_headers_sz	= kbuf.bufsz;
> -	kbuf.memsz		= kbuf.bufsz;
> +	hotplug_sz = image->elf_headers_sz;
> +	kbuf.memsz = hotplug_sz;
>  
>  #ifdef CONFIG_CRASH_HOTPLUG
>  	/*
> @@ -374,28 +374,24 @@ int crash_load_segments(struct kimage *image)
>  		pnum += 2 + CONFIG_NR_CPUS;
>  
>  	if (pnum < (unsigned long)PN_XNUM) {
> -		kbuf.memsz = pnum * sizeof(Elf64_Phdr);
> -		kbuf.memsz += sizeof(Elf64_Ehdr);
> -
> +		hotplug_sz = pnum * sizeof(Elf64_Phdr) + sizeof(Elf64_Ehdr);
> +		kbuf.memsz = hotplug_sz;
>  		image->elfcorehdr_index = image->nr_segments;
> -
> -		/* Mark as usable to crash kernel, else crash kernel fails on boot */
> -		image->elf_headers_sz = kbuf.memsz;
>  	} else {
>  		pr_err("number of Phdrs %lu exceeds max\n", pnum);
>  	}
>  #endif
>  
>  	kbuf.buf_align = ELF_CORE_HEADER_ALIGN;
> -	kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -	ret = kexec_add_buffer(&kbuf);
> +
> +	ret = kexec_add_elf_core_header(image, &kbuf);
>  	if (ret)
>  		return ret;
> -	image->elf_load_addr = kbuf.mem;
> -	kexec_dprintk("Loaded ELF headers at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -		      image->elf_load_addr, kbuf.bufsz, kbuf.memsz);
>  
> -	return ret;
> +	/* Mark as usable to crash kernel, else crash kernel fails on boot. */
> +	image->elf_headers_sz = hotplug_sz;
> +
> +	return 0;
>  }
>  #endif /* CONFIG_KEXEC_FILE */
>  
> diff --git a/arch/x86/kernel/kexec-bzimage64.c b/arch/x86/kernel/kexec-bzimage64.c
> index 3aa77006adab..c8e285c9a4c6 100644
> --- a/arch/x86/kernel/kexec-bzimage64.c
> +++ b/arch/x86/kernel/kexec-bzimage64.c
> @@ -626,19 +626,13 @@ static void *bzImage64_load(struct kimage *image, char *kernel,
>  
>  	/* Load initrd high */
>  	if (initrd) {
> -		kbuf.buffer = initrd;
> -		kbuf.bufsz = kbuf.memsz = initrd_len;
>  		kbuf.buf_align = PAGE_SIZE;
>  		kbuf.buf_min = MIN_INITRD_LOAD_ADDR;
> -		kbuf.mem = KEXEC_BUF_MEM_UNKNOWN;
> -		ret = kexec_add_buffer(&kbuf);
> +		ret = kexec_add_initrd(image, &kbuf);
>  		if (ret)
>  			goto out_free_params;
>  		initrd_load_addr = kbuf.mem;
>  
> -		kexec_dprintk("Loaded initrd at 0x%lx bufsz=0x%lx memsz=0x%lx\n",
> -			      initrd_load_addr, initrd_len, initrd_len);
> -
>  		setup_initrd(params, initrd_load_addr, initrd_len);
>  	}
>  

