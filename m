Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324248;
	b=iLI2YEk1EJ6Lqj9KeleQqh+hBNfcInw5i04NXaaw45Pj62uOIiotEUgcRaeoJbSoRHlF
	 i4XaL+8Ttj3WxsIfdbjiOsS/WtP7U2nQ66fjkP8C6vk3lut65ajNs1PVosYPVz9hi67Iv
	 L+rAAcnocpMImHsvLHSCLA0jYJGDDz1mRDw/VWBlJRc0zM4LsfObrm9uYYVVUr5vQe7lH
	 MvHWF4/kJlASczhq7a6OxpD+S+mymdNTreZ+L7zElqAEyuixcxCVVh3kJAIG2ABP1zvmM
	 pAhz8iizxs+N0IYUVgWbG85BfkQ25hWJRBSJ/IcwIfGRx3/e+SJGsqBDr5zDWWhqRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
	b=N6ANhC0cmOUL5Ai7N/+eEuyG4AYP99vQx4aONIDRMr7lUcyLSXb26JVi6FBo3XBkoBMc
	 ReudAf+LzTZE7pbQKRArLzKZ4NaM9ND4tXK2xfcgQPNjWLDefJnIgN2EvrKG3vf3SVq/D
	 ieG4/t7t3qB8D20vO/chM/ev8BPKvdZlBcDSgKdnWBr68paVriAKl1vG6+ZlLg8e/q3g7
	 K5/Z9Vsjy4cT10LAvVDQppJPEIGtfMHMJuRccwZqu9L2biwt049ch31N/9ls5O/k8QHaq
	 BlBBwqyXPd5GA0oLC2w7DCPC21Ho2qsb8C+opvvtAHqUqb3exaoQ1cmc5/6Lkzc51rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CBA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade13044aso88917eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324247; x=1796929047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=bac1Lb7UbRVeev/mtFhIVbBm+X+0gGD6bQ+F6PmnTtu8Pqk/Ch1n7aUbcwUWacWF+k
         xI1WNGKOjh3O/74L8lvfdWhBKilJ2wTzj6JzLwX1bqnO631RsWNE/A6JnNHuTbHTnzQp
         UaVfJAL1EnnG+N0F87eConYJFBsE9vfkq0Oc8Y3FzZZrteGqATCCzMgYfjYmt+/Mra6S
         nHHTgT+vaUiU9kGSqtT+OyY+kJArfgFdJb6DiEhhegvFzeuYc58hjwekyRpDmwk+s4UN
         PLn8D0dhpWlvmwDTKiI9QFRwFdrrnjyVnuGzSVbcqFMPfatZ+K2rSKTrxx9KpZnGpBge
         52ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324247; x=1796929047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=LEUcnMvXJNi9bLhdadMT7UxHjWerpxeZSUoTcDtrHmO/VDZ1Wcglb2W3EByRd8LseX
         C/TlOLsz5LSSn/+IvJ4soRqrUa9h2dsH8IT/BtQ5v1jj1ia8xTV3ubqHewp40GxBx/4n
         tw3Tf3dTvmpAXop86l1PsyL9mgYZEH0GQaWKfUixAO9LpqNRQeyJLKnKpJXC0TXBxWKs
         U0ajsdIcwtbmgs0C5m8WuWw2nbxc0twlnHhh/f5tQxGOko2/B8UmZSXO6j/Nun0hAR8y
         694I0qUomYbExFcF5fG/0d93/24aTn1mmReSfhiOLpRGf2vjbXgExRI6mgTUJi+RGmVR
         3C8A==
X-Forwarded-Encrypted: i=1; AL+hErG0+m9B36ihfN9qfwUn2nU4u4D/o1RgxdyJGJxhc0SimypqC+16UCIedsFAHE+sSSd2YFVHO1Mg+9J79DU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8Ot6cDeQWaKyZMKefxhN1gbLTqvOrdiDq4i5cpoH/J0Ptkbt8
	1/VjylBAuzCqZUz1HxrrHiyWqe0VntGIZoW8/4u4ZfuJoUUb3y9p3eONtYRWwm539JivwOgAuuR
	kL5JUxZwYYxF6693Usobk6HQ6Yw==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr38661864eaf.41.1796324246837;
 Thu, 03 Dec 2026 10:57:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:57:26 +0000
In-Reply-To: <aw9vcwVL6DE1bGAV@kernel.org>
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
 <20261119185215.632334-14-coltonlewis@google.com> <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203185726.2214685-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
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

> Urgh, my strong preference is that we avoid upgrading all RMW patterns
> to atomics. I'm guessing you only need this for the overflow flags?
>
> If that's the case then we should just special-case the handling of the
> overflow flags, stuffing them in an atomic that can be drained from the
> vCPU outside of an IRQ.
>
> You'd need to make sure those flags are architectural before re-entering
> the guest or vcpu_put().

Yes I only need it for the overflow flags. I'll handle it with a
special-case atomic.
