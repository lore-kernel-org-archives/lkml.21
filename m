Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027422;
	b=GMXsPeVoGEDZRd+97ZvLcdm4BFrJfBrVXooQMBgHkKQ0AVfOSEWLo8HU0MJyo2UjOvIb
	 KgiZ4hJQvvK8xMS3utxiH5+6ZtVSPUDLF5zM2UdmvMrSpm+TzSR10mulJ+GBenBbAUWle
	 q0j3keexiVGQSPye/4HqfqED4Vx2rCv9CCIB0I5OCuL4pKd39pHI7Wt2YPrWU7dNEB7F1
	 qxsqjb/l74B8mszf97n+hdqk5AaDLI8qWb7NLIio3TKdVy0Gyxq0G3+/y4V++lkbb4G/c
	 ZDov0D7NfeHyv8XDXu5r4X+l8pJq89FRP2mxkcoJdk6Fj+UgG+/Ggq24m0AFAj5XZvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
	b=UFf3tRjy5AIXtzrg8isKmD5HziveU7Xi025I4vemlKHK+9Yx6/ulfG682NNy5jFrfhk4
	 2y57sykjzTjCnxlLZzSblNxmdr5zIiN0BI+NRf19CPWKLRbEtNb76s77srXe/GwlNyfmu
	 bGHXzDkOQsG1rUsCHBWXNtA5aGZGrgCRKQ2jKTBJM5lpsnUg7JOy4MHTtSIBkv62RK3up
	 8gm0xb8Ag9bfFycxhE1Ewi9ebg02E4385ee2Z+pdQZFDSXU0ZSF1fMie2ZXCXcE1Yx6f1
	 2vGcuP5p7vAIvZvgCnqaRz+XuHlTir2mYqysFhm+HoSbV+HbyaHIrk1AY9R4dgjIdIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O5SW2Qac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE0A606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O5SW2Qac
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso55798e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027421; cv=none;
        d=google.com; s=arc-20260327;
        b=FPGj8Xea0N+ga1/3uikO8Qq65aXrPRIdPBI9oQS6a54z6Y2Xpe6QUSuvcKj8CRXMkP
         OsXCSIkylBCS9oL8mJIrOCWYw/TiLCi5JWndbVtO/ts5UYwn5I4udJmulfrGB/5CYLYO
         eyDUd+qGHIMtczENSRdejkiLKpnb1PMfCe+synDjJMvOvmGf7KIQ6XvxoBQEFBkxwrFh
         7hC4Drhkbnj7+Qn63UKRbGnBiifjaT0k9bBsyYg59FRiIlVc8DDzhDweA48aD++rVui+
         Qo1Vmsjt9vXR1dC1po43ksCo7kVRiEx/yKK46O21yft3oO6bqHdym3XlN8O6s0LaL9yf
         2Xbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        fh=oAJHk36u0Fby3NGdxs54WWrLNSd3CEm3CXH39RnYOkk=;
        b=a5h4WL3hmZah7fe8M2+BuCsn6QIrOHVbQ1ANMjtGkpd+xbvEsHYOKVH7w33tk5kj5/
         YHb0gnKTQDzWsnyfdn1KJS6sM2zuGYr9Yt/hpu2SPK3aRpF4c/04JdhT2nJyzfdTd+NT
         TW0ReMD7nqUWqPfNZujHz2k1+eUWnv4Vzy2r+QjnFJKnOOj3mu+33v+WxgaiDgwyTyNH
         1EinlFUV00PWTYbujeQ05F5R0CQXoXJMCBhz8xTNzoFuVhy9x5FRFBGFc7UMG13eKYaM
         RaZucyqv+kTaOz348yCiL8/6/Bw62YpZFL7aEQv5/T4jJhMeN8dYrTtCvh/J8jTzDo6R
         6HIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796027421; x=1796632221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=O5SW2Qact3SQS21Yc7CrooGxOO3kw2IEDVipCVVZ6w4OgWay7I72oaD9ByyXgF56wh
         j+8xqDFefn0mK7qu76nULCkse1eZSJXIGSk25TXsqZfCGcQ+g8WWrJOj53bU9m8KxkQK
         3N2KZZUQPWhbKzvllbPTtnBIgF/yU8Z1GKmkgCZER6UHHt+WfoLMsEarUG3D1/HHWkPR
         eMmjmb7KwPYGU7545tqYZyd3au1CxB9EQpNfcIDnOTGJH1bjAMArfH/l5x0cdOaM/GT3
         NrcYydFtiRHlqi8fnxUjkX5ZSqviGW8ZF2v6LbO21ePxqAAwjsCV9R0zogTp15vNY7Cj
         Wgyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027421; x=1796632221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=n+iSLzARGnHK7Y1fXZRrHs+KhsRumN6+kzI/RqHQuoohqsQyziJMoiRKkDdkVcOjYY
         wAVs7IyYxHcFybSXAnof6gajE3yuwOmyAnl+cEY+KzQ0WRggiVFOvosbjpKJxNhTPbVB
         GwfbcB/BU5zDh2vOa55YZ8v0TBBNVmDi9HylsVDbmR7LtvSsFKLz3t56zz0yXA2v86th
         TRbVkeV3CQhYdd6GNFgiI46NYwDT2wKZMyiR5ouZOcNfUBWmq6A8+TL6w4Tg1Cvbq5sD
         GbM/unxqv+PpLCJuso2377lPX8+5NjNK3hN6cMU8+FH6E+EY+ljE4ubCmoPHxcN+Q/Vk
         /GYw==
X-Forwarded-Encrypted: i=1; AL+hErGbmo7TIr77epj9CQmgjEfI6wNrUm+FLF+GU0c++KdFn0qQQTfznk9MPllCrrbvmSKYQBTgiYNQ5lQuPpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mT6HIuNX0119IoVZ5BAGA4C/OEDSXGOV+HdxQer7meA4BsOVn
	YSIQ/GfMWes21BcAF4alDYHJW08kubeHjkv0Azk+1kLPHgt8m5W+ty+jfBF0gEbQKDvR0ygHE4v
	6iQ8AIWfBndYQqXTDVEmc1Z0pzFub06pVZVlqleBA
X-Gm-Gg: AZFdTZcQTwF8swhqtXjB7rHZ3+fqVChS4yCc6ggzYbuZxwjamlDa9ODgua1KYs02puA
	luMtMX0J3dpeS0EezqUhktbrrbIKeUZRLZEg8M74rJoIrMepX38uEfMbWUDX/3RjODRf+WcLYvj
	L24zO4yOT44qzoVDV6xv7jn4Bgov080LJlvrhFlOj9zoefZU9AVlHZyhGkkj2g/k7JzKQ7drrYj
	4Dyw+voCxz/Rs18kDl7kSC63r781M8xzHMAX0dlommH/vPbfnrcdknC60x9wc5G/HReqZLZ6Hqk
	AKkh5ucpm/0ax+Dp0o/crRuSFNfSOg69Ks1Bir1d9aRoLRwZwcI8d9t9jY7x3pa5bH/9GsacXiI
	vzdT4mFsjqihvtWwE+CX89Tzj0daZAuVEXLteTHY6BIjG0hKvaGyjRDsBAKKMk0UuFutCQUPL+e
	lCp3Nvb3CQX3FJYGPc1iSwnSUwDw==
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1039039e87.5.1796027420241; Mon, 30 Nov 2026
 00:30:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-5-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-5-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:30:00 +0000
X-Gm-Features: Aa3M54qgi2JEjUd2nc1TLASUUWrcoAoW35U7grNbPn_a1ZlMi5eEGPGFwwZACFk
Message-ID: <CA+EHjTzuPrBL496buei0gNaKgX7AYsLpbQnxGUwR+c_08U8uBw@mail.gmail.com>
Subject: Re: [PATCH v4 04/11] KVM: arm64: Dispatch stage-2 destruction by VM flavor
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

On Mon, 23 Nov 2026 10:42:24 +0000, Steven Price <steven.price@arm.com> wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
>
> The Realm callback will only free the root RTT pages, because RMI
> teardown destroys the non-root RTTs separately.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
