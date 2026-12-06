Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584912;
	b=dExEpw3OIMwmKWCDGWDwuoujoIp/OajAQE5Kt+mvR6vHo4geCpLYaLiAOm0Y79Rmc6E4
	 MMiKYVg/LMGagV8IKETBH9w1HwjceDVfCVfCDJ95WoGK3a5gV51t9IqZmmb28ar5wq7ED
	 fehqhluSueLbFoybaYVsPCszedr6Nu96VW7FB6wquptUbzer98uK1djIYLrlIWRtQK2X2
	 NUy5WuiWvwbM+sZlhh18CkdWtCsNy3CMcFOrr+TGuPj6wUW/8eOX36Ww6VSnLmdQ9+G14
	 DEKDEaVwIvjVLZgunebU+Ki73bnPp6RZPfUijwhNgWfRdYwOwk8gZW/7wRekiE4V0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
	b=eiOXRp1HHHLqpskA5jxUrMs0TmfiVTfU5F/iGxitHAFJxeOkykalcwx0vJEXN7oJpkA7
	 kyyAK1Nh82onFt1BmjNVxqvO+6yWeD3UTtvjaS0xvq4lG7SpeELqDmRaS1cz+MkctNVb5
	 /q5vX1rRtKM++be0Zw1Nqfn4ZQ0hX0yPqCMFJHBuTm/K0/JnGAAl/nYcFEjPKQqXgBkJv
	 jRyWe43tUHWqQzUlgeniObOAkfHgZnA3K9V4B94whPiiyboz94zKanAAg457ZQL3x4VuK
	 LG0fXNRWT23yFkvH30a5t2fcZHiOxHTdnm46dNEa0g8Zrbyt3/wcSaVUMQLl7f82vKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STgidNcP;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D71606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D71606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STgidNcP
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so5582678eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584911; x=1797189711; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=STgidNcPyUnLqL5pEeE3G9q9hse2C8yxPIOPqDp+FiGON6myG7+PmLB5twGF0rdAvQ
         43ZLhPHhGsZMrBYwUZm5owCffAxqYjwy+iYAg8Npt0Xf6Gp7f9OiA1q/asQ2skCMborA
         QXfOK1SBu9mHmWX7XTmUXWWbV0O8kzy0V8ABpDGl4dBMcVgRy3iR8+jVGaa3Hvnhs1U0
         wDEUYDDWcCNABVfjv9MwHILBbe/kYXv+G9rRqgrRBEfywg52CxQDFcIXerwHZYbKuXRL
         3rVM2BLF5vYeyyQDQ88ZyULFXODBLm0nblxiDRp4YvIPfW3Aah18N/5jnThQ9DBd7/0N
         Ucog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584911; x=1797189711;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=QeD+s7S1PFf3VxKO1cHU+mM5WaAMgsqX1JEo7m99n1eff1myCZvyApUmCxtFsGQCp1
         hiWtaR1H3pTlN6sUKZYW8bNGL6YkCE05NlA5ntuc8Cgs/heCVUFRcHtE7LZzY6NNuYap
         P1SnsFpXpLEScQUGlROCEbtBtPx2Wb5xBwDn/MkYRTDoPBFiY/iEpzuPTZ1kRr6Z+gwI
         rbLNBkoRoOAmZJS1GAf5BXVCHlIRaxEXIi2x3kKoyjN6HghTrb8uzofMhODHz01cBQ7C
         2CM2mXdZ29/b+zTkvri1tFgtoKTHnyiHnkJLwbEiJuZ3OGYBKjozaDN/KniClQS4xw5Q
         TvGA==
X-Forwarded-Encrypted: i=1; AL+hErFYvTc7p+k13Qr/AAhnr4kjzAG+9CQonoOzfcRGWMorJaeyjF7bTNb8uJKUhn5dgzdIt6wWEFw2cYnQx50=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHBWVXfk6ToAYb5Etm5jPuxWTOddPcYXc0/lBQ21tsda1wmkTn
	NAaDs4iyZNOCP/rhMlyTS1IP/W+zzwTlBTXoAEjFWt7GDApTfe5QbuU2F1dmUfBzEXNlwpOl293
	ZjugdH55tCw==
X-Received: from dyblf37.prod.google.com ([2002:a05:7301:a25:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:881b:10b0:381:6ac8:ef2e
 with SMTP id 5a478bee46e88-3875219ff2fmr8561944eec.25.1796584910744; Sun, 06
 Dec 2026 11:21:50 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:09 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-8-irogers@google.com>
Subject: [PATCH 07/13] perf test: Lower mlock budget skip messages to pr_debug3
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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

