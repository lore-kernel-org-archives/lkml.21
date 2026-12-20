Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786753;
	b=PEWoq06Ib3JVIZe3bV5Ky5FjAyyNS079V6jq5Ldjxc4FHdbnY8+67Z9AYkAZSN+hMP9+
	 xgQWNJ/j2DQAWWv5lFPwrrb0eBgEWpVDXjwpsm6bBOIb5Vwea84fxPEsW5f2cquw1QKSg
	 F0dR3HUHzPSjcjjQeAxLUfR0b8JV2t76IFmSiXjJhlgnUYPVmthoHkP1xvkUgVhrZhawT
	 Ik1FaYqw1NSGwVl8Rc0vGVs9KwQHHhalr3p8B6IkE7oEi6FynnsX5rAdjVu3EFQQ3SGct
	 TzeK1Z+NTUCouk/fp939K5fS4J1jMSDgmDXSvYHza0LR/JDTOFTKdlg8vnyE7H/HJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
	b=Dz77z/0Y4/48g62zIv5IAYQEdyn/6k6t8meWsWaKIIu1yoZf9tbtHS/XlFRQex0G66I/
	 YoLyc4q2m5rWiRszN/Sq4qvekVYnJr0FTjF7JHk9JCWHWUfvgtuMu2zELTBixuhE11Hi4
	 3Qt4mIANNoDk3njuMX33YJPVhhKOxwQ/yq0KH8xwlCDxS67+yjjHiAyXoMSN7crcL7R3M
	 M1bJOgvbB0CXRPzLf0XzeAJ0hWrgsApwdtIQN9SiwtmBPSC9A1IaXnJpoH6VeYVp6YMeX
	 gk/jb140zsn+6z2Y1cRlqtiMpRfXiEoNl7g++TcvwdkdQ8LGLv+6HjUYRZ3mNM9V1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+DEwowz;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859C0606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859C0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+DEwowz
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f19d45cf4so38587781cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786751; x=1798391551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=X+DEwowzaQYWMt0G1Mhc9eb3Kq1D/Ew+hCXuwj8PQxpM6xaVMX8MeEMvKZvRhInoRL
         y7lhsOaEkEztuxsBfDwdNxZHiSUk+Rerh5nbd9GKTw8a/WndjbbyBlgvcixXwAN3Ur3V
         gV78usC4D1cWjaY5pd/21hRU6k3Xt6AOhUDHk9BxQduJe6XsYmnDhLpHAaiziZLg4k3x
         Gtk0UHAmLnIAVxpjkYXmlg0hKP8fJDqiOuxiOr/3AvfRw7a7IRuGPUbYQ4HxaG6fPG0i
         1Muq5YK8hfVkytQ6kav2fOBOOPUByPLHI57vduCNiKSxYh1Yy/UKrAOrMLWcKF8Do4Zp
         nFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786751; x=1798391551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=fKdrjdTX1/3usnK1DTmv9+1oFGV22gblYYaR6fljjhXrtao9bopfOAn1HBLcs2bDSR
         Vry7y3aNjzzs9PWMrIyXLIiuIZZn81gGaOBmfTrEQzcJa7xgBPzj0GXuoAW6/18Zdf5u
         5Q+hpMEnlVmrLBqXeT5yolg5rg9FEiQJbS1NbEJQeCUfIXT7hosKnJFd3ZH9tcHTw5qc
         VqVqL8FgEDdsGpTf0mr0HAOBqcQWiu63HE9TkzluakHzlLfVaiFIOJDlUjz2/AYxYwYN
         WKwYi9/xgrJyEcbcQ8ilBMOANoRAVuEVWHhKTSPiTtFlk8jd90rDkoJEzrXejhfu0Zqw
         ap3Q==
X-Gm-Message-State: AB4q+uHyFzAhwm63Vh7wf0ISugVoRanW8Iojlbu1aI8WqeRywOF/viBY
	G4UmkQvMxgoPo+BmcZGYaBDXPgjLNQTpb5nrAUD/oKe3Gy4DudqvBEzu
X-Gm-Gg: AZFdTZcNspsn0B/DxG8RAPaA2qxFX7ngiszFOSjgwnsh9jfLP5m0c8aFjhmpNv7Qvfe
	6kVS/m9pJzsCttfW6nWP8jW95lM4vFTTmenXNVXf0js6E9ZlG8213qRfF9xMmitGtA1e+G9JkMD
	oiY9ybB+ygG6hyZc9fA2/XtgNDIDtt40hnZoKl+SWvUrm/hAUdll7y50IW1XxEV/kjESU5KX7C9
	tcRi5Nl+e6n9uYaE8UfGecZGPAIaMNDAqCR5GMbYK3st1k2qgqwojA/0Z9DHGgy4f667RB4Qbgz
	1CoJWzPt0VpbBE7cqQ8X2yobVsU6qT3S1dwHapTI9nxuqAc2RIgIkMgEVCJX0bCvkOQGyK7llGq
	lFu6He4DdjblZr+vTiCKL1cBSkPEdispXnQBHLTn3pMqOvLQ1iVbmjFA1uVK0PUm9POyjvgyYmB
	+ZiifEdeKxT71kRYXL534gBdWLMirkDW97JnpoIbJVDvOkKtC9ZSeFtRuXb61DhrN1N+Y9hA2sN
	Pwq77aCsC0dtYYCALzFRYR77rZeMM26rmFu1T/YLvs36NwB8d59rIq7COH3r1JvB2/VrSm4DDsJ
	EzKv/XKuS8rzcNoZ1a2nan9hz2tNdPVmIVkyXT/Go7j+sbJxPlrzCu/Akq6leBsVL2KR3xSXBqR
	yxxrlHeC+3cv4jOMhJEnYyVozBkg=
X-Received: by 2002:ac8:5981:0:b0:560:7dc1:c2ba with SMTP id d75a77b69052e-5607dc1c35bmr19687951cf.70.1797786751597;
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19463566d6.16.2026.12.20.09.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v2 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 20:12:25 +0300
Message-ID: <20261220171229.35156-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and
  compile-tested with CONFIG_KVM_AMD=y; not runtime-tested.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  Compile-tested only; not separately exercised by
  this #UD selftest.
- Patch 4 (selftest): exercises the same guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks the hardware exit info.

I don't have access to an AMD host, so independent SVM runtime testing
would be appreciated.

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault().  This lets
  handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first;
  active MMIO SPTEs reach x86_emulate_instruction(), which prepares the
  delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

v1: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
Sashiko review: https://sashiko.dev/#/patchset/20261220144818.1169-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the
  pre-existing handle_ept_misconfig() pre-check).
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it
  npf_interception() did not call svm_check_emulate_instruction()).
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).
Patches 2 and 3 both touch the SVM fast-MMIO path.  On trees carrying
01cde4eaaecaf, take patch 2 before patch 3; trees without that fast-MMIO
caller (e.g. 6.18.y) can take patch 3 independently.

Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under
QEMU/KVM on an Intel i7-8700K host; the fixed build (3d9150f70dd5) also
compiled with CONFIG_KVM_AMD=y.  For the VMX selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS,
  PROBE_RC=0

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |   8 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 186 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

-- 
2.43.0

