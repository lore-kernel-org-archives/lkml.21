Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520165;
	b=bMXogd5nWgWg8EfqUFiD1idByGhgfeiaAdSNMQG0jNWLV72T3N43k79ICh+WA4lXOEEU
	 knrHXnJXpYa2j1MdGQmsWIPQGXhllmm7sZoAdPr5yrzSlCtJffx7v2QchrWzu97oZKp5d
	 Ac8ZIrmxCrnBsExyvqLtFpzgIx9xUNjSF8hXeiHogRtEnt0GpmYaUkJ3O+nwahhL2Q5AM
	 BMIWjGnQEstnGDydEC1GdfpsBQ3RNcZUxi9Rl4p4iCHxtA8O9l1jiy4RQWhI6l1c0FsxO
	 mABv27zfCe5Mu3J3l2s9x9/v0MdrYfpRSULaovi+QVVp9qxmqXM3jgxTaCpqc8ihtKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AItdLsIRzAnv6xD3yGL/CD33cqlQNXv587hQEvj7bcs=;
	b=StwKXydJaFT5rDeoEoj4om9ob6ZQDLFj6lBSaeYoGkE7OcQWld0i5zlLU01Rc3g4zqNj
	 vQkcVw7E1TQklePOGS93lPlS1hknYkY6XdMX5qk/NWkWO3mzyJRUEmh+O5VpXRe1n9WXT
	 YSULv3piiNED/XrMu570NcCm4win8U9n5PdcA5A6OyYkKrPgWWjWsLbI7WqjrRq6tLkPY
	 vhDf+uJsDHnKyzsXmKSb3DAdsfflc9cFIUeLfy+nTuYixAUgREMUoYTBpP/2xGCQY+l5K
	 kmmNUY73qc7rCKxqiG0Cjfld5deq+ts6jjcuPLfzaPtwPoja1mGHKAceuq+2hLB6xbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8Mw52OU;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4354606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4354606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8Mw52OU
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so389953a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520164; x=1798124964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AItdLsIRzAnv6xD3yGL/CD33cqlQNXv587hQEvj7bcs=;
        b=d8Mw52OUmBOvRiNrZlSg9iRK9wNHPVmgkaCM+eZVbW4Afqn3D7n2SV3eM/TZFF3IPR
         IXbX+8epyovCBIHVqe6oL6NFxMQ0SsHhfR9oZO66V7zD9v94vd44lQt9e3I7eFgYATK6
         XgwYsJZNUOgTftLiVJqO/oLxytdVYoDlo+LP/5Je5e3sIZyhI25NaO5IkplpfETBq07U
         /5Ey5eURdcCbI0NXXoaUi7XrgqRSkurIuP5IjU13IXt9u5kH818/zV6N7x6g1/ZImuso
         DoAsBjnXECCsvlMfY4vwIi0y8xID7vXlKLguUs91vfTTMCRDOXE8jFLEw02tp9CsFSI2
         wWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520164; x=1798124964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AItdLsIRzAnv6xD3yGL/CD33cqlQNXv587hQEvj7bcs=;
        b=Uh/HylJqx5walSjpvOAn/9UZe+AuAlUH/GMhdt2wEC7QM//d1jOVg/68pLyyK2nLs4
         HluMXOZaaoruqybhwg5lYUZv2pGPnS4bDFwWb8HthTb8NNenNC9FV8Sb+Ap7QKWP4tVz
         72WXXUFj6dUeyUuAW+pJkDfun40Sy5HJ+yF4tk/8bGoCFv8Hr/AoaPxi4cHU4s4b1dEq
         6jHkCW2TuiPi57h4gsvnX8D6mQAsDrdL+y/So/4FrLHBF7RVAFzmgk+lAONFTMvs8a3M
         39VUXo9O5RHEiRdv4j/uSEcgecPKO3m9Pa9YKHs+h/4W5pwUe5xGOp0kJ1U0t3JkSMiu
         55XA==
X-Forwarded-Encrypted: i=1; AL+hErF0nzvbBU0+tSVaeY6oONfBXQuuSmbiGNcJuvDn4YjL68Pq+CvvKGIKQOAH27yBXIeBB1p4mAxou+8Kmoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZmCzGFyTAO5ZrBFmdRDT2Xyq51iwJTt6W4EleKjc89620gk7j
	EkydcNulr6jZMlCDSyXRmVY5nS/WyfkE155PiEIOrGTlN2LCN7X/jscP
X-Gm-Gg: AZFdTZcm9XOvYIRKmTpODY9ncuMKVOqDfpJ9wJwRXJregT78xlQGW1xjAOC++c9JCNA
	6C06dihejIw/Y/ZYZJnTETRaAwfObfKuJpEuUx3yVMrke+1I75ZdIXQQzuGKxnRmqI/iQdGOxA7
	fOCVeOcPEuLhpYj5qi2VvSFc0BcRHDjh+mQ9sxkugf4QtGCtw34aIyu2ZjwK+TrbbcPpnSzc4nB
	aYwtPR4qHzOYKfEtNcTgg1QPl4qHS7VSPcdeu2Y6ZwHMgt36GQw12U/Zuhrb6OgrVEXJWBAboE/
	7erZHtnFuPWeL0qgTPlJLlckPWdLlEWn6nMWlI+sYn7z/zMzxDsH5a940Kxs8mCWXfJXGQVXJrM
	B55qUyDTVqep/rHPWIUv7N6AlcNouy0F3ggntKOEFujelNN8FT6d/dN72yRiLFfjWmLUsRKbqax
	wBpu8ddSzw0LxpEpcp4f72WyH7cDF1GSdwnE9x11Bm280grmk6Lq2+Lml22gGh8FPN+Sn8Ywhz7
	0i+Pre2wedQL4eeNDvtv4U3ZE2T23oNc8vIOE677+DTU0mv3OfduAKWwoVyxkheVO2tTukOmEoJ
	gfV0f8XnscB+IakQZ915KZYeVjqtJuE3PXYcyxnmbA==
X-Received: by 2002:a17:90b:4f8f:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b96ff8d486mr1819670a91.32.1797520163885;
        Thu, 17 Dec 2026 07:09:23 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm6906627a91.1.2026.12.17.07.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:09:23 -0800 (PST)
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
Subject: [PATCH v30 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Thu, 17 Dec 2026 15:09:16 +0000
Message-ID: <20261217150919.51959-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100702.3502292-1-takano32@gmail.com>
References: <20261217100702.3502292-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  36 ++--
 tools/perf/util/evsel.c                   | 100 +++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 508 insertions(+), 27 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

