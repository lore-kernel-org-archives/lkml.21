Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395348;
	b=dAn6B4KQmx3FiDsBdegzz120LgBZamLxdcxvSkLtweeoDZGbRSQfp/98QTEU0Pqeord0
	 DUrxPkAkSAnAc2Zo14DAI5bZhNynS9nZ7OJr/y6nQi6BlHEdI8UJbCBInYXtExtk/tDXr
	 hrp4CatIL4CEkdHvlm2NK2gc0D1hsR1+2b+j4/9SDIpi46PhP31UkloH5r0fosjYZ+Ld+
	 vls1n5saoIQMkGAQ52l89CoVoHd4R3+emRRiq7WG0m7hQPGf5ExCHKVWQgxIWhKcrrEfr
	 TNZgSbF+YBTUDcL0lUG7XlGBEZRYhTaAOHuLgD8ktGOUcouDsGFXIKnvLSM61Fkp3/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=272JY8runhfyi+dhuZz1j+Y5e0841IZi8rMBMpuwFlU=;
	b=YFXHXDK/A4HglBSp+GEZjFLu6yZzBHP7bWrHodVsxFXlLE7I7aUnXKALBnckVI3NjrSq
	 8Sp6aZlOX/+NBztmVr/2EqKrH2DZIbW9ZmUMMF6VDs4QEwWfJJC08V3YWGmspKeq4eofD
	 0S5WP9lFBOtN5Ac+c4XoFAfyiVtJ0yrRNN7xnFGl9fzhF37JHQN/0I+J5Zx9Wegs6PYDM
	 SvpsnYfP6Yo2s6DYTReez5mbUGwLeWJzBfquYrNEIrNQ+pVPykgRw5vGWGeok5AqeGmRb
	 4vsWs3CuOf8ZEvb7sCFdfg4WCorkgJfYjlEfqpVxGPW5nAaweWJDmWShp1UFhMqzxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+FgM1VU;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C101A606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C101A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+FgM1VU
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso2180998eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395347; x=1798000147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=272JY8runhfyi+dhuZz1j+Y5e0841IZi8rMBMpuwFlU=;
        b=l+FgM1VUUqpKWqtr/s7U7y0M2+7PGqOd/Tbt6L6ghWdHWe3k7uwO13O/a92gjGARrl
         MLiBlwVLMMigUSeuOLJEbkpW+M4XsaBbAExrEPUpqt9ivD95h2JJ25DG2BBfVmv8pSJ6
         j/WAYBfvRqX118nKVviW26nHiCLmtHxKA9+KiEwU86kkRS2i7uSCt7+GWXUacbxK4lIn
         Z2B53w4Sg6IacfbG9EmbwyUAaNev27P2QhJDKsbwVdWOVth8hjRRByj57jjgCywfPj8W
         +EU21j/RzhX7kHi/0PSK8+KWSF6erYjVT3sQHS200pZbjA5TDKbPTK2CqiZWkeYxHvNe
         UpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395347; x=1798000147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=272JY8runhfyi+dhuZz1j+Y5e0841IZi8rMBMpuwFlU=;
        b=HxXT7401mjIEDyqw4EIu1qWd5JKwzyFpkKKWEQpbmh3XQS6PeHEU9jwcFrjMSn9eIK
         NNMc/EjIWovlDLKzptsxtM1NmZlGvgR29BbzN3BD5BfM9wPZjlB8VOcyM1r29VoJGl+a
         hzA5bWtw1l/OtleHXFxRkaCIG9XGzHX6WJXwzKxptvS/BBEGISoIGsB0wNN4QeTMT3g+
         r4vdWeuXRldKzu2Gf//KOx9Bzn1eQLg0U9gA7HlWn9QojnQYB2itvi8W+FAmGqFOwZfS
         FdlVXHXI19VL21E9hHhnET6atWjifM3BFldvpZLsBVHfF7LIM3LGCpaImGp/DqZdEYCH
         ypZQ==
X-Forwarded-Encrypted: i=1; AL+hErG02LRZWpepAiqt9o+VrvcapSR5Dwlkgk/XpJH2+bOBPSeCTetB2tivkuenE4G3GuMcQYD5jKiurqXfJBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGczvCl43pGX1KZSHpbXgn1GZuxsJ4ZY3+bu14lZDFvgqrkNKCb
	l5kRTVA9vPVGgmPmeqdeMOsIVErA1FQGookPXUGMf1oaMFb8wIhheKEA
X-Gm-Gg: AZFdTZdK370WhiteMrhWxixJYk2WvgLSdEvHlA7O4gxN8C8fT8KFjWWmE/2jWM9z1YE
	ZhmzdikL7jpgjCFqbF518nMGbSCxUFpTo9NqeZg6SlXDq1j1uUSHDVYad2psxkH3gdAlPr/uAnZ
	jSXJrgcyZG7NQlN3SaagJ61r8mz7BmC14i7nTwcG5JOges50wMdzxTEzq3GFNOw1o8oDyW3nOO9
	weD03v95kCFRhqhl3fWg1VKM+jSVSRq2D1ney4GGwxrdyt7GBX5Qa0eUCviIKnq8W+mR3qcQupF
	Va8ByhsQO1aXVyQqIEqvmXXkTeMvh8mWGqWmhuR1LLhIy0uiuLKYsofdb4XiXMJTDHNjVJLFChD
	Z5ol5a3mfy8Xh6ldX+JLMPWalYyg6q+/t930tFnh8zHqNjvhZ6zJgER34B0830v1s2MRuhOpZwB
	v4wAMPYWo+EH4FNlh/wSeiUaqUs3tAa7bRLjIcGw/bRPf+3Egw2KRagInBgg95by7IolpVffQUG
	TcvDAN5mC7m9W+4opeKL7+dxwBNv9yH3HIFdgzPJoCet/SlDdzr4SY3YoZeHpwkRMXkvijljiiG
	3FqEhcgNs5GOrlztXnZFur/jNZgBsHTmk9IQlxYp5Q==
X-Received: by 2002:a05:7300:2207:b0:378:1191:43ca with SMTP id 5a478bee46e88-38a57695fefmr1195688eec.18.1797395346732;
        Tue, 15 Dec 2026 20:29:06 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:06 -0800 (PST)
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
Subject: [PATCH v26 2/3] perf record: Avoid looping on a weak group that was reset
Date: Wed, 16 Dec 2026 04:28:57 +0000
Message-ID: <20261216042858.1914294-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216042858.1914294-1-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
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

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v26: Address the Sashiko review of v25 and a four-way review of the first v26.

     Run the check before evlist__check_cpu_maps(), split a weak group in a
     linear pass over the evlist (also without setting reset_group), refuse a
     weak group holding an event that must stay in it, and treat a non-tool
     event without a descriptor as a no-op in the enable/disable paths.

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

