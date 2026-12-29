Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571206;
	b=eYcJVXtKQvWmrC02wuWbz7vr7S+ADos56Ysu9fFttKOHr37SgjIaIM1B13mdNyyQjNBA
	 rXu0nbyf+a5hA2L9OR+i2bBEMZppLr2FhBf/qYisHgdCaTBmUaZ07R8LzFnVrU27wWamL
	 anX9bzc4Ea+G5XAclg2PjZaJSnVlzjD/Rj+6W8h7nSQoJj14m56mY3s5BGueHUFzXva8G
	 EZtRm31zs294mwVclMZtz/4AJgrEHJNHf5jeCmjYrlQJFmX5gYsGztl00aC1hKzpWSepd
	 l/pCVRtFnWsvhQ/YzVK9OcnYSKu4KUZ/INnoWbtFnf4YcFP9CGa2EXifklAWVt8ZIwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
	b=TfW/Y7WMd+eFsn8OgaV8bik+JKP30dsh6XCT6FVwvT04hS15by9F1+rFOngHGSCUSkRr
	 2BBrN7ph0ZpCTJteB9hOBhH2n6VKeJwfOekAYMD8/94BIt64dCi+J54cn+Em29xXyQ22F
	 IvoiAx3uCggCGFV+ZqR3MhvzGyFMfMvV2pHEeCXoD3uGEXdiNkcgYjS7mk8VMwySpwKis
	 ISFN6+1Z+Ijoesetj7g3T1+KvpZiZnInQ5uax7prKlTystw7WvBKagiZgi7r4F2rYAh0d
	 /BP+djfCs+jtsp9Z/O7fUWjnLAqkzJ2q2ru6hJKCFsQkTmtVfyC60zM8qD0gDWkibdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vq3oYkML;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC20606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vq3oYkML
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so2792753b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798571206; x=1799176006; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
        b=Vq3oYkMLzeSSY3FS6AgD7Guj9tm5OYE+w6HflknewD8Y0EIJ7ghqb2ePQ+KP2K0QtV
         lgkt6NDybI3S/KeBlG0ocFMNl+ri6Dioh2F2ZkDdP4+3A4VULs+Mg9bqGzjQSXzy17Oq
         FdxGIKB1SottE0KmCZv565qq5HwiKC4npyomI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571206; x=1799176006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
        b=w3FtDrw+LEMZp/Me7bF2e6B1klSESCmg8QffT/RojuqWSFClJL3gqzH4T45wcra5WF
         xtlei4Kgqh8nTgn3jHz0WO9K2Ih5TlQxOqEfaGiS86ppDQUB+qzQjGVNIxkoxUWE6F/U
         fjsFtW8G2mev12/9ia2NVOYM59099SwUoej88XqG8RbsV2NmYQFpPy9GgsBmV/Fq+4KW
         lo0ahMCeS41NH+qLdfJR2gbgCRsiR5g2muipNxY/pbmGReNO/+gZqbX+GmOPGM8lGDGH
         YGVX7iavR2yfJDp8+bryHrdXFl3Ar8+tez07rfB4Sy/Jsh7QB67ey9mZLEjrDbh/ZIRC
         /r2w==
X-Forwarded-Encrypted: i=1; AL+hErFGNdPmLtl8DFOcahQEr4J7TLbZEiUCh2QWpqCjkgMpLGCOqYBS+MDR05ihTFx4TZF1DlBwiKiJZ8ShxO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj67ir3HWSVpFcgv1dIV5rLshD/KrHf6xQ6+U9zVH7mysXgS8o
	jGuFILvMgqwBVTZpz5/LLCAtzRyIqgSA6U6Y5HwtQqKj46IX7L3YGlfQ4pxufkTSRg==
X-Gm-Gg: AZFdTZfF5IjelL30LSsGDMWGDYGd2+UcHhO41ns3hTCtL6uuKngZ2Fe26ZH9b3+Vxpp
	sf3QZa26g+MzANBTZewNk68YnEG8+zZT1bxxjhwJ5ASw+KmcgCBSZCk3x8zenunT8cwXxv6i+nY
	CYzo4CVrlTTtB0nHpF7NsPOqCCDGZ9KnacWHxINaIlm0KTzYXBTHc6fuOCvpRRXH89IJmoKOIO9
	Tc7gvJISoJTXebSERchjcUgGR8utkwwDDuGq3HCF6izAUYBdhC09DHc93RU5BeyuhAbAjwt+uL7
	deqIXB7lz6TM5yCvWZS9UADgmmO9/vB3W1THEVZJ7WIJpUSbEQoFM4jXIEdFkiKWvS8ereAjwiC
	C/TwagBUzyr+Sv4+/mNs05Ba/wSSRPPiuU2p61drIsAGrrgN3G9ElmCNU81d7UU8B3opd989W+Q
	I4jfMV+yPzv+XreuRHYsdhTv1cKXTube546lByIICMbNhVXpl+coVo8JQTAGLSL34v92jum0Ahw
	At8jev6/kF7R7VONPojjPhLe0c0vLb/Lf6v589Z3ken5bRPSLqj0LOPrOIg5j6Ffo6t1P9Pl1B+
	JqjgSQf2/2VSo6LVOEoed6FL5u7ckkypChmnZOt3CwQESkyJek+P7UuDkxsFDgtMpVbsuGprJdl
	PY5xrnFIgWt3GqKYn32YXhzwAreUv37GnyHbw2v4yWJ/9kw==
X-Received: by 2002:a17:90b:3803:b0:3bc:e1de:f548 with SMTP id 98e67ed59e1d1-3bce1def966mr873425a91.34.1798571205716;
        Tue, 29 Dec 2026 11:06:45 -0800 (PST)
Received: from ubiquity (c-67-182-156-18.hsd1.wa.comcast.net. [67.182.156.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm3848857a91.3.2026.12.29.11.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:45 -0800 (PST)
Date: Tue, 29 Dec 2026 19:06:43 +0000
From: Venkatesh Srinivas <venkateshs@chromium.org>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
	iommu@lists.linux.dev, joro@8bytes.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, mingo@redhat.com, pbonzini@redhat.com,
	robin.murphy@arm.com, seanjc@google.com,
	suravee.suthikulpanit@amd.com, tglx@kernel.org,
	vasant.hegde@amd.com, will@kernel.org, x86@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the
 GA log overflows
Message-ID: <azQEw7cpGwQR9Z9M@ubiquity>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>

On Thu, Dec 24, 2026 at 04:07:19PM +0800, Guanghui Feng wrote:
> Register the GA log overflow notifier exported by the AMD IOMMU driver
> to compensate for wakeup notifications discarded on overflow, a gap
> left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
> single delayed work item on system_dfl_long_wq coalesces overflow
> bursts, and scans are rate-limited to a minimum interval of 100ms
> between admissions under kvm_lock.  That interval separates the starts
> of two granted scans, not an end-to-end bound on wakeup latency.
> 
> The scan walks vm_list under kvm_lock for its whole duration, with no
> allocation and no VM references, and reads the IRR backing page
> directly to wake vCPUs with pending interrupts.  It does not filter on
> blocking state or APICv activation: both checks are racy and a hard
> filter could skip the wakeup this scan exists to recover.  GA log
> overflows are rare, so the long lock hold is acceptable; cond_resched()
> between VMs yields the CPU but not kvm_lock.
> 
> On teardown, unregister the notifier and wait for synchronize_rcu()
> before cancel_delayed_work_sync() so no new work can be queued.
>

FYI - we've hit this bug internally and were cooking a similar patch
patch series [1] to fix it.

Tested your series w/ our internal repro (uses XHCI), it at least does
avoid this problem. Reviewing the patches now.

Thanks,
--
[1]: https://linux-review.googlesource.com/c/linux/kernel/git/torvalds/linux/+/31402
