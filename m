Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502029;
	b=5oEJyUFXxzvVaJwMDgqpfFHli9IjZfgUZxZJiRTPTC5hLa7qTp3RHzC9FLs1kxcgQPgb
	 GNvugnAgWj9rcsHto0K6BoO8623iQ576A0lh6KZ6YFqtptjWHuUeCjzavo0x4TZCUhhLR
	 WQDcYyBG6qVdWShQQA9AVMgPfpED1YJ0ek4f+IUk/b8j0hNXc3OqPOlshPb8neM816kWO
	 EXtMozmbHRVqy2a5BsyD9V7onhUHnmjVN+HvHXT7tBlt5rh/qXnjhn4aeO2jhtwa96+yW
	 8BQt7Z6eFJsEM1rND6uXuQSgKMKmFxc4ziBRdGQQst8McqgbyjXNXi/BfRZQlHMm/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cj/4205lIPZ4J5t3yzahLosVylTPEK/SuAslqCnVsEg=;
	b=OqDDOgT8djTcNP/2GKl+EVRtm/087nm9Vue/EZc7ZUNU47sE71tZMBIiMPfWqVI43yFY
	 /wo3kR1D/93PYRAjjHTyqe+3u12Hf81zFKk3hHzcrf1UyGkf5znpC2/iQVH5Vh8BLMU7W
	 okSKEYRzyp8zMwGBRQ1zy9bfG6vvXNdLtIqu89EVaGxzZO/RoyxrZPBFQkjt7JwVSxd00
	 MKY+5T2x4ZhMiNs0a8/N3dfr7z0obUEXSa7/LgBx2OpzNEkbEkP/Zdqodao4J5QUC0UPW
	 JQiy2113wQ4tsL8+tC9CPmhiQt1fGjiE+aP45M6t8XOjX+WA2KBjwVWBpqoqWGst/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o09WfVfN;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B43606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B43606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o09WfVfN
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d1aec63541so234915b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502028; x=1798106828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj/4205lIPZ4J5t3yzahLosVylTPEK/SuAslqCnVsEg=;
        b=o09WfVfNFi1OI4ezJt+YaidqEsDQfd2lbsasAO1WfvkNktqej9FmBHcJKFC5Eg7qCZ
         0rJlG4HNYqSSsYs8SWJto3/ZCaZH5g1WnpRFtCfdjs5t1LScHsw4uYSZRGue8IXP1dO+
         UmbT/w+gJ5QWo//PNcWdjv2PaT17JoJ126x7fxs7LZzaR7e2SKwaGajZarxwhQkB1CgO
         XyA4wtSls4rLvPy+wunpEfH2xdtBtutMSLqFjJEicq7ikmCJv1rBkt6QGYADq3gx5Jy7
         arHR8Qg9cXbdd7N5S9yha0eyo61N/mkSGmnTjaNeFrFghqBpSKfHByUEgg76q+OaPVY0
         kT3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502028; x=1798106828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj/4205lIPZ4J5t3yzahLosVylTPEK/SuAslqCnVsEg=;
        b=A25o2YG6RXH2wTCyjKs2lCfHEJbxQqe+TPZTYEhQjh3hKPRP1iFslwIn5hbYBeAFkm
         rksoEoxnQ+zBRAI9Rj0TF1hJm51ja29Rp9AnVjcduYM8O/hbAFjhZVWrZZAQ1548mJ12
         BVUaEhOn79XXqyrWrmoJOo+bBNMBLb8tf5qg1jB9u91JM+M6fH9NAlmgprAZ04UDkEg3
         jVnDvzTx3F7sT+9gDN1evalWePRH2IzGWTyw1EfOsQuuBNY7e9tXpFgEpYbLWlUeDKzi
         mIrZIOVXWx0idS2vUb5Fr4TUbRNiNujYJrtNRfE/HpFk+qgxOle0uOnMRDesh0kXImqs
         q7+A==
X-Forwarded-Encrypted: i=1; AL+hErEzHMSSIEyu4fgxsZ244TSW3r9IZ6Ogw4ViluruBySvB06bLzjFHfZNM1VVb5wH0h2mV29lzSkEYfdagfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUN05cax3gYBWvxGaiil6UpunjDCeom0INtsVeQXLbBQs9SogX
	ff9WAe1Qf8Pvo2jLfduVugyA9hoqMw9DKf49QSdr5e8J4rt61Llw00zX
X-Gm-Gg: AZFdTZcteFkUWU/s9oj1Re0HSmx+3aNW6ZVPIN4w8xQ1CNvuuS1b4PxQrEco9NM8iYi
	jSjP+h3E3fKbZqJZrSA3vo2EI7D0vawtYfxJZnzEmEZFmvPyfxY8oMwDrH11rr+NTpCx8y03a33
	kPJWTtTIFNs4P1vKOMSsH3Jjw3Kv0kjULFrP7/hKIsOZdWIxFoOAZDUsjjpw/QO/dHIbadwMSMj
	os9QWtxgP/Y7h3fT+Ya5EjvuJHDXRHyXSrLXp3vhiGNH7bZc3mfQ+ocA5G8iPTqkZ1KNAjBf201
	COAqpOCgCpHiisqPbllZUdMZLwB4W0O2IBmaJwlLThC99IlQ59V/J/ziFKgQpxlD2kfv+MB/3oU
	EOnRIK7Y/bHmMHDq5haIjcC9pPC2gxZEq+jmIPyY5poL9LRmB4oz3XWm0owZoP6KSAXgUWUkR+z
	gB403StUs6gmimgjAtIU4m/Co/uMBbE60DDkPi7NE6BcHKbM2g29rmqcs7VaU3CS3Na9JGz0CST
	nspXjvGbqbULTyKukYL/qSWd92Amp2AdEtuiRokBnvSipevtbZZHR97BAU1SUG8lhVPImMUUIGd
	MwhpuUbEP67SqTJXKyA8wwzcAu3P2yh4ykMdpuPS1Q==
X-Received: by 2002:a17:90b:180c:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b96fad0d2amr1113962a91.3.1797502028344;
        Thu, 17 Dec 2026 02:07:08 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm16053853a91.0.2026.12.17.02.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:07 -0800 (PST)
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
Subject: [PATCH v29 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Thu, 17 Dec 2026 10:06:59 +0000
Message-ID: <20261217100702.3502292-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216195829.2632064-1-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  36 ++--
 tools/perf/util/evsel.c                   |  93 +++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 501 insertions(+), 27 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

