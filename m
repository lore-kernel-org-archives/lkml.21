Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893765;
	b=yqL5My4Glg4Y9HmD1vXEDijVRy+fAkpy30g+HnxGd9bTt8gZTGSScm83ANIqOngJzYo2
	 W4M5NU06XztOcZ44DNnz0kocSoeq+1DnVjoO2EGRHuCfz3CSIojWVv5XxfemgEnPTl/zL
	 Ar2icD/EQPSlVPkxLNGy+rQxlRRJH9/qp7JPgkPzIDx0HUQ+CXEA3iBw3MQ8WRDJY7kfH
	 YB4swWz4e5x6fme7D0sEBh7nk5dmRnJqZaGCSIrES7mWRAjgwHpbKkOI01dyIcTWa+a23
	 aHCIPpOSz6KaApGal3bzSPLhVRAjiw6dpyqp5sBCDkKiVDlcR5vsNVprChj+dEzwIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
	b=jN7d/YeZ7mqUrLMaeR9BRGoYUdOZfMYBMpchnOHW++VDrVZ3o03Zk0zszu5jtPmlt+lC
	 gJ65Iv8o9pz5WGCOHZOdgTX2jWmzycuOWqGXJUCNx8srcOcEDEt+FZst39P+Iy9RHv/KU
	 YAcL+u7fi09Wr0JTnny5+HW+SgGK4XmxwGXYfPWWB8wN1Gk+ONnl+M5fIbFJBXuO1dMFE
	 alWVOnYXijfEDVjhRlvim6LNaSeEel5WuIG2AMHVAOhqZIcj/ZN+Qum5x5Wmtzr2v0zmr
	 f9E+bubvfh+5+yh09N/P9Z39lH5Fq7jMv208fWYHfvFeq33/f6yL+WxECYvihIdd0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AngRb/++";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E63606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E63606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AngRb/++
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a32576da88so1110577f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796893763; x=1797498563; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
        b=AngRb/++eftmlM0459o2OPG33jBRvxC+Q5fa7qqxj5w1metUWnodB0ZYav3qjYOdko
         a6X6eCoaVo7OFGZF/i/+sF+mrzERxAZ9RyomuGxBHA2U4sljmfqsOgLGqqBVGmDgbPOl
         Ff8qKYioja5hIVLWTa7+PTfu4WpHD6STdVKyvz4lm0mEnfvaua9hwqHHC9JrBDN+BsXr
         gHqa8W9hjsyzx2XBMXemDixNiTGRHq2EOfvpvureIx4wQlUsWAQ6Mmu9OJ8r1oHdT+30
         ORgiv+4MzzifVZg8rUYISrv+LE5I8z1cOurmnLVqoultf6MmLjHgaP8smEU8orykyv8n
         9F+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893763; x=1797498563;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dvhPo9Rz2XRj3/E2MzkGS8cx2ojKZGGCqnR/0iyJOVk=;
        b=Ztzqr693z+jt5+x1rTEbRvCGel+CoGf0SvWhUe3D8cc3rpxNjQ2GzA38qml0Rl2GbK
         BgIivJuwEp+jQ1Bilcpg1qlhsfHs4F6E6veUpBAllHc15KQvqnAETcn3aF0a99IIfMa4
         PMgB2k+qGmZkbZEngtTZGfrnDaRlfFQDFzsZjA1WyIEup/TsD+wBcwM+T6aKtHiXtL25
         Idpsgy/B24Sy5bWfTnRW3ghpKIo2RFNPkaNAyBWUqX9msKl6jGZMv8RawXcvSdYIsMU2
         bs46rm9G2QtGYSV3Wx31bPA9MP74vvMHBryjUpRpberqqWLdl++THcf6MjDx+obY+aXe
         d9vg==
X-Forwarded-Encrypted: i=1; AL+hErE/z7lmbJpPMbdAKc/jrclQbGuXDgoOTSczh6dboZsKtTngXqNFiAh3JvwLIAG+VG6rp4xqLmH3Ge9PxAk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XRHl7KDValAJ+Da2f+mhiCqfHfFoPjkgRXW2G365vfezlNCzN
	lBbNlO/UJ/mrUZ2ELnippsBiWicbDg24LcjFAD51wvsA5Tunu0HsIf5Jp1zx/GgH0A==
X-Gm-Gg: AZFdTZdtb0TIcwhi8PdFNqs/3Cf5CQ7P9Vq7jRSL7+5sfclsvN+63oCPCmDmuRU23R7
	ONvVMjo2HlKBMo5SAtMo8IFz2P6f5mCLyMszszH3HJwu5lTnVBnlmABcNvzLrzjJdMcSnsTdUna
	4432V8saAypeoKIZVMdz42CELx5OasAC1Df4pA61A+Ff6scWjODH3Sye5ZTLOU7D7oVG8Lj5Vk4
	dudZ+0bwzmfS8+Hn/zhELyLE7jitNOenWD762Ohsnxoss9k+HiK7yhXQPhKq6Y4iaQ/lcXv+K7F
	w2XfGRWMsfbEY0mP6MIdhHzT8c81/1Zum/WsnOySLFLG/S7APhVetrbZgjcIwDbCg53V3RrW9R2
	GG/HkWLuJCqYaNc8vJBWiDVBiAxayN6l2UyjNDG+2I4CUICzdh5Lqf+SxZcL+yhXMtqidPk/Gs1
	1+Dkq7x3VXKj6ZUxHz9o3Xrk/pBtVjAq7oCt4AC0NMuCc4HzpcETn0Me5wF+UqsZYFg8luM2Np4
	TsKrYXn6sFqEo2rFHiVb7G4eWzAKQLiu3n4kazeKLdiRKpXMZpx59Bzr33Q3iDEhk7+U9DInDl8
	5K48tugUUJeBni9F9rOpBdir2PjtusdC1jBsRX/KfOhVw3x0d42nmJjA9NAasGXh7/9tZ2gH63M
	bs+gfV/t97y36nEtONHa8wsLwCf5Zh1vYYy+72JowKIA=
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr99295575e9.34.1796893762857;
        Thu, 10 Dec 2026 01:09:22 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm37314245e9.13.2026.12.10.01.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:09:21 -0800 (PST)
Date: Thu, 10 Dec 2026 09:09:18 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axpsPsUK67f2h7HA@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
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
In-Reply-To: <20261209082612.248647-1-fuad.tabba@linux.dev>

On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> on the page and donating it to the guest. For a page in CMA or
> ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> drops the pin to do so. However, if another vCPU's pin_user_pages()
> holds its pin on the same folio, the migration fails and
> pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> That vCPU's KVM_RUN then fails.
> 
> Rather than return to the guest to take the fault again, which would
> repeat for as long as something else holds a reference to the page,
> retry the call once under the mmap write lock. Other vCPUs make the call
> under the mmap read lock, so they are kept out of pin_user_pages()
> during the retry. A second -ENOMEM fails KVM_RUN as before.

It feels like we might as well take the write lock directly? The hypervisor
abort path is serialized anyway.

Alternatively, I am not sure I understand why return -EAGAIN isn't a good
solution either?

-- 
Vincent

> 
> Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
> 
> Notes:
>     Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
>     VM touch the same CMA page. With a 10ms sleep at the start of
>     migrate_longterm_unpinnable_folios() it fails in every run, and
>     with this patch it passes. Lockdep is quiet when every pin is made
>     under the mmap write lock.
>     
>     GUP returns -ENOMEM whenever a migration fails, even when a retry
>     would succeed, which Will pointed out [1].
>     
>     The retry could instead take a new per-VM rw_semaphore for write,
>     which the first call takes for read. That wouldn't block the other
>     users of the mm.
>     
>     [1] https://lore.kernel.org/all/aMAR1A1CidQrIFEW@willie-the-truck/
> 
>  arch/arm64/kvm/mmu.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..7d59cb2f42a11 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1871,6 +1871,16 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
>  	ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
>  	mmap_read_unlock(mm);
>  
> +	if (ret == -ENOMEM) {
> +		/*
> +		 * GUP can't migrate a folio for a long-term pin while another
> +		 * vCPU is in pin_user_pages() on it, so keep the others out.
> +		 */
> +		mmap_write_lock(mm);
> +		ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
> +		mmap_write_unlock(mm);
> +	}
> +
>  	if (ret == -EHWPOISON) {
>  		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
>  		ret = 0;
> 
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> -- 
> 2.47.3
> 
