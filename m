Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647268;
	b=jgIjpBH4VNvzc08LZPrPnrVut4iOnrUysgNw54d9uyWPiGyVHTARGlZV0k1j+BjkRr+p
	 K0ljodVU6kYmpTtF9OpY57W4NtBiRKYEz8WUPZnjqrFYk6HnfzZVd3Z2CJge7VMA3vd/T
	 1mnJfkQ7XMSMSdqaW94qpLMkl0UM4Q/sOUdfQHX8QPu2MDSK+UQ8X+ZKkuC05qusADUwN
	 RmD1zCMP7yGbbZTGVXHhetNzW1jAAzv5IReG682uQ3DFMUMYavB+RNjZ+SzThqTkD8215
	 UuBRxeWRbBvGPRWpLbzZaZjWkKOldHQCKfDfhwa5+gegjhFXGJGbo7AJO0g5oZFO1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cm8M+LvsNd6Fd90J4SHFdh0YeaAue27NISfh5KA06uo=;
	b=s6sS1KqaXGawXyqriCrP1Z1f5p6oGC7Xkfx/5NFeATYRac/GLnQBNFTym3QOx2OqCVOo
	 j5dWrECK8+RXcQ4Wjd2AuTL7sWj0ebekJIEdWdXrp+gOkD8puN6zM05wONIK9+7ngtez0
	 WOOwuVMnZnZa0L5MxYb4DJl6LZJPEHDLPgUV7dl203Kyp66bkqdeZTj58JurmQSRHto/E
	 gExmX3ZrhBJclYjmgze+2tDBiJpFPiaWDKIV0YUVPIks1ce8pUW9B9bafmRZO3JYTqcSU
	 sS4wXwi0tegJ8PVXGWUsnAveOm2QOy/1w0KnCwFdrLBY+foosR4dX7tAdCDfnAXz9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iZV8u/aC";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB219606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB219606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZV8u/aC
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f5675d6bc8so13478815ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647267; x=1798252067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cm8M+LvsNd6Fd90J4SHFdh0YeaAue27NISfh5KA06uo=;
        b=iZV8u/aCfn4D25S7KAuia6Xu+gP5QfQGnPCQ9Z34JR7XsVZNmV5h/ouNRyBSeog/5b
         //22fna2fNLlqjkZzyrt5Tk40tcToJsghlaU7RJzB2KkiBhDE4k4d0lDKUkBmsuzchpX
         zIjMXmY0R9QiTFL23RT6VxuiFnjLxyd0xlnxKPnfjc7XtFS608bb0kOr8JOJ9SyiBIwL
         kGQiWxiF5rSOte/eeWncojyuE3tChin0iWBgnWevqAJju4Q7kNtcKtLwrLwIcHI+BaqS
         UV8rpamMrVbBa5+LjHvd2bjd0Efu9EBbuVKAQCEs5FQpzbifukIiBRd1/YnOQ4YPbczJ
         /22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647267; x=1798252067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cm8M+LvsNd6Fd90J4SHFdh0YeaAue27NISfh5KA06uo=;
        b=xrX7rszqoeK7FKPQ1/9alhYpbT4kf6pOlsX9ECqjBPpcIbCgHqqyL9a0aEeRgAo21t
         Ct80Cwj8S6DWFJQnlduZfyyouCccADm4rMc63i8ryysfa8S98V1IvRI/Ia9TkYB+k0Xz
         /VcKVRYO8DO9tbq6ar6eJgqO7UP3gjycMwltS3QV+cByDH2LJmEcOpJPufklSFw47+gV
         WoB4EdWEaT4ryed+m3dOvYXGug7c4Yv+j4vIvQiRfg389Szdjf1o/Ok8ThC8/YetWNOi
         BIcysgJzkmfXr/9frjiC9fSgAbRHoDFJS63cK5x9W+mUuOjsHSnnh7lkdhkEMVo7QL1e
         QrGw==
X-Forwarded-Encrypted: i=1; AL+hErH8Er6ihXYDEnynyqy78knwhaNuQ4/u7rmQhNzlHZuozkQ67srEEuKuYh9ph6wpt7/MdoRhCtWK+sAR9KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWcmM/cVn4Gvofz+iefIZy2gJ2gWSBIA/BAY97eIxFt1dxmiOj
	eclGanD5Fs0RNgjtBz0QLEjmas9j/mrDE9Xy/KVPErphYGZY6dllPyBE
X-Gm-Gg: AZFdTZe0vjzBzQmnyuyHoXrLy60pHlXeXdbdbcsp7WE+F/r8t7tQUEYLYjmJ+qUjEIl
	sftO/PeUb4iAGxCbtFyF5SN2lh9UE5t/6TpDrmo8Xv9ha3pjnJNETJ8dFbB911PJIZ6fgNSMQw4
	ZXIZdxvg2tm8PpwhYtL3e0VunOzCvmk1sYi4GLBUW9QgJ93veCU8rQ3QkMWHRbmWbcpjH2E68P6
	TlJRAwNCAlu94c3Znqa8Rpm08HqNRe3SgxvQCS+Xw623ve21YL+g6uRfMqanQjnhQK5o2YvkOjU
	Xbg++IVt+VDKKBPqF+86ehorgtffxxFH7BcshiP693kN6WWSabIsqoHe8412tEdWDZGBVIb5NAi
	5CJSrtI8h1DiqG/Q1d7YIxMsbMugH9KIW2VArPQs1sWUl1Z0UrsSUauAZwjVd7XbyUXO3K9S9SY
	BDQWoUMyuBeqtoZWE6Snk3lVCR1aqRKy3Tg6QSsjUyWxyfbA5t4rgKyDO7O2J16OzZFMuL61CPV
	HVCUOQIb7bQdoTpeNKrr44TElBJWZ51ZWyYriJ4oVGpZ4lt7TvhgRu35DRS1lz7949PCKk54b+J
	4OTebOMQ+1vOONfoc+ig6fux66B/o6LAiE1zcSeiIonw14SJ3ReA71ZDuPc0RUs=
X-Received: by 2002:a17:902:cf0d:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f590ee50femr1826705ad.52.1797647267067;
        Fri, 18 Dec 2026 18:27:47 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff5d3sm2138395ad.28.2026.12.18.18.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:27:45 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v32 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 11:27:39 +0900
Message-ID: <20261219022742.2399117-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218181712.1685747-1-takano32@gmail.com>
References: <20261218181712.1685747-1-takano32@gmail.com>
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

perf stat: Refuse a group mixing tool and kernel events

A tool event such as user_time or duration_time has no event in the
kernel: perf reads it itself.  hwmon reads a sysfs file and drm reads
/proc/<pid>/fdinfo, so none of them is opened with perf_event_open().
A strong group that mixes one of them with an event perf opens cannot
be counted, but perf stat printed the events and left part of the group
uncounted; it stays a refusal now.  A weak group (:W) that mixes them
is split so the events are counted separately.

This is a small series: the first patch lets get_group_fd() and the
enable/disable paths handle an event without a descriptor, the second
fixes a retry loop in perf record when a weak group leader was
unlinked, and the third adds the perf stat check, its documentation
and the shell test.

The text was written with the help of an LLM assistant (Hermes Agent);
I reviewed it and am responsible for it.

v27 addresses the Sashiko review of v26: the perf stat check runs
before evlist__create_maps() as well, so -C cannot drop an event before
the check sees it; the group-fd helper sets EINVAL only for a leader
that was supported; and perf record takes a skipped event out of its
group so leader->nr_members stays right in HEADER_GROUP_DESC.

v28 addresses the Sashiko review of v27 and a four-way review of the
first v28: the open error of a group leader is recorded in its evsel
and handed back on the group_fd == -2 path, so a weak split no longer
depends on ambient errno (the -1 of evsel__tpebs_open() is recorded as
EIO), and the shell test guards its cpu probe from set -e.

Related work: Hang Zhengyang's "perf stat: Count kernel events in a
group led by a tool" opens the members with group_fd = -1 under a tool
leader, while this series refuses or splits such a group before the
open loop; Ian Rogers' tool PMU changes touch the same code.

v29 addresses the Sashiko review of v28 and a four-way review of the
first v29: __evlist__enable() and __evlist__disable() no longer skip
entries without core.fd so the member walk runs for a leader without a
descriptor, an event without a descriptor is a no-op before the tool PMU
branch, the non-errno returns of evsel__tpebs_open() are normalised to
-EIO (and tpebs_send_record_cmd() reports an unexpected ack as -EIO),
and a failed group leader no longer marks the thread as bad in
out_close.

v30 addresses the Sashiko review of v29: a failed group leader clears
threads->err_thread in out_close instead of leaving a stale one behind,
and the perf record commit names the commit that introduced the
skippable removal path (Fixes: ee27476fa300).

v31 addresses the Sashiko review of v30 and a four-way review of the
first v31: evsel__open_cpu() sets errno to -err when it returns a
negative error, evlist__is_enabled() treats a supported retire-latency
event without a descriptor array as open, and perf-stat.txt notes that
the event parser already splits a group whose members resolve to
different PMUs.

v32 addresses the Sashiko review of v31 and a four-way review of the
first v32: evlist__is_enabled() also looks at the members of a leader
that failed to open, and evsel__open_cpu() clears a stale
threads->err_thread on entry.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  65 ++++++--
 tools/perf/util/evsel.c                   | 110 ++++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 545 insertions(+), 31 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

