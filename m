Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304448;
	b=Tb2FjwwTp9iqKB4eo95uhts17AM/x3D32a1d/jgusmDaHWXLYP68DLMmv/5dRvGm/tKp
	 wTDxurhzCzxCB/61upV2PqRPXoPZkGavgf9k1DluetHhcMFkKTIKBcpNcuoMH4T98ErJE
	 3ifvUK7AFO+9WeBeqwzZSHhjxoURylPf+wpzZbXnGuj4qRp0VnLEIouPeaYsIry0dwwjj
	 ivqQPDKsuVXiYWM+kyz7w/S42RMaWy+VwCgYOi+7jCnw9IfgWOLA3Iq8PxgNiqewOLOoR
	 sbPsdxjzFowD+lml0HrBw8nerDvsRMM3CBdTjYUXbiSeC43ltaDo2QruqywKmkfmPLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304448;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=PNQR6NX43+8WvZs5yysmtckgABB6+rNeHM0uNv5sPuY=;
	b=i0w0Ea6Z+a1YZiO2o5F3vwEw1o6B7h8RmSl12yIIwAkHLQkl3k7wRJDz8xExysGc96Ls
	 rv6XGaLfhnm+ODtjZx+I4DoRYR62Z+3CxXHWf/eIRNyR5OuYXm4pxLCKpjD7Hs8+FSCaq
	 knqwfD/7K9O4ewb/UDWDmMv4caqKE/GKvdCMA+vMRZ+BbLRdI+bkHbUcxp4/WQQzAh/1B
	 jr0AJ2XC/5WJDkjsSGWzZKukeTBNEbKWbD2Jt57g7AY/K8FWyy+TC2He3kJg7yTS/MZ/A
	 +mTNA94MiMwJVDpAmFIA1oznkCiLPlOVGkVLFm/PbznU1270z4Rm4pduCrgn8w5nFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O3FsGPUM;
	arc=none smtp.remote-ip=91.218.175.104
Received: from mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966E2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O3FsGPUM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w4FyNqyGG3bQvOf+1OAjwSIXo/QCZutbp8hj4kXyps8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796304445; v=1; x=1796909245;
 b=O3FsGPUMSyiiYC+X4eEnwiNV/ITYzySB0mGMvT2D7J7pL7jWH8hvlJsGpz3etB882OMtFPI1
 xAiYs240zxWYOlai2VqSJV8Oc75/7xZAyISkz1qcYNHhBPzf97QQkdUWlLhaymwHSirk8qa5kvY
 DIAvGlLgHcc8pHNc2gRp3l00=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 118d74ed16e12f63;
	Thu, 03 Dec 2026 13:27:25 +0000
X-Mizu-Trace-ID: 118d74ed16e12f63
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c35549daeaso7905e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:27:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfeg8jJT2nLtSdy8SiNMIwcj3AhxZdwX8tXnvugCFWMB4NciTcwL8Zh9MFo9tzeKZGaiNEll28i91i5ls=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Osizg04yvg42fQoKb7Eyhq3mIhI+wiDYI79K4FneDk2U5APR/
	Dm/ezV1GRh2BCpEXioDi6LwaRFDvkZFgzf5CN5Xt8iawwiWS6IPByU5vc9Gug8G1TWVtIb0bORi
	ji6e2bMi6N1PAU6YASsYFOgoyx7oxZT8QuMf3Ya7Y
X-Received: by 2002:a05:6512:b06:b0:5c3:6caf:669b with SMTP id
 2adb3069b0e04-5c37b2cff07mr117429e87.8.1796304444355; Thu, 03 Dec 2026
 05:27:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125153911.106793-1-fuad.tabba@linux.dev> <20261125153911.106793-2-fuad.tabba@linux.dev>
 <axFWzuGkaLuUajj4@google.com>
In-Reply-To: <axFWzuGkaLuUajj4@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 3 Dec 2026 13:26:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
X-Gm-Features: Aa3M54qbAgs1_J-cMXqzVeZmQsAMOhwufY49O7HNdXkww77A5jgG_OSJNnHyTvI
Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Thu, 03 Dec 2026 11:47:26 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> If we mandate both GENERIC and ADDRESS on the host, do we need to also update
> vm_has_ptrauth() to
>
>   system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
>                                  kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

I don't think we need to. EL2 masks a protected VM's vCPU features with
kvm_pkvm_vcpu_allowed_features(), so with this patch the VM only has
the ptrauth features on a system with full ptrauth.

> and pvmid_aa64isar1 to
>
>   MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
>   MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),

That's already in mainline, as commit 50e9e6b6eb3d ("KVM: arm64: Hide
generic ptrauth from protected VMs without ptrauth").

Cheers,
/fuad
