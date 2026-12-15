Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374011;
	b=0ix+/AdzUse3dy4yxoHmHEXj3ZFdz2DxNJZDik+U4FDKZPSkBoDxb50uO3+JUUJVSeBW
	 //xifoNTX7nOKt730xswoaCBLWPHlFkmrV76wQclQL5V4JOT8dALHb2z5k7lfuKYjZS3c
	 fxf55QiKPRC9FsJcc731lpWKT6uGc12O5vcS+IB4QOSTEqH32S8Mc/h0IKMg35WFYSTtl
	 A7F4rc9PxPN+wx1p0WITcmm6zFbocd1ww8kuxYcZ8x73i1acz+E2CO2zMkGHD/lojGJic
	 ycAYUZ9mmtT6FRNk5+hKtcUbtrAlOOqsElHQ3wb9eXRPaJH7+l66YiVKOQChAS6yDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
	b=BcxOwKnHTyjk/sBO1f4k5pse3i6a9q3I3wwEvsqy2n3IEE4ub40lQfLljvXhUXRtRPw7
	 h16o8jwgHRvHWmPZtwNj21LnpH2tsgvmLedpCPzHmlQPv4gp3W2Ndx0lAfVuv6XfHlF8R
	 XsiAnFAKi0asr3xKy1DbOZP21Uog98JJiRutRPW52MF8GDl3uqSG4CM/UFiG0rN9if14y
	 WIBEcr3hJEh7p1wffazhc0xqkqnuWKMdYwR5OvbnLg0yeVHnptRoS3D1rPtSdxyRpVCTD
	 jgtV9tH5vcTn8njDQJTbQ9bIRlKRICyH8yONUsmWCxrH+ZNfU7Ed7c5n2OOUFK/svNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100A4606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-719112c89f1so1637789eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374010; x=1797978810; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=M7cpEKP85Ip+oHvA8OlsIT/yFFKrhyOwOCQULMq9OzrT0cSuCEe3iFhajpntXd1V19
         ObmSgw4jv66DQn1gLjt+0KiWWCu+oIAqR5mxmFXVynmUrAJbPbGxeSB+Eq0I9LBegmEI
         RxRyd2ynWfB18HSw6nmDc8L4LG8C3fkBBlhu5IB7nH+s9RuzlHbEYekmDq5FSyQVnl7j
         jKLGiZcC/N548lWR+BzrA7kScl4C4wtrp7T1YzbxONDtNn7+8zjO2b2fXy8PBiHHLH5o
         efGgcy9sedKFK9J6s9sQS4IeU0Pp1x/PgDktsyDDRWSyhAHJ3iBToy436CEW+GofMzUK
         PvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374010; x=1797978810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=CCHEIAQDDcY4fWbA4WvkinMDUqAsZkNYIzNfBiBq7IuHStRR8gJalXFo+Txh2uE3hG
         7x6sLKyas5r5zNESFZEyK5N0uW5fk8aUFolP3gkgborlujaYBk1nJR9PTTcxpGNoJFpi
         AJUkdwGWzi6TwR+q2FVE00FhVvOkROgF9UyMrk6+Mw2lR/ZV1qKyDxz2i2DIULxm+52N
         A86wozb0yQWLj7+CxpnH92mQFoxHQKgq2eOMlvBP9mnBwykciBC01r/ZEzpW1Ky+8BvG
         UCOXyeUZAHaVhB0N5xALyFEUaw+nl4EiIo+HctbMcb5uKERs1Eq57sYpwk6E/hqqHM+f
         5nBA==
X-Forwarded-Encrypted: i=1; AL+hErFc8I/TNDrLN9pCHKZrtkSSGvdiIE8M14kAGS1ADB6wPp0i/TgQh9BY/N61UvV7xgZtM7Fz0DHFSeVzlx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7RhOm/FujBB60sG2Zrr9xrkTppyLEkyHlVatfFodQny4KLG7
	P6fXi2RuF58VZKp5UlsrxbyjEqduSt5bMx3OQem5i0CTjX/64yfKbpcHvOotNzdMpxEOPyglDvG
	yTZKikntV5yhCJeemIHyeHkd6sA==
X-Received: from iloo16-n2.prod.google.com ([2002:a05:6e02:6110:20b0:550:139c:f3a2])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55d8:10b0:709:f34e:e466 with SMTP id 006d021491bc7-71f6e9ce4admr449846eaf.88.1797374009723;
 Tue, 15 Dec 2026 14:33:29 -0800 (PST)
Date: Tue, 15 Dec 2026 22:33:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215223329.2819879-1-coltonlewis@google.com>
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I see Sashiko got a pickiness upgrade. I went through its v11 findings
and found several real fixes for v12, including FEAT_PMUv3_ICNTR
isolation, downgraded guest PMUVer trapping, ACPI hotplug cpumask
handling, perf ctx_time_freeze, dynamic HDFGWTR trapping for untrapped
PMINTEN/PMCR_EL0 with pending overflows, and hot-path overhead
reductions. The FGT indirect-access and HPMD warnings are false
positives, and the emulated PMU HCCD reload item is pre-existing.

I will queue these fixes for v12.

-- Colton
