Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146286;
	b=RobLQU2IqPJqn63HLIxsKh/7jtukd2B/GdWdMVoxjfyRQvcN3NXXOBTrU2suHvxyf7Ea
	 j0pXUKtJt7GRyqEtWmFgi07dI6+mBF5v+Lo8RVh9cSKOxAEjSbjXa5rzXeBvYSpap4g/U
	 U56Znmwb4/d5kMWdVMHyZSv2HP3mRYDzSzTLk0n2dz5Qc4KBCzrBbyzBnfTN9KryPTb8w
	 xqCsUOCkw8dhZU+P2eaVcYPLWhseN/g6OcHzlrdlQKN4ri3/fSzROv+khQmAmsV/t3pYv
	 KJJUQIfF55i7lsczj+5tfrgPaSJnLPuqEm6BeBty00xaaiS6NkqYX1zLgh43h0gAoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146286;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ivYBvp9Gv7+800c5tCDgz7BzBUr5k3RDs2OTa9ifN3k=;
	b=Ui1P4LsWutg0awFQi/YldrrUDWjcOJU6nb2/vnHETTFDerzD2ftSce8GjXcSocloHom6
	 VmQfZkjuRNy0ONUXYlkwwTPrudMRr2jAvjgiHGjYbl4ifRBxYuFFyB14PctYqHFHVmZPj
	 yc6rcI1gS5lXSmPHWm7FuzgFyiFV9OHeOR4ggVbes6Yp2zxNSw/l7Y3MSQOxe0FVjJn9i
	 9cEK73cS6km7m/8lR2/KdnI6JM5meLsBJ1oemh75puMpaLSLSoPBIZDULxOuSqLzE8deY
	 MlqD4Pjein169L8mm1aCuWTs98BzpEgYVKzADuVQ9AnkIsT4q+UnRQeYVSa+/KfUeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=edZBeBVA;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B29606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B29606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=edZBeBVA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V71PK3hcdhg1LksDh0RiWfFhzs8rXva+b+p+7ciwbKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146283; v=1; x=1796751083;
 b=edZBeBVACOzDeByZa4//tZBlyJAQommNHVQqEHc1UgQJuFOcjBIatvGE60yOlP/L+HlgC24E
 oslbeg8zw05kMDXkAEY7r2JMC/MExwEuAsS9BuLda3SfF5Aa7eOBqoIv2diew5J+aCDmgpQX7r+
 EtTi73ce4j8mdlDjddGWpl+U=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 47f1110ef5d21794;
	Tue, 01 Dec 2026 17:31:23 +0000
X-Mizu-Trace-ID: 47f1110ef5d21794
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c35549daeaso18995e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:31:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdC4nYpAP1t0Drg/rjRGSI5U3wt4AKN2Z5F50uFLVvfby2Cc4/CgG6Uphj1GsJ4/qe9fqA/hZyRyGMp/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VKbztnq+R6M39pJubyHDQ2NEZJwh1lROoyMMgQgRWOCRRg3xV
	VRu5nyNaHrN0mUxHxuB5kV5yUhzYArefmtBsydpGoMDK+ut+CnHmlo4Myfa5CkdYkDVyfMAOcTM
	hyjwb088hK+EKFlZlRxv/iOYGd6wz5edOvugCb9v7
X-Received: by 2002:a05:6512:2557:b0:5c3:1a61:abfc with SMTP id
 2adb3069b0e04-5c31a61b5f0mr987020e87.2.1796146277656; Tue, 01 Dec 2026
 09:31:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:30:41 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
X-Gm-Features: Aa3M54qXWm93EVkNM5KI4JOsULXWsfmuTqd3m9TLdLx3Zux0F-Nkz0JrUkXaIjk
Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor
 region index
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Keep the index of a KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION attribute in a
> u32 instead of a u8.
>
> The index field of the attribute is 12 bits wide, and the redistributor
> region helpers take a u32 index, but kvm_vgic_addr() stores it in a u8.
> Indices from 256 upwards therefore alias indices 0 to 255:
>
> - reading the characteristics of region 256 returns those of region 0
>   instead of failing with -ENOENT;
> - the first region can be registered with index 256, and is then
>   recorded as region 0, although the first region must use index 0;
> - region 256 can never be registered, as its index is checked as 0.
>
> This was found by an AI coding assistant during a review of the
> KVM/arm64 ioctl paths.
>
> Fixes: 04c110932225 ("KVM: arm/arm64: Implement KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION")
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Tested on QEMU, running vgic_init in VHE and nVHE.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
