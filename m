Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714310;
	b=CnQ1Ppe3W90PKL8DJPt2QA6cFLw5248QoPffSstfB9GUxgODlsEAbU8AP0yifOl2UJ4y
	 D6HVUHta42koAL8AG0OcKpuDneJmQ7/9SadMRP1eKEIRwHAYVBkpMXTkjO2D7Ioafl/rt
	 5ORHxt1jbm+5WACJuIgxd2I5aiGD+XC3ybbXernxpZ05U1F3cxhMIF+zIa8DnfF1N9CUi
	 UszAGAcBw9ipIAgnEU+N1oNzwc/y9R9496n4fcwm0MJJaVgfZLGNnVslYfWawuX6w7kt5
	 8IkEAQMiibP8lDkHQKpuroVa2ElJy0NKFGadrCtSCU24FJf7eEpIl+mFO5HyIQlfTlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714310;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=;
	b=TL1FNoIp/GIr+CUxU7bw6L2ddvH68+fxQFDGkWQVhb6eI/3rX0La9pOQT1b60vvEc4MO
	 h/jeXlzxqNzHxvQFRZT5xmLV8wdbZZ3/fyZ0cfa7xfs3gUQaX9nUDBCXfM1FNuu06VjHZ
	 gfZF1Q9/pSHaJinTKBUEZ4RtHqpN0u4UXYHS2meid2ziaAeJPVnMbZije547pAdLpNdB9
	 lmPM3tG1niBwFooPlvj3cPDnvjFN3ClNTqjzg/HiISsuw1h/0kH8G40Zmn1jU/bA3i8J8
	 ddnNKhMG4U6rijYUoH8pHJEjDqBuN/WJmiGg2ZocppFeEcU56f+okMKTTPv49uTlgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T2doPVkl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S4d2+E8a;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B39606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B39606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T2doPVkl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S4d2+E8a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796714310;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=;
	b=T2doPVkl6emTX5tc1CvBD8Cv7+KBSeFxRe7JRFfA+CuLkOwOwSwMIEKHFlA247gJGwvbjP
	1hC1PJHMFrBnxQs5UFkEICBUwpOR1oNhYRx6FFXyZRAEgcrm0HLJd1MmHH1rXO/Lqu4JOw
	gJ2iTb8+P4aevEc/mkBhdWJqXpFAA8U=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-460-nghjFbGWM4m-qiGjIAZXBw-1; Tue, 8 Dec 2026 07:18:27 +0000
X-MC-Unique: nghjFbGWM4m-qiGjIAZXBw-1
X-Mimecast-MFC-AGG-ID: nghjFbGWM4m-qiGjIAZXBw_1796714306
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8df5b290ab7so3578139b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796714306; x=1797319106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=;
        b=S4d2+E8axAyATI5wreUKYEYrU6y/OeBos6yLZJRX7LBLxpaXGII6Wr5UAJh7mCnpmP
         1/ZBkA8QnwTSo//nqCVbcArUr1VmC0VgjOckI8LLeVokqIbZ8JCUpXFhWKpDnC69QqW1
         JgWEbqjiUkmxUiXciKMh5X5WoA7JehJBly/jQVnYb46RppWk53L3iw/Um4nZrbcU4XVe
         BoU7TYT1MgAc6nrh5q+V6K9xmRoL+WwAj93V0hOBePeA+bLed/toYwP8WQsBm/ooITfA
         jK6PO6iKqS/tlKgv1BZxdvSNPCN1ZgSLwin/yCxGtGRHPPRfOy3fvRUFBajB/Y1E07gj
         3JtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714306; x=1797319106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=;
        b=T6fX2/Bzzk3GlSpV/neHLJNrLHGXD+QAVTMjnwQLkyU64xQxExK60Uto2vsTBtnLY4
         PfxXXCj05RLehT4p7zEPqMagwU54eiauzRta7g5ql//XvytT3RgNZKgUsUe2scVusnEc
         eBfIVko1Q1Qb21jFqDL07qSr53KsGuQpdIegMyHRMz+YHgKUEGLkBIXgDgWmbdwu9P3v
         FpXl26wEzPg+KLzg8ILhLxriCmmMyjxqtY1RSyL1T+HA+pDz2NSzf/w/0xmh8rNt9O89
         2HklCvqex6POtnY4MIo9IvJI/N7U/DzmxYT9refauSEueSJ0Av/JhuSLc88oZnjak5vU
         4Ipw==
X-Forwarded-Encrypted: i=1; AL+hErHyKdIgkjYt0gf9hzKUztODxy/Kw+n6NfH3PlE7LTfsxGVQzw+ULaO4OyOn5+TbHUs00mL8Enn+zTAIR94=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s11JB8pbMeRuy1yTsoVZsm9vRq5qOI6lqOKKCSXOZliR7/8xc
	UVNMJe56pH6nPxI9reMVRYumrHj4Ssb1hzNwmn6t014ER6ENBcAKyov/O745QxufTHdhp0zt7Nk
	fZPkeDvd1oTM3K9mi3mCfup/L1b2SyPfEkgre90qJlk0kHvs8PliYK+sW3HytO9DG0A==
X-Gm-Gg: AZFdTZfk/A+8zIcRFSFGcvv9jeyXQcInK3f4MGu2/henlLqHMlD1TeTevh/WDIXDoQ2
	rfuK2zzMsg3sR9XENb2dJihkwD2AHDAgstoZZkr+mdaqgar1oXatDJhlF1F6ZhF2OhKDJmGUHJe
	5HNfSvtck8FUC7TwN86TtUcdNu7DLSvvFUbVLR5OnjleKfaQbPGfe8EPCOvRGexDFotXK7Alcq4
	O8hQlh3CJ4vHdpyXAwmbo5n/8Hfm3gMZbhEuK8gNEpYmgUdwCLSzQhH/D+cC/Ox8ymGCnGUw/rv
	4CQ7oRfD3cahToGURK0t9IwRV+ExCaxKY/6Dnsq7JLWDFvHJPPodhmHKGTFyLHmj1bo4h5t5Q3L
	JV9ncUI2AIyAlmpWkeclx1JGJG1YC8yvM/35371X0btxViNlDTI1rNHA3kTr2Ib0Yy0RQ
X-Received: by 2002:a05:6a00:438b:b0:8e1:ee46:aec3 with SMTP id d2e1a72fcca58-8e1ee46b02fmr5350449b3a.19.1796714306026;
        Mon, 07 Dec 2026 23:18:26 -0800 (PST)
X-Received: by 2002:a05:6a00:438b:b0:8e1:ee46:aec3 with SMTP id d2e1a72fcca58-8e1ee46b02fmr5350416b3a.19.1796714305450;
        Mon, 07 Dec 2026 23:18:25 -0800 (PST)
Received: from [10.215.98.217] ([115.110.157.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm7192809b3a.52.2026.12.07.23.18.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:18:24 -0800 (PST)
Message-ID: <f536ad39-74e3-4666-a3df-1c8d576e50be@redhat.com>
Date: Tue, 8 Dec 2026 12:48:14 +0530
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
To: Ard Biesheuvel <ardb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Philipp Rudo <prudo@redhat.com>, Pingfan Liu <atlarge80@qq.com>,
 Mark Rutland <mark.rutland@arm.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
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
 <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
 <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 07/12/26 6:56 pm, Ard Biesheuvel wrote:
> 
> 
> On Fri, 4 Dec 2026, at 13:35, Mukesh Pilaniya wrote:
>> On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
>>> Hi Ard,
>>> Hi Jason,
>>>
>>> I've been testing and extending your efiloader-kexec branch
>>> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?h=efiloader-kexec)
>>> and I'm preparing crash/kdump support on top of it. Here's where things stand
>>> in case it’s useful.
>>>
>>> Your branch's base had drifted behind mainline, so I rebased my local
>>> copy of your commits onto current origin/master (3f963696da44). The three
>>> efi:/efi-libstub prep commits that have since merged dropped out on their
>>> own; the remaining six applied with zero conflicts.
>>>
>>> With that in place, I built the branch unmodified (rustc 1.99) and
>>> confirmed all four PE formats load via kexec_file_load(): bare Image,
>>> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub and
>>> suspended at ExitBootServices(), as expected.
>>>
> 
> Thanks for testing! These are very useful data points, much appreciated.
> 
> My local branch has already progressed quite a bit: it removes the page size
> restriction and some other limitations. It also permits the EFI loader to be
> built as a module, so that it can be removed after the kexec-load (the exec
> step does not rely on any of it). It also accepts CPIO archives serving as
> the ESP (with the bootable image at EFI/BOOT/BOOTAA64.EFI as usual) so that
> UKIs can find sidecars and other associated files
> 
> Another thing I intend to implement is kpkeys support, so that the memory
> that the EFI runtime can write to is limited to the allocation set aside
> for it. That should address some of the robustness/hardening concerns,
> although the [signed] payload does still run at the kernel's privilege level.
> 
> In any case, this needs discussion with and buy-in from a wider audience:
> distro folks, systemd folks, DRTM folks, etc etc. I personally think this
> is the way to go for various reasons, but I don't know whether the arm64
> maintainers share my enthousiasm.

Thanks Ard, that's great to hear and good to know the local branch has
moved on. I'd love to rebase the kdump work onto your latest rather than
let it drift; is it pushed anywhere I can pull, or should I wait until
you're ready to publish it?

The module-as-removable-after-load design actually lines up nicely with
kdump: the crash path doesn't need the loader at exec time either. The
staged image, its page tables and the resume trampoline all live in
crashk_res, and the jump at panic goes through the same cpu_soft_restart
path as a normal kexec so the loader module can be unloaded after the
crash kernel is staged and kdump still fires. I'll confirm that holds
once I rebase onto your module-capable tree.

The CPIO-as-ESP/sidecar support is interesting for the capture side too
I'll re-run my kdump matrix (bare Image, zboot, UKI, UKI+zboot) on the
new branch and report back, including a UKI-with-sidecar case.

kpkeys sounds like the right direction for the hardening concerns; I'll
keep the kdump path compatible with it as it lands.

-- 
Regards,
Mukesh Pilaniya

