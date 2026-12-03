Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325805;
	b=C2midB26CgA+uxjGQqXyJ3NRSlquVk+RBzUKTNFkoByumTImSer1d/0QL9TOqXbm2JKA
	 g3NZFtCw5aC7Boquja90m9YiXtF2NCzBf2XRwxoc4x/MWwiZlyX92vpQe0mjP/TmRH0U3
	 2rEJDTci/wfZRcmOQmwhIJqN+M7+d1jXlXp44Gb7c/kl5hZdOUVN2PMxUicRcp7AVspIb
	 vxnKYIXSlyoZKTNGZ0Ki2OlYYZkQ5gbllNrS+fQ3fnbuZuwGMLyWA/ZthGNp8Dv/9p+gF
	 CzvcMQsP9Lz5J5KUZ63OhgncGFgHD2gaaH+cE8xlNZqfFs34Jl3Z2qiPkwfPeon48Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
	b=FI4JKcb49IqEm5OJPzck3wJ7wihd2jIFIqvVkDylYb+CEAprmQxTy1kd9mNnx+bZzLv+
	 AyByR6GuQWxe0kONxXb/cZrai9E8Afsyl8awpCFsj/RofXrcKlkbFHj9hTW0Y9D+VagDq
	 qJzxb7khcHGqExk8hKjWEVVmE2C6A/9vjLbWiuvDjBAaHmyH7NOvnhkcmAUVMYzKtNF3q
	 MjYB0XYNqTx4LYPnji10YstcZAo2X5NEAbUDnQjW7ZEm3US+CGMSWv+GrzzbNkSsDhgRc
	 qq9VrjEkdLFEmR/opT6U3o9g8rjOSMyGRD/bD3WeJHvgSOV8T5O8k69ZyxY6OjPh64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E3B606A695
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E3B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-847e2926d94so499690a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325804; x=1796930604; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=Pp3Epf4QrvzgeHeoYYuZXhjPlI7JFtM5YNszmQLuilNS/DG3dW1QGRRnClklvC8gsW
         0ljcAlO4PxDhpQvwxEXQxEMDAYZNSnlB7yj0ap5bHjjzQDVTXHzRzlmwea66/6wbtv+x
         6PVnxHKOguHnTLhb7j20WybvjwTGDIw0HDL15r0kzgdH7OPMbMtzR4+JVNDqmXd3mQbz
         PeixTxQAzrlpXDc8BHdZwG08j8qwvU3A054bPGS0AI7rjWIJfoXo6YmfRK/8lxFvlq8Z
         ajMnPKLAtIPmHBsWtz65y2D2iY+TkJo99dq9+og/S1SnrmyNcHrRGWTKHNujjJqa4wdr
         OMFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325804; x=1796930604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=w75GBcRfFUCdPvgWwJVlkx8a7nupVPA36n7p/hYHDmhoYiMc/hGNDo75GPNGSx6EqV
         sB9TX41DHO4+Wvmy8gFG4QUCRo+sRoODjm0HxTrSQ+tV8fGAa/4cpt+Z3LEdGCzZe01F
         5tw6B7T5ROjOzMSMfjYWml1neQcukWt2uqwga7Yp5vWLpaeCL5ah/S8iRNX+dgv6AHRf
         9WXwJypjsUi3HLuK86+bpVMR8fIstA4iKKulJ1Ielzg2BGA+gzxAHZS+kZdtKz7t8Aqp
         raJ8KTcg4rRCG2wDrFen+MX608ILK94RE32oZq73gGMcwjEkfh98anxK5IbHxjGLk/cK
         qJIQ==
X-Forwarded-Encrypted: i=1; AL+hErHq8bmu1VmOKwuFi0madmtQYjb5X67UMElIV7FmgZH2cpZKS07hI7bjwMJoSGLjDa+agTM5Q9N9F6IxUIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hxGenPe5+QfX4v1MGhdDzpGKGFJKXQgH0U1ve3WnliWmZKw4w
	CXCIuVHGsSyGVDVNmyfBGtiMN2L0XmsDA9JEmfw0z6W6pgiU8whVkDoGKcnDBf5VbQo5f/1pUXc
	MZ7aoNCIMHCRWkcA5n+nOrOGnNg==
X-Received: from japw3.prod.google.com ([2002:a05:6638:303:b0:619:df4c:2d74])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a75c:20b0:71a:f235:d69d with SMTP id 006d021491bc7-71b3957d96fmr25961649eaf.71.1796325803463;
 Thu, 03 Dec 2026 11:23:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:23:22 +0000
In-Reply-To: <aw-aXyxQlurQrbuM@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-19-coltonlewis@google.com> <aw-aXyxQlurQrbuM@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203192322.2294915-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at vcpu_load()
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
>> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
>> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
>> +		return;
>
> That's a KVM bug.

Ack, I'll turn this into a KVM_BUG_ON() in v11.

>> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);
>
> We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
> useful here.

Agreed. I'll switch to those.

>> +	if (unlikely(is_hyp_ctxt(vcpu))) {
>
> We can do without the unlikely() here.

Ack, will drop.
