Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502035;
	b=YpxRcfXIXmnWjlAw/S4A1HksTg8h4/nEEJes7Ke/gUDz3XypomyvbCNSOJ1LZSQSnTx1
	 HY+KDqv2i12ZUUkAXxrNuVE4UY/S5zmVSEi74r4gX/0EsWBU5ex4YiSG4LEs3n1pQlsXi
	 l+gLU3dmhuOhnaqBZCZPfF0gfxPWg6QKP2Ojl/5HQxsvsYwq6hgFJopRMir2lvvvuGwin
	 t0tltv96NqQ67rA5w1w6+/2rECxR6XEXYqFOmmKlreG9Vf4cgTk6k0E3bi3f7duz7orF5
	 0WhK9K8UoENjFiHkqZXbVNxPOirZEV2/MXWwO6uVDaEjAp1aH1Kwv+v8SC98fPK5UBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0xVbGG6ok/UVQ0IbLuu7DBwoRZuzu/NAxPUh7Q0GT4I=;
	b=uW4/hJjJ2qhb3rJQwylyfSPkrMbn6qmys8iYxtoqFGy0K+tiQPItv8nIdT8gq3fnf9sL
	 F9kcf9FsO3SE8WEBIhIQP5dliCVLEJRCDwMVTy1b0lvduww1iSEl3QB+XrkbbSfasEIfE
	 8WllHLBglTmACBmQY5cXmGQ0y23NrVqZnMyk3TaiyDqFUkqSTdnfs4EQsm+Jjo/qLt+QM
	 VKOC0xpjvkA0bTSp9mR8HWa4wv6EU0ExLliL5ZpJQXCrw90qISAJnSVg2bntA9kU57ExS
	 LqgxlMFM0RpoDrACvuRCfdySyOq3aYB2ADCAecsz/NKg5p5BIrmBMfH6jP1bnJB0fVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEIJcHkX;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDDF606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDDF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEIJcHkX
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so294659a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502034; x=1798106834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xVbGG6ok/UVQ0IbLuu7DBwoRZuzu/NAxPUh7Q0GT4I=;
        b=KEIJcHkXeWGvBkZ+v0T9fYymdv8dEtpF19o0y8tnVMpWddJYoOC5NgfUb4AhtIBn1A
         ueDHzbNNoO3gyVW0X9ai36YR+tQlY3uKN3rGMmDzUuWcpthrT9HmA5wSDm2Qtj9zLyvL
         S7tEynXN9+JU3rZtPfxUERIXPzdyxh/xEqSKtf5/SDDDHR9O5w2P0NsBStWS9VNSAbdO
         BUN2IZmE36tb+dhMm6MHxazCD7SSUBv5MwnLPNitRcOtfWxYym61Z4rgm0mBAI1Dm6T2
         7OmcXXqw02XdRkj1WZsxCu14eKO1bss9DvQrGkfTIh5N8A2BWXfLPC8VgeDPqHjJT8QE
         zEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502034; x=1798106834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0xVbGG6ok/UVQ0IbLuu7DBwoRZuzu/NAxPUh7Q0GT4I=;
        b=Pi8CB9YRl31YhS3TPzdDJaJB0TS9sdKNIFUyGNlChScKdgecijbzrRPSlZqnzKVWIx
         p7WAi7s0NlbdvqWrMOzweIjrwTX78D/vbpRxDXVJwrRHJpqLEic8T/8JL1w9aST7/H7g
         YS4LXAaA1GIz6c37pIiVEN9yW09CcyJzxTMC24FFur/JouHEJbsRt1WdI0tHWa3fUd5S
         +cUxL6TlKCfxiaYT4l5VtCbJwfATMiSz7L8Jfnm/bMeZjd3Td3KmEfZBFEv055s1Th4i
         1Qo25y6JPBPIvdBUWT2QKzpS4kzdNgMNROtX7mQstLkWwpzrtZWj7yjDNplRufWKbWKh
         wkZg==
X-Forwarded-Encrypted: i=1; AL+hErEte2JSCmeswbLbgkwThTEEBs0Ey7e/01nZ5Re9StuDkVUE9HtfO9dhjmkFj7H6rxBqw0pGZkyDkXE+cmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhzPbqhuqheaq2a9w/NtAAy5ZcEzVfA3E9Gwh9XRkiu3FsRRP/
	coYCx1j7g8aShL0pPofLijYR/h6VOKUFj29bSN5xYMXuNJNu8ziBm4vN
X-Gm-Gg: AZFdTZfeFpZw8KnVabLDmekNWt1Xdk+DEm/yqsIDaXUOvRJA8VPiwgrW4JBdsWTI+pc
	YXTdCEj56l2L5+HK+1CXna/lchYqQIEkRylTkLkYgAX/rnZ2eGFIV+uqOdqp/FdcfzpsixvCXjf
	CHtHpLwczXKQQUkH4Zd0bJHsY3AI5pB5zPc6O+5MTazMlE6bRbpa12d40V94neaIvWfe3WmHqrr
	Gjtqz3WCZioMuP4z2nLftk/t3B6amDDDn7gOkzH2kbRPgem7HXagqmUBlqIuuGTdO3GFumKGDgh
	3cms+ZruywAMY2ngMTgfGfuQbngmqfjgcTEAuDtjxZXfR31Re9Y/UfivuhAuz2TjFRERpD3OlYO
	Vg4AmICcJK1fB4Ra0RLsMGzQ1BgxyeKzx3J65mPJFA33UP+P3acL/zMepTFGLplMrRPvLKlkh57
	cNWuWZbfBipBlnsys2snMPUl4/iooSedHHfN3/6wNQMiQ3B0cjXFeomqAMkrtJBx/G/gBqg3TvW
	Xcl9gveUhoO68G6NzWBSCUjAqN9pxqqqUzwdxsEF895+qBIKbiSP0mxY9mvPgiVzc0XRlmdhTVM
	qEgG0bacMGC2wrcCnpxHw7W+fvzyOjAjRxVA7L5lqg==
X-Received: by 2002:a17:90b:4a8a:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3b97cd035fbmr232175a91.9.1797502034154;
        Thu, 17 Dec 2026 02:07:14 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm16053853a91.0.2026.12.17.02.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:13 -0800 (PST)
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
Subject: [PATCH v29 2/3] perf record: Avoid looping on a weak group that was reset
Date: Thu, 17 Dec 2026 10:07:01 +0000
Message-ID: <20261217100702.3502292-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100702.3502292-1-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
 <20261217100702.3502292-1-takano32@gmail.com>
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
v29: Address the Sashiko review of v28 and a four-way review of the first v29.

     Let __evlist__enable() and __evlist__disable() reach the member walk
     for a leader without a descriptor, treat a descriptor-less event as a
     no-op before the tool PMU branch, normalise non-errno tpebs returns to
     -EIO, and do not mark the thread as bad when the group leader failed.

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
index 6a7bb83968b8..faf28460c06e 100644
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

