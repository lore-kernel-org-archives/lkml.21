Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366478;
	b=CDNAGRy/WHCVInRtawsltzRnjrK356IhYtuNd+jjcQiXokS3/kIejQm3Sx7aupQ3y7A+
	 LZY4L6SmL/xDk0bbwAev1OgDa7WEl9N3a0kWJy5xAzKclr3UqJL61UyI/w4CGsSFqUjRM
	 PXmu8Lz/mQ7YLdvF8RbwpvU+lRQv+sfDanJmUkclWSxNe1Oit7+s2G/+PSbCq9hO7f6KB
	 fgT9IkT74nNApDQfzg58QPU5z+CzseaMu6VMILWEukW9s9lLKqxIOCI5yr99Z/aq2cUnf
	 j3deD61h9tX0lfR6GXYRQMbCuPHcbGLWsAryd3ZY6mP6OUwOTknIsHvrfT26rxAOf0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DzMA3x1Ejh73WbRXPzHf09qOgq4u8aaUriHms2XZYbo=;
	b=ZVh9amHWnLrZoqspA2/+tSFTgyRL5/C7UFAxBcgqvktPG/bhz9WvvklPE2tkqPQbJFNc
	 kYSVIn3fcbifqQMX7VL0J1cUFeim9T5aTDa/Zbb20M/2K/RaSpjpzsl9hzXeOAdcesxnB
	 nYeFiyNI531EtiJLkTWTtuB+kjMW7otcinIX7//M5VwkT+AOvBy/oIySXiYv45VpZHOLz
	 xzVMOQtUTeaKpOGHrZKsHXCDffugV7MvL4bD31QcfSWYrQEUS8P8EmFk0HyHYrQkyVtiI
	 mzDSyjlC7jS0FYEG8EA5jZWsrltmUGcPz6NxlnCfadfjrL5Exxd/bPXdpbVlrdqDALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfRVh6uX;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E83606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfRVh6uX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so1725444eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366477; x=1797971277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzMA3x1Ejh73WbRXPzHf09qOgq4u8aaUriHms2XZYbo=;
        b=hfRVh6uXbVP/dJG5d3umlst68FXdlvsFCcUBqoOusbD+uRGrabtTQuyTTJDC8/MQ4A
         TSsG2KcKmVL26hOkF6RUfpeEIEQa0Fjv6MXG/0+hhllERJb0Zwtvf9sB9EFacSVJNO4m
         f7uaBCttYCLi/MrB6/KM5c9by8nK97zVDgzHrLTQxsp+tNgK0FWiPg6T9p76EZjSqa8b
         U5jXgjM9A4nQ/JvVxSJeCHNFojufR0EPjs9HgOJ9E4JQkA1ENW4V/pUekR7GWg4lJvnL
         b+XqB/bcj2F8jKC23FYoDKZaKCUFj+GUBD+FTK+3vnn8uZ4hNiiCDdLj6IAClDjeK7qY
         q5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366477; x=1797971277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DzMA3x1Ejh73WbRXPzHf09qOgq4u8aaUriHms2XZYbo=;
        b=B/sRe6juiUzvyRUrt16wZbS+QJrRr6d/UIQoLTseVxlAD+QQ5h+G3rwShi9iwxpAQn
         gxa3hHUfCbZRMfV6JSOChkyJ6VbSfW49tSKdE6NuiuhLPdf7EN6+bo19fk/vdLS5/X0e
         KCjZQ/8n4fSYa+LMCLDMVKFJUzrbGSG5spNg50t4CNr6W58z0kJMvxXzy/UGCeRajL65
         WBHRr03fMioeE5ZjfuSZty2o3AvVf5ZqUarLNY/iUywTg3x3t0kFlttUOfYRICwCo9zO
         P61uuj2IjlHV9Wi3m0sZZ7SWpq8VTNtM+/0gCVp1aoWgqjP31k+DkaXbZdRKllkVz0L2
         4sXg==
X-Forwarded-Encrypted: i=1; AL+hErGnIB6Wj/XAkJ/zaWhlN8tR/Xvs1cGB/c4s6mug4e5yCBDaOymYTvT43gXFdo7WR2gdbr1Aa/XGYsGQwy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uENiOCY0IiToFJUzgsRfR3E3hXlhZt5FK/70C4iP3KhJTlma7E9
	PogLjNe+lVHIWGblFaoO5F1Q3/n+OkiDYbtMXOT0Jhhct6HY6F47OPXQ
X-Gm-Gg: AZFdTZfGEo95fQT3lD/OuEv7T1lQJQFQysjV4Mru+Gdvck99urLMPXoneS5gpl2hukt
	nKcb9ch16zB1oNUfUnlRlpAFn2A/mtW0bFi2fLEXCKVVrywhuQJYXCO5DhiQ5YsArOyyPLJT4pA
	Gn1nhlXqp5HV/UIuAOKZlcQjAO+1MQPIL2/Nh7uW3q55kpaLVe/mEGNF8Txnq7OBcdeZfZy/ics
	/YR+Lp7Y65NAzTVES/dJZ994PcfAmSyFEovakBLCqX2sPAwJ0A3l/tMCThsjwadjdyLHNUuzvox
	jHYL1b+nivDjVjVBOP1Xjv0xeC4G6maNYVKW9XZdfNDYpCMqJZRnVJPj3BxwK+YtPS/fa/m8gRf
	PGB5bWrrohQsZt4VDqBGKkleoYJG+VpOJ8C3vYpAT+pP0eYS3S4W+CRzFKUb4HiY3/6r9sLhkpV
	XSXr25ztvrj6gUziouswUBv6g1bkGjukTrveglDbhoIBqzoslQykhYWXhTpaKD/NOOmBpr/P9XC
	yyW2g+va+O0T5AZ9txl8K2SBf2SpKqTkXcdCg42QJ1bIrtTeD7X5oKAatG0hksWY0mjIXtN7G/K
	dBNWXon9EQotSm76/96Nn8nWwu++HDHfhh/jEn1Hw8XE2OlI05qzcLKpnNrcKVg=
X-Received: by 2002:a05:7300:6d2b:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a544144ebmr588397eec.22.1797366477368;
        Tue, 15 Dec 2026 12:27:57 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm6582951eec.11.2026.12.15.12.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:56 -0800 (PST)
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
Subject: [PATCH v25 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Tue, 15 Dec 2026 20:27:50 +0000
Message-ID: <20261215202753.1520091-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160512.1227308-1-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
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

v25 is a rewrite after the review of v24 by Namhyung Kim: the
independent fixes are split into their own patches, a weak group that
mixes tool and kernel events is split before the open loop in either
order, and the documentation, commit messages and shell test are
trimmed.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 159 +++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 ++-
 tools/perf/util/evsel.c                   |  53 ++++++-
 6 files changed, 395 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

