Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617837;
	b=JrfMuMnvz9Ik/KlGfibrp71FKoU+YQijlAq2VLgtRkP/F9hK1PgjytGEaQ91WgzqP0IS
	 NDpOsSkISB7uczctLqvQDQ2CE/iGnkv5jgDYAm13o0lZPlMdXyZCtG6mNA6SOyQCmty4i
	 VZgbPJmDmYysxg/TgKXLAqAdX/oFaylxI//pt2Os6NLaGNfqTh0/u3XeMAaRHv+tFj3xg
	 623ExY8235qQ8nJIGr6fJN5zdOC+G/7qtpsY0psQrAVDzudhiJBBlRIA/AcQ5n4C31n0z
	 ft0Ppq1g3Dv1X/FwYO/mlmYx/xwtzbN2VIQrwPwUGFbRHAa8sjvvlBUcMW4UuRuyZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+tUNuywsT+xnDW15nyFwelG+VxNC7vz+aQ0a4tGrXs=;
	b=sBR6iFnenxpyhkGCCaKZT20phkF965bj+yoYGaLG+EiyyLas7plFZy2GVq8yzG9seeBs
	 cgRQXMV9AcaLpyQryUbq0m7ANE36sxLfqHjlaKRnN2lG4W5QhL1xqj8rkptsIj1zrA/63
	 5wr1sdVsu9el77I7VSsh8fh5wlzgpLsAOf+SPzv4GAlW6h1LVb2OhkKeDA/nYRK48Ysth
	 YpNtHBpZ6dl+JV58DbkLNcZXSXuwPfoU6YkleSIRTaxTzwwFNNNbC+jOB3AVxkNH9LCze
	 fTyptdrGpLd9aA4V8nOUBILlmQu8nRgzyOqUMmzvQw+32uEXo0R/crbgiZYy4cMrl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnr+dt4B;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A475606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A475606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnr+dt4B
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1086462b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617837; x=1798222637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+tUNuywsT+xnDW15nyFwelG+VxNC7vz+aQ0a4tGrXs=;
        b=Qnr+dt4BNB/CD1qkQX6bCwe/mGQT7e/Nf+d5QepXbW8UySgmJZWaZyp3huU81Mug+J
         f83rfHMQTntC9hvn3F/4rjek4tn9C0wFsQ4zjc2wBlYRGMQYOCbkZloo3XwRH6fXnyOD
         pBPsOvJ6etpijDSQO7hvEW+/ng+IH9+8dddZMu7r7vMR9p/+P5/vSpjuP471cePHtW1Z
         wSfsM4zVpOaV9dFBddL/qEN+o8962Yp3cMzxbU7v3+d1P5fxIfDN2qJm6JqnAdA9YJ7n
         sfXKQDEf8Bq35FC7bS/5xVhAPDrAKQQ1skUCe6uZ74V6Cmym638FVm2pRHPaEpoByXkS
         X3UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617837; x=1798222637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+tUNuywsT+xnDW15nyFwelG+VxNC7vz+aQ0a4tGrXs=;
        b=Xlk2iyF7sAafK6MQ8L8ZSJiqnL5CvJUbIKst6gsYh8rSrvBJ5BrJvlLCK+qqRC8e6S
         +UQCTg/JZjvsHPn1xJHm93yQNAN+w8KVaW0RUzE0uZmkTRORMNkfebm3dm6WhWMSmWXz
         ZkpXaLINBZIVpSemKFP277eFsQcxcsIpFKYNVT6sZRVbT2uQ1G/T/OKupyOntCZslkSw
         AMAwHdDQ686X4OC53pXUYE2HXGLGWcP5LxKt7isQ66Rta5zWYgf8855TYR5ieTY3gMJ0
         ufoD08DKCSO1tgcaEjV2Jrt3iTfLNcQj9QPsM0JVLhBqsmLfaHTVhFxGYJ3RrYFnYKSl
         uXaA==
X-Forwarded-Encrypted: i=1; AL+hErEaDVaeIfXcZKAnnwEs7s/miSzEU9fNfj5xvh5RVhfXyrU99ixjJowAmsgCo8EHkxt9KsLwkQ+xyYfBRpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHroevz56U6Aq2B8Mu30fUYbrzjwBo5ZU1a3C0tTp++1aqZSSwa
	PglcX/eDFl4DjkIMXC+npNEQmy3okx+mASt3GysF3ZxHaQGeyGDyAfrjY8/TaQ==
X-Gm-Gg: AZFdTZckkOONO28S/5CnuXZv9PIIR52O5TkIjDarzB4c1SrK+rY9YtmbjwrZB8B4XNH
	C2VJVPw4lya64tLphPdWl9OltWE5ot8hujq9CIPvB79+RisSYQcEX0J3ItOG4RKEtFmOwVm/Ile
	wbkiQ+7gImmLUqnnnYlzWv3V7Q//2xy5nE/WgUaH4mm5ix6o1b8lLpx0wMwq8eQ8WXDNl5Q9gp4
	V0PcMdbSj98VYst0WXwrP043h38BSWrSknAvWmAs2OL6wjU7iICK0VLG+6bPkteeWAtL359AXwW
	LWgiPfB3ciQz3Drp4sjeLyCjHj+5UokhvPfncx38Y6aopgDwVLSVXcF7lCDyOmu3r38aWCWgUA9
	JrZuxLitkpZ29oqR/XmbNWmBhnjr4SnChXNsRLKRYvwq3vgch3Hx5nWKhrPHRybxduFbWyMyV8h
	4N8GJcluOI6vXdKz5V7ynoilQK7vdu2gVuEwnrGQo9aFLNM1b59zR93L7R8cBsR2XFFKDDEtSHS
	Wr/f8IfF3RSPmzlJSn8lKxiS8A2z61IqChKz9oYls4S8ag+rXSZalMP/jNaWi6RPkoBpyy6FebJ
	V0rRkpNaTTgZjAxSsNfHnJaZZtNP4qr0okgPWxADblGkv1ZKTMW0cz5U6Abv3V8=
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr5267000a91.32.1797617836718;
        Fri, 18 Dec 2026 10:17:16 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm2863714a91.0.2026.12.18.10.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:17:16 -0800 (PST)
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
Subject: [PATCH v31 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 03:17:09 +0900
Message-ID: <20261218181712.1685747-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217150919.51959-1-takano32@gmail.com>
References: <20261217150919.51959-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  54 ++++--
 tools/perf/util/evsel.c                   | 102 +++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 528 insertions(+), 29 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

