Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807433;
	b=G9SAgNHLy++0B09T681x7PFqYQUVyOxxofk+EZQec+HBq+5izVl9Ny1c059qftM7UtHG
	 rKGUA4V38wkLQ6gby5IZV9U3S+mEgt0v6//Zmj9kGrsnf55da/bHddoT1CqN9MO1DX5ek
	 cFYBq8RsymPhD+q4nLvB8OftKgikcZXjweMtfdrWCcf8bXjEYm6ucLlk3CnqF8V9/whX+
	 zlmky1HVl/Y2/eyVF7aqAOGriYGF71yMvGB4dDkHb3R+tBThHta5Yq577fxisL04vB5X2
	 a0G5q9+AlJk6UnBiXQ+zMwd94UExmGmnY4AXgLmKTxlhk5kSOf4faZwLhgEBEFmKzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
	b=PhA84zNQq+fhGBAkN46W7PMrFo/JLaGJbgWkvbtGf3E5zgKnqduL4da0C1WP2svohgt8
	 IBjCofzpzT9+lfqNxchUrneN0KkXLcNt6ISWWdwLVyPMJPVXMlXAhEgxkL+YwpumIOxov
	 tgb3YHLIN4nq27y1qLRINd9nzogteqNRehlWKizvulx2kwDeP8I0qGGnsRM2EUFeIL3Y/
	 45tAFN57lG4rtmaSnwI25RDiFGlhYG2faU4GWsbjg3ImsK7acFmmKQk38UBg/y368tgAF
	 Fk1h1aDF4vv6mjiXx427C/Hpf9dXFfMzknVNBmjFwJ8S08itDyZcQGjdbRwn8XV9hTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZjuDiYt;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEC0606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AEC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZjuDiYt
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so1075763c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807432; x=1797412232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
        b=uZjuDiYtvM12s+8xGY7IJlUviq2UDuZ5FYvZ1Y0tyJ749N8EULpy18DZQv1EJaCIbK
         qOwEvgdnZQJvHj+pgl18kAk3VmUs0Z7iiSceDxa71bQF4Pplh0E/Y3So29FyoM0wtQ9w
         ORE8uGo3akEiwocfgvNkF4NoiGP4wwt7XolH37WzeHGkbltm3TpJ2QDj6SVrLnfPXvDc
         J/zAugQByjpZhz3I/iVh5UQ1GAAN1CkTYdQj57wZ6IyJXGNp+7eVHrMAoso/kH49zaIG
         /PpHNHdXsKwXI7PYDOrrC3s5J8ew17Co64HdP+vTqm9xZ/G8k2iKfC4F+PQXFzhwlBef
         J3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807432; x=1797412232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
        b=qH3ao16i9f9zDeYn/9DmG2ph1bxstOEYqWMAqr/Q5TxzkaU6AtrXiDJylN9noR2/9l
         68i9zS58V9sb+SzgWSnCSZXG/uRJdQ9o85dKOs+trLe8gTlYp1DuGd9OzuLJHVu1+T98
         FGaLVC6vy2pHXhHeHvUCqLcWfUKMlrsPm/j3w3z6lxkZvhuPHtVMvtN8Tno7Ea0WtQA4
         U3jqIAHayq4MG7vkXIc3F6710dWaoi7wRsMq8Zo37OWvDxBtOI6zmG8jM4K9iMlzS3RL
         rreeQZcs/mqTMxIQ3CLdaArsbFm54EEDAhIhI1naSsHvj2uhYJIBt5BOZMy3k28X/WCv
         9MTQ==
X-Forwarded-Encrypted: i=1; AL+hErG4BGtbBZcibVd2N5NvFBP5Q5bneVVZUSQEpkOJDyIn1dTQNz0Tw6wMFaGKCbC90trl6PbP2ZdzXihJ6y8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rhEA71+r4RGuZGsFrJ/LGu5M4g+mNMAo+LnodSdCGuKR9fviL
	ygFJ7MtduGHZTEA/DeXYfduLbFkLWgEJY9BBTp8+kiDoOhNLqhr1U21q
X-Gm-Gg: AZFdTZe7I5CR4tdJBFClKBgQoZGAjhKq8vnwIT52TU4C2Dd2WnaI3Pge8nqoopMdELj
	i6gLHEWrXy4oJEpDan2615yMLcr7qeRZQ8sDfm5NzvX+heCGqhd4w4Ud7KvcfwaYHy4e3r83K6v
	se0G2GKfYXLNSDfXxOfrPLVBNBZNeQC57s6mS4FH5ZWo/nY0TgTPRAf3RtxTnAa05EyT5Pokofv
	yebOVH+OonZKf+FXydaHuIqxIVA7b32YJjGwgRPVyHy/0bYx1I8cfDSXLcpLn141byaEpz+bBeM
	zGJLofoGGAK0lXv+/7DFbjlF3hVwvxHAncwn9BY9lqF22aWQMPSdVe+CMwta8qMx3xsXqddIn8j
	GwNP6y2To68GUq+6FExY2tt/OH0chfZKZV2z035IRH+yzj1ui/kFanjkVODhaLvMjZWlEMVw8G5
	zMGp40HpbgQwqOIttOkCEyPyQDHCRUcVhILgKqAxeIh6iz/LQeN4tu0Ti1Vkw95S1faNkszdxmu
	OzWzExu/SWy1Xw7qYGyHJ7lwef4s0olEO6G5ct6WzKVhe319kOVjtJcVmTW7RF/z0ElfwxpRiSG
	pludAjEgOwlTY3lTloCXGIXeecX4vIcDIaEVQ/Tp/w==
X-Received: by 2002:a05:701b:291c:b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5fe7554cdmr1928870c88.3.1796807432455;
        Wed, 09 Dec 2026 01:10:32 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm7232662c88.3.2026.12.09.01.10.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:10:31 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] KVM: selftests: Fix resource leaks in the SEV and stats tests
Date: Wed,  9 Dec 2026 14:38:56 +0530
Message-ID: <20261209090859.205245-1-gokul02k@gmail.com>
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

Resource leaks found while auditing the selftests.

Patches 1 and 2 are both /dev/sev descriptors. The first is the one that
matters: every SEV VM opens /dev/sev into vm->arch.sev_fd and nothing
ever closes it, because x86 never provided a kvm_arch_vm_release(). arm64
is the only architecture that overrides that hook today. The second is
sev_init2_tests.c opening the device once per KVM_SEV_INIT2 ioctl and
keeping none of them.

Patch 3 is unrelated to SEV: stats_test() in kvm_binary_stats_test.c
returns early when the kernel reports no stats descriptors, without
freeing the id string or closing the stats fd.

Compile-tested and run on an AMD host without SEV, so patches 1 and 2
are compile-tested only - the paths they touch need an SEV-capable
machine. kvm_binary_stats_test passes 4/4 before and after patch 3. Nine
x86 selftests were run with and without patch 1, which touches the
library every x86 test links, and gave identical results:
set_memory_region_test and x86/state_test fail both ways, as this host's
kernel is older than the tree, and x86/kvm_clock_test skips.

Changes in v2:
- 3/3: the early return also leaked the stats fd (sashiko-bot). Jump to
  a label at the end of stats_test() instead of freeing id in place, add
  a second Fixes: for the fd, and retitle the patch to match.
- 1/3: changelog only. Dropped "mirroring arm64", which closes its fd
  without resetting it; say where sev_fd gets its -1; and note that a
  restarted SEV VM does not get /dev/sev back.
- 2/3: unchanged.
- Cover letter: dropped the claim that these are all on paths that run
  normally. Patch 3's is a sanity check.
- Rebased onto the current kvm-x86 next.

v1: https://lore.kernel.org/all/20261201090632.2482795-1-gokul02k@gmail.com/

Gokul K (3):
  KVM: selftests: Close /dev/sev when an SEV VM is released
  KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
  KVM: selftests: Clean up in stats_test() when no stats are defined

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 3 ++-
 tools/testing/selftests/kvm/lib/x86/processor.c     | 6 ++++++
 tools/testing/selftests/kvm/x86/sev_init2_tests.c   | 5 ++++-
 3 files changed, 12 insertions(+), 2 deletions(-)

-- 
2.54.0


