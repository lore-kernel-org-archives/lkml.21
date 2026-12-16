Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414730;
	b=wxxMyUxZKbDmOq68NwMNZetbcLsCzP7KYwSpv06aRmSkRm8ZnqCElfqHjnFPVzdsVpBv
	 KCcnjsswyavMirRVu3JwEVPHgMr3T4bVNWAHRmIFg/sexNsxD8NnCFRC+69qcCpq0U3S5
	 mnGkA0drdZZakaceOCSqja8meIa3sLZ65wVz7wQ88UfHyqK13g767TWhrRKrDeNcuH0hr
	 B98eT/gn7X2meWaNqidVojH2UNP9/xqtUm4AJUHlb9MrmrQ5uJh765zrwb9d03zZaVJB+
	 RdiS0MbdFwLOABhIDY7MAf+XonjLZ8OVOir2YnNgWxFaR/blmJcMZasN40aVRwLeviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y0JcCjKJ4QcRAzXoZP7BPlsW9PCNFVpuOWia5mSRJ20=;
	b=D0prR1Zb2K+xn2ELpHi/J2GeZaxY74xfRIvESggt/NA6llvj5kPMo/gdCKwb/i4r84Bm
	 MN0Z5wVXUPT879jA46ZowgzhtVhZztCC/71cEjbetEfxckAY/Fj9WdoIeQJpuFieInglP
	 Th0CrGtN4vanNKQOhjTLz27OA3XUqbQBzdftPQRXDAHi7iIx5ssH7R2XO362ZPUiM584a
	 4v7GZx5o4/kHspIK6vFgjXBYrMsZ6GyZ40esbmwGB80ll77d8pTKliMfajUvhOenxxTs9
	 p/LA5eTCgGoPF+TTxLyAnDCTC772TuFguS2Y9SImtu69a5uDnAb/V1AFxN/oiXmXwJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTJkMPRI;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78AA606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78AA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTJkMPRI
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f156ce1844so866b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414729; x=1798019529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0JcCjKJ4QcRAzXoZP7BPlsW9PCNFVpuOWia5mSRJ20=;
        b=UTJkMPRIhNzKBWX2p/WCLjeBnFJxsDFBPDFwpJr8yz0bj7g5/HILPdJtLAbabSPLGm
         /l93ahuxuGIbFp2jNrDze6/B5R6P3Uv77/UmFFe0p5uE3CcsLYR91NjcWU1M4ZC+x/tZ
         CGSQ27+12bOMUeN6ScVM9xDkajOxjc+M0j9uMqsyHtk/JCohz92RhiJIExJmmq5K0ZtP
         OgVPQCndQcAgtdwloE8mIJcXDoY9pBU4c0dCY6mSKCrnDrOyNQIZf2T3Iu55XxqD+Qj1
         lqlyEFR90w2edjXqDKAqvs/avJ8kpPGuwK1vdoeMabsdIbmZyLSrXXYBSqUfyjxNx49+
         T6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414729; x=1798019529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0JcCjKJ4QcRAzXoZP7BPlsW9PCNFVpuOWia5mSRJ20=;
        b=lyF8J69WOwny7o4HIqE3bztgKJ6brUScUEEnu9QJ7cUDxO9w+h++YUn8MaTtbk6Orz
         EDKk4ADZdtt1HC30TYlVws2D795kH+6eekDzS5hSMS179Ts8diYjEfhPUhvSLh9Gwvol
         Gs7d+wN+xAvLWOfM87TKe5GfvejmGgD57IgYlpBIqJHuD5CsQrnbZBKG4d6lfuQjZ52Z
         W0G10OKzfzU7rghR6pHePL08VvNsw7nclY3dPvdkRMTAQ18Jao6zcrB1mulmW9n/o6vt
         sm7XYncmzfe9dNGxZmB7yYhwhOct/RXMczrrg3rSgBjxuFXqldVqLSPJQLD9rvnS+OHq
         FXkw==
X-Forwarded-Encrypted: i=1; AL+hErGHFUdUidoPaqFfcl+S7hErkHjNBVb7RSHShrVUalCwKiOXT7c0G7mMMZnrnrtJtX0X5gtNx6Rk+XGEOUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/7CmVscYa3bzn9dS1l3W00inMVNFeHBxDV5kxgetHVgcgZjsh
	0uI5xOtdZtET+drnuy/uP+KyfzkwnKTThsxVYGtG+3jIZpvSBrLQaIIE
X-Gm-Gg: AZFdTZcHIOjyeCkb0SGmx5kA15niGxnCRq44qWU/AM4KQFNAwfLXsddxcVKN3A/Fdsx
	9vqdyeFwDiTazs3AM0yj60GadFkeNttRHqZcdZDV/JRPIeBS25R6wePMXgAfUI4kI1vl0HVeP+9
	UzUtPbvHqaJsW8mIrLfxyYba1YheTUf+CZc1rtg4B6coaLotur4HDLnxF/JXgfmfFnxRtdoCLCU
	1rw9Ls0IEyaDB+vWT/C3laY4ea2n+oqLrMTy7p44HZFMbrAGUR7lwNDAVfbn1MG8jIS1vDPgzSg
	nZRh27ZCfIDtwvqlqKW63k+rO/ip7sCLpWorOqOICID41Fj9wAYpfEihPhtHBWfb9s3LaRXd4ZB
	VQjdF+U7QPSw8f/c0QNl/Dz0Hi9O4PUtrUhZYyj6iCaEoOCr045tFRJTq/28TWzyKxRV81D8P7r
	TuIEeObcHvnHuGtQVaJ3Q05FY5FLpYZJ2PNpXq68Ei0uFeSK+57xjCUujkmLSvQxiWSvQQPWelE
	rky/1Qt1lWdTNzhh7VOYBPuDSPaMR5dEYyYMa8eBEJ3nhvImUCbJgceqrQGEfuuur/+F8lRKJz+
	fBWiWcOL09IIKpxhgFas0mvNL96kQbXfjAwkwFDKHQ==
X-Received: by 2002:a05:6a00:9088:b0:8e1:21a1:75b1 with SMTP id d2e1a72fcca58-8f08db972e0mr1393450b3a.45.1797414728936;
        Wed, 16 Dec 2026 01:52:08 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm4783607b3a.23.2026.12.16.01.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:08 -0800 (PST)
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
Subject: [PATCH v27 2/3] perf record: Avoid looping on a weak group that was reset
Date: Wed, 16 Dec 2026 09:51:59 +0000
Message-ID: <20261216095200.2230078-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095200.2230078-1-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
 <20261216095200.2230078-1-takano32@gmail.com>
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
  again without end.  Require !pos->reset_group; the reset sets it on
  every member of the group it walks, including one that
  evsel__remove_from_group() leaves in the group.

- evlist__reset_weak_group() returned the group leader.  The CPU map
  propagation can unlink a leader whose CPU map is empty, as on a
  hybrid machine under -C, leaving its node self-linked; putting that
  leader back into evlist__for_each_entry() walks its node forever.
  Return the first former member of the group instead when the
  leader's node is empty, so the members before the one that failed
  are reopened as well.

Stopping the retry also sends a skipped member of such a group down the
skippable path, where evlist__remove() unlinked it without taking it out
of the group: leader->core.nr_members stayed high and write_group_desc()
recorded the count in HEADER_GROUP_DESC.  Take the event out of its group
when it leaves the evlist, as evsel__remove_from_group() does, even when
arch_evsel__must_be_in_group() holds it, so the leader is left with the
count of the members it still has.

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v27: Address the Sashiko review of v26 and a four-way review of the first v27.

     Run the check before evlist__create_maps(), set EINVAL in get_group_fd()
     only when the leader was supported, and take a skipped event out of its
     group in perf record so leader->nr_members stays right.

 tools/perf/builtin-record.c | 18 +++++++++++++++++-
 tools/perf/util/evlist.c    | 16 +++++++++++++++-
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 085d3648a30a..d13c2de951ae 100644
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
@@ -1429,6 +1429,22 @@ static int record__open(struct record *rec)
 		/* Remove evsels that failed to open and update indices. */
 		evlist__for_each_entry_safe(evlist, tmp, pos) {
 			if (pos->skippable) {
+				struct evsel *leader = evsel__leader(pos);
+
+				/*
+				 * The event is leaving the evlist, so it
+				 * leaves its group too.  Do not let
+				 * arch_evsel__must_be_in_group() keep it in
+				 * the group, or the leader would carry a
+				 * count of a member that is not there any
+				 * more and write_group_desc() would record
+				 * it in HEADER_GROUP_DESC.
+				 */
+				if (leader != pos) {
+					evsel__set_leader(pos, pos);
+					pos->core.nr_members = 0;
+					leader->core.nr_members--;
+				}
 				evlist__remove(evlist, pos);
 				continue;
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

