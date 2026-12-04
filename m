Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387721;
	b=cpNHOqFtj3TusjmGcvwFj4tUPwZFbP4T89ic+Z5InZTewJ3jVs/VXumyPE0UqhzF6UBp
	 blGi/av0HmMS/1KUqcHjhWsYAWRGmyBXpyugoc/dZu/FWDD72n6tsgIaIymkSVjF6IXUq
	 ENkROMI13Y0JXg78jOHbVG0plOoG7mHf1R3Xm4nNfOc9d4e3cr0E/QDIc7G4HJljDv3RE
	 VGJRGAYBP8ydJmcv7Co48aVO+48PrCIj4o32R5xmlKqJcgeqA7mHvL8oHwVI7WCH/zSh6
	 ZjhlOlHRtq0+XrXAiI0aFkoDox2onpET5pYuqbVfLBAcerahvf3XZLgl1QSVbkUMtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387721;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=;
	b=ZbTJPf19tbMVCPMPcfKHmYjtyYwYVomIpNa8NoKtXl50qlsDz9TgcOF92iTqvqNe3fvq
	 uzExKEfQGVk+2AeoO9iBUwnVhVIU6Iq6laiL1WQDIxmu7RFoLmZKvjQjgrEJtyyyjSan0
	 qOtaN4qNl7y51aNQiDYszRoFW/DxcsuQVsqMNbXl20BVKpArJH/+72+auhxy9MpFWA+Zq
	 y5pY3Vz06cpYq9vMV6o3mL1mGZCqoWTHS0yf7I0zIA1Dd9g1BVUMwagbk6GL75+Myw9yf
	 Kn9gw7gEjn6EFqOLF+ttQl4dvpMzrjMEfiX5KSozWqLPeHKG6Y2qkydYAb35B/yhMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Mvqmdlk/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=plpbwqUv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81C4606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mvqmdlk/;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=plpbwqUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796387720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=;
	b=Mvqmdlk/rt3F69Y4gI9xmoS0nJGWahBKQWie+53hyYNUPmGWWWSIzOGuhaTV1WHtSjUsz0
	WO8PCh6ATxLvGGkuMHCD1eKaP2e5pLtMmiJQ1MHrqUW7wKr8rxcXCbHNlOs99anrjjQyEF
	jg5gm/+ki8m7iSqHEUOqQ8gEk3JmU0o=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-343-zOB-kVOhOD-PkgiW7a7cpw-1; Fri, 4 Dec 2026 12:35:17 +0000
X-MC-Unique: zOB-kVOhOD-PkgiW7a7cpw-1
X-Mimecast-MFC-AGG-ID: zOB-kVOhOD-PkgiW7a7cpw_1796387717
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so643917b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796387717; x=1796992517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=;
        b=plpbwqUvbMnlRUsPdfe5aHN48WjZnMDQ51mAha9MBNVszWeOH7uHB5lTerW08FscKA
         5dPUbxJm6/z5D0/0b6ceMryzrFrau2WAQx973NMNYeAITRLnRtalBi8NSPCGwnzCrUFl
         td3tOKotAkB4z/FZ3F3FNVz0YxrZubqjGsIa0FcDPH/BKwIau+N7DURMscunr/vMtfQA
         toLGfUz159ZL6T9bDd7NyUpITCOAJGH5nqiWa8np5wF2AIN380z1Sgf97Tb7rAuWoe4Y
         ytLD1lhFZC2naAiufvZOC0ZPWbGh/+xXOHiIloNLDSPzlWMETFr/FYm5ch76gVWa4bXz
         8G7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387717; x=1796992517;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8W9Jcs1iAIr4TAgLnS5jGHiTsmiIMqVSCKWrhbqktrc=;
        b=GIttC1su+GkHd6w/MOThdbJ3BSkFM3FO1WYZvcCuvGPSHo4icsjklhsF6uFijJXLVU
         k3IrL1xQHZsW07P/koSYYM44hB3mJnum85D1h7LmKgDCswy5WiaJ+hwBZ9gxB/8vasP9
         X2i+6rKeCjMvEQkK1Nt0xiiY9Y5H0ZtGftm/uCJFMqhqYmk7JBU4iEWUZLBP40IT1HQe
         89Fl2jN2dhHSxugyDDnfb32ReBVb4JX8FT0oTej1iYyTLA3lwwbzXEbOvDZKkOsRF4JJ
         1j1VgVtv916i4TR4JPY02VDDJKRNhR/XMo/eq+5R8uJg9eHPW4xSVEojmGRdBIXW+Oqb
         tffw==
X-Forwarded-Encrypted: i=1; AL+hErGsMRQgzdbf9yVsO9PJ/5EWFms+nls3apExYjDJxIWeNGAXdEXJLss1OSB6oBDdJxrc4+Krz0cxB8CwTU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdO0ohJiCdyyjvoHjNLIK5LMNU5LRJmq+6fazx4LoFNdBIU/IN
	BiKuzbZsTmtf79PzmeXZqArceJ7nXmSNxwPVNiPEt+3XRx19K7UdrHuydiXG1Ek/5/eGMylQRn5
	g/0/A0vW2x70crm3vSibjMzuXtAaBIEWO45loZrSwLEAdKuF4x4Aee5PQq3G72r3TuA==
X-Gm-Gg: AZFdTZfVHtp/uznKLztB6ZnMLaEPMYEJKDwh6eMo1CxzL7CFBQkHp987QTQ1Y0bRyjc
	AWhdmXGLX7XrTXUWoOAz33nFAEIb5+Y+UoNL9YS3NxQjC2K/h2u1q1WWS8w/u4C8umde6R5xdUx
	BnEAfmSXCfesXeADAUImQMYZLtv2yUZuzSGGVj9IZ42TFqbln9sZiT6y3N7gJKqG5uVgaecuNYk
	HtipFGc3LjivFDLeUcHM1VADazzgrKANrrR/ACU7IqLf9BJS6xrHTdQ2HFR8kMdNQj44OMyWbS1
	f0fX0eJagVm4n2TstJpKSqasc1PRTM51twyX6nhv5RsDYRmGzpwZRdYaL5WsDoNCEPV1n7ToADR
	h6a69Ioo501DHgY/hQnoNMcQrLFHaZgQCQuIExPYBAaZyw5nDs+wyVDnpHjiU6olay6+6fXD2kq
	F1tmpQPvEg6GPfcc0Oo2f+myyy69DD1h31ZxsZdA5gsq8=
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr1360675a91.22.1796387716536;
        Fri, 04 Dec 2026 04:35:16 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr1360648a91.22.1796387716029;
        Fri, 04 Dec 2026 04:35:16 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b56e:4079:c15a:a28d:6bbe? ([2401:4900:1f29:b56e:4079:c15a:a28d:6bbe])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm9200012a91.2.2026.12.04.04.35.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 04:35:15 -0800 (PST)
Message-ID: <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
Date: Fri, 4 Dec 2026 18:05:06 +0530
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
Subject: Re: [PATCHv7 00/13] kexec: Use BPF lskel to enable kexec to load PE
 format boot image
From: Mukesh Pilaniya <mpilaniy@redhat.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Philipp Rudo <prudo@redhat.com>, Ard Biesheuvel <ardb@kernel.org>,
 Pingfan Liu <atlarge80@qq.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
 Jeremy Linton <jeremy.linton@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Simon Horman <horms@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>,
 Vitaly Kuznetsov <vkuznets@redhat.com>, Viktor Malik <vmalik@redhat.com>,
 Jan Hendrik Farr <kernel@jfarr.cc>, Baoquan He <baoquan.he@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, kexec@lists.infradead.org,
 bpf@vger.kernel.org, systemd-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Dave Young <ruirui.yang@linux.dev>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
 <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
Content-Language: en-US
In-Reply-To: <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
> Hi Ard,
> Hi Jason,
> 
> I've been testing and extending your efiloader-kexec branch
> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?h=efiloader-kexec)
> and I'm preparing crash/kdump support on top of it. Here's where things stand
> in case it’s useful.
> 
> Your branch's base had drifted behind mainline, so I rebased my local
> copy of your commits onto current origin/master (3f963696da44). The three
> efi:/efi-libstub prep commits that have since merged dropped out on their
> own; the remaining six applied with zero conflicts.
> 
> With that in place, I built the branch unmodified (rustc 1.99) and
> confirmed all four PE formats load via kexec_file_load(): bare Image,
> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub and
> suspended at ExitBootServices(), as expected.
> 
> Along the way I hit a couple of build issues worth flagging. PTE_ADDR_HIGH
> was undeclared on 4K + 48-bit PA in kexec_efi.c; I define it (and its
> shift) as 0 for <=48-bit PA in pgtable-hwdef.h, and the branch now builds
> under both PA_BITS_52 and 4K + PA_BITS_48. RESUME_SCTLR_EL2 also still
> referenced ENDIAN_SET_EL2, which mainline removed in eab76a8e1880, so I
> dropped it to get things compiling on current mainline.
> 
> The kdump work is five commits on top of your series:
> https://github.com/mukeshpilaniya/linux/commits/kexec-efi-kdump/
> 
>   arm64: kexec_efi: Drop ENDIAN_SET_EL2 from RESUME_SCTLR_EL2
>   arm64/mm: Define PTE_ADDR_HIGH for <=48-bit PA configurations
>   arm64: kexec_efi: Implement crash (kdump) kernel loading
>   arm64: kexec_efi: Support crashkernel=,high and CMA for crash kernels
>   arm64: kexec: Enable the EFI loader for crash kernels
> 
> The idea is to carve the loader's working region out of crashk_res
> instead of alloc_contig_pages, and let a crash-specific EFI memory map
> confine the capture kernel to crashk_res — the memmap is the confinement.
> elfcorehdr is placed in-region and handed over via the cmdline and DT, and
> resume just reuses the existing cpu_soft_restart path at panic. On the
> probe side, crash kernels keep preferring the raw Image loader (cheaper,
> and it doesn't need EFI), and only fall back to the EFI loader for the
> PE-only images (UKI, zboot) that the raw loader turns down.
> 
> I've taken this through a full kdump cycle end to end and get a valid
> /proc/vmcore for both a bare Image crash kernel (via the raw loader) and a
> zboot crash kernel (via the EFI loader).
I've run the same full kdump cycle for the UKI formats too, and both
work. So the end-to-end coverage is now all four PE formats, each
producing a valid /proc/vmcore:

- bare Image            via the raw Image loader
- zboot (vmlinuz.efi)   via the EFI loader
- UKI (uki.efi)         via the EFI loader
- UKI with zboot inside via the EFI loader

> 
> A few things I haven't verified myself: the DRTM boot-CPU affinity (which
> Abhishek has already covered on real hardware), deprivileged execution,
> and the taint flag — those are still on my list.
> 
> One limitation to note: dm-crypt keys aren't delivered to crash kernels
> loaded through the EFI loader, so that path doesn't support encrypted
> dumps yet.
> 
> Right now this discussion is still hanging off the old eBPF-approach thread;
> I think it'd be cleaner to start a fresh thread for the efiloader work so
> it's easier to follow. And I'd like to understand how you're planning to
> get this series merged, so I can line up the kdump patches to fit in with that.
> 
> Thanks for the work on this — it's solving a real gap for UKI/zboot kexec.
> 
> Thanks
> Mukesh Pilaniya
> 
>> On 21 Oct 2026, at 12:06 AM, Jason Gunthorpe <jgg@nvidia.com> wrote:
>>
>> On Tue, Oct 20, 2026 at 07:47:19PM +0200, Philipp Rudo wrote:
>>
>>> The reason why I and Pingfan abandoned this approach and went for eBPF
>>> instead was due to security concerns. Our premise is/was that the EFI
>>> stub must not be able to harm the running kernel. Be it intentional or
>>> not. That's a guarantee eBPF with its verifier can give but a simple
>>> file signature can't.
>>
>> This seems too much to me, I think the approach of signature
>> verification is sufficient. If you can load a module then you don't
>> need to fiddle with some covoluted EFI attack. Distros should include
>> their EFI signing key in the kernel keyring so a standard UKI passes
>> the test.
>>
>> The eBPF approach fails from my perspective because it never actually
>> runs the stub code or using the EFI entry point. My interest is to
>> actually use the EFI entry point, not just treat it as some convoluted
>> zip file.
>>
>>> But that still leaves the "unintentional malicious" case. Meaning,
>>> that someone tries to be "smart" and does weird stuff in the EFI stub
>>
>> Buggy modules exist too, it is up the signer to take a position on
>> that, IMHO. How can you have an "out of tree stub" if the only things
>> loaded are signed by the kernel builder?
>>
>> Regardles, Ard's suggestion to move the execution from a kthread to a
>> user thread could provide enough isolation to mititgate even this..
>>
>>> Two more comments with my distro head on.
>>>
>>> First, kdump is extremely important to us. So the final solution needs
>>> to be able to load a crash kernel as well.
>>
>> And you want this to be a UKI too?
>>
>> I'm not sure it is so good for crash robustness to have so much more
>> complexity in the boot path..
>>
>> Though I wonder if you can run the EFI flow when initially loading and
>> staging the crash kernel? Then stop at the exit boot services and wait
>> for a crash before jumping back into the flow.
>>
>> Jason
>>
> 

-- 
Regards,
Mukesh Pilaniya

