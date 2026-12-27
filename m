Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390882;
	b=LL58kAst7L2PV6kG1TSc6ldgMwuV/PSAY/jk69nKmEbtHUcHf3z7PW72KvNMooK0pn3P
	 WEOIL/Cw3NRFuCcuyNbdPzD1eSOBEL59+tLjig0q90nSlkdge89E8VbFj0ifLv+bCLtQw
	 tmCB6f9Jw7SU6PkKEFE+/AgaN/D42xbfJeUOtB+ZAdQ9eFUNC0BQZ6mITq4QzfKWbl9bI
	 CYgM7FHI4+tD7LZKkC253fY90NtmHOCvcCCCDOa94PhffPUbGhp9GDwH42XVD96OhtDF3
	 kme+J20+v9WrJ6a8t/qXwLNxo5En4SN25SW8fjFsL+lrRaTMHkfxWjpvkxxXK08zfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HvnkDBWjuVEAtpTKwuRv3okHvp0hdTIATy02+glm7p8=;
	b=dxVSrIvcVJWADwMXFlEcg+5+NLE3iy/sjyfzoixh1Ate5Oda3lG+GjCovRWeLBYg6Vd0
	 +wb3sUsU0qhEUcNCveQGkamOzJsAL4hDOjHJ36dL758nYlIsXSbFHUQPDp7hfIPYdi0JD
	 osSPnH75+HRGmsy640v5/HUuJ1b5nPs2PFh4kY3y1EGlWJ82QZUNYd9W34Pk25RZqAUkV
	 c5VmmsPBUgfZ+iwhVU9oi0zIKn2pJOvXfEqc/rPJxzbq2KCBSYBDWrxUmJrfReKGgj40+
	 k8mD+UuwqNNrZ/sX/XSODBa4Mjl3JFHqXvRJCHTpOa64q+yrpKvnZ7++27iwGHTwoYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4rJhyz9;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2487606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2487606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4rJhyz9
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f596345d15so23425805ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390881; x=1798995681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvnkDBWjuVEAtpTKwuRv3okHvp0hdTIATy02+glm7p8=;
        b=K4rJhyz9FmcOpSFemXujQKmhVR5v2SRsQsN7Cu2intzZcjJQBE9qjy7V4Hx6UcBZNN
         dyldzxPUO30YTZpmQRwu3sGdpGNNwgQ7mZ1PwXQ7b0nlrvtrytD5BcPmurEEx4j5ai2P
         64s2SnqIwowVRZRIBJO8EyXs97XL1eNFMzwsM6EW+7dqWwFhOEuZu3J5G/5E5bWkkfIi
         GjAASvgT5CzneJw4lwLZtacs0Nnf9E3TgJPzT3Fd+WG30YUJqnuIHVeupClCxrDFxMvC
         5X+yvhfJpl4V2PtIMSdZNEQmdmdOEMW2GsMkxEvMxkmsyf92BQGrmrEni/ro9vdzZ7bu
         3UHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390881; x=1798995681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvnkDBWjuVEAtpTKwuRv3okHvp0hdTIATy02+glm7p8=;
        b=OGohAk8C4iDPlyo9rgRBGDeI6rGHk9vMA7M6MHemvM7Dl+TLaPXHBBysofCkYFQdbj
         KmWPAZj6tiBtlQQ3/2OuY/wafFwD8tQjdl9psgu1JU6Kt744MPu8VFwEMuHlYrQVKLTS
         y7L6vhdqVS3Tl7mnBgXQ5xv1CD5Y8o/LTJ3i38QrwOl1Mw3IP8LsTKN+ggmHa18wKh7w
         ro3HEeLLkPu+STDfZTEbk1P8PDbrCE8RXLMyCQC/iTtwZZZkRacrvHxbXKV8StVYzr0R
         m78WimgbgKi3/NBAE95Lcx6Bn12IZOdvWxpxuqfawROh8Fdr/5qxBEOPKgdYt4Kk1geJ
         iDeQ==
X-Forwarded-Encrypted: i=1; AL+hErE7ynzans9F0z1A7SmWGVz0C0u1P2j4iFWdHhrPOo2vQIflb57kt+qEYHw8VNfMwKviddBe68LRtLZWCSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgapqhu4Lc+CgWxiMaksnlVnJakmXyOhEwjENJx/LG1ezsCHFp
	sZHWOZJ2QXaeK89gXzqn3Aw+Wu7/Wl/VuQSNsEV6xCtDeNa7z8/WL8UUu9+NQPui
X-Gm-Gg: AZFdTZcyS2Zg4MLCz5RSQ7BZ2z9w9aS7Gq0CukNR8zvIUkU3hmB3eNUCJI0OoDmPbX2
	w8ZIRXvlR8ZzB1KnSCg7AtpEFAlzuiBeKVSA+dOr1Q8AzPkjJsz+ochARt25AupkYgRqoHzvWKO
	5YwMroJgVVepfDtsYYmTktOYU6oQSYpZcU2dzCVTxNmAU/O35pizpEdeqE6DeKxtlK4sGxm5aBE
	7joOc7k1OsXNclrxvi4rMQoEdhQ449nVmTw/WLUv7sshQZENRqyPtQE3uNLohgpwS0pre6cE2c+
	0qOoXsiqDsOmrT/mB3uc+IrgWAqWSDAw0BbzqYQ1Fe5800KKVH8/iffLArkoZPY8hI/ZmHb2FFd
	VicvBHDR3kbrFmS/mju1I+0J5VTLbu2AKYG9HtseNVARDzgyXChGG/xAjkP62hLvov7C0+WeZC3
	SmUxdHB1RXLc0dYwk+iF9M9YaKKcfzqkyVvEUud4i8vm41al8qisMPwgyI6gEv6+rsha39hANrR
	KAGVpWdH+xSFMK9cwac4+MqsstqcCzlsJCjc0lkENRVqrGsvf+eDhivsaXOu9XVFH1xMQpHtpM/
	1S0vGwBgO3OV20DUaWOORNPEYQvXCy89BBC34kzznYTTsGOXGjZe5l3UIgeWfLax9mnf74K4skd
	wjd/4ycPxulm50Nbw5IcmZGb6zzRdAFQRO5P6puMYZrHQ+JJISzgvKqQ1EmP8os0NTw==
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr15297636a91.2.1798390880885;
        Sun, 27 Dec 2026 09:01:20 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/14] rcutorture: Fix KVM reruns and result checking
Date: Mon, 28 Dec 2026 01:00:53 +0800
Message-ID: <cover.1798390398.git.kunwu.chan@gmail.com>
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

Hi,

I asked kvm-again.sh to rerun hazptrtorture with no readers.
The guest reported SUCCESS with four.

I had added "-- initprobe hazptrtorture.shutdown_secs=91" to a
copy of qemu-cmd to see what init would get.  I reproduced this
by putting the same arguments after hazptrtorture.nreaders=4 in
kvm.sh's --bootargs.  The rerun removed the old reader count and
passed the new one to init.  That left one reader per online CPU.
Patch 6 keeps the new setting before --.

In a simulated rcuscale rerun, I left TREE.2 out of the plan and
removed its qemu-cmd.  Recheck printed the old 99th percentile for
TREE.2 (7 us) alongside the new one for TREE (2 us) and returned 0.
Patch 4 rejects the incomplete plan before starting a guest.

Patches 1-7 fix how we start and rerun tests.  Patches 8-12 fix
how we check the results.  The last two patches exercise these
paths without booting a guest.

I dropped the separate hazptr.sh from patch 11/28 of my November
series [1].  Patch 9/9 of the hazptrtorture v2 series [2] shows
how to use kvm.sh with PREEMPT.  Two checks from hazptr.sh move
here.  Patch 9 checks the guest verdict and patch 11 catches
missing console logs.

This series applies to linux-rcu/dev at 6aa8ed96a29a and does
not depend on either hazptr series.

[1] https://lore.kernel.org/r/20261104165504.2430480-12-kunwu.chan@gmail.com
[2] https://lore.kernel.org/r/20261221161123.1111643-10-kunwu.chan@gmail.com

Thanks,
Kunwu

---
On four x86-64 KVM vCPUs, I reran the same PREEMPT kernel with
both a bare and a quoted -- in the saved command.  Both guests
reported SUCCESS with zero readers and one writer.

All 197 rerun, 169 recheck, 36 writer progress and 35 NMI checks
passed with both gawk and mawk as the default awk.  CPU placement
and rcuscale percentiles use gawk explicitly.

Kunwu Chan (14):
  rcutorture: Wait for the QEMU exit status before clearing build.run
  rcutorture: Check console diagnostics after in-place reruns
  rcutorture: Propagate kvm-again batch failures
  rcutorture: Check the entire scenario list before a rerun
  rcutorture: Keep kvm-again from overwriting earlier results
  rcutorture: Keep rerun boot arguments on the kernel side of --
  rcutorture: Plan CPU affinity with gawk before starting a batch
  rcutorture: Remove the temporary directory left by parse-console.sh
  rcutorture: Require a single successful hazptrtorture verdict
  rcutorture: Collect build and console errors from each nested run
  rcutorture: Reject incomplete hazptr and rcuscale guest runs
  rcutorture: Report failures to write console diagnostics
  rcutorture: Test KVM reruns and saved QEMU commands
  rcutorture: Test KVM result checking

 .../selftests/rcutorture/bin/functions.sh     |  65 +++
 .../rcutorture/bin/kvm-again-test.sh          | 546 ++++++++++++++++++
 .../selftests/rcutorture/bin/kvm-again.sh     | 245 ++++++--
 .../rcutorture/bin/kvm-find-errors.sh         |  78 ++-
 .../rcutorture/bin/kvm-recheck-lock.sh        |   2 +-
 .../rcutorture/bin/kvm-recheck-rcu.sh         |   9 +-
 .../bin/kvm-recheck-rcuscale-ftrace.sh        |  18 +-
 .../rcutorture/bin/kvm-recheck-rcuscale.sh    |  30 +-
 .../rcutorture/bin/kvm-recheck-scf.sh         |   2 +-
 .../rcutorture/bin/kvm-recheck-test.sh        | 481 +++++++++++++++
 .../selftests/rcutorture/bin/kvm-recheck.sh   | 233 +++++++-
 .../selftests/rcutorture/bin/kvm-remote.sh    |   3 +-
 .../rcutorture/bin/kvm-test-1-run-batch.sh    |  34 +-
 .../rcutorture/bin/kvm-test-1-run-qemu.sh     |   8 +
 .../rcutorture/bin/kvm-test-1-run.sh          |   9 +
 .../selftests/rcutorture/bin/kvm-test-lib.sh  | 114 ++++
 .../selftests/rcutorture/bin/kvm-transform.sh | 234 +++++---
 tools/testing/selftests/rcutorture/bin/kvm.sh |  27 +-
 .../selftests/rcutorture/bin/parse-build.sh   |   8 +-
 .../selftests/rcutorture/bin/parse-console.sh |  78 ++-
 20 files changed, 1975 insertions(+), 249 deletions(-)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-again-test.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh
 create mode 100644 tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh


base-commit: 6aa8ed96a29a1105dd9cb62afb179d4226f92175
-- 
2.43.0

