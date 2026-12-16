Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395343;
	b=hQ7rhclpnf6rGESUtLAz/rjAQvj3FZP3j2RDGMInKGNCeUs61VS5lDoeS3ZfaP5tkYRe
	 NS7WsHBMajMaW3yd8PvyCq3QBdQmx1KTNOQxmDl81KmASistL7MgaN+CUQKiW0BHc4B+v
	 cB8z2uBtAXxWByt8Yw9vJ6L+IwFMvXjiqdbbhyyAOEGsEPbOLTYllh82g4nTav8lp5Vpu
	 59ZH4t3kAyS0SjpVDXrcjbJq6g1KMUKgfvgAruoQg0cLHtqm4tnupJX3Q9WpTT9WAiSl4
	 InPfMqf8Mi1qu7Zg4fVZ4abctgPSOz+dez3GLcBzqYHPSPKvehwSYMkBeDdq1o41uyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwOcKcI6Q3YfjuEZmqJbNmAwEDmE7yDEHlQV/1pwRm8=;
	b=ckBEzZzEvz2MkPs0vNSj9XFWBuMkc+Lb76T6pqqllkWy+0JJXhpHRicytOeU386kssNf
	 Su2EX+40/XvrOMRFAYiVV/G9tqx89IxwEvOlZD/qrBjiK7o3s7Aq3NmGxXCeAumOL6jDS
	 0ot2sFilscspCXkNs9rLXCNWuu95F3jfDhOpay1Oc4zjABBM0HYuqQY3nr4o71sicZsB9
	 AL/mTYAkfO+Ia6gEwuE4puGRG9u6J69DOyyKuPpLh+Gsr3m9dmrUXEUdR0QHfigqVSezf
	 rmeJXcYkg9/MnEPvLsscb90oxaJWYmw7rKQEUN5prx08BooRBRnk76BJO/82ZcUL3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZ5B3h3T;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087C4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZ5B3h3T
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2494325eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395342; x=1798000142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwOcKcI6Q3YfjuEZmqJbNmAwEDmE7yDEHlQV/1pwRm8=;
        b=WZ5B3h3T+trTgE8d7mxWMinw68Q1d+nVsqdyHcQx12DxJyLn2cJi+195EWCwU9YZPT
         VwQaxPo7F66QvYqlllYKWOPcTjABF4Fjn8lo2tJ6qRqZxJDCsjXaPGWbeoYkZ7owcT+6
         aQEuq2u/agcWGSeVx5BI57/YjPlVE0A/dAGTxrHB8YglekuSSaN1f84+pdSuSxcNGfAs
         +663Thd/fLIRpn/bZdIPy/nf4SNNI2L+OASPvHXzmVHQ33koCXUd+3lt8jNhdXZ6RPAI
         gRuhHEIn4WQPBlHBvMSRjOv6dXUDOrZ9phJKzQohfUslDWBy7E2sCDA5+d/B0XuwL3xl
         hMJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395342; x=1798000142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwOcKcI6Q3YfjuEZmqJbNmAwEDmE7yDEHlQV/1pwRm8=;
        b=u2O+huzVJi7ySMs9GX5cLNJ2PxNvp6GDCUw9aMz6xeFnOJlBVHMPTHMrv+8ub8Dy2e
         i0dn4YVHT68gn8eO8wL+NCYPkMDIeihAEc+WxOHO6hsUZNcGk/fp+CqkWtzgnoA9vPFD
         5vgt30j9yk6SrpIn74M8ZxBZ6od3SPHFaBbsrCDCo1z3C4M2Gvzis+55lF3Mo13oK6IF
         Y/RkYSoRMzc+1/M5mW2KICDP2t0wxpIL0aG2tiKo8JpL10FwdUW4RaqURqqqkqq+CWcn
         DWzfAidbvnrWs4ZipYqM86Crf6LqZ4i0UuElabjFs4DdXUrgPeHNqXESj0yNBGbLPiXF
         4fQg==
X-Forwarded-Encrypted: i=1; AL+hErGtDCJZWa972rjMOFS/VlgvWyDdTaKnjssxZHd5Rrel6CSBc7JigfHQ3zt4Joe2Q4V5+2Qtvz+1UCLmYfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAMUQxO26CrlWuaqgeFlBf2Sj9QlfL9gtAjUkSsLOhMNuE0Xsc
	teLhuPVx2U0RssWTDuKrI9oQXX29csLlcIWGrrymJsJ03ur5YSBTq8rQ
X-Gm-Gg: AZFdTZdVkovk0eRgCBqYHe+7Yi979GBvmZiaogRbfyjFHPMY3VdNjiwGHOcaM1Zf66b
	eKFiy9WIERZK9bTpHI0K008iCux0cXQXeoGV0XNzRyQbhMJI9Isz/Pwz8CZjyCFqKSk//btVaeC
	vRgVmM835VuEH9HdDwv8x1gMe0QHnusr67DFsxq8s5QVxmtGSpF9dhFgQeHqdsEttya7BdYP8d/
	nHFD/KeZxhdEpss/1ajFSxy+xpGUvD80QTtwbuF1y5OOEFMMCELFxZ33TaOGJNlzguezOtFRq4L
	wKhfMFr4bKZWwN5SHFGQjxsrO52K75TK+X1x9goBPjYzuRrTL/Rtga9hLZOity7mHdEks8HCLv0
	ddOik//38tJ/+HsE5A3UdOE2+Taa/7mYqek+LK05CrECdtXnmPgumV4y1PQEmZS9/1RenOd5IP0
	O9Gea65LT6lpLS9Mjl+RUhMYUCYXH7rdnSA0+M8FxCOvT57Hjs+0oMpZsZXipHfrIMJNho08s1S
	C0tMnGfbFztAqAiQxbGzsjukLvPot2TddeoE56Th702wAxKzRv/egh76acGLvzdf56tPUBZ2cUa
	O/FlprbtnGuph7UIU4QiRqdBoFS08O0nTD70lH+/bQ==
X-Received: by 2002:a05:7301:4b15:b0:387:717a:9086 with SMTP id 5a478bee46e88-38a5769a668mr1165896eec.21.1797395341908;
        Tue, 15 Dec 2026 20:29:01 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:01 -0800 (PST)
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
Subject: [PATCH v26 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 04:28:55 +0000
Message-ID: <20261216042858.1914294-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215202753.1520091-1-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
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

v26 addresses the Sashiko review of v25: the perf stat check runs
before the CPU map check, a weak group is split in a linear pass over
the evlist, a weak group holding an event that must stay in it is
refused, and the enable/disable paths treat an event without a
descriptor as a no-op so the member walk still runs.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 +-
 tools/perf/util/evsel.c                   |  51 +++++-
 6 files changed, 429 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

