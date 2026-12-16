Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451114;
	b=2fEz6MK1RR2udg4mWyV9GJkNvGA3t+NEo4zUwc+7FduuNw9sQCEUTALvjT4PJbzxL2Ws
	 cKvpy20LwK6N/lDbg0QirqCCWN9begsYdcXLvVpDYI0yGhkmc+ENpXB6oSvgMETDv300C
	 hkJ6x74sDhCCOk1k2n/06KVpv4dG8vulI1K6+wg1QsH4NNn4Im1ZK2Mdf8Ns1mvf/Zbxs
	 XnIvFxiEP2uvaxg75thEPpZvWhAWmSD0dw30XSBr7fjyEM8lWYd7jftBZwjOSg+s3lj8B
	 uKeUTaPYrooQP5eic2N7v0un90JLvMHgUxaOM7fBjXYrGFeaSEQU1rDhf0u6xCGOxPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qXyMam2m0+2WKPdjthXZoF8NxdAZEECW8YdrfItxJz4=;
	b=pADmf8o4v+9QnuVI8EH5toTEZCiO24AgpfRmgbBxPoi7eywoVvlIOWp4UFjT3xSoZfpc
	 QMeVwyphFrEh+5x+cl7lYqDSzqTNpa65k/pAwAUNMOOQKFqrqe896eJdFWlSrCXC4Oam1
	 NTtEVcsmSlynawH4DgizGiOXU1y3kbPWZ8C46+X7l04ndeJLG/fn/2q/ygSId9BahXGlV
	 KAOr2jeJT/XtZViB7VGtI/EqQMaYOiQD+zqkQrVy7pMUf1zoV7OW7/BXJ7uDKeHfcf4/4
	 yR9wUmtr7ftRzst/13oWJfacKzVFgWaBIbBT2UciccLnaHtASlODScZlAcxPcdD2zkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vISi3nKf;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EC5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vISi3nKf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1677903a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451113; x=1798055913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXyMam2m0+2WKPdjthXZoF8NxdAZEECW8YdrfItxJz4=;
        b=vISi3nKfPUM5v1jhSsC1AmBcrTKTg9f9c+8DPl0Qz1HauZ/oouag2CK1o6T0uAD2iR
         EWv8J7ux7DGW5jPQi5Qf/9YObYx548fdJbdLMJroAr03vy1bq6gSER3j0cGFay9Eul2K
         klkxLrJNyGodkvI2gFsBVR4YwAfYlEYa61IgqWhmNgcjErRwEAbvsLIfpqzJdTxjovav
         06eIq5W61dzsJ5grEavSZXa2Vs0K6etnBjZ7KN3Jc3lcX3QT2jeGRFbLuYu5+3icYxiS
         tTZIhTWhPgApqlhjxiqmpszcO6q8fANjJJn0qFMsm4s2S16KfS+diSccCmssII/DIhZG
         6ckg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451113; x=1798055913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXyMam2m0+2WKPdjthXZoF8NxdAZEECW8YdrfItxJz4=;
        b=oK6Av0ai47ZDZSRSg5i23i+II74R781wxuMUpLP+h+xPxr8Vmat/PbBS4To8C71eOl
         3e0IWgY88TTMdV7Dnh7w377gLWNND7UQvA4Mwr/9C2s381RDNm4STodFKj2a2XmoxIFE
         G6VrrNOqgss8pHZQ1/oeiVjTsKGVMscty2YdFupVzhuudIgIgDVffdQfHUOtSG/dD0UI
         9suZGFa/2FAETSurDUhWSyNyjnzUKJlZdKA/TsnrIK6/ptu+UC59hq/MIEVrtoR0RhfL
         yiy+FLNbCFXtxxVWRGl4xLFYkzFYSBE0CggSTN+NTC4oRTLWz88KgLUp92MXuOvZNIV6
         0pzA==
X-Forwarded-Encrypted: i=1; AL+hErH1ZyolIC7MyL3zMtnwHzFc0gGfdhRObq6OGaeSvLdNhosD2ByGxzZf1x8eY8jN/pEI/Ldb3U2En25ldPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPvGO/OkqEwlAQlWWojxTYucgOBAkxMwS93KKV6JUFFq3kCcza
	8NWLn6B7lEeBsrTGmrC3XJ5i78fiFdN4ciOdCAcQDomY/MvA8yYTyBW+
X-Gm-Gg: AZFdTZek/Q7W0sGSXKSIv55pSUYJW1iT2lcUgR+1M3hDXBrN6GWkogvBo+dGozw0Dv9
	I/R53c/sH1HHCGVQB3keDeKO9pkedrN5HW/rjzagnzLR0Lrj4vw53Bn7U+oVucPixxq/R/5GQen
	k0IAKz23Stiu1zdFsGGac8mMyjqx1EIDtOirZC5m2iQspP+YA4qn3I/pmgoRSN+J6+/Z6ULcuUO
	i0ULBgtWcBH8SAbRonc9WTgpWH5M0LuXRtLuoFz2fPG+IPkqzB7AyDmFTurl9q2k9cDZn8legeG
	D9jYxjnX7MZHSLctPofZaQalhTGCPe/N5iQwY9NpnwrVCDrf8vFtm6jpaYXrlLJZyuB87Rt+mn8
	G8GgqHp+t4Cft3rS8yFSe/zayyXtl2RRNkW3XxUtU+H5LWAGDDGcqZ5Wm1PhGGhCdOkP0E7rgvA
	7725keKE0CxQW0199+dGNTSWXibs2AQPT75hOodmYsATRqsQHTrw2sGboGLq22zumamqjAZeWea
	XHU+GqdKTMZELJett5zmDrJYY5Jj1YhuknuaYrUo6EOCaPedAweL2D2Du2lBbIyc9go2wMipPuc
	szWswEDUAEX1z/doEbKHT555qavhohO5xulEX6bW+Q==
X-Received: by 2002:a17:90b:5249:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b94c904d22mr2913378a91.10.1797451113290;
        Wed, 16 Dec 2026 11:58:33 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm5212664a91.1.2026.12.16.11.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:58:32 -0800 (PST)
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
Subject: [PATCH v28 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 19:58:26 +0000
Message-ID: <20261216195829.2632064-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095200.2230078-1-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 +-
 tools/perf/util/evsel.c                   |  73 +++++++-
 tools/perf/util/evsel.h                   |   1 +
 7 files changed, 466 insertions(+), 9 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

