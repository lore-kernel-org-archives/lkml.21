Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917096;
	b=f7M48IgyWkusfoSG9i+MH/RWZO+ZjDiGr3hWj5WAZe6R/lA2KoCAg57NuOTdtKOkjn+1
	 3YO2nhmLvuoQQ5BMBl1s+VfkIqLHUEAJlFq/NJlGZFGh9SLEpQmZJ9I5j6gNOkqd+sms2
	 FRAoluOkU7AJjT90qFXnC413XYXIeqrPN5zPn+pI8QTAwWKen7gsIzKAxUlhwx+uvQKwv
	 7OsHvyGYrtBJrq3DzQQcghWa0Rj1YXFHd3NNuwHMDpSRbfE9Oi2ajXF0HvREiMZvvDrEN
	 ijFTXlwXV1dr+sHKdaNkXM5f3BlPE1zovPUaA2tBNl+F+1wYntgTB9YQRtBTM+M7gSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ps2EKE9dr6anmWEvbvgLkatjIfKu5MZ98nF6+z/h6ds=;
	b=Wn1Y9AHNpZEVj+3LKT1+x05ii+8Pln5mts6AaWUK6cbSuw+/z3FgyPcOqPhgSpb64el8
	 3RDcl1YC+o6A4pTL5zmlbvBAWNpAwuewMQJCPMnis160HaeOHwK2CQoM8TO9kY54J7Dvw
	 dxrmsy3dS5BHGYr+N7WmuTL8zET5kj7lrM9WdVnNBp6TFhxzS7l0mgCRkFi0fnhQGWFeF
	 lK0VgyUVGSHsQYjtqGl5OcV1iL8dOTufXiHWYYwIHVd/5WcVzXBnPPAOPzbS11Aobgt7o
	 9tv/+KHRF5kHps0kBUl7PR9gEZFURlFtTHGS6/GA2vMi6MD2m38TlZkCqPDg3kz3KWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOT6UK5d;
	arc=none smtp.remote-ip=95.215.58.208
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89053606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89053606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOT6UK5d
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lmxu63FWp3XPAHXwXGVodKkeBBNWXr3e8+BiSZ9o540=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796917093; v=1; x=1797521893;
 b=mOT6UK5dxJRfuDyIloNlrDugdkv74T4Yu4sqFrKgLk/2/IBQZw8unLN5jY3l9mgIUD7XRKtD
 OGycxHigO9P3l9Cez3062DD6eXuPF/YWo2pMJD2RVAe9PaGwDglv9zXBBkz6aRAufnr7JygjdEA
 I4sRCi6uBnIsSfPOZf9ls/HI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 928b330ad3aba0ec;
	Thu, 10 Dec 2026 15:38:13 +0000
X-Mizu-Trace-ID: 928b330ad3aba0ec
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso8591e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:38:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFADH4fPeAf8wuNMeUhoBtLDfiGqo8821h3o1nBGaYHn8xaY75TulCD/+Cl4XiWm2WqiKCMMxtGGxhFnss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj2Fmuvr95ZB2ydxDrDLLfMLZ9BFGd7I0kUlYhyItm/UHhGnvu
	bL85ywJOM1AilYYoaGUQRtCxmq0J63z+cRgccMWAHVm+3H8Mb7b+eF0o4S+LxlfPgBVoSJLTyYE
	ULnte8ob2tnzv1VdaFlMOfr2UamBaZ+0iuLurBxS+
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr95003e87.29.1796917088767; Thu, 10 Dec 2026
 07:38:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-4-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-4-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 15:37:32 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
X-Gm-Features: Aa3M54peUTKjEVvCo3OOdci8NIObjUJo_GVUAUCRWpEjbfRLEKKRhyva5oWVVPk
Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jia,

On Mon, 07 Dec 2026 14:28:51 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> 2. Pre-first-run KVM_SET_VCPU_EVENTS: all-zero events do not trigger
>    early init, while SEA injection with NV_frac=0 and RAS hidden masks
>    HCR_EL2.{NV,TEA} RES0, commits the SEA to EL1, and runs the EL1
>    handler on the first KVM_RUN.

With the change suggested for patch 1, could you also add a case that
injects an SEA into a 32-bit EL1 vCPU before its first run?

Maybe you could also add a case that calls KVM_PRE_FAULT_MEMORY with a
signal pending, for the -EINTR path from patch 2? pre_fault() retries on
EINTR today.

Both could come as a follow-up...

As mentioned, I tested this patch with that change, and it passes.

Cheers,
/fuad
