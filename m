Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685422;
	b=gW3r685CByDbYCWvNv9UU0aHKuC/+Zw567LMNOFQMP1fMHgnjncLceGJDPhqk43GtLvr
	 j5PqSoFQ9YnxTENod4cHmrkG540qxnxr1JX6qIfKD8HEym68FLf7X/2X8eD0IZ5e2iNM0
	 9o1ZJYwtVQXTTcsLmsz6DPCBmJ5U4YRXdPJqN7VqNuqA05W2SNag0Sj2CDtzMmGywdi/N
	 b0PiRW+21xSa3AUC7UH7CM9R8Zzmr5hnga8ffYFeNEB2KBQoUb6YfloSNrpRKLAHsK7y1
	 hHGhFbcJeyGPF2BFD3NDKHkSKjzyRxW+PgCFgy/WWhucJ3FN4Z80HQVmnCYOKDnSIXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Mhy1ByKSwYZFBwKn5vIAJXrEODGpLlKL6V6ueCmH5o=;
	b=yE0yrpggjFKMtdRLwyJE3pAFDN5Hz+902rRv5ID6Wkznv8HGZN6DIZ+sVHP9vIlCTlJ4
	 9W5lrPKZ9yfFWbALHn90I5AL9oIvdWee9RtSSPdxlOUauO+l7PvDveAiCcf1Jvh9VPpQ8
	 m9xSInNb4mIguzfx+gZni62kn1bd/gHPva8QnLtQEXrxb/oJpa1jbNZesAuUmDR0dKl2j
	 QPOfSH7v3as4X/ltfvM1V0SumY77wXbz/CysKG0xVu3W1VHy5wmTeCXLmdeTPY42EAPXa
	 FFubgQSnU8uwiGj7oueUC4iKhgzKNA8ZX9sGFnV1miyNqZIimWfWl3ACfIRLccJT31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp0HsSHO;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0183606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0183606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp0HsSHO
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2417f38baso567907b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797685421; x=1798290221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Mhy1ByKSwYZFBwKn5vIAJXrEODGpLlKL6V6ueCmH5o=;
        b=Jp0HsSHOJGadJniinCnG8UUzo3RYEtp2kj6e+4OxqIKJ1WUSywRCus0JEHmvb9sC5Y
         0Gx7vTxLON3TYGcJ0oSF71+xyEi5EqgNHDk4rSXe05L+0/sK6KTX8kMI6NJpzalcFYDq
         +BMqgx9V7LOt0GlXFkIhypSPVhejz2JXOMRzquiyS7NI448jawv1eHq21C5DdLh/0Ox3
         L8lbmAPU14374iwEstDyJf4UBBNVkrNgM5RexiNZXcVTOPXRJdDuLmCqINGYzU9CW8ho
         7PbDLP+obQhIxXSiQpolu5BAJ0OIYgATZXkHBpmqxsTOfy71zNkquqrBQE4ii2JwlN+t
         bgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797685421; x=1798290221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Mhy1ByKSwYZFBwKn5vIAJXrEODGpLlKL6V6ueCmH5o=;
        b=VqEzWU0BjmqRSiTQCnLMf+NLMV8IpSPn35VCbnCNZHMBXjADBOU7dhST4kJYTmMEkW
         24IkcZ8Mq0y1L8ro15yvtiQPV0/RPzIuYCpymosJLQ8VrnnlaOiz7i8pzvJMwa7s+zNE
         zfzvp/YHWYGqi2kuWoj+IxWpcAi5JgNB0HvyceRUmfoEFVyJXT2QXbTkGLHuGtgXR4qY
         S8l1s6ejGcfknUc3nJlV92dWIPPTvNlmSFAFV1XcHmD+xgIVbhkfQbUKYnAicCRHAKVB
         l7E3RFputVXS88NZsr6MZ7AEEoagwYI/1MQBgQNkANv5gXhN0eroP1Di9zWNTroZs32N
         6DCA==
X-Forwarded-Encrypted: i=1; AL+hErH7l9psMPB4hAj9jEH71r1ps69gcgfaj2zuOr8ppwvfRTlYOKLx6nIbYssUiic748JpD4jcvunZTqlzTw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8p4qyccnn1FW3uUwKplUh7Zs8qGHJkLCj2nUCRxNqnCyradCa
	6MZPp5OCoZYwLcs2nI6bzEXMB4vgPHfyEq0C5bCl6GjxukQjRYLiGKWX
X-Gm-Gg: AZFdTZdcDJSLlbxnTunV665wpws/hVZDlRt8UNJLZKB+9SsmX4kEeKikC6ulC+sRP4l
	tdGtuCwqyUOva0YLYZWW9706JnX8xueIcocw0KwalPkxKMpl4V1qxdXL6jFJjTZD65wP4MrYKEu
	5jg+AUt/fKgXVqxaWFY+TXQOcgMDSdXGhSBN+1K5w9S/KXfW3qFAUwPcl+DldhcnT3l/EjwwJLQ
	hAgTJcMO9Gsh5ufr6voQjEJVF7qZ2c8i5ePVqxYHBNZ95FbFVqsrJt6ReLzX+VJoyFsBY+Vo7/K
	RI9JvYNrVA8D8WCHN2aE5RUQFkVPVl/SadywkW41/WwQsv/oQXyqcoClKlaL/NGGP32182HNTy7
	xwlGtYLAvLiqM5Gz3ORrY961Os8z3XegSRG0PHIoMQOUStGdso4WUBzOGrJ0psP9/VQvXJNmubf
	InbuQHPVVvwMFE3JShtLh+JDYJchiSLGnP7tGUVey8+HdaW1T6yXrxuVLBhUrcz/Dz2bbgmcD9U
	jKZldX50+vEPsmKxZlqjYzyr5HLw25c465ax/t1XJtBBGWjia+g7EZM6TfbQGyOae6FyYmGuAIA
	Swyt0XDeLTjrtSiNns5iqplcJCqvwrMRw4CH4TPr1Q==
X-Received: by 2002:a05:6a00:3409:b0:8b5:9654:d331 with SMTP id d2e1a72fcca58-8f245c6424amr1317808b3a.0.1797685421068;
        Sat, 19 Dec 2026 05:03:41 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm1311290b3a.26.2026.12.19.05.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:03:40 -0800 (PST)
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
Subject: [PATCH v33 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 22:03:34 +0900
Message-ID: <20261219130337.3527051-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayY-vHSsbZ9rlx0R@google.com>
References: <ayY-vHSsbZ9rlx0R@google.com>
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

v33 rebases the series onto perf-tools-next (05ea09167e4e): the tpebs
ack handling follows resp_fd and tpebs_mtx, and perf record now only
guards the retry loop because perf_evlist__remove() in this tree updates
a group's leader and nr_members itself.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 193 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  49 ++++--
 tools/perf/util/evsel.c                   | 110 ++++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 512 insertions(+), 30 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: 05ea09167e4e455edafe3bb7d8e2d09e820675bb
-- 
2.53.0

