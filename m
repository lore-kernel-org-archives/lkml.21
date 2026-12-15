Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366484;
	b=N4zBq6EkIZ+urjZ35IK7mUzXwHwQccZeeZKw5xBD3FlvEv03bpbDGa7Xt9LtgLag7vyW
	 FCvtLOoDeKizvQftpzHGo03kgIudyKDk6jauBq7WU4ldCAMsOaYwYbUtskGcx+Y6XEFC6
	 wB3ZolpLf7fRBoy+5Eb7vSryLoqjcMWZQ7f5bfn0seESDU0y+QPFkq063yWmKLlA30Ufn
	 HCXR4LR1WakV3fEXqPoGSf2jOx2nvwyZWLWsYNqk8dz5tFBtjOklV9fIu5rDaeDNWazIU
	 hozuF+HeGx7pWfvT7d2cWWAW6A1Rllj08f6P00tFIlsou61kRRqn/D6g1uNjXBIHpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HuM86E+HyLjUx7MzWW0TFcTiJ3LhWVNNR4DOpwjQ+SA=;
	b=pWvQu5rinPOJ5YYQxDJKVmhL/mftZ6ExuE0og6ScAurA/94U667fq/yYbKbIaG/G/29D
	 kMqOpVeBllnDhlV5vHFBgxO8QYtYNaRf32zsY1X8GQjlHTq2yYSRQ6M5y5zFlHMGXcWDY
	 hNmIiRqalXikBZM+lI02kT+0OXsuVoKFGlGWcsCc/dfM2mOWIzPfhUA6vGHaleD6MnyW1
	 P8t9zcDFdnAb0eCuZ9D0F8QFoC0FiPrvyI05eTET4EPktcyJ4jY037C93hjqERyn/Z46U
	 kh+I/iHk7rXqdzgo6ikDq8+xqPbM2LxBQkh2/pC/XWezMKAYkpYof3BYDHqrbDqmsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXWzAHkG;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98996606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXWzAHkG
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so2903194eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366483; x=1797971283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuM86E+HyLjUx7MzWW0TFcTiJ3LhWVNNR4DOpwjQ+SA=;
        b=FXWzAHkGpF5qxycGFLwLtqpYaANHB2VZCv2sHMlu2rGJuuYTtj/gOLYWafsjoUEII5
         qxqGdr7x5WWkH4AfQ2Jj7xjjL+2ap95mGT2OwjWFEqUkY8c6Ei6eY6KO+srOmClAM7Cc
         ySMAgJvkCxh3/f7X3DCGwy/TB1k93QoaL6p5VIy2wuDtWzRkdWRw8tg5tJs1tbSEE7YW
         ARHzWOAmdJsE/FRr6IupX9RJT3xUeTDgIsp/i5liBt23SSU7p6O28/LNTp5PhSI+sxmK
         IJxHnsDn8CRynFN8hQNxRvIkKhsjvjwuJF0no+YPWkcMj3bCA9Foc9q9SOCp7pRo+sq/
         oOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366483; x=1797971283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuM86E+HyLjUx7MzWW0TFcTiJ3LhWVNNR4DOpwjQ+SA=;
        b=CW/aYtqEhLFxkKdH81wKlrHnfrMWKKyiV90TXFXvbANQ9ENaf9YQSzAxNshmu9fZDc
         VRRZKl+Lu6EhFQRB0dAg0rEQMn5czCs9Q2U3KzIxL7nsknwiWtcVs+p0xCG9asna7M79
         jvTwhPpYkTS482kMwlQv9gbHJ0+QeHhqDKRhGHnGS4HeUc49uWTKTjP3zR3v7JE6r7UH
         Wqt885qXL0Z4mlMvNv6NiPE9TTm4MWCQ6/sKyRDDM6nSw4vdXUFk+A4blcZ0lI+q3IgI
         RNR77xeT7kzW1Xi/CY19Nm8T8DcvmsXOYw+ENap8O5ad2PPoa7IRfgkJ0OVz+XucDFeA
         WqMQ==
X-Forwarded-Encrypted: i=1; AL+hErGoz1zJwWI9r2Et0YUNqgYP15j2sXmprPDinxgtZLuczOIO9xjWLl77PuzSmrngV7+zyTE5+OHC4OcAGYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTYdsFxb7Ie9w5a4G2pFzjOksOHUrrssM4sPFKudo5YxEWflY
	NcRhYV8lARwBm+It4g2gb48yMJ/s7Mqg9Cc8phPAbIGiS3MRvQTVNxHF
X-Gm-Gg: AZFdTZerd4fdU+fv3rvSoFK0pvuSXuZjQ69u17UCMD8cFaaZ3A1AmNvlbv9h6HQjq9j
	F5mYNELsH12G3Ck7IwZi+CuF/zmOyaXYklFhpZuyeN5Ooxbqc2eER10ZuOPMC9DmyCK3THiDvHm
	dv/a1gCrPizSBPQAjwsKj3mtKxtOIwbALms7TacKJq25cbvZCoeT8SereeCBwTGCuCKfGgU8ILK
	qytFkd9s4HYDlsYhObyWDEd5tsZx73YA70ZanRVfW8sVaCUl4swo06X/Z2Oy6dz4uN4/OJLWi4/
	gL5QD12Udvqge5tAYP6U2Tqoj9Z8bPayRMLgIkAZ1RyaDOIjdtT7o86JYHgwJeH0YUebt4dyrO/
	HAcNrfMf8A7fkIMfyemrRskX4boUZLbE0jAE7zZppO/NBsUANOlzNFvwnAHykNJNZv/ANp7OZjE
	w3reblkZ/eK5+7+Cg9clrMp2KzMT8f5sUlj/mpgiac2ST7pDh3TszeOsgbn7LAYhr+2kOxmB3O4
	9QJ6fd4OmZ6jKmfZma5bMZRMF0bluZvNuuQulCg2Vz6i7yyv80r3h5EUgkxppvkcfRgeufsY4cl
	Xv8jyhA+4VuFwGNFRpq205vNbbamCs20hjSPqZWPlg==
X-Received: by 2002:a05:7300:547:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38a53e2ed9amr742053eec.3.1797366482615;
        Tue, 15 Dec 2026 12:28:02 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm6582951eec.11.2026.12.15.12.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:28:02 -0800 (PST)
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
Subject: [PATCH v25 2/3] perf record: Avoid looping on a weak group that was reset
Date: Tue, 15 Dec 2026 20:27:52 +0000
Message-ID: <20261215202753.1520091-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215202753.1520091-1-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
 <20261215202753.1520091-1-takano32@gmail.com>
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

record__open() retries a weak group when a member fails with EINVAL or
EBADF: it calls evlist__reset_weak_group() and goes back to the start
of that group.  Two ways through that retry loop are wrong:

- A member that cannot be taken out of the group, because
  arch_evsel__must_be_in_group() holds it, fails again and is reset
  again without end.  Require !pos->reset_group, which the reset sets
  on every member it took out of the group.

- evlist__reset_weak_group() returned the group leader.  The CPU map
  propagation can unlink a leader whose CPU map is empty, as on a
  hybrid machine under -C, leaving its node self-linked; putting that
  leader back into evlist__for_each_entry() walks its node forever.
  Return the first former member of the group instead when the
  leader's node is empty, so the members before the one that failed
  are reopened as well.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v25: Address the review of v24 by Namhyung Kim and the Sashiko review of v23.

     Split into three patches: the evsel helpers, the perf record weak group
     reset loop, and the perf stat check.  A weak group (:W) that mixes tool
     and kernel events is now split before the open loop, in either order,
     instead of being refused in one order.  perf-stat.txt, the commit
     messages and the shell test are trimmed; the test is 162 lines instead
     of 480.

 tools/perf/builtin-record.c |  2 +-
 tools/perf/util/evlist.c    | 16 +++++++++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 085d3648a30a..d12cd368a9a5 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
 			}
 			if ((errno == EINVAL || errno == EBADF) &&
 			    pos->core.leader != &pos->core &&
-			    pos->weak_group) {
+			    pos->weak_group && !pos->reset_group) {
 			        pos = evlist__reset_weak_group(evlist, pos, true);
 				goto try_again;
 			}
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..4f9168d28f9e 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -2217,7 +2217,7 @@ void evlist__force_leader(struct evlist *evlist)
 
 struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *evsel, bool close)
 {
-	struct evsel *c2, *leader;
+	struct evsel *c2, *leader, *first = NULL;
 	bool is_open = true;
 
 	leader = evsel__leader(evsel);
@@ -2233,6 +2233,8 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
 		if (c2 == evsel)
 			is_open = false;
 		if (evsel__has_leader(c2, leader)) {
+			if (!first)
+				first = c2;
 			if (is_open && close)
 				perf_evsel__close(&c2->core);
 			/*
@@ -2252,6 +2254,18 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
 	/* Reset the leader count if all entries were removed. */
 	if (leader->core.nr_members == 1)
 		leader->core.nr_members = 0;
+
+	/*
+	 * A leader whose CPU map ends up empty is unlinked from the evlist
+	 * by the CPU map propagation, as on a hybrid machine under -C, so
+	 * its node is self-linked.  record__open() feeds the return value
+	 * back into evlist__for_each_entry(), which would walk that node
+	 * forever.  Start again from the first member the group had, so the
+	 * members that come before the event passed in are reopened too.
+	 */
+	if (list_empty(&leader->core.node))
+		return first ? first : evsel;
+
 	return leader;
 }
 
-- 
2.53.0

