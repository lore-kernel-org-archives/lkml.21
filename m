Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795484;
	b=To3RfjHKUxZhQQZkwSby/jafOZige9TAnCG0sovc4psSmLha1D3CWAtqNdRV0+JIhsbs
	 /5PdXsT0sPnAaVzNJBinaIpwbHDw83rMrAOCz9xj/5vmhO86SIrO7hz0BPmjApE67WIwC
	 oA3AyEP1dqdh6m2iCDahehYUakbi5yhZ5yZ2SyiZ3CEa8zEWiTi8ZL9sLlRnGZ9+lDWD8
	 G2dYrIpSS4PmS2nOKwY3hhrBEWNK7XEUpZnokTvUR7gjLrRILsnxhTXowtNCcbPAAKa4D
	 MJv9QQW7VL+OM8ygPueR1MGiHQlvh2WJNAdMFob73ccAceVJGbm7WyQV/Q4fqrIvokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BgPf7jT7vHlcn0jwknz5MdpVVcvzD2/7JE8vGgAOuOc=;
	b=x5WtRgMMqVQN4VR/2AUYiXkXxmS8v+FpvH55z2dbUtxUxo939lKiyolEu3nY6mesjzt+
	 aezZqu+7BGUTcjSvPdFt6jOJ1AJx6zNqoo3PwYcKTHWFPlYXhInIf91LPAAGWA73KKEjp
	 GiFTq65Gb+vfixLrn5gfZTeHb0hblVQlu7wO0HzPNzo1Bhg1hr/EkU6Be9/XG/hPWL8kS
	 xseBh2Lmto+sseds8kV/EKSbCCfmBFHgMdEHsnlEGIb8xqnPm+SQQHAtuckS+4m/jPIZs
	 JZ0IM5gHEorHKJ7nvsQROjkXmRNIWyucX1hQrQTVIVHdhGlBX6KKiD8Pedo1LaQmSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AInnaG0;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E02606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E02606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AInnaG0
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681e15ad12fso319350d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795482; x=1798400282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BgPf7jT7vHlcn0jwknz5MdpVVcvzD2/7JE8vGgAOuOc=;
        b=0AInnaG0bNCRbOuad+3m7ReX27IjH91GtE84W1xLJjs3mF4eJDG1/7cTWkQCh72Kev
         gOBkS2YYOkJXkMc89hSqMLrhBWlk+kxSYK+LDQb4GIDn8jL2/z6KysSejPBNbBUjZTnk
         bdKE/OEX96kZPrBYbKRGwsNdyK4gimrTtmhy6qGd/LPFcDXyDus6/zpFzz+obsOMF2no
         2ZazOGEZArHzyxD8pqZMnaqOQQGFXUGY7o+YeHtmgUpN9VjWZ6wT12ZQQFO2wEIPkiOM
         VXa9X/PpkpY/s0cAxAbkV6c82Wp2PdY8Ldphr2BlymauraR1/3zfqlBNEW3ecdsJgD1n
         fIFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795482; x=1798400282;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgPf7jT7vHlcn0jwknz5MdpVVcvzD2/7JE8vGgAOuOc=;
        b=IUMRZ2x6/1BCqxVS4+cn1198ThVaLyBTiogECW/n4CXliw8CQipfkwn5NscIJSJ6wI
         hsbR3tM1rNnbVEX4uBjhd9TdGhgCRS41yY1VO8QxMM5nHQWZcDw7IaCcqNmAJsA/m48e
         57cMEVx3WNDoDg289f4AmQjppEUy0890n/9K2+O7Q/xUkju0a238z0jn5xEHgkRsUuLl
         X63LMiNDd9CpioS9dkL4TeG5dyWrEjmjCTJvNPYX8Q9X23rxzqshLcf5vP0vC7DaKo+3
         ReZqz7nvnOMGXJHFiFPuh7OlGOc8SFHrmAxnS59yyEe9fuHk2ZKNU25gsUu0VwpBvr4f
         rhDg==
X-Forwarded-Encrypted: i=1; AL+hErEGnkEdtv8VDrLPrCj6kfEr2fhmZ0BGAXYlM/Y6tGe5CI3RYRpPKmbFIjE01BVzrqwvGlagYCcCzb/5I/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhrCZhYFXbkuGheThxhyzbrbbIbTsXvkUeq4kqFopZEGc0CGXO
	JlwiWZEFI6LVR7bZcDJdssOHdVqDer++5Lqyt2lgcJBcePWajESJS7U=
X-Gm-Gg: AZFdTZdq60KJImxhHvwSEaRUjaWzIQQACXrpccg++9+zfFfhRS9BDxjv3MgOh4ELI9z
	0RiwzOpxN2zt9dJUrGom9vf4aYdBPDtADaRkcF9ObLGGBgsSPZHaeQ2h2yE2P8lTkLskwDt4b92
	bmUm4oXP+RgAu1OslhNI78syhG5UA6utzUtydbQUwE8tp2SRR9QeWI2CPtmo4qoatG1l8LmK+0R
	veqnuZaUHg/LhrQy4HdsJRgddz5JmBmHhyIEcX4edn+z+KVa7BACCxUmMYDPh9hjgFMykOoZjj5
	+6rypim/zg5z6/rdQ3Tl98ZOHa1KTLJSqD9P2FOQhZjflLyhPcHi6giJHHRb6r5M2AuXhAI6zzm
	Es9VCF3Sbi4E6MMDjeu1qQ+ji4XUgCPOxkFVw/+DxF/gYX5vVtTKpxUjf+E3M14uD52pMv0mXfv
	TR2EML+E7guwlfGR0JJtoE6bYHeqcLd0XmQ9VOvoyIE0GcIF7vfqqQ/3WNMzcnl809EpappNofI
	pvB1o23/xkqrXCfeEH5wc1a2h7Mq01gx27Es1Ys7wasONqlxL7Pr4q++mt4VLeTpki7Og1iYKQ3
	8W5EaK28Nx77c7ZiBHO0ff1ry2Y7L5W8Lx4JifUNtDwdb/YjBmbsjS8ojuGfTYJsN8HLLDRrT6D
	TMoep6wNAqoSCcR5d9Q==
X-Received: by 2002:a05:690e:168e:b0:680:be1f:ec8b with SMTP id 956f58d0204a3-681d9de1479mr1655114d50.25.1797795482181;
        Sun, 20 Dec 2026 11:38:02 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:38:01 -0800 (PST)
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
Subject: [RFC PATCH v6 9/9] Docs/mm/damon: describe perf sampling in the usage guide
Date: Sun, 20 Dec 2026 11:37:33 -0800
Message-ID: <20261220193733.65292-10-ravis.opensrc@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a Physical address sampling section to
the DAMON usage guide, under report producers.

A minor-fault example shows how to configure
and arm a hw_sample producer. It then shows
how a probe matches only that producer's reports
by setting filter_producer_id to its producer_id.

Setting filter_producer_id to zero matches
reports from all producers of the selected
report type. Setting it to a specific
producer_id matches only that producer. One
filter holds one producer_id, but two matching,
allow filters in one probe match reports from
either producer; separate probes match their
producers independently.

The section also covers device PMUs,
statistics, configuration ordering and
arm-time validation. It explains drain
latency, report timestamps and sample drops.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |   3 +-
 Documentation/admin-guide/mm/damon/usage.rst  | 259 +++++++++++++++++-
 Documentation/mm/damon/design.rst             |   4 +-
 3 files changed, 259 insertions(+), 7 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index c1cb14754860..ccbc90228e64 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -843,7 +843,8 @@ Description:	Perf event attributes staged for an 'hw_sample' report
 		with type hardware (0) or hw_cache (3), config[63:32] is
 		the PMU type ID (see
 		/sys/bus/event_source/devices/<pmu>/type) and config[31:0]
-		is the event ID; PMU type 0 means raw.  Alternatively,
+		is the event encoding (for hw_cache, the
+		cache/op/result encoding); PMU type 0 means raw.  Alternatively,
 		stage the PMU type ID directly in type.  config1 and
 		config2 are passed to perf unchecked.
 
diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 2f519f1f78d1..3258139dc1a9 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -81,7 +81,7 @@ comma (",").
     │ │ │ │ │ │ │ │ │ 0/prep_action
     │ │ │ │ │ │ │ │ │ ...
     │ │ │ │ │ │ │ │ filters/nr_filters
-    │ │ │ │ │ │ │ │ │ 0/type,matching,allow,path,min,max,filter_report_type
+    │ │ │ │ │ │ │ │ │ 0/type,matching,allow,path,min,max,filter_report_type,filter_producer_id
     │ │ │ │ │ │ │ │ │ ...
     │ │ │ │ │ │ │ ...
     │ │ │ │ │ :ref:`targets <sysfs_targets>`/nr_targets
@@ -123,7 +123,9 @@ comma (",").
     │ │ ...
     │ reports/
     │ │ :ref:`producers <damon_usage_sysfs_reports_producers>`/nr_producers
-    │ │ │ 0/report_type,producer_state,addr_start,addr_end
+    │ │ │ 0/report_type,producer_id,producer_state,addr_start,addr_end
+    │ │ │ │ perf_event/type,config,...
+    │ │ │ │ │ stats/submit_ok,no_addr,...
     │ │ │ ...
 
 .. _sysfs_root:
@@ -364,6 +366,26 @@ When the filter ``type`` is ``report_made``, the :ref:`report
 <damon_design_attr_reporting>` type for the filtering should also be specified
 by writing the type name to ``filter_report_type`` file.
 
+``filter_producer_id`` also controls which producers' reports the
+filter matches. Setting it to zero matches reports from all producers
+of the selected report type. Setting it to a specific ``producer_id``
+matches only that producer's reports. Committing a ``report_made``
+filter without setting ``filter_report_type`` fails with ``-EINVAL``
+instead of silently never matching.
+
+The staged ``filter_report_type`` / ``filter_producer_id`` pair is
+not evaluated until the context is committed, so an actor that
+writes both files and then commits (or turns the kdamond on)
+applies the pair together. A commit by another actor between the
+two writes applies the intermediate pair, so coordinate multi-file
+updates with anyone who can commit the context.
+
+One filter holds one ``producer_id``, but two matching, ``allow``
+filters in one probe match reports from either producer. Separate
+probes match their producers independently. A probe records at most
+one hit for a region in each check, even if several reports or
+filters match.
+
 .. _sysfs_targets:
 
 contexts/<N>/targets/
@@ -794,7 +816,7 @@ an integer ``N`` to the file creates the number of directories named ``0`` to
 ``N-1``.  Each number-named directory is for configuring each report producer
 and called "producer directory".
 
-reports/producers/<N>/
+reports/producers/<P>/
 ----------------------
 
 Files below exist in each producer directory.
@@ -808,7 +830,8 @@ the last successfully written input.  Refer to the :ref:`design document
 shows ``on`` or ``off`` if the producer is enabled or disabled, respectively.
 Users can write below keywords for the producer to the file.
 
-- ``on``: Enable the producer.
+- ``on``: Enable the producer. An already enabled ``hw_sample`` producer
+  returns ``-EBUSY``; repeating ``on`` for ``user_report`` succeeds.
 - ``off``: Disable the producer.
 - ``submit``: Generate and submit a new ``user_report`` type report, if
   ``report_type`` is ``user_report``, and the producer is enabled.
@@ -818,7 +841,233 @@ type.  Those set the address range of memory to manually report .  Users can
 set the start and end address of the address range by writing the addresses to
 the files.  Note that it is open-end range (``[addr_start,addr_end)``) and
 therefore the end address is exclusive.  Reading the files shows the last
-successfully written input.
+successfully written input. Reads and writes are serialized with
+submission and can return ``-EBUSY`` on lock contention. The two address
+files are updated separately; users must coordinate multi-file updates with
+submitters to avoid reporting an intermediate range.
+
+Physical address sampling
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+With ``CONFIG_DAMON_PERF_SOURCE``, a producer of type ``hw_sample``
+can supply page ranges to physical-address monitoring probes.
+
+Perf can supply a physical address directly. It can also translate
+a sampled address. Samples without a usable physical address
+increment ``perf_event/stats/no_addr``.
+
+``hw_sample`` names the report type. It does not necessarily mean
+a hardware event. The example below uses a software event.
+
+On a fresh setup, sample every 1009 minor page faults on each
+covered CPU. ``single_instance`` defaults to 0, so this is
+per-CPU mode and the period applies to each CPU's counter.
+Run the example as root with ``set -e`` so a failed write
+stops it: ``/proc/iomem`` addresses are zeroed for other
+users. Set ``ram_end`` first, to the end of the physical
+address range to monitor, for example the end of the last
+System RAM range in ``/proc/iomem`` plus one::
+
+    set -e
+    ram_end=$(awk '/System RAM/ {split($1, a, "-"); end=a[2]} \
+        END {print "0x" end}' /proc/iomem)
+    ram_end=$((ram_end + 1))
+    [ "$ram_end" -gt 1 ] || { echo "run as root"; exit 1; }
+    cd /sys/kernel/mm/damon/admin/reports/producers
+    echo 1 > nr_producers
+    cd 0
+    echo hw_sample > report_type
+    echo software > perf_event/type
+    echo minor-faults > perf_event/config
+    echo 1009 > perf_event/sample_period_events
+    echo on > producer_state
+    producer_id=$(cat producer_id)
+    [ -n "$producer_id" ]
+
+Read ``perf_event/stats/submit_ok`` to count accepted samples.
+Write ``off`` to ``producer_state`` before changing the
+configuration.
+
+A physical-address probe matches these reports through a
+``report_made`` filter. Continuing the fresh setup, create a
+physical-address context with one target region, one probe
+and one filter, point the filter at only this producer's
+reports, and turn the kdamond on. Region addresses are
+physical byte addresses (``addr_unit`` defaults to 1)::
+
+    cd /sys/kernel/mm/damon/admin
+    echo 1 > kdamonds/nr_kdamonds
+    echo 1 > kdamonds/0/contexts/nr_contexts
+    echo paddr > kdamonds/0/contexts/0/operations
+    echo 25000 > kdamonds/0/contexts/0/monitoring_attrs/intervals/sample_us
+    targets=kdamonds/0/contexts/0/targets
+    echo 1 > $targets/nr_targets
+    echo 1 > $targets/0/regions/nr_regions
+    echo 0 > $targets/0/regions/0/start
+    echo $ram_end > $targets/0/regions/0/end
+    probes=kdamonds/0/contexts/0/monitoring_attrs/probes
+    echo 1 > $probes/nr_probes
+    echo 1 > $probes/0/weight
+    echo 1 > $probes/0/filters/nr_filters
+    echo report_made > $probes/0/filters/0/type
+    echo Y > $probes/0/filters/0/matching
+    echo Y > $probes/0/filters/0/allow
+    echo hw_sample > $probes/0/filters/0/filter_report_type
+    echo $producer_id > $probes/0/filters/0/filter_producer_id
+    echo on > kdamonds/0/state
+
+The probe then counts matching regions in its weighted
+hits sum, which schemes can consume through a
+``probe_hits_wsum`` filter. Accepted samples are visible
+in ``reports/producers/0/perf_event/stats/submit_ok``
+and armed perf events in ``.../stats/cpus_armed``. To clean
+up, turn the kdamond and then the producer off::
+
+    echo off > kdamonds/0/state
+    echo off > reports/producers/0/producer_state
+
+Reports from other producers are ignored by that probe; they
+are not dropped from the report queue.
+
+The ``perf_event/type`` file accepts ``software``, ``hardware``,
+``raw``, or a numeric perf event type. Set ``type`` before
+``config``; names are interpreted using the currently staged
+type, changing ``type`` does not reset other fields, and reads
+return supported names or decimal values.
+
+For a device PMU, read its type from
+``/sys/bus/event_source/devices/<pmu>/type``. For software
+events, ``config`` accepts ``page-faults``, ``minor-faults``,
+and ``major-faults``.
+
+Other events take numeric encodings in ``config``, ``config1``,
+and ``config2``. The encodings come from the selected PMU's
+format. Sampling requires an event that supplies an address
+and supports overflow interrupts.
+
+``sample_period_events`` counts occurrences of the selected
+event. Alternatively, set ``freq`` to 1 and ``sample_freq`` to
+the requested frequency in samples per second.
+
+Per-CPU events cover the supported online CPUs. At arm
+time, CPUs rejecting the event with ``-ENOENT``, ``-ENODEV``,
+``-EINVAL`` or ``-EOPNOTSUPP``, including scoped or
+redirected events, are skipped, so coverage can be partial;
+any other error aborts arming. Arming succeeds only if at
+least one CPU accepts the event; otherwise it fails with
+the rejection error. An event is opened when
+a supported CPU comes online and released when it goes
+offline, so coverage follows CPU hotplug without re-arming.
+Reopening uses the credentials of the arming write, so the
+hotplug caller needs no perf permission. If perf policy
+has tightened since arming, a reopen can fail and that CPU
+stays uncovered; ``cpus_armed`` shows the number of
+armed perf events.
+
+Set ``single_instance`` to 1 to open one event on a supported
+CPU for a system-wide PMU. This is not validated: setting it
+for an ordinary per-CPU event covers only that one CPU, as
+``cpus_armed`` shows. Use it only for scoped, system-wide
+events. If that CPU goes offline, the event follows
+perf/PMU migration where the PMU supports it.
+Where it does not, sampling stops and no event is reopened
+when a CPU comes online. The producer stays armed with
+``cpus_armed`` reading 0, so check that statistic and
+disarm and re-arm the producer to restore sampling.
+
+Writing ``nr_producers`` recreates every producer directory,
+including when growing the count. Staged configuration is
+discarded and recreated directories get new ``producer_id``
+values. The write returns ``-EBUSY`` while a hardware sample
+producer is armed, so disarm producers before resizing. If
+directory creation fails after the old directories are
+removed, all producer directories are removed and
+nr_producers reads 0. Retry the write to
+recreate them.
+
+Arming requires a period of at least 1000 and less than
+2^63, or ``freq=1`` with a nonzero ``sample_freq`` no greater
+than ``/proc/sys/kernel/perf_event_max_sample_rate``. Boolean
+fields accept 0 or 1 at arm time and ``precise_ip`` 0 through
+3; PMU and perf restrictions also fail at arm time. Arming
+errors include ``-EINVAL`` for an invalid combination,
+``-EPERM``/``-EACCES`` for perf permission, ``-ENOENT`` for an
+unknown or filter-rejected PMU, ``-ENODEV``,
+``-EOPNOTSUPP`` for an unsupported PMU
+(including software non-fault, trace, AUX and breakpoint
+events) or
+disabled ``CONFIG_DAMON_PERF_SOURCE``, ``-ENOMEM``, ``-EBUSY``
+for an already enabled producer or exclusive event, and other
+perf/PMU errors passed through unchanged. The ABI document
+lists which errors skip a CPU and which abort arming.
+
+Staging writes reject unknown names, values outside the field
+width, and writes while the producer is on; lock contention
+returns ``-EBUSY``. All staged fields default to zero, except
+``type`` zero reads back as ``hardware``. Config names use the
+type staged at read time as well as write time.
+``wakeup_events`` is passed to perf, with zero becoming
+one. It can affect PMU behavior, but does not set the drain
+cadence described below.
+
+Statistics describe the current armed instance: disarming
+discards them, reads while off return zero, and cumulative
+counts and high-water marks restart for each arm.
+
+Samples reach probes through per-CPU rings and delayed
+drain work:
+
+- Overflow handlers queue addresses in 4096-entry per-CPU
+  rings.
+- Drain work submits them to the report queue, rescheduled
+  20 ms after each drain.
+- Report timestamps use drain time, not access time.
+
+Probe matching follows submission time:
+
+- A ``report_made`` filter matches for about one sample
+  interval after submission.
+- Checks before drain miss the sample; later checks in
+  the window can count it.
+- The window is jiffies-quantized, so one batch can match
+  consecutive checks.
+
+Interval changes also affect probe scoring:
+
+- Changing ``sample_us`` rescales ``probe_hits_wsum``
+  approximately.
+- Intervals tuning does not use probe hits, so it can
+  move ``sample_us`` independently.
+
+The rings and the report queue drop samples independently:
+
+- A full per-CPU ring increments ``ring_dropped``. A nested
+  overflow while the ring writer is busy does the same.
+- A report that loses the report queue lock increments
+  ``submit_busy`` and is discarded.
+- The 1000-entry report queue overwrites its oldest
+  reports. At high sample rates, a report can therefore be
+  evicted before any probe reads it. No statistic counts
+  queue evictions; ``submit_ok`` counts submissions, not
+  reports still present when a probe checks.
+
+Drain batches submit in CPU order, so when a batch
+exceeds the queue size, the earliest CPUs' reports are
+overwritten first; a busy producer can likewise evict
+another producer's reports. Each ring alone can hold
+4095 addresses, over four times the queue size, so one
+busy CPU can evict every other CPU's reports. A report
+is evicted once 1000 newer reports are submitted, while
+a probe check can lag its submission by up to about one
+``sample_us`` window. Compare ``submit_ok`` with probe
+hits before treating missing matches as missing
+accesses.
+
+Other counters are ``submit_inval`` for other submission
+errors and ``no_addr`` for samples without a usable physical
+address. ``ring_hwm_max`` is the peak ring occupancy, at most 4095.
+``cpus_armed`` counts attached events in inactive or
+active state.
 
 .. _tracepoint:
 
diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index cce27576ecc7..ba46e3a4dda7 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -384,7 +384,9 @@ supported filter types.  Currently below filter types are supported.
   of a given size range.
 - ``active``: Same as that for DAMOS filters.
 - ``report_made``: Matches if a :ref:`report <damon_design_attr_reporting>` for
-  the memory is made in last sampling interval.
+  the memory is made in last sampling interval.  Only physical address
+  operations evaluate this filter; the sysfs interface rejects committing
+  it under other operations with ``-EINVAL``.
 
 If such probes are registered, DAMON executes the probes for each region's
 sampling memory when it does the access :ref:`sampling
