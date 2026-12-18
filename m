Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617843;
	b=F4yldvJzlOSRf3jXI0d3VC9JQepv90TuvdhURYorIH18d2DXbAbkNVz1CVKRKOEsEsDr
	 j9TIUFdGHP5tK4d5EglUnyvqQuDKcTc/m+FTlAVCb7/T8tI1N0iwcAPvBIko4Uih5bjLZ
	 ipuw6agKtbVMaYCQrKk2GvNZmmPOjibAQpzgApJK9iqVWyx9Dayq9yNrJSOGKKN8EBkq2
	 OXl6AC11BcdMrpby4hmvYxK4tFFa5K8uzrWG71ijjwMPf5WG7sbqOUM+ywqJVtrDNePjH
	 vcU/RF3i5mb/4iUaPGwChhp2RXpqsZ800fPjPm/gA2WFS0Bcimm+xhYU8QF1EQGt4fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lNTJ0Ectj4RWq1m2VEchLr+jnnh3ukcPVB1OSSwcWUE=;
	b=SpKf1PUIsMLLHNFlstPtCcxsQyAMDU9M6Lh0q8HzxAIex0JcDL9yOC8LlowNGjW4x2q7
	 ZK1Xo21Gfqwic8ojUzvem2+goU0qLxswBQnsHncV7we5uB1GtLj0VoMLA5KidhLAnl1Xu
	 uUJYbDmSjcuQIbAIQBA3HwSdfTrNKPHoo87Fp53vAvDkCGW4eSfZatwuW+WytiHMgsdDJ
	 Zt84CnO6ooyM5gYQ/UB2OT9QotTcxY+WerJlB/O23oR4dGfiuUudmOQFJQWQC+k+qZqTu
	 4bY/GUMT/a8ETPTudE4M2M4fTyjBYsp5KmD9VmL/wDpkkfit2GhtsD+zDoxgs6oJ9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkb1A1uc;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0447606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0447606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkb1A1uc
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1282520a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617842; x=1798222642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNTJ0Ectj4RWq1m2VEchLr+jnnh3ukcPVB1OSSwcWUE=;
        b=pkb1A1uc5JHdsd/EH3GJu6SdssUcme8l3s7rAnr1Jr2FjVLnTgAVYkmM/xlS2l1e49
         WI7X7Oc362AIX9N0W4XvADCzwRZRHnJb/RDlGHD/OGmxCpLSuRqqqhJLpWhhq9csznxS
         bE6iwLXVXBMiAa6Ps3aQHTcbXsDIOt6mcoFOjjlAj64OLdV/uv/tobDXBWr2WPKG6s/t
         aa524zSVyG6TWOM/vImE0D9YtZ8OlsRhm00RcSahXQvTVEBGvKQYEKw+d0MokYrvD8k5
         h43RdSD8Sr9OmfKyapT5Em7ZM/Zq0qZK2i1MpTTsWWmdRoyGa9Ujjk71pT2RY3f8rrLR
         ZtNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617842; x=1798222642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNTJ0Ectj4RWq1m2VEchLr+jnnh3ukcPVB1OSSwcWUE=;
        b=wwUNDEpFmhdYbATufY7Wv/NLO8PIC06If5JMbAebmgEVBsH3S9pQUivNBygWiTKhX+
         pA37SS3dlTtVTtqvTOLi1csQCnVbhAt0ax+ErW2GSop0+VG/mGZaAvjUdLUtgVlJYhQx
         cp7QU1x2vVLKAz0Pow9wsUDzReAW3Y2sScDAXBXPnPXVwZWoZh/Dnv9nNJcEtqMtUlpp
         5u3aOrluWCr0HrYNFjddc8WmHOHwAXRmjUIrn6X/9HWpkf/dWTaWCQXdXwqu3TfBOZQz
         xBkQX1Fz1NMvA/HnI5K1IwAKPUZXGVqNd97XdAt9mJQ9OHuSZ6B0pvfik42Wh0vLz/nS
         wCEw==
X-Forwarded-Encrypted: i=1; AL+hErENoZNLHlCnuiTOE0n/GWBRmpxCPg8rgJaKKziEODtbX5dyAyeLNeXjkCs/uLJP6URSuYH3I0m0NTnK5IU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKqj+wI+Jclvi0fmhR86Sm/n0QeCS9PxMJSbx85Naw/pMwMuRa
	/J8c+Mw/E9HQN5PZZlBqd8TZeEKM7UDKpv4hC/kLfYYEURDzwY2ru67S
X-Gm-Gg: AZFdTZfc/f3NtyjHU/G2F5e7B2iL7yafKyIuQzNSWNd1ZWcR2ovE/LPl56+IUGsc3w3
	65pWaf3UQvubSUFiKZJXRzwXMdFnvH29LijzD4kpCal4j5LPpNPEgkB3rgw/FjXYCQT+aFv7Bkk
	+ToKghn4JU75yjXbAJ/EZay6tLJjHuHUSM4BImUq0U2muQ6GLVZZT6A2HnM2c5qNQpM4xYc/HjR
	DhKmnVdOfn9bRAs1zYnkU9nLDjbdIPgNHEVh8/zhYGXJr6ffdh8jWUGPf93lUrSA8zix2NCKWN2
	sfqfjZl1oCUwpCldqg04BYA02yj/QbyKW9Z61no7sYnx3H7LeumXiDe4e96ibffd1fh2nXrFc6e
	Y2KaxQX3N9tgnQgnBMVEo9Xd8lgfPV3VfxH//8H1jBDZkgZ6+XTn6BCH0OfTPz84NFVJR6DEmTx
	VG/Q3nTRCkV9doCyJCyev9HOT6/LRIxh3U4GZHfhWfMIvneKInkY/pecwdumKAYtQM9rt5iZ/f6
	1osWftWzAUMIOiaNx4BLQtMJIPXRF2BKd2MAA6U6YjBCnCszs6luIfaTFb/qUiJcOAAn3urfJPu
	h6rtojyd2G7uSC2I68qh0ygplEY/Y60WrD9YOFqfHw==
X-Received: by 2002:a17:90b:394b:b0:3b9:5c7c:d4a0 with SMTP id 98e67ed59e1d1-3b97029e980mr4922633a91.53.1797617842040;
        Fri, 18 Dec 2026 10:17:22 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm2863714a91.0.2026.12.18.10.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:17:21 -0800 (PST)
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
Subject: [PATCH v31 2/3] perf record: Avoid looping on a weak group that was reset
Date: Sat, 19 Dec 2026 03:17:11 +0900
Message-ID: <20261218181712.1685747-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218181712.1685747-1-takano32@gmail.com>
References: <20261217150919.51959-1-takano32@gmail.com>
 <20261218181712.1685747-1-takano32@gmail.com>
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
v31: Address the Sashiko review of v30 and a four-way review of the first v31.

     Set errno = -err on the evsel__open_cpu() error return, treat a supported
     retire-latency event as open in evlist__is_enabled(), and note the parser
     cross-PMU split exception in perf-stat.txt.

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
index 89fe15b9ef7b..21edae0c7532 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -2231,7 +2231,7 @@ void evlist__force_leader(struct evlist *evlist)
 
 struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *evsel, bool close)
 {
-	struct evsel *c2, *leader;
+	struct evsel *c2, *leader, *first = NULL;
 	bool is_open = true;
 
 	leader = evsel__leader(evsel);
@@ -2247,6 +2247,8 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
 		if (c2 == evsel)
 			is_open = false;
 		if (evsel__has_leader(c2, leader)) {
+			if (!first)
+				first = c2;
 			if (is_open && close)
 				perf_evsel__close(&c2->core);
 			/*
@@ -2266,6 +2268,18 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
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

