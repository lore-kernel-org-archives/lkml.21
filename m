Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400402;
	b=iLYq75BOmT1oC5LU9KCPm2LkrQvjrpLm7f1zHY5xcZxlRxy84PgIepnRMvwCy2balAH3
	 gNnNSshE4CM6D0xcz1x3OBe3lqwX6PpH7DL8gBG6+WxtUE1j9BAvZyV54FL4+9F9z5Ncz
	 Ewal7uFj0TmvfW6AZM88iJFflYmdW2645yHu/qf61svZM72pwMRjT4BSQBneCQVCoqDua
	 E+8n1H5s5FfDASo+NcwNckJ80YRcWyjArxdeQ0ORLYIawc8+Azr5lr0+xIhF/G2B5W9O0
	 oSyc/3NYlAqq2ATFOzxsjQf6oZW66IhiSCVFkleGHHAeIvRZRCcL7WzMzhgoc6I4RXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=x9OEPHgeuU3ONW4mWK4ysp48D9gUO1lnYslLzbfWCXc=;
	b=Y+soxGJWqB5yDXwtfJtfVOA4vJcVqms7U93+b6t9uZezdQXYivZaHLpcjQ32hld8MuHW
	 CiuHbHCBh73xPZncu6NlkBly0k076PLcZitaCUN61ZvoPE1v/dj89JAjplJ2s/ekI3ElH
	 fvXq5Ef6yfWwdL9AgR3fPeuMHX8C1RBzpvNXlwDPEsDyUyqEuKfPGSQPbCBMIrf4SG+g6
	 yGi9bmtdI7+elMnWVmAjuNgBSqogtEc9dOUHTBjyrUHg8PW0YB8rZjD6AQLwTUzRPep2g
	 ibCKRhHE9WPZYN45PAe1gsUmshqx2b9HYRsbaLBZoTm8fZXR8W7QZfa8/vzQoClKSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="d9Ac/aPA";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542D1606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d9Ac/aPA
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so1467501c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400401; x=1798005201; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9OEPHgeuU3ONW4mWK4ysp48D9gUO1lnYslLzbfWCXc=;
        b=d9Ac/aPA9a2Km5te9IqmrF8FAQxw1ikIaa0sMuj5cQ8Cgq3kw9fAFSTxnFGOCd71Ux
         I8LcTd3PxHoNwQTTqhOHC5UjgArMoL3xPD8hjHeEeMw+ElnBpSONJv30PVusOZioU2UG
         7rTbiEnHX0f7XCdbNS7QavdSytMoZsbNF9XWovG40b2JQpm97+8/JSQFb24pRqK2zPAY
         BghrpK/X1GKsJwVynn0qQ1aJUW7TbLltOmPgOjWe++F5xLtt4XZ4+gJz1cFlpWQLRSHX
         hn/LCTyYtPsM/cc2tVULFYi3yXfakF81l1e4QuqZWvBebVgIUlkksPcCnGOvbIh+OL6Z
         Ty8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400401; x=1798005201;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9OEPHgeuU3ONW4mWK4ysp48D9gUO1lnYslLzbfWCXc=;
        b=HkjxoL0UzgPZC4dxgCyKrFAnJUbdb3Hh77mJOX3unxPb8AR6aNLBI40TaAS7OBz67z
         JGF6yzBnbyffrYM79zzE6YMFpQ32ImFFNt3H9VftqmY4cRzC10+uiiSu537bFQ2E54EG
         zLyZNf5ewziecw0squ5VzyfiWwXEEk2xQ3ShhbPVO3dWHP+iOiQHJ3/daiQChD+j7PSz
         I95KUS7mo101IYwFJWnTAQr87Mz5pxUyazM8N23OWrEkZ2E7SZHNhRJQt5kEKuHJV4k0
         DOlGGZIF4okVeYP/2XBlnmP8vm4rzy68nz51vmShKjZwrQh84pY/XOAcb/6mwr0VQksT
         gRhg==
X-Forwarded-Encrypted: i=1; AL+hErH+8lBgfZnj6XKraIfw/BYHgo/AA6Oe7AsA2tL0CJ+ngA+xqihVCVQZ70k+9qvy65Ne8sTnzLnQfbniz2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnsa6H72R6u4YJ7/573cBgoai5P1yyp98dEdWTEzU31bEAwXpA
	Dm0hvKQ3CzIet6NrKaYsDpQlDqUV5j0+c4cxAlVO0MAeFNcKQtL26I/pi9imQKWBfDZk65P4NLZ
	u70hSyxleNA==
X-Received: from dlbts4-n1.prod.google.com ([2002:a05:7022:b044:10b0:1b5:330f:621d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9c5:20b0:1b5:4401:9d69
 with SMTP id a92af1059eb24-1b8edb0d85bmr1000822c88.25.1797400401140; Tue, 15
 Dec 2026 21:53:21 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:50 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-2-irogers@google.com>
Subject: [PATCH v14 01/24] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dso__next_symbol_by_name() still fetched dso__symbols(dso) directly
instead of dso__named_symbols(dso). Today its only caller
(map__for_each_symbol_by_name()) calls map__find_symbol_by_name_idx()
first, which resolves lazy names via dso__find_symbol_by_name().

Switch dso__next_symbol_by_name() to dso__named_symbols(dso) for
consistency with dso__find_symbol_by_name() and dso__sort_by_name(),
so it does not rely on callers having materialized lazy symbol names
beforehand.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/symbol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 6979d611c246..c5f4b6ef0af0 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1176,7 +1176,7 @@ struct symbol *dso__next_symbol_by_name(struct dso *dso, size_t *idx)
 	if (!dso)
 		return NULL;
 
-	symbols = dso__symbols(dso);
+	symbols = dso__named_symbols(dso);
 	if (!symbols__sort_by_name_read_lock(symbols) &&
 	    *idx + 1 < symbols->cnt) {
 		++*idx;

base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

