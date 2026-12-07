Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612345;
	b=Gg0IHUaPxrJn5mKJKdxXRPYqi237y9fS+ihFWHRmnKx/kFvC4gmRoq2cs1ssPSFqR/Uj
	 JQnfIcZ3F2S6oAlE1EZj3WFPOAyqVOC1xQmBYedz1q7B1BsshF/nU+Fbs0NsjzH9JKbb0
	 sopP6AtOT8HjS6MIu0sfrV1RoNnow3Glk/MPd89+fUidTonAliK1ZJCYi3ZtZAzJIW5v+
	 fpptWwKOYUB4neJsYkPoaVLIt7tS+JDuAgYK5fkWOwvFkS53Oboan7EF8CMoydPNnzzh2
	 NFWQDKYNaGJEHtM99osdATcr4Or8KQ39tn0RIHgZPoGCDqEYEXErOO1mNYnhy7DjoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
	b=R3ZHdSEAwUN5Quks3Ftusp56+a0s6WyrJCngYtklnM0/WMEzxzuScJ4RURR/E2ZHCKzJ
	 CRtS0mEYJYDXxKwFf5w9Sl5nSIqST/D1t1fFfV5Li8QJUHgJvslKpTDluvY5lpfQduGSa
	 HTPOl+ODHb9JrAjo9vfF5XvZDjHoB9GQ7fKidBCF/HnfQjJs//XBcR7usQ2a416qRG53b
	 5VDPWQLBDsehxGw0Belz59bLFWyN4VPvmIcQsQAdsMf2mvMjvzvGuKxNJHjrP+Qvr+Jcc
	 Ga8SYKSuVLLwt3SThaSRsN9Y1swkcbazYX9hNxorjeYLYVYLy3MwMQlceolW1IaSH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJ+D6tXj;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B76606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B76606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJ+D6tXj
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5b37993ecso10542319c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612344; x=1797217144; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=JJ+D6tXjHHVLvxX7JQBT6ymJ3xplGwlzDilcNg+J+8lBqxvHqC3NaYRUeAAr8VixYG
         o2ymaH9a0XXXkX2EKWHs9li0/XDqn/71YNXqiVEXlNPIkLLoEJ+rvwdiE7YSrT5BCAAf
         dbLOo2LKFTkxdjgXyId5ABBp0IZj5VDvC8ybXSlMbfe6bUgkz8fSSiRfuPhaYTyMd46e
         2jFaGjyRRA5RhjuIxD4W+lwWgOSwUfP6NkxLrQ6YcytmkE/cmvejIcvVfJDTWLmL1UQU
         2tnfDUAjyo/+vPkw8xH+V6FYl5llYPTYaIUEAmY5IzN+f8mRpdsc7cXXY229OKsD2IDz
         4BkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612344; x=1797217144;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=HXOSZkcnC+7gZeZZFdsINj7q/YHTDTWY+Jz4Dnem5PQ8JtACSpwBrQe/8behMKNG74
         P88PyVUm14eGo97xeqLEfQTsJcy+Hv/nev/Xydn68dtTWRbBSfblnXS55T9MXKQqH6j/
         sGtzTz36EKh+31pll2FGoJ8WN6680PRXcRkfP6kK1/VqAIIqP7PCYZDpe0iihkh4bkE0
         zQJtQ4J2Kuuza+29wHFiRnEWk0MAAOcPJQLIht2nSasaKuyhfM3hCwqQWMVDo/wQtAVp
         QVaST3dtCxgvvzbN4hCcrttYed0mLTpcyx6j1Ae0tOlw2rxE0z7afEER76mBuB9l+f20
         Hn/w==
X-Forwarded-Encrypted: i=1; AL+hErEdPrNDrjBfvwM1Ux+gK5fHPbZO4R7nCDHoAWRAHcuZFBI3Wv883KEmTHeUV1NCZK4vsB7r2DjHkjNFABM=@vger.kernel.org
X-Gm-Message-State: APuU4Z945WDBzg7Wz2rqPMJSuXbxkJrYhEHGRJ6Zda1VuipRwgLkf1D1
	f5ri3yBSX2s7E2HbvaJ8DVb5/cI/q5xt1XYsi4thYOMyxLSc82Mx1Lpn2qzks/mc9Dsv7Nyxb4b
	TSJkGvvh4Zg==
X-Received: from dlgw8-n2.prod.google.com ([2002:a05:701a:cc88:20b0:1b2:3bcd:9068])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4585:10b0:1b3:a22c:7f37
 with SMTP id a92af1059eb24-1b5d7114935mr8783151c88.39.1796612344296; Sun, 06
 Dec 2026 18:59:04 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:03 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-8-irogers@google.com>
Subject: [PATCH v2 07/16] perf test: Lower mlock budget skip messages to pr_debug3
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When running "perf test -v" as root (or with CAP_IPC_LOCK /
perf_event_paranoid <= -1), printing "Not taking turns using the perf
mlock budget: nothing can exhaust it" at pr_debug() level adds noise to
-v output without being actionable.

Lower the mlock budget skip messages in perf_test__setup_mlock_budget()
from pr_debug() to pr_debug3() so they are only shown at -vvv.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index f88e4ad8a319..c416d21fa235 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2306,7 +2306,7 @@ static void perf_test__setup_mlock_budget(struct test_suite **suites, int argc,
 
 	/* Nothing can be denied the budget, nothing to take turns for. */
 	if (!perf_test__mlock_budget_exhaustible()) {
-		pr_debug("Not taking turns using the perf mlock budget: nothing can exhaust it\n");
+		pr_debug3("Not taking turns using the perf mlock budget: nothing can exhaust it\n");
 		return;
 	}
 
@@ -2332,7 +2332,7 @@ static void perf_test__setup_mlock_budget(struct test_suite **suites, int argc,
 	if (!mutex_init_pshared_robust(&mlock_budget->lock)) {
 		munmap(mlock_budget, size);
 		mlock_budget = NULL;
-		pr_debug("Not taking turns using the perf mlock budget\n");
+		pr_debug3("Not taking turns using the perf mlock budget\n");
 	}
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

