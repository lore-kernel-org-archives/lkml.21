Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997497;
	b=qS4w9LNVx8LQKybGaVK1ihT54chMbdEJiUwolhvYguwwVypblQD4Ka41Gi2Wouq4vcJ2
	 mqzZ+mie8mHCaMPlVGtzTO2RCB9VfLEAHeYtgfCPAwrCHx7DI9VpNPN+MuTRTgr/o28F9
	 GeKOaWkKZ7A14A5wM6chzzsA4iNsU81rAC1gLYFYcahnrjGw2j0bw+PZJoczfQeS9EZXE
	 V1q2xoC3AcmSCecJxpVkBFiec0JIxT3jFDDs/mdW5TsrNlEYgmOxht6zSMKMRgQliPOV6
	 /e9wtfx/+GDF5HITbF/TX7B5nMTn8LWupF43+33V9v8euFASIaFSAYYv0tWxUCSWnyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
	b=PmQXIIDE3BSnQSDbl1bJg4u0gfmsTQoi7rArVPW/I+ctn3JKmymIfKFaI/NxC1gSkRkj
	 otOenQqfu09Go/Nikhr6jhfqggMKTzCUgCfyiXlEAAFzfW/J7wN13MS4+B8isLS2zFq47
	 qfRCESWcryrW162LrtTVwqtn4sbk9AAMb2Urbo9iO2ceBpfPG+ExrWET9Jzz9Eepa8TDZ
	 NPOjB/b+/H9/P4iul4yTsj1TbMAl+A+mmK66u7NyBwzNBXqOeUfZC1908vk+JnpgG8u4e
	 ETSZmZUpLRY/O2lOB9IT/9m74O1ctI3vwdLDrJu/YQAeX77K/EnkXwG/cH+urzzPIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vW3qis/u";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A00606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vW3qis/u
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso1670783eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997496; x=1797602296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
        b=vW3qis/uPpNZKigMBMplug6JmB9JWPh7d0Ar4qB4hsOb/YiSlxXg4yAxt1J/ZNfN5t
         L/sCs9308UN+4XBYuwup6hMJkMSJMiDks266wkKnrQvtAnl+rb8s8K9rkUwmdmXkwGyS
         2UaiZRdi9xHp5OlH1NT5uwDhKJV+Wj68HsdCBxw+jPA9lvNGiuxUUqb7GkGr8HlNA2h4
         SzOII/h9QubecQYsPqBNXPXQejcdlbymtZ62ebNEDJO21xFu3kSIxPlxMptnkoAdaKLw
         AASqjM4ZN38p5oyQJC3nR+PZa5BZcp3lTN4Rppo6czpjJuD9n7Eez0v6Eer2hIfEpaei
         H/tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997496; x=1797602296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
        b=ENh5S9nj6kUBjmT4RkyoeK7SebbCDacvlSKlw6rbbx1H0S+9dPWn0W0mzQf0fh0lK8
         Qmrg+vWzGWLnXWVG58nGkZofKNZm1one5MzVm/8gtdmdgfdwfWQQrMLDOk/gunanYm9w
         MKHDxDYoy9JpgRezg45rG5rd+CumMj9hxVnTsaJWUdqHlRFja9KSRiN1ai5J3eCxuNCX
         BX8S80oBLb7l6OGyzGkLTN6nU6gOg4aiYBirtcoxg5Um/UVSqiGtOysaLe6r61SO617d
         xdhKAMp/NqQS2SFRlUr9Bcoa8mo0Jdb9E6MIKnenepZHQWBVNZEcRLppVzmujNpV/MK+
         YDqA==
X-Forwarded-Encrypted: i=1; AL+hErEtmfaV4KBLhb5LsQE4j6BZ+ElLe7UZ4on8AI4o+vijFnvtJUVjrvei9gmErWGbLmLoXFtCTk64MjKi4H4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8Udce7XsODKzFPr9Reek9g5JON6JPBvRB54v4riQzwc/Ro183
	QYg+QWE9bsdOke7Bo/EidJQ8uAvqPTOYNgrAWFrhjxqIHXZ1Ql82PleB
X-Gm-Gg: AZFdTZdNNHKxXmq0YMXy7vqbPWzJj8GyXOSZjGpc/pGwBefNyLS7x6gdvPyzD2HBQDm
	XdfPEWV4IXrZIq3+3s7dmuWbG5WNFHxKAuvIRMqlLCH/N2KsI/G4IdeP95sADhFe7eWULGJJCcJ
	GSbuwkjw9OEN7KMD1Yxm+D+z4Le09/pygTCOeK8sH5iGeK5DnTRBYM57ZtkB4DKID8eG6Q0v9pd
	jAX1f3/5UH7uLaRSscWsvVoGWB+KsxAF4WsnAt9BcJeX/jK7+/dTn5/t3WhBEuxq++IseaQGI/I
	hVlEWoi2uezZP5gzotdGKTlo1R+3WQNx0Ep43CyAaW5sBlrizhv76wp+U8ClUZqiBzcmtVyQcq2
	y88X8X+3IF/Z59q3shf3OlbB84E+j6uy7ZOFuoX6qzemIRy2gXoofDR2meZz7z3IQClc4enRAtF
	Aqay8GZKipw1sIlcFVxLVKYFIv3vjtztO09k6gMG8FhIx0yCu9IGkBwY6gW5Iaol/9fwwizutWX
	CAgR97f39aLwXq4gcFwj21hIEwPA6msjHuuvqur9uJQQSIFe9XavDu7tFYgJDU/BDrYFHEwnS93
	kfhZ8pYivVCA/9ruWRmF2eocPuEsaPKtFavMeqayXEY6+HaCeq0LpTALS56FampM8ot6wzFjhqt
	+w103/HR85Djc4t7FZkDpOkAZyj7ausXFUMSz+rXetO0=
X-Received: by 2002:a05:7300:a2ca:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-389e3623c5dmr2469942eec.12.1796997495708;
        Fri, 11 Dec 2026 05:58:15 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:15 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 16/17] rcutorture: Document how to check SRCU NMI coverage
Date: Fri, 11 Dec 2026 21:56:29 +0800
Message-ID: <20261211135630.1294602-17-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Getting NMI coverage needs a guest PMU, and the x86 KVM example
needs the separate QEMU CPU-selection fix.  Describe how to enable
the guest PMU, run the coverage checker and confirm that a PMU-off
run reports SKIP.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Describe the too-old check in terms of rtort_pipe_count
  - Specify which -cpu option to check in qemu-cmd.

The x86 example uses the QEMU CPU-selection fix posted at
https://lore.kernel.org/all/20261128162511.3768408-1-kunwu.chan@gmail.com/

 Documentation/RCU/torture.rst | 55 +++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index 1ad5cc7938113..f2e522be74395 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -304,6 +304,61 @@ the following summary at the end of the run on a 12-CPU system::
     TREE09 ------- 752238 GPs (139.303/s) [rcu: g13075057 f0x0 ] n_max_cbs: 99011
 
 
+Checking NMI coverage
+=====================
+
+NMI-safe SRCU readers can run from the per-CPU perf-counter NMI.
+This needs a guest PMU because the test uses perf counters to
+generate NMIs.  The x86 KVM example below requires the separate
+rcutorture fix that honors an explicit QEMU CPU selection.
+Check the saved ``qemu-cmd`` to verify the effective CPU option.
+For example, an ordinary expedited SRCU run can use::
+
+    kvm.sh --configs SRCU-P --cpus 4 --duration 5m \
+        --kconfig 'CONFIG_FORCE_NEED_SRCU_NMI_SAFE=y' \
+        --qemu-args '-cpu host,pmu=on' \
+        --bootargs "rcutorture.reader_flavor=0x2 rcutorture.gp_exp=1 \
+                    rcutorture.nmi_readers=1 rcutorture.nmi_calls=1 \
+                    rcupdate.rcu_normal=0 rcupdate.rcu_normal_after_boot=0 \
+                    srcutree.convert_to_big=0" \
+        --datestamp srcu-exp-nmi-small
+
+Use ``srcutree.convert_to_big=1`` and a fresh ``--datestamp`` for BIG.
+``reader_flavor=0x2`` selects full-barrier NMI-safe readers in place
+of SRCU-P's default FAST_UPDOWN.
+The expedited updater runs in task context.
+
+In addition to the normal result checks, require actual NMI coverage::
+
+    kvm-recheck-nmi.sh \
+        tools/testing/selftests/rcutorture/res/srcu-exp-nmi-small/SRCU-P both
+
+After stopping the NMI producers and the statistics thread and draining
+callbacks, the kernel prints a final ``NMI coverage:`` record.  The checker
+requires exactly one complete record before the same flavor reports
+``End of test: SUCCESS``.  It returns 1 for failure or a missing, invalid
+or duplicate record, including when the kernel predates this record.
+
+``readers`` requires samples of protected objects, ``calls`` requires
+nonzero callback submissions and the same number of completions, and
+``both`` requires both.  All modes fail if an NMI reader samples an
+object whose ``rtort_pipe_count`` is greater than one.  The checker
+returns 0 when the
+requested coverage was observed, or 4 when the run succeeded with valid
+statistics but the requested activity was absent.  Use the normal console
+checks for general kernel diagnostics.  See NMI Reader Batch in the
+console log for close-call analysis.
+
+Observe fastpath hits separately.  To check autonomous callback
+progress, observe completion before the cleanup barrier.
+
+For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
+fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
+summary and SKIP from the coverage checker.
+Check a fresh run's QEMU arguments because ``kvm-again.sh`` reuses
+the saved ``qemu-cmd``.
+
+
 Repeated Runs
 =============
 
-- 
2.43.0

