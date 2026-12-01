Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116003;
	b=wtoBp7c0nX8Pw3cHbMsr9Vs3BeQ9xtS5VymSNDOlQC+c5RLJU4B9EgBVlAgN5TwRZlEu
	 slpqDpJwcd+XrCTt9OBdwVO6BsORDCqJ8NxCoIO6qNvppYxtKOvM9k0Fj7M3feF5YyKZy
	 IQ+/s9eYpye/M5e8lAC24sq3+FOhTJfOYMMc95xtnm7UjD/OxQmg79iyd15OS7VKD//0+
	 0HwdH1WuhTgc5QgtpOzG038ibNzl05fi0IP0Kd7P9ohOEtvZ1RgA0cb4bGxPbyVde7xCW
	 hAmLykpONLNecyAG+W3gDdPkBOyNaWD2+Fq+3x/s6GoM+WygIDLZz4QXaf++DSWVzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
	b=i1nQCrAPYOY3CNDCeRIAlpQGduWoKbdLfXOllWrkFs6JTmLTZh0JWHqQr6Pre8Qx37mS
	 V5gefHNqs3fxPX+NNcQBmIJfAdQLWSVb6SUIURWI8yjqC2mnuJXsYNurYq4y5HnusM3qI
	 N7j24LGk5ReLNxUShpRZemR/ljW0vY+gEuyW4LNoKdxeBujQglr8B33zgmUC9hQ89IqCt
	 vhqO4HSAB3hMiqpFQy+0gtABBVyHBF6xyCE/6b++kLG3jRsWANj7GNmZ0pLvrLV6b8iUT
	 ahAa1QqK1AbIGL1SoUnpLmNLG7dazn2QmXJNSFB0OBrfzRztE0/4m2iIj9/zNnTZrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMHzxgDr;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D05606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D05606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMHzxgDr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-380c28f9e35so12322326eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116002; x=1796720802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
        b=iMHzxgDrUkz2Cho3NaJojpf4pv+sF0TBiIWXIWgCOAF2qdtSevXG+vuNVs5xYU3y+q
         EN0jgkN3HGKyi82fNMS6LfSAfqTontloctmhG29vYAr8Vnga0Yx6XyeBHrX1W80HXa4P
         j96zUPku9UTv2gu96TFXZ60HDJfTP6Ua3q4rv5EOSeqGz1PuoMmFy28Phfr865p5THjO
         A4736anAKezPELP/ygzVIYXOpHUXh5aiD7SXilCLUdQwsy+e7hpXleqQTV8MmXsEX125
         N0Ex+z9jgNYM9kUPm4UqJaamTWGLeYYZnyYtijW2tSpNIh206eGIdABJ2oTm2EdAR09D
         98CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116002; x=1796720802;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
        b=Qfvkth6YxbEZY4fp4+Ij/HKthjJeiL0DE5uk+xFYJh5Ywni2eV2jMVF+MfHmaDjiVL
         56fTGEbhvA844eWsJYDw25ry5Zq64VsMa74NM//DSkYOSAQbXuUXbpsY/2Nm7/Up4OnW
         0Y3Gdyc77osJsIH7edXk9bkaknRh+f2r3gWlBsfaPkdyA3Rs7oRcUI898QcY2YSuSJXO
         wFFyNwteVo0ClreLMWM69P2u0Q8ob/SXU/26tf52kIxnCXf/scXazukr2E1q/Kz93F28
         ZIkgLp7+dxeuZzkbo6ctNojYAqszNtQwQHuFhebKUTwhSeb2Otk5lID+76R/LD2s+Vpq
         Ewwg==
X-Forwarded-Encrypted: i=1; AL+hErERoL3wJ1SmF3kRCNVtuyvCLX6+zyN4pi+vxsipo5w+ECvwkehv/pLzK4zRXErSPIUSbFqGbC852tGSOnA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mGZL5J4/EwADt3PNPAAKK8yJuN8m63fUsKEsDN2zviPMoc+CR
	3ybOAC2axTwaLlrQd5L/J5iTiMjtziFE+uBF9cfQi419pzGTMdCPo60V
X-Gm-Gg: AZFdTZd5EJjmImfY6UkQ775WBSmfoNOBmXdmQXJ/dutOJw7uVq4iJSggdL2lK6fBW8T
	SHkjBbjNEU14qBd6uDAK4mrH3C/XCjKogkLUXDqXcxiiV7vEImfH3Er3g4ZZQWCw1Dsx9RpnUU1
	CosuDfgESNgxKZDXGALwVKbf4VOKBGArYmpRHIey89zN3w2qc8/gnBayXMDFlWjxM337bLc1iD6
	VgPaYuTyQZiDc6+wgdsoOYT9xxdL6DJI/YFN2cxMxslj4NreKNUBL97DImixbNQ8hNinjTYI0TS
	IjmfKx1tiRDqiYiKy5phImMil9ipvnK3dsZwUNy9M3ieAg0zVNvkhxlxRimsQE3zmX+xgM62L7s
	NMXO6Q1mcSMzfVVV3oO0fqXXt/S9rhd/UHVhu5lnoSVl0VfmeB+HbnoYaBm3Zn8tdj6OT3YCJXJ
	Ol0cHtCPGMqa8/Js9VqTwxuMEpJ6xix2vcTzsDutr6mW0AWfFZ+FT+i4R4grGbPRX8xr9MldRFy
	+DvY74ep9GEbvmqST+DrbGDpTHlSyboKY7gFZjQCLSWiqYChifxviJQvtZ8WHhWoCiFBmkorwgd
	qxPiJmeyda5hB05I7shpnZMGQ9aI5DYw5pafbB4U3Eg=
X-Received: by 2002:a05:701b:4213:10b0:185:6c8c:d860 with SMTP id a92af1059eb24-1b5568aac8emr34877200c88.5.1796116001570;
        Tue, 01 Dec 2026 01:06:41 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm81253704c88.15.2026.12.01.01.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:41 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] KVM: selftests: Fix three leaked resources
Date: Tue,  1 Dec 2026 14:36:29 +0530
Message-ID: <20261201090632.2482795-1-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Three resource leaks found while auditing the selftests, all on paths
that run normally rather than on error paths.

Patches 1 and 2 are both /dev/sev descriptors. The first is the one that
matters: every SEV VM opens /dev/sev into vm->arch.sev_fd and nothing
ever closes it, because x86 never provided a kvm_arch_vm_release(). arm64 is the only architecture
that overrides that hook today. The second is sev_init2_tests.c opening
the device once per KVM_SEV_INIT2 ioctl and keeping none of them.

Patch 3 is unrelated to SEV: kvm_binary_stats_test.c loses the id string
when the kernel reports no stats descriptors.

Compile-tested and run on an AMD host without SEV, so patches 1 and 2
are compile-tested only - the paths they touch need an SEV-capable
machine. kvm_binary_stats_test passes 4/4 before and after patch 3. Nine
x86 selftests were run with and without patch 1, which touches the
library every x86 test links, and gave identical results:
set_memory_region_test and x86/state_test fail both ways, as this host's
kernel is older than the tree, and x86/kvm_clock_test skips.

Gokul K (3):
  KVM: selftests: Close /dev/sev when an SEV VM is released
  KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
  KVM: selftests: Free the stats id string when no stats are defined

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 1 +
 tools/testing/selftests/kvm/lib/x86/processor.c     | 6 ++++++
 tools/testing/selftests/kvm/x86/sev_init2_tests.c   | 5 ++++-
 3 files changed, 11 insertions(+), 1 deletion(-)

-- 
2.51.0


