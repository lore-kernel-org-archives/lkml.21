Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583667;
	b=WaJmtderPGbAcyxGezT37IQfMpJJCLYi7pv2B1Mup3MREHmHpVzLTGgGHQ51wf0TY+WX
	 1CW5rTVJ/4xkdF7b39461bONynFw5CFnjGbAwFLRu8qLwyjiu/4Tchikib/hSHLfSzw1F
	 BFOKkAGTvIJZl8wt3OGW/3yF2Iw62i4pjRcZwFvnilnUZC0SMkDs1vRzMUWLP15w+zyKs
	 X5cPHNG8Tku94mdXYVTIIfwlNvqf7l2rF3TS3UeI6Hp8ZUtkDlrFJRg9SSsyeu4U9FEl9
	 TH4SZ/lZ/ws4MU+M3+IIigct9fkpfYabGBukjohUeYSdU1cTjZiJudFQD4kItG4tsAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Hx8GuJszL4bA30BeqUhzrHyDsPr+z0ESy6Iu/4rN2xY=;
	b=U4DHHf4AtyOyq80XLRa2Pkh+wvtSFSkgnG129QrQvvkUIKHkMDS0fw7WsX3tYqPg8eFG
	 EfOvKq2x+H5xAgRXeTSRORMLMDdaxvT9Tv0dQyPtNTPAL0LaOMYn53gJn1+uKGdtXbukA
	 k/ZR69yatzy7OjYOuCVhkJrxAeLp9++CzcEXCwQohErK5GU3uIrUIcicPn5457NJXOLJv
	 +WqYeybtnyi0dCq+RYRgEXK1DTmU9sX/59SQWPQwKibZXKEOV5sXSzPWfhQtISmrrm3bd
	 uoKqDxlto7D/TVrxTC+cOsQd6QDGjqsC2Z8isnDRiVLJS743+lNS9hxtf3O2XQQMPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PR6d2yHD;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F37606A682
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F37606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PR6d2yHD
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so7856720eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583666; x=1797188466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hx8GuJszL4bA30BeqUhzrHyDsPr+z0ESy6Iu/4rN2xY=;
        b=PR6d2yHDQ9lZxldlweJFaFOHf5vflz+vf0rNXVnRCMGmfaDnhMHlt1N3slqePy5PiM
         k0dBftDPLAg9tF0+zC+jYfKxawWtTk2sFMCpZcQSnrz7lhPBItmxEsIqQKRc8ZpkgeYQ
         AG01VQ6eCzTucTnvNNCZPPS75qSaLYf7/BAASyT1UXu8qt2SHiq9cRKHa1WZUEz1U5np
         e67Go8fo8iYJ6/VMm59TsImrwSSLTuiyHt1+hbIUqw0sbCWC110iwGTyiG6k5PwbEmQ7
         8ECBRa9zvZ3zAFDhYHUx0ui55gC/dtfxd3IL+7TK2RtwRzuXV1w+yOS97BvjsQmBYiZz
         bqfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583666; x=1797188466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hx8GuJszL4bA30BeqUhzrHyDsPr+z0ESy6Iu/4rN2xY=;
        b=lgaoD5rHbizlp+SnFcGBwLSiOO0TEbHzjp/wAFZc6XTcS0YTVMX9mAl1ONmhQgNNrs
         dUQV7Th5Vo9NVfvLv1SKtqDDJL0sGc//YyR12VeZGv1vPjJhMu+Sp2pQOoXSZ8e+B0Ay
         x+HfT0rQO2VUeNoy0pHg+e+YNs4WjeiJ9IcBYSUAAicERH0KTIHbZPdvTiS0o5bEs5Cc
         bn1UIXlsS1pZEpPW6GxTJYQcU7GCgHKHzsE5wlx/zDyn3CyjNpNbN4W0Fbv2/B+mJg6l
         OwgBZLp9frgWKJoKlNn2Z/Lpr6t3jRoSCc0pkUeJIMiyyMRQz3MqhMPqjGZUSP1BhDl1
         imVg==
X-Forwarded-Encrypted: i=1; AL+hErGUBHgD/raOurmw9NQjIVr/PDWkXA99CLqn+SH3+AMEix+vR42DDRH676QafTvgbok8pR7GO4dXQw/ju/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj2JKADWZqDPiZ8+caSSPKSCTdZqoBj3wBcvXIqcc+f8oaW5Pw
	yJdYF9VYtrg4OhPlUE0n+eWb+eZeRHbhiPwWeBr6pfuQNUrmr5YDQ0AU9lKIR9fnZIpFbjMUmB1
	SZtKOxTUgdA==
X-Received: from dyvt7.prod.google.com ([2002:a05:7301:d807:b0:386:c50a:cdf0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:23ca:b0:386:a915:8b97
 with SMTP id 5a478bee46e88-387521537c9mr8783655eec.27.1796583665513; Sun, 06
 Dec 2026 11:01:05 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:43 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-3-irogers@google.com>
Subject: [PATCH v12 02/12] perf callchain: Use deterministic DSO comparison in match_chain_dso_addresses()
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

match_chain_dso_addresses() compared map__dso() pointers directly with
left_dso != right_dso and ordered distinct DSOs by raw heap address
(left_dso < right_dso). This has two problems:
1. Under REFCNT_CHECKING=1 (e.g. ASan/LSan builds), map__dso() returns a
   reference-checking wrapper handle rather than the underlying struct
   dso pointer, so two distinct maps referencing the same DSO fail to
   match in callchains.
2. When two sibling branches in a callchain have equal cumulative hits
   and belong to different DSOs, rb_insert_callchain() preserves
   rb_root_in order, making perf report --children output depend on
   allocator heap order (which can differ across runs or between eager
   and lazy symbol loading).

Use RC_CHK_EQUAL() for DSO identity and order distinct DSOs by their
immutable dso__name() (falling back to RC_CHK_ACCESS() only when two
distinct struct dso instances share the same name) so the rb-tree order
remains a strict total order while being deterministic across runs.

Fixes: ee756ef7491e ("perf dso: Add reference count checking and accessor functions")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..466bd0e4f4a3 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -772,11 +772,21 @@ static enum match_result match_chain_dso_addresses(struct map *left_map, u64 lef
 	struct dso *left_dso = left_map ? map__dso(left_map) : NULL;
 	struct dso *right_dso = right_map ? map__dso(right_map) : NULL;
 
-	if (left_dso != right_dso)
-		return left_dso < right_dso ? MATCH_LT : MATCH_GT;
+	if (!RC_CHK_EQUAL(left_dso, right_dso)) {
+		int cmp;
+
+		if (!left_dso || !right_dso)
+			return !left_dso ? MATCH_LT : MATCH_GT;
+
+		cmp = strcmp(dso__name(left_dso), dso__name(right_dso));
+		if (cmp != 0)
+			return cmp < 0 ? MATCH_LT : MATCH_GT;
+
+		return RC_CHK_ACCESS(left_dso) < RC_CHK_ACCESS(right_dso) ? MATCH_LT : MATCH_GT;
+	}
 
 	if (left_ip != right_ip)
- 		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
+		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
 
 	return MATCH_EQ;
 }
-- 
2.56.1.915.g69d5ec7298-goog

