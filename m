Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869554;
	b=3bL88erannwSnPX4KWbqM31cem2Y2QyT8aLkTEVrr2DYVsMhnGJqUV4oSwyD9f/9Cn3u
	 QvZJNJaD/X7hqasW4wLCPRJzDu+uRrP8Jjj9snCvs/sZX+OMrW6GQopG2W4OP8WgL350v
	 /jnRAXbTfeVCc9Ld35IBgqiCo1IP4fB83rmXcF7ODK1FVo7PlJi94pfrPU22F3yNDI3JO
	 SwYzYRieljKDUR5qHmTDY7hM/67NAV/p85YOQc0v1shCFeQ2YdtRcSj4UMiyLxSs3ezrW
	 N57x0iazu3fJ4J0SfwL5/LyHCZvrj70F1NDDAvLO8XcJ/2KmPRnCTLkFc7dOpCw67mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e1gZu4DIkWLoBVkZWr5/MwCBDgFnmb0KrrWGE4wa7ZM=;
	b=EV1s18TPiJHse/D1dPka4BAOM/aIy87w0F8Jyxv6lVxHfncZMvfTAYiqT3ol5hN2IWHs
	 cucKhmMGMB+EnOSYy2LLbpsOF321siYNU8mZZkbZ7utrAZTBzplC9yc/nIeWWTMY2oxuF
	 UPK2iv9R0F2M9NhHiP1zSevKiRy89OVI7Fxl+2YV/74JboieCmqmCD1/sWnTRs4oFUqrr
	 THj0mgNTRrUBnkIJPqYngeklDIiiFWf2HnmKzRaYwEZz9fZye+af8i2K+GiLjP5Xorv5A
	 oti5eqDxBM5RWICDtl/LHs+dmVvT7iFuyK4IwwGBFJcTxGe/G80BrYPNk8bvN9C/dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGIoco1B;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A553606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A553606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGIoco1B
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso183755b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869553; x=1798474353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1gZu4DIkWLoBVkZWr5/MwCBDgFnmb0KrrWGE4wa7ZM=;
        b=sGIoco1BVI/zMQrqEqPXeHc1vBROpARdX75TyvIYZJpu+iMUJWwvsReYdBYbtKW4ek
         iQ/iQbs2FE3EvpWMB5z+x4q/pcTLZq9V++38x9J3GXFhSlX6TjCBuxzBEu1vFlLXXdjU
         c/IX71EJe8hBTD4EOGUD/KD0ipo4QqBIQvo6jICwLmjO1qQZXyzYxYqkxiRlzpI9unV2
         PjnAKafQSNxuU8cB88GXh/WzWXvphfamXFysRETf17jGAQVsG0u0KQtLfgCtRWofVjNW
         B2zlzbBfnG+NRIhxLQcmWyu7Up9bXc5Ujkt2TPl8LDLsKwxHy/5p4oYR1puAjgIyFQCS
         UScw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869553; x=1798474353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1gZu4DIkWLoBVkZWr5/MwCBDgFnmb0KrrWGE4wa7ZM=;
        b=YwLOMtq8Vtwid0wGnMva9a/NOdAG2wOxrWbrAhvtX7XNCmWGfhUdUDxdpmcDmQEJz6
         vnprnyhL6pFiKIszYVq6Zxhx4ypkHVCAQy5PAVWYerv4xhhR5/eXOv7piherzDppYWZR
         ctsmNjkwshnmM3Io0WN7wkKMQXSO7R//Xv0PMRXoRNe1ue2mh3NDu8S5vwV9wAnrC7Pr
         tWPK16jOlxgDtFQN/rUUJYxwXVp2DcKKUQmTHuaibULeWc9ydAtNy+f3mdlzDYuTU4IH
         oOSLh1kYO1FM98yUW+TtXxEqwj8cbACu2Dhz+dMpb7vtHcaSRTe9qE969KHXylaqeJtZ
         gmKQ==
X-Forwarded-Encrypted: i=1; AL+hErFI3N6PAFDRHxblAu2//HDcCh51q6XRfny1sOTgaYeyypd9PJMl85vzq1AMAn+/fwBapjmTiihDyp+3t3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBfH4QUYdQSC4QI8QwbEZ5kE4IxvAzgZBfK+8nGDqida/wgP2G
	L07KrvGyA0oLrPMNiV9fdmOxIICIVrl/Xds5kVwJjekQclp46IhMBWH8
X-Gm-Gg: AZFdTZdiR+fv5anQULSdzGvbjbMjEEI08xohg0z/3matLXZzq+lFrcKmad1X18zwEEZ
	XQOQZjDhP6u9bDqBWmTM8n+HqP7iuEz1w4O35oGerSAzTGcd9uXLazlKf7YUB1nhW1Bsa+KHxV3
	ek/wFm00AGpjx1IqT6sqmvFgIfCsBjwgNNK0qAK70AQ+MZg3HjTuRx3rO6gNloatqN0bjg7fCp7
	j8cgAfN1aFLSWx7sksDNQrib6jsMG2MAAURlJxVJ6LgrVPgwQqmKwBUg0S3kNjbVX89weaR2oVT
	tY39/64KnMwxD1OOoBTJ+olvmFNwpRfSigOq1SqM1Qvp+P8oCS51aO4IOX053CWYiM5gb23Ep6V
	lEAaQla4X/5nbl0RIyuxXsdnTHHS6dQGNp+J3Ro+9vpF9mP5JJsAfIoxHspLC+RjYzZVhtpImJm
	gIHulXFFjPT+nxSl9xJN6RVhl3zHCP1Pr8jdX187p2jwNbXBwLptALxApzh1EHZi2BFyjRUbjTe
	OodRB6pEqLipIGYsJaRfIs8QvFRe/WFKSu6yoTvqVycLAjXC5nHvxvy+lpWq9VI0S4QWRfVrBYG
	Pz4NAsNpmfxK8fkT1yWahvjCqY+Xh5tLtETP981OyJgUVgRuKgkUxZN8araOqoJgiD06WL8BlIV
	Bk2ks7fAkM86yAH/+OOm13CFwVYnaTbZHDfYleejP3neESPvql0BQpv1o/PuNPp7UOv1E1tUyFO
	69h3xFgJhefk/Fzuv4Q//TMRhEU0lRfmLYzq8q+/U4DD97L7g2nTicIFYtrg+bjw==
X-Received: by 2002:a05:6a00:1bca:b0:8f2:3c88:5bbd with SMTP id d2e1a72fcca58-8f26fc02556mr234188b3a.11.1797869552586;
        Mon, 21 Dec 2026 08:12:32 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:32 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 9/9] rcutorture: Document directed hazptrtorture runs with PREEMPT
Date: Tue, 22 Dec 2026 00:11:23 +0800
Message-ID: <20261221161123.1111643-10-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

The nreaders documentation says that zero starts one reader.
In fact, hazptr_torture_init() uses nonnegative counts directly,
so nreaders=0 gives a writer-only test with the default writer
setting.  Also, torture.sh accepts --configs-hazptr but omits it
from the usage message.

Correct both descriptions and show how to use --bootargs and
--kconfig with PREEMPT to vary reader counts, CPU limits and
overflow settings.  Enable lockdep in the heap example to check
locking on the overflow lists.  Show how to verify that all
deferred releases were drained.

I ran the zero- and four-reader tests and both forced-overflow
tests on four x86-64 KVM vCPUs with a minimal base configuration.
All four passed.  The heap test drained all 4,709,086 deferred
releases in 45 seconds.

Fixes: 97d95addfa6b ("doc: Add hazptrtorture module parameters")
Fixes: 7fc7696336e9 ("torture.sh: Add hazptr torturing")
Link: https://lore.kernel.org/r/3433f88a-027a-4f70-be5b-2c35f9318fd4@paulmck-laptop
Link: https://lore.kernel.org/r/381033ae-d65e-44de-bbe7-69f707405f40@paulmck-laptop
Link: https://lore.kernel.org/r/83463788-5e18-4932-99c9-4cbf4148a213@paulmck-laptop
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/RCU/torture.rst                 | 80 +++++++++++++++++++
 .../admin-guide/kernel-parameters.txt         |  4 +-
 .../selftests/rcutorture/bin/torture.sh       |  1 +
 3 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index f2e522be7439..66bff92e9c77 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -304,6 +304,86 @@ the following summary at the end of the run on a 12-CPU system::
     TREE09 ------- 752238 GPs (139.303/s) [rcu: g13075057 f0x0 ] n_max_cbs: 99011
 
 
+Directed hazard-pointer tests
+=============================
+
+Run these commands from the kernel source directory with GNU awk
+available as ``awk``. The examples use these two variables.
+
+.. code-block:: sh
+
+    kvm=tools/testing/selftests/rcutorture/bin/kvm.sh
+    stack=hazptrtorture.torture_type=hazptr-stack
+
+The default run uses the scenarios in the hazptr ``CFLIST``.
+``torture.sh`` also includes hazptr and accepts ``--configs-hazptr``.
+
+.. code-block:: sh
+
+    "$kvm" --torture hazptr
+
+For directed runs, reuse ``PREEMPT`` and select the workload with
+boot arguments. The zero-reader case exercises writer synchronization
+on its own. With four readers, readers acquire published objects while
+the writer replaces them and waits for hazard pointers to the old
+objects to clear.
+
+.. code-block:: sh
+
+    (
+        for readers in 0 4; do
+            "$kvm" --torture hazptr --configs PREEMPT --cpus 4 --duration 45s \
+                --bootargs "$stack hazptrtorture.nreaders=$readers" || exit $?
+        done
+    )
+
+To force hazard-pointer acquisition into the overflow list, use
+``CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH``.
+
+.. code-block:: sh
+
+    "$kvm" --torture hazptr --configs PREEMPT --cpus 4 --duration 45s \
+        --kconfig CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH=y \
+        --bootargs "$stack hazptrtorture.nreaders=4"
+
+Enable lockdep to check locking as readers add and remove backup
+slots and the writer scans the overflow lists. Override both lockdep
+options disabled by the ``PREEMPT`` fragment. Use the default heap
+context to exercise deferred releases.
+
+.. code-block:: sh
+
+    lockdep="CONFIG_DEBUG_LOCK_ALLOC=y CONFIG_PROVE_LOCKING=y"
+    "$kvm" --torture hazptr --configs PREEMPT --cpus 4 --duration 45s \
+        --kconfig "CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH=y $lockdep" \
+        --bootargs "hazptrtorture.nreaders=4 hazptrtorture.defer_modulus=7"
+
+Check the guest kernel's ``.config`` for the requested options. In
+``console.log``, look for ``End of test: SUCCESS`` and verify the test
+name, ``nreaders`` and ``nwriters`` on that line.
+
+In the final statistics for the heap example,
+``reldefer`` and ``relundefer`` should be equal and nonzero. A test
+with a writer must complete at least one synchronization. If readers
+are also enabled, the final ``Reader Pipe`` histogram must contain at
+least one sample across all readers. A sample in bucket zero counts.
+
+For a larger guest, set both the CPU budget and the kernel's
+``CONFIG_NR_CPUS`` limit. This example requests 128 CPUs. Set
+``cpus=256`` on a host with sufficient CPUs to try 256.
+
+.. code-block:: sh
+
+    cpus=128
+    "$kvm" --torture hazptr --configs PREEMPT --cpus "$cpus" --duration 45s \
+        --kconfig "CONFIG_NR_CPUS=$cpus" \
+        --bootargs "$stack"
+
+For local tests, the runner caps the CPU budget at the host's online
+CPU count. Check the ``-smp`` value in ``qemu-cmd`` and the number of
+CPUs brought online in ``console.log``.
+
+
 Checking NMI coverage
 =====================
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index f01be1394eef..26264347c121 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1991,8 +1991,8 @@ Kernel parameters
 	hazptrtorture.nreaders= [KNL]
 			Number of hazard-pointer reader kthreads, each
 			of which repeatedly acquires and releases hazard
-			pointers.  If the value is zero, one reader
-			is spawned.  If the value is less than zero,
+			pointers.  If the value is zero, no reader
+			kthreads are spawned.  If the value is less than zero,
 			the absolute value is multiplied by the number
 			of online CPUs at initialization time.
 
diff --git a/tools/testing/selftests/rcutorture/bin/torture.sh b/tools/testing/selftests/rcutorture/bin/torture.sh
index 0498fce14ccd..2a92bd6c91ac 100755
--- a/tools/testing/selftests/rcutorture/bin/torture.sh
+++ b/tools/testing/selftests/rcutorture/bin/torture.sh
@@ -86,6 +86,7 @@ function doyesno () {
 usage () {
 	echo "Usage: $scriptname optional arguments:"
 	echo "       --compress-concurrency concurrency"
+	echo "       --configs-hazptr \"config-file list w/ repeat factor (2*PREEMPT)\""
 	echo "       --configs-rcutorture \"config-file list w/ repeat factor (3*TINY01)\""
 	echo "       --configs-locktorture \"config-file list w/ repeat factor (10*LOCK01)\""
 	echo "       --configs-scftorture \"config-file list w/ repeat factor (2*CFLIST)\""
-- 
2.43.0

