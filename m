Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414725;
	b=hwYOpA6AdNI7R+sTHZK/PuWoalb35JcXUkgE+eefzE1BbeGNi15rH8fPrIIExMUOEc17
	 FaFu26zOyYnIBQo6l0nO/y7PfXXRcuiid+7tut/6rrtO/+lxR9C2LXwUuNv5jxvqjDsC7
	 BbhVcdswQnuUB3RHGB/aoO3zpRBr0kg89mE4S5jT2l7EQLo/q0LDm3/aWdKGcJWqWN5bv
	 fSjlurSCuDN5OJIAqQDkMp3xUCcIgEaVrvW5hfjsNh11nW3mYxqIDwbsunEHnbC1zyyEX
	 Rbhtild7Oo6EWaKVoQiCTDbzinj5fVAkg7ztzAw6NSDKYp+CiyevJanecr7fm6tn3tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzAwdKTeOyMtMShxcHyTEptWdZDazTcdz25XRWeXZKY=;
	b=kmvLkyPo7QX3rW0AB6qEA6lg7d6RltFeoo8XEkKFSlfKvkkVdm8IPbTP7pNbBNvBU5Cd
	 P3G8XjrqiNM8MydyQkgwj04ODE7MemsBYwnzQEbqE7s97Y+kSJD6fuSaGZuc/LrGFcJoa
	 JHCw0oQsn3/64hL7y8lJbaBnW3hTjAiU0KBSwoCBLwpug1Usi2WZUZ3vHIpFFQGRbXxo3
	 VbBgTKlPBfZj9y164bXU9nabh5WYXOdYCsq75hvYPdgLM6tEp9xmnU93qpWZ1Q+u54VZU
	 4jW/kwNBwKsDEWpyxBMDebpgyuJA4K96zl+zQdzHtnP7qcu4O302HGWLcl8c7sv6+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLOVgGRf;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED14F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED14F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLOVgGRf
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so819193b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414724; x=1798019524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzAwdKTeOyMtMShxcHyTEptWdZDazTcdz25XRWeXZKY=;
        b=oLOVgGRfHDZpFAu3j6tFz+Zj6Jqs5homeJDKAjzxNDvdSnOTDaa57UbB5FjeZ7lKf5
         ex2O2ZGM2zYbGpKL3aU0WUrnaLNRB10KAjA+8Bu9gDKY2LxqQYTkecc4UuN4EwxaL19b
         a7aRkh+aOpjXww+Qo8CyNkhrHNVIdGE6+nJhgNpZdHXj5VAzHGepQdWdhMPh7CPuF9ti
         ZTpYaysZn25SR5jkjUFfuc87h4zy86nxb+bxyWyAk4WaresDGABNm8wOyTKx9aHSDbP9
         kYT2nWYKvrsrCZQyIFFssjQ1l0PFAcYUMJ98/odxB5kbzTjMapdTJof+3RASl5+29HJ1
         GUMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414724; x=1798019524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzAwdKTeOyMtMShxcHyTEptWdZDazTcdz25XRWeXZKY=;
        b=zLJhSs2owC3bz1x1BDk78DxXO1O5rjYJ+LetCRYNo/mezphx8YoC1g5ctiT6LxckrD
         Y0TOaFQABBd6FI7sh/GYGe5uYlmuyTDQBXtn9KxSDxS465cJ8EOiywHRjIb1RUz1kDMk
         6jPdrv5uAou6x0oBHDpMCIoX4kU7fPSVqY9KRqvd5cJiHr/Z/3+UgOtDQn6zM5UvJC8+
         0451f0b2dFwYfZ3AFz5Fvr6umn3j7KddoGUTzhngAuHLW9FvVaOYtqr8VGwutNimubgU
         cE1GDMDEfEnLvItWBJ1bgt1+gdSFmVp4P5hRzpKXjNLQXykS+fsqY6s9Z43gGWkkJSwc
         Uu2g==
X-Forwarded-Encrypted: i=1; AL+hErF0ldSF1NEggk6ifUgbcKCAq2xMsHjUztW+MrL8VRzLVDXlovb9xO3d2+X5vpjg1vQVXcdNKfhy8S1dewA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/hwk2MKZcklOv2bhW0NpGUhVk/wZ6r+tbOT60UktqpIQpcH5b
	qiLCDGepDMsujJttY3l2PxKMkLT2XeDW5x3tmIRzq+l+5IPTWDAWVEOc
X-Gm-Gg: AZFdTZdLjYG0qp8tkkC+JU7rxB22gl9A/q66l+RHddvxQdzmaGlHx7lj2Zf4XXAyaoz
	fv7irYdHSCXn8iegVPY0iwqDGMxbz9MqYctmlqQd0UrltnRt2w8tOou2Ij/9KES0Iz9JiBIDUVl
	qg7pXpS9nMu1AB0Yn7tnS/OFC/NEw101B9zEJuITxG0YjAVdojAUgMMkYGy2Tkq/X5mNF8ySVxc
	HRHoyNK3YtI1yMyTHQYsPsIoys0iwaXtx5B6248mFDZYaZ9fQKulatIl4nGb+c6n3wdp7m5C1Mr
	4uBiRYpW/Qem3/eWZwD8aY+RFwCCUuePOrbn0qMUCo9DjtO2Q+wMWu6yInf/FiqO0hcvT3ApwCG
	as9nWNTsY7Ls5DEOs+LSPt/Uyq0ikrpZbknQgzaFn8ySa5P0h+J4yMoknirscJvc5BzjqhX/jE4
	D9jwXQeupaQf0utFJEDYyfykxdROiaW9f9gX6BRpGTx/4G5202cGsBl4GvSPGVwa6mH2PiqzzmH
	d0KFvCl+k5QqqlYQSpIm4Y5HSPyQ9RY86DGAn8AYLhmHG4TBgz1vAGjzh9wiSg02VWlcdIcQLYA
	N4F7P7Se+xWRbvNBp2RcV0g9g0Z96FAF4/UyDCaS5A==
X-Received: by 2002:a05:6a00:2e20:b0:8dc:c50d:6061 with SMTP id d2e1a72fcca58-8f0a323041amr1607591b3a.45.1797414724071;
        Wed, 16 Dec 2026 01:52:04 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm4783607b3a.23.2026.12.16.01.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:03 -0800 (PST)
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
Subject: [PATCH v27 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 09:51:57 +0000
Message-ID: <20261216095200.2230078-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216042858.1914294-1-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 +-
 tools/perf/util/evsel.c                   |  56 ++++++-
 6 files changed, 450 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

