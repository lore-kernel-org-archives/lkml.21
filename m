Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405198;
	b=AlT2DxmNeO4QlFQyncyQPA4OwbwB7zlHiZKbXRiq4jPx+AdG8ePDmhjAp2xWSy+qC4nb
	 qNVLEiugyKDNTG5Hd1ezLX1Dc3I8m760dOCu+jGlad4AVIYJB5gGT85evypzdkvmiCVem
	 HMrYzrQ8x1ilYIL5S9p4oPTv5UCT0v6ap9A5WHHsDu0wUUrP1xl6zCZCyQtj/VtispqyE
	 GKitOiCzz8pgFLqwS9BZpDfjst2fbvNlZUsqBcLDkpTTqr0jiDppUMgOZ6AR5djvFxWoO
	 XW+R0k8sA6gSuO+kPMVIwaO/pVg3jO3EkfiWRy9gtAuo8AtbR1BruOJAB4MT3ENamzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
	b=y9Q5rhhv713su9C4Z9lajut7FxWdXRrVwPyfZJdYEcbVlR7nq6rbCLwkJLQXw5lMDLOY
	 Dz0vTnwxhGbJA5NNB+40facLLD21xgueXIjKKXh++P3s82CDIZD2udxSrWeJc7WykWbHX
	 EegiJA3li64PwZWMwXqm2DYBVQm52/FVpJSzwHjlv4+NCW2VEAYhk7ptdzItcqLM2ErIs
	 kFOT0Q9iJIqXXSjneZsLzuOcmCRLic+lE+K69uNl/nO/5KS6zJN3kgRySZGJ42mdZRjP4
	 pmQ6BMGnBHIqgEuhGG5a8R2wtqNsThGwh0gQY07n61nIild1t8gPnT7BS4W0VIQ7EuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="VqJe0/pN";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC4A606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC4A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VqJe0/pN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so14479105e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405196; x=1798009996; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=VqJe0/pN6BYmIMw1w/HEG9xF7ABBHPzqQjx7hcbgW9pPwX6V/wDkgZJUTJoE96QFI2
         5CIzhqi+pH4UgNqHxLcnhb8TveKrO9+3NXLONCXaOxnJCaAYkZ1psjt8Se+PfTPuKefY
         tlVfTlM6Bojmv6fuvgaKXNFvdYIFOOm+gKdl9o/Wt6omA4j1Tj3Hk6zGzSu9MI1I35hC
         QrW6ZUvFF/9NVXjTqe1DSZZetH18IvhlxyUtUZcCWg1bQ82W63lz/q94KIqW7mGap9Zh
         KMD7wRrfoUm0KyuUm68ksBleQWSrDudfoAF/zmWVIU6TPV30pfrpWIeMA20mOJA+RK+T
         +xDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405196; x=1798009996;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=kuBstowMkkXr+2iv3x70I3iFIaI8g+9BoCd1ujnGJV4SZSDEQoD6MIPBFa6zdwa21L
         mUaVeWiPrFF5u5+vNzj4ym3zrfa1c8I8oNMsEN40yww+3lOguK9wUd9yY3DbHqA4gk85
         czBN54SnpDE23ljqsQy4BTMFj47iO3xkiswVZFC+Sgroan+poIv9uWPj3H9MHZp7ra96
         QFC+J95cAeaVuupHXJqHf0iPKsDOKJX0SIERS5IXS+v7YXmtGeVSoRo8fC5U1iMHmhKq
         n3BGJRruTpmHWgZhfkNCj3M/6PPqHon+Xcs9XYGiovA894hHYAwjWDhEuEuYVhK6KtfI
         OGgw==
X-Forwarded-Encrypted: i=1; AL+hErFiPLFUjyT90yEJfEwvnRl/Z4g/ZsipBs5nJZzyyvX615pHwGr2zjGB4THse011oirrV6oscr5NV8UzA3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXqwanRwvO07VYwSeuoUI/M9BuHNgNvwCiCVpYatVWz9UqUth6
	mjPjiNHI3vt/BwTIqyI2D1LgU2fTrjQShFPpxPPj/mJl+/1dDz+rzhTswTIePSJ3kiQ=
X-Gm-Gg: AZFdTZd7Nsxb8nXPd1rDZg9nrdz9fdmRtBzyk/FYLZKyohnvHMKoqJNuq5f8B2Yfqr3
	U0pJ1GskNR39CcTUrqaps8dJEBkFS6A/snGTTbFpY7H/7tZ5fUR/TvzpUKxMB5tAg7WcvIGG9GU
	1sbu0ydaM0Y7yLTfdzvFJrWGXQmc1IpNVaHYrwtEfmp/zlkc4SVkHKHhsMKcBt5+liuVorKRxU+
	9E44QOzZ1XNfhU562/PtCtGwn3rmxMx6+gZJm8BctG0gy/mXsuGHmdKgtacYap77DkwTPMMLBmI
	66zh3P1+zQQdkUjKYL9idiBdDQiCU3VJ2Ko+lEC1cMXezB5yq9Au5kZuRTnchygPo65oWQpBtTF
	yhOslgMcd8mM+BnHq7OpJ+kccG2qDbMUlHUaSRpw3PfjW1F07IG6LLPB+pp90NNAXqSosN8G2j4
	L9Jn6WZoFCfLbv5hoWCxGGp/IHJvC+GKvOBHX8BBhx/6Y2BkQBuxAJrEEr0Dyl3YdHbDYC6v0/Q
	XZ9aLnoDjhlPRGVUX/683R3ixhWJDgT3xToNS8bAiYuA2fjti8Y0M8sxYTnd0xw4D0yNgO6tCXU
	bold5fiMlY2OV+JleW8XJotwkhF79ZfvSejWmO+Nsg==
X-Received: by 2002:a05:600c:a10f:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd938cbd8amr19547705e9.1.1797405195892;
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm3663385f8f.49.2026.12.15.23.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] KVM: arm64: selftests: Add a couple selftests
Date: Wed, 16 Dec 2026 10:13:09 +0300
Message-Id: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMywrCMBBFf6XM2gETSAj+irhI0ts2RaJkYhFK/
 91EVy7PfZydBCVB6DLsVLAlSY/cQJ0GiovPMziNjUmftVVaGc4bC+5ThVRhZ020ZnQOBtQuz4I
 pvb+66+3H8gorYu2OvghewKH4HJce/dl6R8fxASddzgCUAAAA
X-Change-ID: 20261215-nv-selftests-865c65d88e5e
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are a couple selftests that I had promised earlier.  The
first patch is necessary to make the first selftest pass. Together
both tests take about 6 minutes to run on QEMU but they would
probably be faster on real ARM hardware.

Checkpatch really doesn't like these selftests but I'm willing to
live with that.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      KVM: arm64: nv: Make non-shareable range TLBIs UNDEF if not advertised
      KVM: arm64: selftests: Test the stage-2 TLBIs by IPA of a guest hypervisor
      KVM: arm64: selftests: Test exceptions injected with KVM_SET_VCPU_EVENTS

 arch/arm64/kvm/sys_regs.c                          |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 .../testing/selftests/kvm/arm64/nv_s2_tlbi_test.c  | 881 +++++++++++++++++++++
 .../selftests/kvm/arm64/pending_exceptions.c       | 562 +++++++++++++
 4 files changed, 1446 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nv-selftests-865c65d88e5e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

