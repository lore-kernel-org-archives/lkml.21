Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795480;
	b=NmbjlAV5428OZGG1JA7OU3kcqrNPUMr9k27H1OF/T4jwXZVmpiiKN6QrtnmoAHiK1J+Q
	 hFkjplvmctnQPxPcvdsAnpRspIpB3rsz4XPrJ40EO3XcrM4Qr+/HmBLP1xXCIXNU8IU6D
	 3BzJwUga9u93+yYKU5eqVcaJHS4OGzJqUtxa+7Svb39UsLBM4ZmZWmG1bcIG3WQeYaZxY
	 acQ4qxrhLq6NAFMZrgIZl9/hZil0pjgwy+cUbZq4fUseKRlM4KIsLQso3nkSZIAWY/F72
	 dYtcpYRYNKQ/OCj6DzVFZ+2A8GxY08+ya5tDymp9lPxa9XVqI3N6YAI4SXp+dBpXmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hDrcMIW4dZEDlRFmTztZ1HnWAv7aiH0rQJgCwMPDFhM=;
	b=beSY5EHaqvNjvTLwl1EI5PqJTZ2xk5qCA3Og3f2gzr1HWEP6IWPlHKhqLDxmDXUNvr5m
	 MowcU77ZZKZgQtRW7s5qiGj/39Jk+ec/mwbM2aHQdigQ1MXHsZoDsQyDKYD5ojTE7XRoe
	 TtQlygooIGIanaDJSeKzchI5bUF5UOVxLFb/XInSQX8cxn9m9j5JIEmFBXKhQULjRzTwM
	 zNItf8EYB/BOimAwUm45d8j7JUiJx9kRQYCk/S6yVKAzxrBreRR8IpIPSgN3TKlDl7RRH
	 HXi4MK1xmYt7ITadVAlS4iJ4OYXi3jBrVu2EwLg3AUNvCn0M8D3DAwugkWLK6HPn2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAQkPZU1;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5183F606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5183F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAQkPZU1
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681da5a9799so222408d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795479; x=1798400279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hDrcMIW4dZEDlRFmTztZ1HnWAv7aiH0rQJgCwMPDFhM=;
        b=KAQkPZU1YVulJCiPEfk0eoDtKew9Y5kmVJ5BdZU3cvAU2QAQL3YlD/jqpqcSbKuRqZ
         x9mcJ1/VTwHqDGP6rEQjoXigbfWKHITuZwyb/8Ginz+LBZBO80Xr/JFaoS/igMQ5SuX8
         UDE8vxIimWt41Ugp60Gjei0LDUIzzfbiyiikJqxkLkjU4CGRIkU3EsYxh27vI4pTqSF5
         amQl4bbHB8c10y2v9v1tYLNypZeFEo2HwZlKl7/0k58Q0gofbK0OE2+RvJXr2Ac/s7Ws
         uz3nyZEmbwHprXTcCZBt0xDUdxnzr69yOry7uhaNXB93mNuhUoWX3/uliYTLKXK8H9BX
         p/xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795479; x=1798400279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hDrcMIW4dZEDlRFmTztZ1HnWAv7aiH0rQJgCwMPDFhM=;
        b=sWxeevBCOu9JcC6w0WVpeQ9znzfTyd0mpC5dC5eWvogBNwbuC18DdBb2FlcLI9Uk6g
         VfY74eZFnZ/taZtkbEwfsbfya5yIpYqejRHR9cyk+OZ58bsaus90kU9oU58UAHuUUp+I
         y862v6Ifw5xH8xsoO4dDnGqngdbTQSrUCUtJjw76wGPOeqGR/hSij8WpsEcKrqHTH+ZV
         KUKbTcvl25VYoD4u/LLhu9X6JoMnmqrAna8Q9kNsEetBa8bb7bzfSHGfQ0CNRC5/EF4X
         StL8VsQadXzYZfddBz4WM67ivFUGR/lyZ+OptMiPKdE17CMg3eWDnStFSjOUH3LLSawq
         GKDA==
X-Forwarded-Encrypted: i=1; AL+hErFOAPZZREeEkZOn/KFtJb7ghZlbL8idsxzRLEviBoz97HCcOnXyCwjsWFUyGJUVC8P8bMS/T7jo83vSlAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPfnowV18kilnmC4YjP4qstA24duAVL/haFtZ/f7+sIV3Cu2aY
	YrECVDHrYvgcQWVGwOmu+4NGqkBub40PTZngwvNNPEM7J6Y32CaWZ4I=
X-Gm-Gg: AZFdTZfC6iXck/V44VkU1MbhYkxVJbJRgyaIkWYi0p4kt57+jMxTvJEiWn2Fswy0BL8
	oDEkUsTy+ykGw9GTi6iDgHkRfgYZRznYaTimhWUK3Xhk3HnSO3OVRnCJRqvRN+kv2hzz4LbmzQ5
	n3xHrnDmBZ61ezlalM580XRRYmhcFEdSVFkm1N87P63mAldbifTIjNd026y6peWiJbVPFBTL8cx
	9hWdeXajONAKOXS0bwudJq9o3sTBzC4fGhKWBI6RGu4FY/up/olmaWlvz9Q6KzVh1NByw1r7wRT
	Q/RalWVQ0ZW39w24DgoLCHvOTqPNQKkSRBylmK42ArwO2UXL2+iSaYDFwt5taNuW3TbJy/onq/z
	/H4vtRnzv5UYI+SlU4cFyEcPmFvi057WTWx80xe4XP2ho+cV0TCPs++59W4vbheVMtc54ZX0bXt
	qsYf3zXHzX0KoYiB45OgHMFdAj7i+Xdo4zL1HT18WWb9WNCXdzHVamzc91DV20EcAJhHVmZz83O
	2ExoXra5ctN9c3IzUPLS0xvNQ5SPwmyqeNyOgT/HeS+BNRSQRoZShiMrsnLPLF6V/ThHftPs7zI
	35N285RARbFhE/0k5G/9KTECN9vfrVpZm/vf+aBRIxeNi12dvQqV6CvUhyeMl2WfZULwgyuvYK+
	LLk/oSmNRMSE5vsBz1Q==
X-Received: by 2002:a05:690e:1c1f:b0:680:5afc:4622 with SMTP id 956f58d0204a3-681d9e11203mr2007382d50.40.1797795479080;
        Sun, 20 Dec 2026 11:37:59 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:58 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 8/9] mm/damon/sysfs: arm and disarm hw_sample perf producers
Date: Sun, 20 Dec 2026 11:37:32 -0800
Message-ID: <20261220193733.65292-9-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

This patch connects staged perf_event configuration
to live sampling under reports/producers/<P>/.

Users select and control the producer through sysfs:
- report_type=hw_sample selects a perf producer
- producer_state=on arms it, off disarms it
- filter_report_type=hw_sample selects the reports
  for report_made probes

Arming validates the staged config, opens perf
events and starts sampling. While a producer is
enabled, perf_event config and report_type changes
are rejected with -EBUSY. Arming always requires
kernel and per-CPU perf permission; exclude_kernel
does not relax it. Resize is rejected while a
hw_sample producer is armed, so users disarm it
before removing it; resize discards an enabled
user_report producer. Contended guarded sysfs
access returns -EBUSY.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 170 +++++++++++++++---
 Documentation/mm/damon/design.rst             |   5 +
 mm/damon/sysfs.c                              |  59 +++++-
 3 files changed, 204 insertions(+), 30 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 99d49826234e..c1cb14754860 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -240,12 +240,12 @@ Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
 		reports that this filter is working for.  Reads and writes
 		can return -EBUSY on damon_sysfs_lock contention; they do
-		not wait for the lock.  Only 'user_report' is accepted;
-		other values return -EINVAL.  There is no default:
-		reading before writing, or committing a
-		'report_made' filter without setting this file,
-		fails with -EINVAL.  Staged filter values take
-		effect when the context is committed by turning
+		not wait for the lock.  Only 'user_report' and
+		'hw_sample' are accepted; other values return -EINVAL.
+		There is no default: reading before writing, or
+		committing a 'report_made' filter without setting
+		this file, fails with -EINVAL.  Staged filter
+		values take effect at context commit, by turning
 		the kdamond on or writing commit to state.
 
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
@@ -742,7 +742,20 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
-		named '0' to 'N-1' under the 'producers/' directory.
+		named '0' to 'N-1' under the 'producers/' directory.  Every
+		write recreates all producer directories, including when
+		growing the count: staged perf_event configuration is
+		discarded and each recreated directory gets a new
+		producer_id.  An enabled 'user_report' producer is
+		also discarded by the resize; only armed 'hw_sample'
+		producers block it.  Reads and writes return -EBUSY on
+		damon_sysfs_lock contention, and writes also while any
+		hardware sample producer is armed; they do not wait for
+		the lock.  Disarm
+		hardware sample producers before resizing.  If directory
+		creation fails after the old directories are removed,
+		all producer directories are removed and nr_producers
+		reads 0.  Retry the write to recreate them.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
 Date:		Dec 2026
@@ -755,21 +768,46 @@ What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing to and reading from this file sets and gets the type of
-		the reports the producer will generate and submit.
-		Writes can return -EBUSY on damon_sysfs_lock
-		contention; they do not wait for the lock.
+		the reports the producer will generate and submit ('user_report'
+		or 'hw_sample').  The default is 'user_report', and
+		addr_start/addr_end default to 0.  Writes return
+		-EBUSY while the producer is on or on
+		damon_sysfs_lock contention; they do not wait for
+		the lock.  Unknown names return -EINVAL.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
-Description:	A file for requesting actions including enablement and
-		disablement of the producer, plus 'submit' for
-		'user_report'.  Writing 'submit' submits one
-		'user_report' report with the staged
-		addr_start/addr_end range.  It returns -EINVAL when
-		the producer is off or its report_type is not
-		'user_report', and -EBUSY when the report queue lock
-		is contended; the report is not queued in either
+Description:	A file for requesting actions including enablement ('on') and
+		disablement ('off') of the producer, plus 'submit' for
+		'user_report'.  For 'hw_sample', writing 'on' arms the staged
+		perf_event configuration and 'off' disarms and
+		drains it.  Arming can return -EOPNOTSUPP (when
+		CONFIG_DAMON_PERF_SOURCE is disabled, or no CPU
+		accepts the event as supported), -EINVAL (invalid
+		staged combination, or any CPU rejects it as
+		invalid when no CPU accepts), -EPERM or -EACCES
+		(perf permission or
+		security policy), -ENOENT (unknown PMU type or
+		filter-rejected CPUs), -ENODEV, -ENOMEM, -EBUSY
+		(already enabled, an exclusive perf event, or lock
+		contention), or another perf/PMU error passed
+		through unchanged.  Arming succeeds only if at
+		least one CPU accepts the event; otherwise it
+		fails with the rejection error.
+		See the perf_event entry below for which errors
+		skip a CPU and which abort arming.  DAMON's local
+		staged-value checks run before the perf permission
+		checks when perf sampling is configured in;
+		PMU-specific rejection can still occur after the
+		permission checks.  Writing 'on'
+		to an already enabled 'hw_sample' producer
+		returns -EBUSY; for 'user_report', it succeeds.
+		Writing 'submit' submits one 'user_report' report with
+		the staged addr_start/addr_end range.  It returns
+		-EINVAL when the producer is off or its report_type is
+		not 'user_report', and -EBUSY when the report queue
+		lock is contended; the report is not queued in either
 		case and the write is not retried.  Unknown actions
 		return -EINVAL.  Writes can also return -EBUSY on
 		damon_sysfs_lock contention; they do not wait for the
@@ -805,24 +843,98 @@ Description:	Perf event attributes staged for an 'hw_sample' report
 		with type hardware (0) or hw_cache (3), config[63:32] is
 		the PMU type ID (see
 		/sys/bus/event_source/devices/<pmu>/type) and config[31:0]
-		is the event encoding (for hw_cache, the
-		cache/op/result encoding); PMU type 0 means raw.  Alternatively,
+		is the event ID; PMU type 0 means raw.  Alternatively,
 		stage the PMU type ID directly in type.  config1 and
 		config2 are passed to perf unchecked.
 
-		Staging rejects unknown names and values that do not fit
-		the field width, but does not validate the staged
+		Staging rejects unknown names with -EINVAL and
+		values that do not fit the field width with
+		-ERANGE, but does not validate the staged
 		combination; semantic validation happens when the
 		producer is armed.
 
+		Arming validates freq, exclude_kernel, exclude_hv and
+		single_instance as 0 or 1, and precise_ip as 0 through 3.
+		With freq=0, sample_period_events must be at least 1000
+		and less than 2^63, counting occurrences of the selected
+		event.  With freq=1, sample_freq must be nonzero and no
+		greater than /proc/sys/kernel/perf_event_max_sample_rate,
+		in samples per second.
+		The unused period or frequency field is ignored, so the
+		zero defaults require a valid period or frequency.  Only
+		page-fault events can be armed with type software.  PMU
+		and perf restrictions can reject valid staged values.
+		Without CONFIG_DAMON_PERF_SOURCE, arming returns
+		-EOPNOTSUPP.  Arming always requires kernel and
+		per-CPU profiling permission, as checked by
+		perf_allow_kernel() and perf_allow_cpu() and
+		governed by perf_event_paranoid, CAP_PERFMON and
+		security policy.  exclude_kernel=1 only excludes
+		kernel contexts from sampling; it does not relax
+		either permission check.
+
+		Each sample requires a physical address.  Set
+		single_instance to 1 for one counter or 0 for per-CPU
+		counters; period or frequency applies to each counter.
+		Zero wakeup_events arms with wakeup_events=1 and
+		watermark=0; nonzero is passed to perf as requested.
+		It can affect PMU behavior, but does not set DAMON's
+		drain cadence.  Opening skips CPUs rejecting the event
+		with -ENOENT, -ENODEV, -EINVAL or -EOPNOTSUPP,
+		including scoped or redirected events in per-CPU
+		mode, so per-CPU coverage can be partial; use
+		single_instance=1 for system-wide PMUs, which
+		stops at the first accepting CPU.  Among those
+		skip errors, if no CPU accepts the event, arming
+		reports -EINVAL if any CPU rejected it as
+		invalid, otherwise -EOPNOTSUPP if any rejected
+		it as unsupported, otherwise the last rejection,
+		such as -ENOENT for an unknown PMU type or
+		filter-rejected CPUs, or -ENODEV when no CPU is
+		online.  Any other error aborts arming
+		immediately, even after some CPUs accepted, and
+		rolls back events already opened: -EPERM or
+		-EACCES from perf permission or security policy,
+		-ENOMEM, -EBUSY for an exclusive event, a CPU
+		hotplug registration error, or any other
+		perf/PMU error passed through unchanged.
+
+		In per-CPU mode, events open and release with CPU
+		hotplug.  Reopening uses the arming write's credentials;
+		if perf policy has tightened, it can fail and leave the
+		CPU uncovered, as cpus_armed shows.  Use
+		single_instance=1 only for scoped, system-wide events;
+		this is not validated, and an ordinary per-CPU event
+		then covers only one CPU, as cpus_armed shows.
+		Single-instance mode opens one event on the first
+		accepting CPU; if it goes
+		offline and perf/PMU migration is unsupported, sampling
+		stops with cpus_armed=0 until disarm and re-arm, with no
+		reopen on CPU online.  Rings cover all possible CPUs, so
+		an overflow on another CPU is still queued.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/stats/{submit_ok,submit_busy,submit_inval,no_addr,ring_dropped,ring_hwm_max,cpus_armed}
 Date:		Dec 2026
 Contact:	SJ Park <sj@kernel.org>
-Description:	Read-only unsigned 64-bit statistics for the
-		producer's perf event.
-		Reads return zero while the producer is off, and can
-		return -EBUSY on lock contention; they do not
-		wait for the lock.
+Description:	Read-only statistics for the producer's perf event.
+		Counters are unsigned 64-bit except cpus_armed:
+		counts of successful submissions, submissions
+		dropped on a busy report queue, and invalid
+		submissions,
+		samples without a usable physical address (no address, a
+		zero address, or an address greater than
+		U64_MAX - PAGE_SIZE), and entries
+		dropped because a ring was full or its writer was busy
+		with a nested overflow.  ring_hwm_max is the maximum
+		observed occupancy of any ring.  cpus_armed counts
+		attached perf events in inactive or active state.  These are live
+		statistics for the current armed instance: disarming
+		discards them, reads while off return zero, and
+		cumulative counts and the high water mark restart for
+		each arm.  Reads can return -EBUSY on lock
+		contention, including while CPU hotplug
+		reconciliation opens or releases perf events; they
+		do not wait for the lock.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
 Date:		Nov 2026
@@ -830,7 +942,9 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	Writing an integer to and reading from this file sets and gets
 		the start address of the report to manually generate and
 		submit, depending on the type of the report producer.  Note
-		that the start address is inclusive. Reads and writes are
+		that the start address is inclusive.  The value is stored
+		regardless of report type but ignored for 'hw_sample', whose
+		reports carry the sampled page range. Reads and writes are
 		serialized with report submission and can return -EBUSY on
 		lock contention. Updating the two address files is not an
 		atomic operation; users must coordinate multi-file updates
diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 7c3fcd094d39..cce27576ecc7 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -468,6 +468,11 @@ Below report types are supported.
   address range of the memory to report for.  This type of report is not
   automatically generated and submitted to DAMON.  The user should manually
   generate and submit each report using the interface.
+- ``hw_sample``: Hardware-sampled memory access report.  Its range uses
+  physical byte addresses, and a report can carry an optional producer
+  ID.  Reports carry no access size, CPU, thread ID, or store flag.  A
+  physical address probe can match recent overlapping reports,
+  optionally restricted to a specific producer ID.
 
 The data attribute probe supports the reports.  The probes can be configured to
 hit for a given memory region if a specific type of valid reports that are
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 8699e2a45a02..0d4e82421d0b 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -1193,6 +1193,10 @@ damon_sysfs_report_type_names[] = {
 		.type = DAMON_REPORT_TYPE_USER_REPORT,
 		.name = "user_report",
 	},
+	{
+		.type = DAMON_REPORT_TYPE_HW_SAMPLE,
+		.name = "hw_sample",
+	},
 };
 
 static ssize_t filter_report_type_show(struct kobject *kobj,
@@ -3564,6 +3568,10 @@ static ssize_t report_type_store(struct kobject *kobj,
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
+	if (producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
@@ -3600,8 +3608,23 @@ static ssize_t producer_state_store(struct kobject *kobj,
 		return -EBUSY;
 
 	if (sysfs_streq(buf, "on")) {
-		WRITE_ONCE(producer->enabled, true);
+		if (producer->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			struct damon_perf_producer_cfg *cfg =
+				&producer->perf_event->cfg;
+
+			if (producer->enabled || producer->perf_producer)
+				err = -EBUSY;
+			else
+				err = damon_perf_producer_arm(
+					&producer->perf_producer, cfg,
+					producer->producer_id);
+			if (!err)
+				WRITE_ONCE(producer->enabled, true);
+		} else {
+			WRITE_ONCE(producer->enabled, true);
+		}
 	} else if (sysfs_streq(buf, "off")) {
+		damon_perf_producer_disarm(&producer->perf_producer);
 		WRITE_ONCE(producer->enabled, false);
 	} else if (sysfs_streq(buf, "submit")) {
 		if (!producer->enabled ||
@@ -3688,6 +3711,15 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+
+	/*
+	 * No damon_sysfs_lock acquisition here.  This runs after
+	 * the perf_event child's parent reference is dropped;
+	 * kernfs deactivation on removal drained in-progress
+	 * attribute accesses and blocks new ones, including via
+	 * open files, which hold no kobject reference.
+	 */
+	damon_perf_producer_disarm(&producer->perf_producer);
 	kfree(producer);
 }
 
@@ -3747,12 +3779,30 @@ static void damon_sysfs_producers_rm_dirs(
 	producers->producers_arr = NULL;
 }
 
+static bool damon_sysfs_producers_busy(struct damon_sysfs_producer **producers,
+				int nr_producers)
+{
+	int i;
+
+	for (i = 0; i < nr_producers; i++) {
+		if (producers[i]->perf_producer ||
+		(producers[i]->report_type == DAMON_REPORT_TYPE_HW_SAMPLE &&
+		producers[i]->enabled))
+			return true;
+	}
+	return false;
+}
+
 static int damon_sysfs_producers_add_dirs(
 		struct damon_sysfs_producers *producers, int nr_producers)
 {
 	struct damon_sysfs_producer **producers_arr, *producer;
 	int err, i;
 
+	if (damon_sysfs_producers_busy(producers->producers_arr,
+				producers->nr))
+		return -EBUSY;
+
 	damon_sysfs_producers_rm_dirs(producers);
 	if (!nr_producers)
 		return 0;
@@ -3798,8 +3848,13 @@ static ssize_t nr_producers_show(struct kobject *kobj,
 {
 	struct damon_sysfs_producers *producers = container_of(kobj,
 			struct damon_sysfs_producers, kobj);
+	ssize_t len;
 
-	return sysfs_emit(buf, "%d\n", producers->nr);
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%d\n", producers->nr);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t nr_producers_store(struct kobject *kobj,
