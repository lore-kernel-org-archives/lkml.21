Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636658;
	b=fX4/aKBmCP458irHLT5DRi25uPrGQ13q4q+UxvIZqXBgJfRYQHkrdY0OX5veh7RQifrZ
	 Pv3XjvsK7TZWrH4T2AhNRpOFXDJudIStOsg1x55lCLHPTCWke71QqlEY6p9T579f8/Vtu
	 uWjMVZd3t9vJuTCRgZgMFv+hOFhKgIkG469K+F+vDZMXMVclFvLyv6GNgTTVrG+UVBTdG
	 c+BFNDn8Ho55wawv42+TQK7+13ZgoGVEY6+7nKQrIm6ZsBYP96PaGm9c14Q+v3AXmJgFL
	 YrHcAcvl4nj/UsUSYqIoSt81Wl76fxIAsIVtFf58cclMi7i0YgDoe8Tb0i2u/goNQQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xwRXN4/KRwX0O7i67+5RZ1fvJ38Xny5Dz1nPfZHHRUM=;
	b=IM1sO6vv7vymiKMtcKhcmEIk/pDRMz9DiVUNWIgIP3PHpBY565j14OiZSGkKOc5QDuT0
	 +8I8R1ISZ/Jo805Cun4g8me3icMx5xiwSW7AIwQzov9q3Ii8RXYml664lYQp24Cclml+X
	 JILFLI/U9aPRySSDgMLPaEeLLouW9gaGgIfJWkZcZjpkuKdIoSMRqfNHs4opa4p4VlLaE
	 28u/GIovNC2ulJ7yjgVzDA3n1kFUCgPtK1TTgmt5jYoZQ5jjN1fegEF5euTLKChpIX6pn
	 9n3aegRthGfg7+160/0kLzfuKKerbrYVMlV3LhhsD0t5dG7DqaIwmxYXsugX0qTnWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfI2q1UU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59272606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59272606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfI2q1UU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so11264385eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636657; x=1799241457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwRXN4/KRwX0O7i67+5RZ1fvJ38Xny5Dz1nPfZHHRUM=;
        b=IfI2q1UUUcSTHpEuMtrr9mnbAbJfkUA9eORZnF3iShfOTES3ZyHBR+2xeUUiQQp9Jq
         UoJCnMqdHZae7ekya0mvjUFMKgpBmI872SZNeL0mgc0HJgPfuQrIeld1eIotAjy2xmlK
         ELKL6Sr0D83n/vGMG5U9wAHo6BUKCxON0dPQis436utKoTP758VM2EvhabNBlfVMeiyP
         JYMnBiCPckwfMG6Nn3jL0FRDoTmFTSZ9us5yl/HwegrBCjGX5/5fUv2e9TNwzd8qJaJi
         T8fzJhD5Xnuubv2cWT9173UkXpxwpC2Kkwperq2lAscrsl9+sfTKzoyPcjhttF92WC0t
         ZLWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636657; x=1799241457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xwRXN4/KRwX0O7i67+5RZ1fvJ38Xny5Dz1nPfZHHRUM=;
        b=E5x2KjKSfunwyHirnQ0vr45UI1lEwsr2vGi7NX5EXr/SiQDDq6r6es1j1q6rzQ/EQs
         Z5jvLNu1JHJh2P7D2aYVmadTA8R1yJtIqctdXaWHWxZYJtUJYQFKnGH0HddZ5um6gx9K
         jV82JxzKBzOfcf/VAIDB0OercAcNRsR5q4pAnU0bitjBzq6JkwJ0CTUlQhoStVtlfYDn
         wel7zAekXBh9IF0xUuKx13M1QgRKN+xoKWC6nydWJi5Hk5llWb6FHJhpa1O4rn5onF/e
         mqbwd1K+KfUoBX5leyW7BHb1wg08LhiEi47imtgZiImcvu9Tl7mYK19qmf6aYz8F+G4v
         QpzQ==
X-Forwarded-Encrypted: i=1; AL+hErEe2tm64s0LWgOMzPWdppCAf/PjvMAo1Kpm2BMtO+Jg6uSAOFaHR/gxEqfm0JPv8whIVYsfkGgdwCTRqwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxH7JSphWlBP0xQjaDWaiUxgOZzZYT+HAE0iCaWopZ/UqGhNCF
	0/foQZ7owvcqmNJsLR8JB6aL+pJk4KwciUiiXA1fZvn/d5GgW0H/2Od1
X-Gm-Gg: AZFdTZePjX2Wrj9fi50CabzY9Qmh83L9EK8037FLVcIARKGPzUZgSJYtSHojos0vjnU
	JzA8xnNDU/AEpsX8rmKksO3QVoJnNDQzS3drY+ta0nycgvky45M1pjRSiOxKAT1SOq+eCn0B5qK
	8sRj1C0hFUDdbs8c+KSG93P0rYZpwAcVPlgyGKS3BUxFE4Fk3ji3WvQhcsp/puOi0s1dPwEM1cw
	v+Kgxg9QbkscWpJkl1UbjvyIuXfdx30PmSaUYB+nOPEiOiR+e1jHnHXe5tEuzwwoLW/frgClWhe
	RhPk3Zbo312Ls3N+Kmrbr3RXyb2Dprrm/psqhzfH9nKPlng41U71fkounKuhSS3Y1IwouSdsD/K
	ByP9xuea5SQp33F5SuvWhBSgWEjrKDANekjO7UFOu8uV4K95MUmbtPs7DpLDo3pbgqCjW8NBKzc
	yPQHb2YCUBS2/7Wi8tsVcpJqRz+OpW0mgr+SGSaVUe8H4WqXD6X7psKe0CCKvx/xLld18SZPc2Y
	JTDJh9IbyLOM9jBloKPGQndr2vCqWeUf7zYIDCMlsdss2GFABxnKxCgisQC5BpS4ZDzxh7DNMrf
	Y4BIOMF+wy72ewLjTP83qaPlCOJrVG1U1kSAz9TfBalRNLfK8TTM5Q4+2WNgkHJk77lYZXQIEIs
	kwBfQ8M5wqnQ=
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr48619264eec.8.1798636657225;
        Wed, 30 Dec 2026 05:17:37 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm73140693eec.28.2026.12.30.05.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 05:17:36 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Yuma Kurogome <yuma.kurogome@proton.me>
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Don't eagerly split huge pages that are being invalidated
Date: Wed, 30 Dec 2026 21:17:29 +0800
Message-ID: <20261230131729.47297-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me>
References: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Yuma,

I tested this patch in a nested Intel VMX L1 guest (on an Intel Core
i7-8550U KVM L0 host) on top of kvm-x86/next (692aec42b449).

Inside L1 (kvm_intel.ept=1 kvm_intel.nested=1 kvm.tdp_mmu=1
kvm.eager_page_split=Y, THP enabled=always, -smp 4 -m 2G), I ran a
nested L2 VMX guest backed by a 96 MiB 2 MiB-aligned THP memslot
mapped in nested EPT as a 32 MiB 2 MiB-huge-page target region plus a
64 MiB 4 KiB-page trailing region.

Pre-flight check (identical on base and patched):
- After L2 populate: pages_2m=16, pages_4k=16419.
- After enabling KVM_MEM_LOG_DIRTY_PAGES: pages_2m=0, pages_4k=24611
  (+8192).
- Tracepoint kvmmmu:kvm_mmu_split_huge_page recorded 17 events (16
  errno 0 splits + 1 -EAGAIN retry).
- Uncontended madvise(MADV_DONTNEED) control left 0 non-zero pages.

Two pinned host threads then raced at a barrier: one calling
madvise(96 MiB, MADV_DONTNEED) and the other enabling
KVM_MEM_LOG_DIRTY_PAGES on the slot.  Immediately after both finished,
L2 read back the invalidated 32 MiB target region looking for stale
per-iteration non-zero sentinels (0xdeadbeef00000000 | (iter + 1)):

- Base (kvm-x86/next 692aec42b449): 15/472 iterations reproduced stale
  4 KiB SPTEs surviving invalidation (11/182 at delay_us=0, 2/153 on
  0..1619 us sweep, 2/132 at delay_us=200).  Every hit leaked all
  8192/8192 4 KiB SPTEs in the 32 MiB region (122880 leaked SPTEs
  total), with L2 reading back the exact pre-MADV_DONTNEED sentinels.

- Patched: 0/441 iterations reproduced stale SPTEs (0/178 at
  delay_us=0, 0/127 on 0..1967 us sweep, 0/131 at delay_us=200, and
  0/5 trace run), 0 leaked SPTEs.

On the patched kernel, upstream KVM selftests
x86/nested_dirty_log_test, x86/dirty_log_page_splitting_test -b 64M,
dirty_log_test, and mmu_stress_test -c 2 -m 1 -s 1 all passed.  dmesg
was clean across all base and patched runs.

Tool note: the nested-VMX C reproducer used above was written with AI
assistance; all kernel builds and nested-VMX hardware runs were
executed directly on the system above.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>

Thanks,
Dailin
