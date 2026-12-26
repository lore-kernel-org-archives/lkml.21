Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278592;
	b=vlEhiy/l3x1BX3F6YqgGSZMcTOgcqAor8FIep6rL6tKVgnEEMQ5OoA0U7vdJUkMlfoKI
	 /rU60zn7Ki4LKoLjRV9cCa5HJRLhaF4ZVHifqDBF7P/TqdXbbj942WDQT1PycRSHsEaTw
	 RunLxlo0T0l6lnga9vKbrn6PmTrOKymxinRsGLho42V0NufapRSdvPiObVy6SNE65rzJ0
	 V8lJ92WkFoO/c8mvIs+9sGrSDKMRqVehkM+PCb70woLRMT+/PLUVWZZbAknKQPyichT8M
	 Mp8RMEuhpqXFOqdYVuDYnAHiZBmlfryDDUAFkR5HnwFkryXIRjIBXIRmwgPeSd7VMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
	b=ohg+AHx2XNVfqvrFCd7+p8p0gLw6rLE7xvTUMnoI5/vd3xykMV1/t1kOkO6ORaUWUFaM
	 1awHOFzIGufM2Mb4IjF+855JwtXaSZwoeUARbCHZGFGQHNPVHQ11BF1CX5vasedV9R+Cs
	 eKzEji54dFUy8/VP9Us3wk7QbPEqrhyBuVjKhKVv9P+fUY/ER8wlB3LkHIJBBc+cL1jJp
	 mgEJh3RFLBlBWyOMZz2CaneiUCUMwPkfvz8ZslHqTBIPftoncpGJ+hd1+QoKN4dGjXZb+
	 8V8ZyWfUlYhwRkJ+NvlVUt/u3MrO9b3jS/jkcFcRKRKwOzVLXtWtc78mGGG++jwns3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXZ9r3Zu;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDFE606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDFE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXZ9r3Zu
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5a03b2257so27174195ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278591; x=1798883391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
        b=sXZ9r3ZugIEvL+fbjvRS+8tYop5SpTPCOTWtNE5dVzVdbbEqrsnqu9o8faiCxcdGMr
         HX0H1IJyMluhhcmnLqlL8UV2zUNgOsFyqqbKzsWyqU4hbXp1RV5JTNjpqBaOm6H0YRDh
         TJDMlmjaq7KWCPGeBwq6gsXnFvkbu4kUUGFbnMnHj9haVitS+wFxFTfcyWzasByptRiD
         HwZYJzt3jT7ygrfrRrAy2M6F4pkRjRVXIMSpFX452BK6j8BMTvZ/7v421u5N1RDYLKn0
         Ssc4c9Xcb1nw8+ElG/yd7kbf30ZP3on6Y8EHdbVjVUtYVJ0XkDei6qP1/Qnu12Lw5My/
         yjDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278591; x=1798883391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
        b=VDPdN9uzYY7aoFor+S04RHlnEGVIdTtJNkQJEWmEK9GTVXfAn81qrfLQ/gPZCw1Mxl
         Vqn7ffhj/7QWbCeshFvpwDlbveC+tlScBXFg0n75HqDgkUYx8kwbo9Op96Fo1g0EpxoY
         MbYBDs92bZjpXwlLLaQz4i40Y0gsy9iStnW/OPPhbD2aev8TOx4SMV7WefeiKBcIJfnL
         zOho9l66GGy6GRFs/ok4SOTBklndiGbtcStcd1owa5swHMUTEJW1OOOYA7cUntVp5nK6
         pwFEqIBfyW34dIJRm3JmhfXTM2xMb4EA1LLnSnSaCbvBWbtlSaLVUnFzjorMjABFZvbv
         wO8Q==
X-Forwarded-Encrypted: i=1; AL+hErEOxndAJMjCVSj2Cw8xpjFJBeiGlA3BBFGF2UKw2adO9FGu60GutSHdNlVNHtZSKycVyWWUtxXMSekWPmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBcOYcEisbbQYtd25Y4zo0oXzVTQxlHI9l7Dcq4/XBUosXdveD
	TkbO4uJ8E3oxbFeGy+BpszawaDPJbSkqSUhGTagfT5BG+OuE56xEEMOg
X-Gm-Gg: AZFdTZclSWDgp3R/H81qRQXCOLeH9HdDhlmkepWo/LBO3ylApYWBHKPD6HNBs/YY2cd
	jGbmGQ4itw7W3mCPl/bfTtjs7NzhecnOrPVpnSAqYtzQnCSI+ZqWL5NgiByT7HRoW2RJqMG4QyB
	xBWwMFASjksvlLCt9xH60U10CUicinnFbiZUNI16c4r4nrm76WDAjbkbvObsf6OMw0s0lvKFeg8
	UcrGMou443LUbEBLH0gLKcinebDPLUEwMdTWNS7GofvDoN78grFjn5nrGIHOj9WiigSKb4FTeVY
	8ntMsI5wRPNolmIoAVL7ZH/vSp4uTeAdGXYljg4DtJvUo/ctnirWevW6uDKoJMphcp9XQ1q+nh8
	mZSS16aNvwGCFpKOBOsN13Bk180IRf8qgjI1bsjZ+dA2x7o/HGz8jS3VhCZvJZZ0IlCRVMKdDo3
	liKYHgNDhE/lWqTnFg5rBm2a1nglXu8OKb5Ecr39sB33N/AOkXVp9oenGU+FYm4ATEZf6ilIGfa
	CkYVC7UPXozJEGRsDMH06ujhiwHb/qjM1mxUJB1Zuyl5pcsWRcaKUtwNmFvrnWXDfq20oCcUAkB
	e7e96wylaGtyC8Ws/JIVRa9Oye42tJT/Yu0wBzLauWeEch751Hkdmu2leFmpU36sYoeh9VE3VYr
	NxZnZypQrITEPDssOJhXwDuNY9coSP0XUqWPHBLdr3iCE+mNY6BifP6hzzOsoSaAE
X-Received: by 2002:a17:903:230f:b0:2f5:740:ca4e with SMTP id d9443c01a7336-2f772383dabmr124586765ad.44.1798278591050;
        Sat, 26 Dec 2026 01:49:51 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:50 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 16/17] rcutorture: Document how to check SRCU NMI coverage
Date: Sat, 26 Dec 2026 17:48:04 +0800
Message-ID: <20261226094805.1081268-14-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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
