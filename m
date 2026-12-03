Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322845;
	b=ggouNC7QXL6dCvoYxBwuDc9bdeidZhtZSt3laL0sMscgjwxkbr+GzSScIWZKuQu15njb
	 gQnfzGkHwaDiqrWJPncO0/Wiv8+e85ua9+olAKAKSppJOe7x+rnI6+WhOGk72uzEMtNsX
	 u0lpluUsz4s30OOll2GwCS01Rxvk6OWLyt7zXLgpiLf3UyWlNsEmX9jkG9EAxSFaYaJAI
	 wCN0L55Om48sRM0m2hf/JUy9BI3ptDSNwO4FVJQ/JuH2Bdl0jXLqeqgA17zMnofsnBZGP
	 vNNjixfpTSGnEsqPFse5elEyHNfBK+/Zr8OZH7hd2ZnLjB/3PuVfQwJPgqhbqVI2VpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
	b=UX6NaSQbtiDuolC7rfj8/p2bnxtcEI8mMitH+KjsIhPRpf1Xkdv8E7eZQEGbPhqXjTOV
	 ORTNtvClfY/9rbexZlH6GPnE9F6AID+WQGSDO+SAtBGdlqcPETb0xDmVU+VoNs+KPx1rn
	 zGkNJfSAD+geS9KU5uKuLe93JXkQoirQkEeq2CWNJjlxXKC0Eyfas4+WgFX6aX3bHXpfG
	 8eYNtmic44HRMqlCWcG+Y4Js1eIz5WbOVi1br82ADv5XhTIS78xw7uQN+C5HigjCmNtbw
	 PW11sp/f+C8ulimhjVW5ptsjS9l07WLOb/hNj9RGd20PlSlxOOEExWr2jF92dZYoZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AB1606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71be335b7dfso39983eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322844; x=1796927644; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=QrmgD8dLL8Fl1nuD4591NJWi+CHp0pDIHb+7W3txCTYLaXEm8hL2sicUl7hDT2g4qx
         lvQlBTE/OQSPx0UFst5muOO8Q1qK5zk3eyUmOZNEKn55XEeMKqREu8efmlFr2tXNkeb1
         lvhALg+OkYCbqPOwaOq86qMkSxCVPDnzBcLuoM3fOa2Vh5v5e1M6+aHOe8f1VUARfWuV
         VK7RMmNveD/ydQHT4teA0kdPxEb9Doct4/sCKmeysTn3XxBA1G/jLh9JgDvRDwJaJ7W8
         /nh1JrHb6RFgt+ktxuM81YPIYumQRu2Dv11pvTQ+JuLn2y5cS5lm/0nJXvwCBO4F2VsB
         6hUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322844; x=1796927644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=Zqq0W1WH4yGHZy0OEhxJgMjxu4qnkVGzPLHyDI33xMddBpj1KgYIbbVeuHPMu6oTEx
         NoK5FAaVELnykhVQQYGjV3Dr4ZA848fcpEZ1rdSCmEq+uQgWNkC2+cOh9FiiszKfGL/7
         jzTT+MBbJ/809ZUu19BzGFPb3CteDEicCUpMPpoxVXzhnQm/I2l2xy6h3tQRzD+1FIMU
         d1R7BxmWe9GJOuaiCITMxeVSkk+2fyAIG9eiI5NdJjYhYlFNxmu8/VPyG0AI/a160QJ/
         GpbsfSOmvdO6GxC6ZVXlAYWvwInMg33XehM6XSKhHdOXIeOiC1fokb6Yk8f5T7gN4YD0
         qToA==
X-Forwarded-Encrypted: i=1; AL+hErGa7j78Wu/cEj5ZMsvtA0uDcJ0Q+CiaGoQ6wbzF4+5M2OasVxximaLrQ3yfJlE5ImquzYWTgEdifTvOMGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hsqGJWAFfwFt1giLDAejuHudHmjoKRpF8WyWqOA2E6xbQexaY
	SzCGdejswsq2l/DUlGS28X/xwCs5cAfHeYfOVrlQQU9BEoPnW0eRreIuHvoYuE2gUdKcOkRtyXA
	6ctkl6EpciZGD/kAsoZoa5hjfrg==
X-Received: from ioop20.prod.google.com ([2002:a05:6602:2594:b0:9e9:db36:fd4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55da:10b0:71a:f794:49c2 with SMTP id 006d021491bc7-71b39501d54mr26992739eaf.55.1796322843995;
 Thu, 03 Dec 2026 10:34:03 -0800 (PST)
Date: Thu,  3 Dec 2026 18:34:03 +0000
In-Reply-To: <aw9rQfH3OEoPPKMg@kernel.org>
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
 <20261119185215.632334-13-coltonlewis@google.com> <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183403.2143499-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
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

> On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
>> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;
>
> There's no reason to use the RES0 mask. If one of the FGT bits you set
> depends on a feature that's not present in hardware then it's up to
> *hardware* to ignore the value.

Good point. I'll drop that masking here.
