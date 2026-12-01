Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154983;
	b=YuoE8WmdwPVXXhGxWow9zUqT+4Tvwg3QEL/ZHSlrb/xUASfsvKjMoM8UAGN91VqdD9Fe
	 h9oVJcRkTJt3Ft5lW0x9U8rg6Srwn6wurUXD2TJ6KbzR/zXpezjivKE+yCzU8c1ZkhcUw
	 qJzOx/m06YkeHBkubLC5PUWnpuZE1Zzfurni+nWQA+DENcF7r/N+QOx8vPZvDhFoGHQsd
	 UMC53alKWmRkQLU1SyTCzqjRY4c16VtHms2b2jAVaZRWTmqcYGR8nJn31AwMGhjUG9cba
	 oNttW+pHIL1o22JyHzlprsQxKl15o4Ogqbdhkv0UMSBzT7P4ovhQCJTH8ab0GwCodgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
	b=ZiaMHmnXi2pYNvG34LTCLmnDlI1XlOq8EcIyZKkh2kGt1e6Tlu0UPR9/IPWy1ccT6bGQ
	 WHdD6i5/MhD1FISlfYQ9oLertuAJrzAERCMa2YxZ1nV0IHneyJ8dBP9z2fE+j6TXSuF+y
	 WftN49ANjqrGtCtuEA5C3Nq3f4PH7QSHGlPLmwh6Qk1Lgu4HPVDZixzfarLe6UMl0/+p8
	 qNHga6SNsm45v236YyxiKiLcOh3FILFVyYmcXpWbK9Yzum0l1JqiLx/IRFWGUxhH5D/Ii
	 HT/T/4eH47essllepUX5U5RGAePEII26TWT9iLgYS0QIU2tVMNCfqQoIMrbFosTlzCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUd1hyLX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E31606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E31606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUd1hyLX
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso1192e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:56:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796154981; cv=none;
        d=google.com; s=arc-20260327;
        b=AUBrYUGA80gUIcHnio5zCLEh6cQdcreu7OK5+aEWeA2xWK0QpMUvgHvwqblwK+a/7o
         qRpo1fXteZ85xX52HlUeuPHDbbujSEQW6BlLIhQNgQnrAMoeDJMpTm4oCk8gdVHCMuRS
         XapC9wwfVFMugKkZPFFzHT3vi5gO8fNMcBjEvOrqR1rhpGqbBfo5cP5msX+JPK7rQZ4e
         hevpE/F32tU+5Jdi/DgPIKaapNemj+PiXjEZdbgBk3wIky/072udRmQtXrGepaDk0kjM
         mlHOWMKs7tIKC7OeLp6Y5h3B4sONzyqWXCok2HeByWVfJUgZP39Yjv57pS1Ca24Bs8jA
         kIgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        fh=livYlKvl70mRDC9gKUABYkkeG04ypLhsYf0dsdNyZ9o=;
        b=fY96B+PeHY+vZS4KZn7CHeEVMhGjSkHKMVM0I9TYoTlDMISzUVfqncof3huwR/CqJj
         L0UtcSKoQuWRw6yYYIy3z68aSxnuQAj+2SYHhWmQHwmYn9ocl8LWMgQIl+cVCmjYb/lL
         zAP/zz37d3XwIhvtAlwj1ikJwFS8yVZrFzl8YcPlinCdHEFFTcl4pQGTF55NZeLm6rLV
         Xp+7VW6cQBcs3S2C6iVYsKMaEDLxhb/KvJJ01aPbMum2W/2fkB6XafNzKnDmIQEMBy/i
         fOjtAEz+u+ORTfnxlzUppnRaZ/z2mYka92cuMxSfr9Kx0Mks8enJ7dsL0/2PH/Zr5x8/
         DKDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796154981; x=1796759781; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=kUd1hyLXrBDYh4K+E5YPBAhJD8aXiYyfjcemSEgeEuMtkYDkJXCVs6gSVvZgGLMflT
         lJ1Mb+i7vh9mzgEqucRDlU3wTlwUlRzU1vz36xfyl9Qrd3BXTM35wwgUfYTKIIKFfnNo
         haYFsT2bydPrcKNHQ77wbVsBX0q1b8K2I6BzpDc0Ps02nLyc+V7t01X8t/WTK4p6toh5
         Rwf1MLwIUtm+nMhJtpnBXjjCByu/lPv/GLpsflvUBA+kw90hjecCoE+59rLcHu8CIsX0
         otSU+K/OXq+eivUlAC/vUWdswLs/zQLKHSmaGFjwuJ2Y3BW25a2VnCe6OyM6SPwtLMul
         CY0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154981; x=1796759781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=lFEfCqNtiQCtZZoEnNxQTU1IVuqMMp0rr56g6Np/okTzVlUk//qPkovcpBSLSc2Iwf
         zRedECab7EEBcHOWxWvVzDgb7efqvaOFgDamRLQeMF+EmUNSXi7Fs8jnPd00VNL4gh7u
         Jgeqb+tdzXbYnl1RSotSCBbO/6pvadNUDwpIGKV+0UeCc5q15mHZbwKkMdjwZOvYJkLU
         aZO5cBHKPEc1B5WUzRQiPxzDarnWawQEtB0PnkpN6SgYDuBNaF+fNFeVICn0ru4rmnM/
         qaej7yHC9dgFvaKEfjkxMTaxvsqaXLVWLHgusweXv0g1Pypjmf/hROg1dclfTc+lXcFg
         U58w==
X-Forwarded-Encrypted: i=1; AL+hErFNEzoN6Blx7fxlhxuMxTP6YAzUBH2MFnib1LTTw9cSXNBb3BJil+1PWU1FJzUj/p/8AkjHlEdqjQGQfz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z97S8X19OYX12dMYnROGk7vsEzB7ZCz1RlOU/32DW+dlOfDbjXu
	S3ISDlWBF8BY9CCvYsWYJpX+9QbR6N2LSq3mdXlc7BbIBLn8mb2XE+GMPXsr/BrwMqqS7fgkY9n
	D2jrC/gSaOIAZj1CsraxkGmhCuFCwGbKkduppDMkQ
X-Gm-Gg: AZFdTZcUAOpVytKXO9CCnpLBOBvrXZejnECQ7uCfYyVixLagPd3i8e3ZCvVTXAP5bZo
	Q0cGhKjrYW/ttQZ+uR1oZWp8ii1GqTq/vIIyD1+1+i/NlLqIBy3TApltTFqK0ty3dDazo7V3zsh
	gH7u6nmux3FTahA9z04vWimb4HuRLzUkkLsgDm73trcQr7B3Ct4id6pH+Ok5pCQ1dH/4c9a1Zkm
	SkiSPOvMeqphBfd9I1fgi43eDFBYL/z4yOpyl+LFiMJ1mxuzSONPJN1QRZ25Z6iAocEQkAoluQ5
	bhRceqL6NP2crTzGKPK3wUJfhuJ1Q+5x3IuoUo59ZmttLsjivV3vJ/mAb8RMsEcwxaO763hvqk7
	ymay2UFr0lipcp2284vKYMa2RocvNPaLfbiPbBdaLiAw1w5zqq7XGM6O+ZiRia+eqMvvsuuryAg
	94jTKKFL4Hq0zJ1f3VFkziB2cxQb8=
X-Received: by 2002:a05:6512:10c7:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c21a27810amr1335124e87.13.1796154980853; Tue, 01 Dec 2026
 11:56:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-11-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-11-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Tue, 1 Dec 2026 19:55:44 +0000
X-Gm-Features: Aa3M54rxhl-wAfCekz3Eod4KAow-WGOhx1tmND5NBx7E1Se78A3ggeHjqVhX2QI
Message-ID: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of memory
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

On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
[...]
>  static inline void kvm_fault_lock(struct kvm *kvm)
>  {
> -        if (is_protected_kvm_enabled())
> +        if (kvm_vm_hyp_is_distrusting(kvm))

Could you move the conversions from is_protected_kvm_enabled() to
kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
from patch 11? That would make it easier to see that they don't change
anything for pKVM VMs.

Cheers,
/fuad
