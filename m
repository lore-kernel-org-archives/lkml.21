Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625329;
	b=PT1PTVr+b30n5qQ1vnP9cEsjvQK+pm+BDwPxqCszLlYU8wSuumvANHgpyCW1YEYy9I/n
	 Q0qibf49Aoizc3Na3zeBquRIEJZjWO8pMFFRivYNceVfGw4wHNll/NB/oglfsuwfkGPFA
	 fiFg4uEZXiq9IkZ+JcsPluXRNfFdCyUf0HBQkGhJWjGMfXrsW5rqnybGNfPm003hVQH78
	 bQPjQPjYw+gk4Jw318JUQR46if3JGdp1kgZePNnzT09BnCbZ+RWkEyoSmlQoA4WSEmFSu
	 FkYjEvAouv+rKwI4LRpRKgap/CleA2HQFo7O0415Vgy1X79CCe11YX6liBVLEhwJkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oQ/o50HcYj1tPv8Itc7NTWjqLmgrg4EOXJoXW++5hBs=;
	b=UhmpBTNoQQaDttl6DTIwTF/tOXM31+PuNhBTt1SRhzXS8gw05Hp5Zcjfzoqvs22pgb2q
	 vbw2qXyS6/KBKTkvpcgiVsqWHqKgz/rUrJCGJFMKti/mohPVvcD/G2AWVKeWkO6rjisvr
	 9sBstdb5Xef/Wjf6KjskmPzhqu1e8BeZ6qwsLNZ8MFgXuSracWMip+KTnhK5J6rhKhRkA
	 sbtPrtXVVRH60dn8ME9AQgVyFNOANBkwfTUsn1gJHNSlYXKq0HKxZEC9IGWf4ilWPND2m
	 ewDwpWTxkLwLO89e3Mn+x29u9FW0Tk7QxmiE5oc21DfRx9P3MEX5mrDX+KuBzFOLb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OfXAUg/6";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491CB606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfXAUg/6
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso1300770eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625327; x=1797230127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQ/o50HcYj1tPv8Itc7NTWjqLmgrg4EOXJoXW++5hBs=;
        b=OfXAUg/6ch4H5cdz6ixVcDfnVg4hCs1ilcz+I9WBGsTcHHqXANTe6BO4iRqK4taf4s
         HKc+0V0EBPTaH2WCpLZP5bA7uRCGtatdIrXG4ZBoBk0VcGG6rgry3qhe9lBLoHzK9Cbt
         xI3m1EN3ejJ7Hd/IMYnVGGS1dS2KvdS0NDKB43gJ3svkNxDmWRDq1cft1iAynJVpxY3F
         F+898MtWRuxC5s3lJplJ9ma9pIuXiM7vxLY+GdMMvfqW1Acq+zFbYsojxFLY0njQJsWz
         jWAdmKUeS8HNEGnKQ9/sdXEQdGovrszKcGO9t8MoY9+k5cNEB0obdjCLHPqn8YlF9nze
         uNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625327; x=1797230127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQ/o50HcYj1tPv8Itc7NTWjqLmgrg4EOXJoXW++5hBs=;
        b=fEaSNwn8f9cD/rPjcnslGhidZ2SpnfrhYpNwtvMmO9n1iSe5tPLXodbmlgwMFVLGTZ
         d4w+pw30bEZnxArJOnriNHBhhuYR18xQ8ih8/4kpESRZFS/e/Xt6vYdDbjeZuZkNLBAx
         IPmWJX+EOhA2KfJCswVL6N6I6sSR+TekN1nzVZCSwhpRJ/VXagR7bGHx93X70hVasLyf
         K8wEEZp1LSA4Qyw46dRy0rmcPVe1NmPjVhBo0NFZBxncc/a1uS6wUi76ZPycAE0rzJlw
         QC3XFxpl221b+4YCpZlOP+BeVw97CXJWYOtWBZlMNSoV5jSgw8n8ymV3e6vm9Fdtq1F6
         CXtA==
X-Forwarded-Encrypted: i=1; AL+hErH6wov/i4zE17S3Q1NiCgV8yj8awEy0Z8CfQdLHpM8I8u3Kd3MUoZmH8c+MRSGHwSeRiBK+yEQvci1Tshw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIgvFOttQm4tJiC7Am7C8u2T2ml/BtVLpb55N+dUyaJyPVYuXF
	x5wuNVTLhwKDBAJfNW//pL2To4561CNhv01PzlDPtLEyCzFjxA370/13
X-Gm-Gg: AZFdTZf/T7amMOiNP7+RA3v5qcNNjAC2GmUdtIdLcb/b/BNtOh0gFF6QOSOSZXlVIW2
	6WTEpGKDx+0bbT/hF1/8L/vaxkky4MLzBD0EikgNIIR7mZ4MUrai7t9mUf1F49HrdO3sGxWovEk
	5mygfG+7jWDo0IBIeXde8eScONOuO+nuMuR4720wqTUS8PHU6cilbwFtLinDgrFhgdqIcZIXrrc
	DHzIAYgUEMKIwtymnrM3nFme8dYCRBzzOp+ZXUR/BepVLquKMxItogpNldxW1ZF1jNqx4UOWVQf
	xqSjCfVWLqKDQKETGjqoyUqzSW4Vz39v3F/r/s40r5tGubey/Ky35UR/rBgvh9KcCpU0DJV7to4
	kIB8xVOKYh4PlmHkQ7Lj5rwlXsFbNbh4yunQfoxaq2ceNmgWQpYZiVFfh2LBKvDmQNsc0HTc30o
	ILH0m22xnGYme9WwkfXmNKcezbysiskuAKBPYJhgqDuM2BiF6KxXcIHoDpbWW6u3/rRSM+VfYVK
	a+pjO9YA7usQfGlInHH/cAy9NUJZITd2M6IJzmbM/4vVaK3IbEF/i/fxrlqtmlIKs0zfOT9HuP1
	sGVsvD7yv1xLtQQUplCWEYGZ5d6G92/vyxOxwo++zGvVe41/ktw5NNfQ25kS6TudR/1v4GcULWy
	299USnvo=
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr9096860eec.1.1796625327264;
        Sun, 06 Dec 2026 22:35:27 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:26 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] KVM: nVMX: Add missing guest-state checks on nested VM-Enter
Date: Mon,  7 Dec 2026 06:35:19 +0000
Message-ID: <20261207063522.3605425-1-youzih27@gmail.com>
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
Content-Transfer-Encoding: 8bit

Three guest-state checks from SDM Vol. 3C (rev. 093) 29.3.1 are missing
from nested_vmx_check_guest_state().

Patch 1 adds the canonical check of the guest's IA32_S_CET. The CET
consistency checks were meant to cover it but treat S_CET like SSP. The
hardware still checks the value on VM-Enter of vmcs02, since KVM loads
it unchanged, so this only moves the failure to the consistency checks.

Patches 2 and 3 add the HLT checks: SS.DPL must be 0, and only some
events may be injected. Here the hardware cannot help, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 currently gets a successful VM-Enter where the
architecture requires a VM-Entry failure. The injected-event check is
the TODO suggested in [1]. The v3 series [2] adds other activity-state
checks to the same function, so these patches may need a trivial rebase
on top of it. A 2019 patch [3] had similar HLT checks and was not
merged.

Changes in v2:
- Patch 1: check IA32_S_CET for canonicality in
  nested_vmx_check_cet_state_common() and drop the host's separate
  check, which it makes redundant (Sashiko).
- Patch 3: check the injected event only when a nested run is pending,
  so that KVM_SET_NESTED_STATE does not reject an L2 that executed HLT
  after an injected exception (Sashiko).
- Patch 2: unchanged.

All three are compile-tested only (x86_64 defconfig with KVM_INTEL, W=1,
no warnings, each patch built on its own). No machine with VMX was
available, so none of them was run, and there are no kvm-unit-tests for
these cases yet.

v1: https://lore.kernel.org/all/20261203053449.25917-1-youzih27@gmail.com/

Assisted-by: Claude:claude-opus-5-5

[1] https://lore.kernel.org/all/atqDVkHjdJ2iF9Uv@google.com/
[2] https://lore.kernel.org/all/20261022215146.233479-1-amirmohammad.eftekhar@cispa.de/
[3] https://lore.kernel.org/all/20190819214650.41991-3-nikita.leshchenko@oracle.com/

Zihui Guo (3):
  KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
  KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
  KVM: nVMX: Check the event injected into the HLT state on nested
    VM-Enter

 arch/x86/kvm/vmx/nested.c | 52 +++++++++++++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 8 deletions(-)


base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
-- 
2.43.0

