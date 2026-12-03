Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322693;
	b=y8ICMfoR0xC0DlvCP/0iyuUjkFoeCwJa/mstrJROlSmCm64Ygp3JkK7B0pan0lE0bhaO
	 xmdbg7qYyY0imH4CgQYwA+JCHJaKkWozXyuhiuJtc4M6vYHIKCxLpGpKEBshdKDldiss6
	 IvxWukXJWebblLaYsJE8iBZLqMHw3kKo20MKELz92GDlngvBs+4BT8O2IRvgaa6COKQcv
	 HUNoHzob8rX8OKB+Cb9o8tz20+3JdLIGufkiRG/2Co5a4NV5Xt08t8YULmrmfpPl3il/2
	 R/kX0ftCdZ77cW1PdBJDiEDLzoM449IinKdrxEB/S9kektr4F/A/PqxSOSF84+vlzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
	b=UL7e0gnwNGhjVbLJbXvDZVMF3JhI/1NAX62y7hSAiX/su6QSwwXcl14/WG2yMQVu3aLr
	 GmucWCAj0aW5rH/hTP/cIOeYLxYVIiIo1Kx/A+0Y4v+2zqcAuEQ4YT8FaVtZPeqLB6kuC
	 SlUML41USjinV4YrD3MEjeoQTW27h/kkc+h+CF1yC1Inl8i3Ye6I9OeoGJ3gWPeZ+90BT
	 NqRrc79y+ep7itxl9dqoVBL39MzJEg6ncCXvofrkNn0tWoaApeOCgQOcUOf0rXKpwHbzb
	 F44bMmuJuX42Lh6j4Nknk/nS/gOf/8aX1OoViugEdx/eufOmpYKG1e3MY/R9B6ux77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWmOsIiV;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EFD606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EFD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWmOsIiV
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-716e232332aso56793eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322687; x=1796927487; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=XWmOsIiVPCi0JUYQmt4r8HVyhop12MvAhOhfeEDX/wGVt2s1dztCKarf1DiXT2KYsV
         yVyZ19Khss8n7pc7zdUGI1AIfidKAg77rs+XZEuqLG01wUQglq63Ip2Stykbz/AaBga4
         ymUu1f+TwOXfK8m7U8LdPW1/088PfT+5UBFBq8Unl6RVI1PUaZt1VuspNy2yaJLqO5MK
         2xQYR5/c51Uo1v4WyUOVYmqLld4x0wWQPw+elVJNgRdc0EyrV2CQh3wBt/7vt5cgk3C6
         RSSfsOefcA9NclLHyTriefstKmMXIHySiaFwGTcR8nkhpfmoeu1jrzH3KYm1jra6KEXM
         mD1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322687; x=1796927487;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=QW+8sdjh45Q4Xt2vGBzHr5tlzAGAaEuOxJTe1JGaOMGK/U7LLK8X51SHwewZs5RD8j
         ResKJA0Hh6BD4L87IvD4TUlIxg5UzLwfwTgkw7dsampvvzje1drRQF3Jj/CwoB0raf8t
         Uf2taGgEMVto1q8gsabntShWNUz+bP7hpVFG8YKVtkcRa4bAKtHL7yUX83DcFp3C3Qwk
         C4VZdgiERl3U70t3lYcBQvT8izns8DnDW73XtXkvc+30EFdFG49mc/HC7o/xg3cH2qSL
         /VpIK53NWYLN12W0jy3FC1U2xMMzRtHl2FSlMMaLwoGmXxjp5pU/WR8L2BrSvJmNqN97
         FWBw==
X-Forwarded-Encrypted: i=1; AL+hErHfgyiCjgQHJWx9aAEKTOJZYI2xxx4bXeF8PH1dNSNP4HKvKMmYg47ciIErxSfCdpp3y4RZy6NDwBJONiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qlsViCEDbtKsjOpbkc4jXIXq8aVrpe+2qALy/KVDIc/WGKS0M
	1h7Phvx14FWgS2BoFAXa459GDECLCScASlq7U6QTwF+hmb0rbo400TNn1ER9ZAAVgAFjN8h5rxJ
	r/PKi4S+Z+B2p+EZsTml0cCX5HQ==
X-Received: from jabdp35.prod.google.com ([2002:a05:6638:1ca3:b0:622:bd1a:1ecf])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f026:b0:71b:d0b0:4d54 with SMTP id 006d021491bc7-71bd0b050d6mr7082562eaf.69.1796322687074;
 Thu, 03 Dec 2026 10:31:27 -0800 (PST)
Date: Thu,  3 Dec 2026 18:31:26 +0000
In-Reply-To: <aw9iUehGO1w7zQ1J@kernel.org>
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
 <20261119185215.632334-5-coltonlewis@google.com> <aw9iUehGO1w7zQ1J@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183126.2133556-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 04/33] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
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

> On Thu, Nov 19, 2026 at 06:51:46PM +0000, Colton Lewis wrote:
>> As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
>> while the vCPU is at vEL1 or vEL0 (for example, when entering a nested
>
> vEL1 and vEL0 aren't real things. The only virtual EL that we have is
> vEL2, i.e. running software at EL1 under the impression that it actually
> EL2.
>
> The patch otherwise looks fine.

Ack, thanks. I'll change this (and a similar reference in patch 16/33's
commit message) to EL1/EL0 in v11.
