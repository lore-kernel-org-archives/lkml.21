Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778101;
	b=A6M7np7+NrQv1cIHQyhzvEn+hOALVW9m28x+zbn0gPssvaMa7N4eSQ9sEhc18tv/1avl
	 oZFKpyxuQ2tDT8dx/jEA3XjG/K0lDnNg3+UuepLcsx096w66XSSn4BY5vCiZvwT/PC9XB
	 K16eaTIiCTUFvCg5rJoUTKmGOto2s1z3mJV8ofjOJpakdHR7y3VOZ2bNcFAANp7NiyPl/
	 ByMpNrewItb/LhQ07c2mfNFUqtS7OswiBD50WbaRKUmzle7Goen+7WXPnED0Q1Hn8TnbG
	 7TlBrdqtGVqbPpYY6Ni5gIdGBHGiuj2jZBbYo0aDTXndHvJ8RGEibZGeKao72jVlivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
	b=E3nCxRNLakvuuQDokUiDuUHeMuWuw8V1zDLnhjJxkr1Sfrt5VADQrMuZxs6+CnYIxB9P
	 bnVzBF9xFLSg42PaS9SGQ/2ntTy9sWmmXL3z4Nj5zVdorTL/ub403J8JRm7AhQGvy4Qh4
	 wM6JEoVBMqrFFyGZg02OX4Akr6f2e6FYzQCXjMild0DfK2cD6n8gilHIF7Qc8uW3Fj9sm
	 w6mQgcmYTrPUHFUcIoXDyxdmmGP2B/kMtCxJ5huE9RS1bChydxJsVmg/PBIQjnqVVPjxH
	 +GvrEeA/0pC0suYb5XyIMdOuuZvc3W7oFfs63TTH1c/nLhb3P0aYWQjf881MwIt97Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCIWC6kE;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3E8606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCIWC6kE
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c91e29ebaso482250385a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778100; x=1798382900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
        b=NCIWC6kEqlV6Vw9kZh7dCi2z6MfnyyXYcZ4vtcFWtmXjpnmwpvGYi7F97Prt+EAoju
         IYFuPIKXh0wP6vrPYyMl76iKXQpb0s65zuZH1M/Mf/hfZNGTvRwTAbrj1x81q76xdrfK
         eOXcbvckzCgT/MgRULNI0KLCywdkKqaqWqhOVvKPio3KN/+ki5CtDkmaZwuqsitiRtSd
         9ZPYqPLl25lNJn3Ei4Z3tqGqL8edGNADPm4Mm4B1l/CSTNSCJrsIX96VZGpM4k1VV41g
         D7+YoyWR90N2WPu0joIRn5ZQvz6KB1WO9k0ot4p7biyIvS/MuhiqPhxci7FqpyMU/tA+
         9Fbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778100; x=1798382900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
        b=S8vjPnJfd4gm2B6hZ9yf+wt5B+sDro4JmGUV3ONJqFldWVA8iA/CxsyTtiEcUjcS2d
         zoJCi9nh1RgDBT6Lcw1NhqGPripWV9CSXqA2h62wOqnro1GNAcWTrhcWTXnfv4QEeQBy
         DE21A+gxbIa9bH51XL9sl0Vjp+y9UCq1nCWYM5+5Lzo3b9+4XyJxxPRDdDXqM96nIX52
         HlEYeNi1mDjI+5VLK2/cfPWJ/SFyZlL0NNUX1VtcHf2nMW5l3VrhX58MTsF7t8DoSlbU
         OEAy/UBUJcZy+zm3bUmXrpu2E45I8QE2ezjeJLvuiASqvuWCJDv7zpnK2gWaUgD3SX1r
         D8Gw==
X-Gm-Message-State: AB4q+uE/eoWHD9L9/d2aDsmSNglHIsusBEqHC2VsRsy0grdJOmWvFVEC
	i6a4kM/Fw2osKhJpoqEdA/D4wF4QMYIskGg4Gr5FP17E8d/tdXcDT2/k
X-Gm-Gg: AZFdTZd7eN6ibtM1vcpO4+u+3wqjhYJx4geItuvbx7LrdtZ4a41jhZTakgmRKwpGbSd
	YDOpY6l7g3QTrxv9Iqz8+NoUTknL1Ngiw2y0G+Q4SRXB4CIQsKTxwN5YnnwcCcZb+Eq11crKCr0
	6ACry9Cadw/qyGmKyXXnAPBB6+H6QFo9iIYcvZtshVzsDq+wAa74Qy5eJ8arJtoLm0zxMhGTbxX
	mcIRZk/b+qdcGNAQzyxbUdAFXvBgIzF8AvnzGvXOWt0ZfL1I5JtjnqcNgJEhhlrrLALGqZgx0YZ
	EsyVhZPSOQRvXL4S/xHp61EDl0Muk5bwu0J80ez5k9y2qqCw4TtMKsyYcxCcknXoX3kZ2WICKXm
	HIGIssHrurdqiBHzZhoVTYEmtjLu8cT3Ay/k36FEkd+enDTPXRlO0GROTxOlEmyI38C6Ec0h6MU
	XOhPkx2bw9by6rY/kg2C+nWgHdx3P4ab7ZCByZVmAgiRNrRiGIqMSDOiXsNhWxk4Oku4zct0ymw
	1HhtOtFSuC3XxsR+LiFHkgBC46xLXIvOvmacsVTNJw62bKlsMscbQXOLZm1+snWxVysPQF1p9rS
	sVjiWX/yMkFgyrDZXZC01ZabXzHfUMDDpmW10Ec7+qpV0Lo3pPsYuRDXqVQxuDJPQAV/21g+50P
	C1vvsKoC+0RVVjw62lObFdKr3Mw==
X-Received: by 2002:a05:620a:a986:10b0:94c:9f66:c9de with SMTP id af79cd13be357-9520c22d641mr494430385a.73.1797778100355;
        Sun, 20 Dec 2026 06:48:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfee9c40sm356159685a.34.2026.12.20.06.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:20 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 17:48:13 +0300
Message-ID: <20261220144818.1169-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The report at=0D
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25F=
fHYBvVmVf6pw@mail.gmail.com/=0D
shows that a guest can make KVM_RUN loop forever when an EPT misconfig=0D
occurs while the CPU is delivering an event (e.g., the IDT lives in an=0D
MMIO page).  handle_ept_misconfig() treats any non-zero return from=0D
vmx_check_emulate_instruction() as handled and returns 1, including=0D
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the=
=0D
guest with the same event pending and takes the same exit again.=0D
=0D
Scope and validation:=0D
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host=0D
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.=0D
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()=
=0D
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and=0D
  compile-tested with CONFIG_KVM_AMD=3Dy; not runtime-tested.=0D
- Patch 3 (SVM): fix the vectoring predicate to test=0D
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero=0D
  external interrupts).  Compile-tested only; not separately exercised by=0D
  this #UD selftest.=0D
- Patch 4 (selftest): exercises the same guest on both vendors where=0D
  supported, using a five-second timeout per KVM_RUN.=0D
=0D
I don't have access to an AMD host, so independent SVM runtime testing=0D
would be appreciated.=0D
=0D
Fixes and dependencies:=0D
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the=
=0D
  pre-existing handle_ept_misconfig() pre-check).=0D
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it=0D
  npf_interception() did not call svm_check_emulate_instruction()).=0D
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).=0D
Patches 2 and 3 both touch the SVM fast-MMIO path and should be taken=0D
together (patch 2 first) on stable trees that carry 01cde4eaaecaf.=0D
=0D
Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under=0D
QEMU/KVM on an Intel i7-8700K host; the fixed build also compiled with=0D
CONFIG_KVM_AMD=3Dy.  For the VMX selftest:=0D
- unpatched kernel: KVM_RUN timed out during EPT misconfig/NPF run=0D
  (looping until interrupted), PROBE_RC=3D1=0D
- patched kernel: KVM_EXIT_INTERNAL_ERROR suberror=3D3 ndata=3D5=0D
  data[1]=3D0x31 data[3]=3D0x700000060, EPT_MISCONFIG_VECTORING_RESULT=3DPA=
SS,=0D
  PROBE_RC=3D0=0D
=0D
Nikolai Dokutovich (4):=0D
  KVM: VMX: Report event vectoring error on EPT misconfig=0D
  KVM: SVM: Report event vectoring error on NPF=0D
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring=0D
  KVM: selftests: Test EPT misconfig/NPF during event vectoring=0D
=0D
 arch/x86/kvm/svm/svm.c                        |  10 +-=0D
 arch/x86/kvm/vmx/vmx.c                        |  11 +-=0D
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +=0D
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 170 ++++++++++++++++++=0D
 4 files changed, 188 insertions(+), 4 deletions(-)=0D
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring=
_test.c=0D
=0D
-- =0D
2.43.0=0D
=0D
