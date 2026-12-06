Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583671;
	b=dcV9uke5bUkxN57moYx0NX8pGAksOfdnmD+aLe/bvgsyBgRIO/R/9XQ2vhjK7O7k482Q
	 B1pIOUXBVebxrS/SmpTNF4EQaTWD2OkIFu8jX7aOhJ0oanQ/0KJt1o1pCzoNRf3IgPPmQ
	 KVsXuqE+1PaRloGKbF7x1icf03C/LZH6fuMXU8qp1oxYS0gPN2UUO2XyaXUHbvkRxPIOw
	 h6bq/zdTve/6iyzkWkZlcykO5fdh7HJJ4GY4MjWFg2Ut7p/Ud88pbRGLq/dm25jIuFQ1K
	 k6FfhHXlXZZK1yuSgVnRRwFf949GFltBBQVTbMR84xPpNyp1K32x8HzmOhCu2CYAJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BgI+G9hE9EV3S2at9eBBqDvbDRn3hSDOxgUjzlTKJk0=;
	b=uy1EFGc/NRXzJ8aMtkt6sY4JP2Z9JcYePAUpK9iHtD1YY/dS0FkjMS/s8r8zs+FUFYcC
	 uXJ+MbJ25cXjiXFua/xPkTxDWo/7WaTJZtoq80ugD9E13h9GwVjuVvf2grPfFBbP09K0f
	 znuKhW1A4XOrfZxkklYUlgbr7gdGsJaRTu89iZMX++ykGHlePFZmHvvfuhOeTuskV04nx
	 c9ICVJMB1DzU5YWzYCkn/4wvN57D5qCp1+ZNV7k0004swjh8rnMgvzPaJeZWJOcyPfiU/
	 HNj8gvxeOY6GNG4y17n2kJhc+5GbAkaQluV6tDIkkKqHKRuEMj/cAN6HhiumMNZH5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYgK2jH1;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776D0606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776D0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYgK2jH1
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso4503715eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583671; x=1797188471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgI+G9hE9EV3S2at9eBBqDvbDRn3hSDOxgUjzlTKJk0=;
        b=ZYgK2jH1c6MoeNuRrm1YR2ActVkUnpVvGMBLUtwFcDB3CYyVO0SaBj4T5EoD/eEudR
         XRktqPp6cQ4kRml9E58TcGEjekuTlk2EhZt+BwMaX93T58KNukZQV+OO+WNSr8QLy3Sz
         3h3QO7IWY/3mIFD2RpIZ1KlIJ9qDto65wG33SbN7P9bv7vxlSY5TlKsnyEiQN2Ts2cZi
         nkRA10tdHKC4obGGwuqKQhvoNy4VSx/O9km80e+metb6uoVbC3qaiW+32GdviQKiUVUB
         zvEGiLxgJjzrY1GKK9XgZ2LlZ2X6pIoxLwHFGH5stFvKoKh6qzPffap13lr1v03UO40i
         jrVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583671; x=1797188471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgI+G9hE9EV3S2at9eBBqDvbDRn3hSDOxgUjzlTKJk0=;
        b=YP33SPJiRA3S1ea02rli7XzKEfyzrUFPO2+zmGpQ07SPon7PdLVFsuAvIZJC/fO70C
         KWnTlAg4ADgCcJtxyx7lAGEJBbzqAspZ6lUx6siGWHugg2IZXnlc91HknG9NrLsiJKBz
         Z3cAHJPrF4zFTCLjMLDuJHeKnhaJFdbQdO+Tez4BJ21Ql6ABHDktrjOjBGQ9fQWDAnzU
         WReqmqq/e2L6U/+CNT83ny6A8jNNRhkDtkQcE/bdGyfsGe4apIc/k8tQy1+KI0QulVVC
         K/E151v7+LHGqb2ppX1c+0u5W1gU3ciid4T3JcXr35o1Jg7Xp+QNZiN4yS53+nzvaBen
         BjwQ==
X-Forwarded-Encrypted: i=1; AL+hErEXxW9VyBScXZR/L7HqPYaJ1tzVz614lh/eHtIUBgWxM+DiHtwsckSwlK8zO/PjFJiR0L2JXxKHx0nlaKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNVb5phrnM5fGGFVU5xgXA3gGklv7bKoAcWWQhmdTNEJPuWsaM
	zVPbmRnI4WDGJFFY1KWXwEmvXjIa5elUVLqbJjx8pUbZycx/EhinUIRk94hVAIz5NpGvHvZp2Fj
	L4dnLrHIjEA==
X-Received: from dycmb8-n2.prod.google.com ([2002:a05:693c:20c8:20b0:387:717e:6b6f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ed85:b0:387:43ad:1d4c
 with SMTP id 5a478bee46e88-387520b0abbmr11173045eec.7.1796583670221; Sun, 06
 Dec 2026 11:01:10 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:44 -0800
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
Message-ID: <20261206190053.3584-4-irogers@google.com>
Subject: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO temp
 path in report diff
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_lazy_load_report() runs perf report with -vv so stderr prints
lazy-name debug lines, and then compares stdout between eager and lazy
runs. With verbose > 0, _hist_entry__dso_snprintf() prints
dso__long_name(dso) instead of dso__short_name(dso). When a sample or
--children callchain frame hits [vdso], vdso__find_or_create_dso() sets
dso__long_name(dso) to a per-invocation mkstemp() path
(/tmp/perf-vdso.so-XXXXXX), causing consecutive perf report -vv runs to
differ even when both use the eager loader.

Normalize /tmp/perf-vdso.so-XXXXXX paths before cmp -s (preserving the
24-character column width) and print a short diff -u snippet if a real
mismatch occurs.

Fixes: 801c7c455acf ("perf test: Add lazy symbol loading shell tests")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/lazy_load_symbols.sh | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/lazy_load_symbols.sh b/tools/perf/tests/shell/lazy_load_symbols.sh
index 19f0b3c0e9f1..79d04442191d 100755
--- a/tools/perf/tests/shell/lazy_load_symbols.sh
+++ b/tools/perf/tests/shell/lazy_load_symbols.sh
@@ -136,11 +136,18 @@ test_lazy_load_report() {
 			return
 		fi
 		# -q would turn off the debug output, so drop the header,
-		# which has a random tip.
-		if ! cmp -s <(grep -v '^#' "${eager_report}") \
-			    <(grep -v '^#' "${lazy_report}")
+		# which has a random tip, and normalize random vDSO temp
+		# filenames printed when -vv shows long DSO names.
+		grep -v '^#' "${eager_report}" |
+			sed 's|/tmp/perf-vdso\.so-[^[:space:]]\{6\}|/tmp/perf-vdso.so-XXXXXX|g' \
+			> "${eager_report}.norm"
+		grep -v '^#' "${lazy_report}" |
+			sed 's|/tmp/perf-vdso\.so-[^[:space:]]\{6\}|/tmp/perf-vdso.so-XXXXXX|g' \
+			> "${lazy_report}.norm"
+		if ! cmp -s "${eager_report}.norm" "${lazy_report}.norm"
 		then
 			echo "Lazy-load report [Failed ${mode} output differs from eager]"
+			diff -u "${eager_report}.norm" "${lazy_report}.norm" | head -n 40 || true
 			err=1
 			return
 		fi
-- 
2.56.1.915.g69d5ec7298-goog

