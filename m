Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234253;
	b=cJa2mvneg6XKVVHHCQHUICTNyrr7NLiXc3GXrbTcLwogLxnIRnQWlXelHzVRY272TrQP
	 oRaUVVZ9goo2QTojUnmBX9fh4Ij8uV/cPd4FxI1Ko1hpgjF/O5s0oE3EIy4wnFVbdNj50
	 fuODkRWxHAMp0m+tZpM7G5Ms80opF2p3VjknWmskSOqnexJWVxeIyQLwdWAeZbHESBWc9
	 J2rEdKS+UtUeZESYzc6bsQk/cNu8fYYwffMl+2UpZX8k3d5TnKeS2ORUWLvh9so0K4/05
	 zwfYGO+C/huLDqwKFtS9Jl56cFBX2eduTZge+HhEqjIGiJ5yUW8KTNHbGWJeYpRJ6VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234253;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=;
	b=pz7wbadaofXTd71d7yQPTpj82tbc5EiakYbyddTcnGitJfW71jeST+42DL7HoZAwMFwd
	 Jgqq9tHQ/ZxQNEXQe31l+kgoeraip3kkk1vE12NPewQWcrqMzk8jCeqIfsz5TLBbeA5lW
	 05NX4hajgH6C6bYtwABeVR+LU1oL6HaVssd5Ow+0wa0n6vpEQpLNMAWQwLa4IvVD802Xu
	 zZYwFxeOJ+3V8XjyQk7q3rfNJ5n0HyENKVhIrAi9udHL+IaW+P4Kt3zf9/Hvg3FxbJ4oh
	 Vi6epNThCniRH7N4xpnLOm2lf33DQfvsmKDSHNvQ5Dv1GWMEYfSA6ZB4E7P96UW/s1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d7HooJdQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="L54ww0N/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A37606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A37606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d7HooJdQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=L54ww0N/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797234251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=;
	b=d7HooJdQExfMSDv8IOuV58paFBrBwjpc1uO2jK/la5I8hTplu6xMnb7YMwa8EeYNvNYQYO
	WnbiNSkIijsDreo0t1W/fdXdvV0NkSGgmeClRThURldKhGTfk0oycnSAr4M8IzZwBAAsjF
	uwPzeXjKYY7iTP8L2jP9dalEgowwM7s=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-553-hPF2ugtBM-u8YKJVUC2jSw-1; Mon, 14 Dec 2026 07:44:09 +0000
X-MC-Unique: hPF2ugtBM-u8YKJVUC2jSw-1
X-Mimecast-MFC-AGG-ID: hPF2ugtBM-u8YKJVUC2jSw_1797234248
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so2289193b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797234248; x=1797839048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=;
        b=L54ww0N/Sh2IQFTnG+ntg0IlhPewlJGwUyW2dgO4EBuabYoog/vvmdnKv/dXmWExPS
         oTkFMBX5IKNzWkG8AKqzTnZym7LZHE2d+yKFniYuONv/+Z0FEeL/lBS+fyOHMbiEUr5W
         H3dDwhGeoOREB+vnaQApY7ZQpb96vbNKvdCUAGzMGoEP/8QGnFwV1n+PP1rHValaeKqC
         /BJ3gL85xGE8r7uETwffc9xYHlGOGs/IkeL6Idnf4sLq2CP2DSyl9XEbncs3/k9sKIh9
         OBrDXNS6DmllEAF3sZ+SyEClLrbVoYVhbr4ZiPiF1+ITkFNfomZCwnvv85s78PZ/7LhY
         X81Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234248; x=1797839048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwYPveZHaEeR4HHKL5/juNaPSRVtqSU/9HbZNmQMPMc=;
        b=MVH2VDqOZq3kxchNY83k0Bzo0vXQ9q98usmspTBWGAI8KvHiPrV6FfZ59ylenoZ7xN
         Gu7BWyMZNu4WkqUHeb0rPwiTrk8JnPrlfpwaFBhE8/i5S/UYMp3t+UItYR0EeYdbrMi3
         JJRS2Tqq+eNzo/ztaQ+SdwBua35fYQAQ1cPbnTE2IAZgXt14pDGcmDrmcdnRMUD0Evr4
         C6Ueix6G40m6UKxhPJKYWbSRPDy+FTivePsN+MIGSRul4wWGLNBkOBsUWfjwbe50Udo4
         XeRQsnFF2cziD4nqQPuNR/7ewlnkwi69lIHNf/x8isy14Z9ZRHYav/NIuOnfBY7a48gX
         2HOw==
X-Forwarded-Encrypted: i=1; AL+hErFY0+IVjzHSzXd76DE5Am3QfXHmMF2M78t7vCfMZQ3R+l6jt1KwWAs1WbSsw5MDD0jSrboumDH20W72rx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtUdX+Nt3DoFUjKk4FeVtvTQTnYNDqsLzl29XOcOMBFrOfU5sM
	EeAhEzUaJONdROaMbnPl3ftc4WCtKKOP+jMmsnAgT5x2orNYf6Mk8rErY2UwRtRCpC9m8g4ldgn
	MR3cxnTkarV0qbBaopkkNnNdS8CAtzVVnCT/l9B+UtaIWtwWmR6h/xsm2ci51S5kiwQ==
X-Gm-Gg: AZFdTZfdOOWW8XeulyTTYVeSeltvWG0cnl9qmSlNmrj0XpoUWVwE8gKKCb8Y973ECte
	lfiU05gVa+/HvFskjWUq/PVU+088IrWjXGR1VpovRR2pUpbiqPtF3xScOKQ9pIxctj9Oevyz8r9
	QLPDtUlHcv4wFhJ1Xm7ZKFOzM8JEUzNWzj9kHIkxvxBTDagxJgfjI5nz+sLBQo1uNANBQ1DfcUk
	6F/8wpv88gF7Vg3mM4M7Y2WWI8gUyD0qMfR6jKOEp8TMa7R9vRbu7DwzJr0H9Li3jEsnpvWtcSO
	Gv5SHuLUUQI4R5LvfuR/OhU+ewHA04kWJnEBeQjG++bKEsc2ybN49/0FpcXtKe8/mDqCG0kPlrH
	D2UX1Wi1y58Tp3SG7mfsdL7tja91fkTwaUXAVwclQUtiUC6g79vUCbsowTjB/3V5KRF2/
X-Received: by 2002:a05:6a00:92a6:b0:8e2:3cd6:4243 with SMTP id d2e1a72fcca58-8e9ea9c6c82mr4068601b3a.22.1797234247966;
        Sun, 13 Dec 2026 23:44:07 -0800 (PST)
X-Received: by 2002:a05:6a00:92a6:b0:8e2:3cd6:4243 with SMTP id d2e1a72fcca58-8e9ea9c6c82mr4068579b3a.22.1797234247527;
        Sun, 13 Dec 2026 23:44:07 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d37dsm2853189b3a.54.2026.12.13.23.44.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 23:44:07 -0800 (PST)
Message-ID: <9dd39e1a-e440-4846-9894-08dc56ad141b@redhat.com>
Date: Mon, 14 Dec 2026 13:13:59 +0530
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
Subject: Re: [PATCH v2 0/3] arm64: kexec_file: load EFI zboot images directly
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Chris Down <chris@chrisdown.name>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org, linux-doc@vger.kernel.org
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chris,

On 10/12/26 6:29 pm, Mukesh Pilaniya wrote:
> On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
> /boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
> bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
> has no loader for that format -- arm64 only understands the bare Image -- so a
> zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
> Secure Boot, where kexec_file_load() is the only interface that verifies the
> signature, this leaves kdump with no crash kernel.
> 
> This series adds a kexec_file loader for zboot: verify the PE signature
> over the whole file, decompress the payload in the kernel, and load the
> resulting Image through the existing arm64 Image loader. Both formats
> Makefile.zboot can emit are supported: gzip (default) and zstd
> (CONFIG_KERNEL_ZSTD).
> 
>   Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
>   Patch 2 registers it in the arm64 kexec_file loader list.
>   Patch 3 adds zstd support.
> 
> Testing (QEMU, aarch64):
>   - gzip zboot with signature enforcement (lockdown on): the signed image
>     loads, unsigned and tampered images are rejected, and a crash kernel
>     stages (kexec_crash_loaded=1).
>   - zstd zboot: the image loads and a crash kernel stages; the signature
>     path is shared with gzip and unchanged
> 
> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> ---
> Changes in v2:
> - Patch 1: fix Kconfig placement; fix header (load_size/static_assert/MAGIC/PE checks); harden gzip; add memsz overflow guard
Thank you very much for your earlier review and testing, I really
appreciate it.

I haven't carried your Reviewed-by and Tested-by tags in this revision,
only because the code has changed significantly in v2 since your review,
and I did not want to assume your tags still apply without your
re-confirmation.

If you have a chance to take another look or test at your convenience, I
would be grateful to restore the tags with your ack.

> - Patch 3: fix zstd size discovery (FCS + legacy fallback) and help text ( Chris Down suggestion)
> - Link to v1: https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com
> 
> To: Catalin Marinas <catalin.marinas@arm.com>
> To: Will Deacon <will@kernel.org>
> To: Mark Rutland <mark.rutland@arm.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Baoquan He <baoquan.he@linux.dev>
> To: Mike Rapoport <rppt@kernel.org>
> To: Pasha Tatashin <tatashin@kernel.org>
> To: Pratyush Yadav <pratyush@kernel.org>
> To: Nick Terrell <terrelln@fb.com>
> To: David Sterba <dsterba@suse.com>
> To: Jonathan Corbet <corbet@lwn.net>
> To: Shuah Khan <skhan@linuxfoundation.org>
> To: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: kexec@lists.infradead.org
> Cc: linux-doc@vger.kernel.org
> 
> ---
> Mukesh Pilaniya (3):
>       arm64: kexec_file: add EFI zboot image loader
>       arm64: kexec_file: register the EFI zboot loader
>       arm64: kexec_file: support zstd zboot images
> 
>  arch/arm64/Kconfig                     |   1 +
>  arch/arm64/include/asm/kexec.h         |   3 +
>  arch/arm64/kernel/Makefile             |   1 +
>  arch/arm64/kernel/kexec_zboot.c        | 351 +++++++++++++++++++++++++++++++++
>  arch/arm64/kernel/machine_kexec_file.c |   3 +
>  kernel/Kconfig.kexec                   |  20 ++
>  6 files changed, 379 insertions(+)
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-zboot-loader-e039e58b60c0
> 
> Best regards,
> --  
> Mukesh Pilaniya <mpilaniy@redhat.com>

-- 
Regards,
Mukesh Pilaniya

