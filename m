Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520172;
	b=FYkvlb5BMIhAUxoYPMtMnciXHtdGM5gDx6GYZzy0r7BbF1YfhTpEQCAATWJA2Ye4t41H
	 bjIO6n3OYhDaf7eWHWOTkkNQroRgCx9fbIXjMiUhlpfXm3CJ79L1OlM57fqSJ2RrKSuMe
	 cvXj+XB2aTVLathFj549QnryQ4m1hE1Jj3kaNB55XB1Igtk5FeEb/rnEKS3Rf6kDqDoH8
	 LCYcfGT/hJkBS+H9JZ/DxDKY8T6QZWS5hPMJcxKMBKGGyEvGIKfF6nEQ3XgYdE2EyPPHC
	 qNXPguYuMLI1XY4Dy7WJxuJT1KqakBtjWLalqWRlDtrKmX5InZy8izoIlLIhpsIse+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHClZo9K80OOv6PwUQwE7zZBSP2a5P4+WAdRCxLCzZM=;
	b=12kDrU2J/VWrOoNEH9/GNCRWRsvIniLbmkXYGrYqopxXQy4R+VUEiK2rgUPNKfQ0seBf
	 QkkpJjEOiJEZxL+6L0Rb51RhPk8TWZykEuvDX8v+PwQKIYYPDCCip6VcofkzzEF+0psgJ
	 yjZWn8Qa8D1cNA65JVzp7kA6DNmCQmD6H74+g83eKJsY4EdJ2Eu+9eobYmN2sDxj+ljYZ
	 DeAsuWjoHqaZmDcb54YkEzoCx/nxpjQWBIiYDR9XdcJ/t08WuTLOqrGsH+xIwuRkYvm26
	 R/2W9KjlzMSo79j6yIc7R4/2EmnU1qYMQBiPja2QllKr1LDL75cGqpcMkLxgWiQN+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUPRV8M6;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B28606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B28606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUPRV8M6
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so805787a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520169; x=1798124969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHClZo9K80OOv6PwUQwE7zZBSP2a5P4+WAdRCxLCzZM=;
        b=pUPRV8M6EkMuWLc1doFR2SRio+obyRObuHq67ZEzHNYNL2ClCyh8MEfuLAVYJe4qqx
         yE0F37LlBGBUBUV8VCz8QypIgoglIrjwjIRyDUpWwngT3M8q5WpW/HT8UlrppTFQ08uU
         tntzxoOevfOaRpvPnxQ2xcLugnzYMpXWa6BAuFx6+PnPZKvi145/JAhrKWa2LGNPAh9S
         geJH4QEvjlab5393UL+t1OIjVbMDrNzj48UeVQ60iJk7EBjB1Y7mEwnoUCrqFSKX20jZ
         qrPBzkQ8sCPpQ9LoGuZNgHxMcynD74tBHeFIWT79dOorMSPmicmYihUKD/25T9pRNFNA
         XCTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520169; x=1798124969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHClZo9K80OOv6PwUQwE7zZBSP2a5P4+WAdRCxLCzZM=;
        b=DSn6aYrhnBa24o+p6ZVtWcWAVQUt4bA9Xw0HjT0lpeWMLDRTJXq7HMXUWNyZjVfnkz
         eHgNjEPK0+DBQ8tC4g9g58eGiacVxs2xfqTVZ2Uad0ETZLP22UUZZulvdNMLERlkznVG
         EzqYP+zXilXbnbIuEv8ls0AYbCsNY0rEam90Pq2o63A6DSOhoen/X/OR2S+Rtpt+Donp
         5yO8iCxAMw9d0Z3Wjia5pVoBtCjQZbyxbexc8EqKAFyMP+hich6X8n9UshmcCFSf2MFw
         9pkjycP8VuRUmW0fW01PopWXldc61DZyd3Wxj/9L31aAZeICvBtPbU2hXN/kKILRoEnw
         qOlQ==
X-Forwarded-Encrypted: i=1; AL+hErF8jzKBW91rZRQvI1MNbKOKNgXNlnwG1pLansf9UBzYb71ljRZb/wj0Gt/Y6jQglCOxXhPykLMMuaF0dho=@vger.kernel.org
X-Gm-Message-State: AB4q+uETXWz1L3I/wsnnxmd2nALB7aDMwc7iFtYKw3nDijYMEXUwogzJ
	pY8+mGlzgGz0BBHQbAj76LEDdY+Idy8ElA0T0vUqfIxJhuy++CAvodyc
X-Gm-Gg: AZFdTZegKcRgpm6VfMvYBFrD55F8narV+URoqDcXKEjI8piLZJRKjUfGONRpBQPbunV
	Ipnctno8F4eh4wd4QwR8uLfanUJSOU6riD1bzG95EeixJbCbVi2FrNwypXbwzi8B7PhbQmovZWx
	rVBfLtp9QoXYJwkVO1U3yqy8RxKKoiruJj6J+9WBbE0UfFYYgAm6H8E8Re0NbDgztmRSAhaRH5g
	LoXdFrdbyngGDaMa5GFBHwjK/XBZkz/DEbz6U4bAny9uGbjHJCfumPs6SJBSXWnVZKHPI7t0eOG
	mDXds5AJms0gxKEfeRuF45EvbTEArPs1aXo+k0gV70GVWzhgUFXKYio1OH3I9vBjU/dReViXJbt
	g33KxB04/BpcrfhcLogZymAVG9aMzWqnf0hC9lBiYT9rY+0hUQq6vpC94W1A5YN9Uvg71QehyKC
	FIWFtyeuJEZtOtlWpDT/Xb4wDhhOAWAhgQYlhdSC3pIHZJ0vIZ8yhILAZkz+y5kke/FuQGWOzvy
	RRe2nU3UzFkN+KMo5ZteYQ16wd/HxZbxodJckTHLIAddoxpMx+y5t8CTZwsPCphmkURSAi8n+wz
	sx4w1GoMxVLd0yeQFVZW+OJkzHTqDZ/xxf76dgsA4w==
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1746782a91.18.1797520169308;
        Thu, 17 Dec 2026 07:09:29 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm6906627a91.1.2026.12.17.07.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:09:28 -0800 (PST)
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
Subject: [PATCH v30 2/3] perf record: Avoid looping on a weak group that was reset
Date: Thu, 17 Dec 2026 15:09:18 +0000
Message-ID: <20261217150919.51959-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217150919.51959-1-takano32@gmail.com>
References: <20261217100702.3502292-1-takano32@gmail.com>
 <20261217150919.51959-1-takano32@gmail.com>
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

Fixes: ee27476fa300 ("perf record: Skip don't fail for events that don't open")
Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v30: Address the Sashiko review of v29 and a four-way review of the first v30.

     Clear threads->err_thread when a failed group leader hits out_close, and
     add Fixes: ee27476fa300 for the skippable removal path in perf record.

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

