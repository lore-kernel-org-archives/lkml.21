Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400410;
	b=4rO/UsHH+N3yM6yEgF14ELKP8FINxXb5QT7wF6NGyQTWsmsuyKTc+0BZftv3g/eEFcQg
	 bl5GifnmbqqrRpNGfl7mX+mKH17IXy8ddQ9eE+wBSKmIdKKfwGPzBf0tr/ddxydhcTEAU
	 seVq5cOUncUTuw+Yne3PhnRov1zkfruPmh3pgM7zeuO/yHavUgYNBgv4Tj4g3VKu54pEV
	 Q7SBQnVX711Ox8Aa2HqoAgBDcsrfyWdmBqOXSVw6HDbklb44L/oF0JDvzDMvvx3ObQbCR
	 bVkR0RvfNnupBNoPR/ZKBO/XeG9YVoAxJDA0sQMsbt5gIftIa5wpmMBelIP42z0bq7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=E67b+eVUZnOlIFN4PPKgh7OuK0IYxaEwjFvkFbW9Oas=;
	b=kO2u/J+EQ0CBNHBNkGDFlEHrkwCxpoxappR8Uw2JHN0qXdyVLMT4OicEaVmdStldZ9Eu
	 d56KXA7Erly0Lx/750tLrFykoRhCvNU3YiHx3LwlNb1YgtNyQhgtKQb/vOYLNX6JVfcVc
	 c+0Cpv4QhBDlEWICT/Oxmj8of5IoWSmymCu+sR4In3CkNVajFCv8c2j8mfLJeoI77+eLJ
	 zq/P2nEozbL7ZGxbgsohJ1oGhhT/HvtpGEkl4yHFzOeoCnydWUZD3BBwiojG5t6nzFRbJ
	 vQwZcoC3kYKytG46eSMldYT+Iztx6ky27dGbY8A1RA+Yz/5TRMgC3puHLIdjSETshaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETBtHwAV;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552D2606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETBtHwAV
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a486ff73aso3558893eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400409; x=1798005209; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E67b+eVUZnOlIFN4PPKgh7OuK0IYxaEwjFvkFbW9Oas=;
        b=ETBtHwAVSJJAJH9MD+cnpL9NG1gUxotFOzxq8vov7YCj/e/q2sog6ygwnRZQ8GFcoZ
         8/9k9jrt2Bpg4vmtNxHc1wWPyKbBp5ATr5rXnEjD6tDDiwYrWLwW0cRF+yC7FosbmRhU
         VGe76FE4f3EjDrMbX7uaIP0GzGcftnaE0C3GcZL9cH2szglefpLBjKho3wKix5dEk+yT
         RPTuqvXPfewkMVnodwKgy0R5fJAnRvgOYH3FXIJkew62QvFvluzM/B29XMX6NfaXwVlX
         6Cz6QrcjAlphFBsKgitPUCGfmjRojt6b9ZQoDFbnH3Q80U/eg2LjbG39VSxNVLM9IJsv
         TISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400409; x=1798005209;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E67b+eVUZnOlIFN4PPKgh7OuK0IYxaEwjFvkFbW9Oas=;
        b=UhBJFPpulL+UBR38F5CNw2asgsnIECZqUC1nWCa3pqIxGGOtXA+xb+MwHNrWupPGSn
         tWHE/QtgjzMUsv2RdVxpgK0OVtemLVadhmYdAVtsMdUX4QrM+Onwu4Z3p9dTu6v2vJEs
         yuJtRMRO/UwsO0ziQVM3G8k+YtZr6kWddxVKJOMVSKwyqrae3s1PZBCbk82SME3PByJy
         Otxxj1liWwHqbb8UzML5eK9Tobv8jlKWjTgwmr+Bsh9ltXdPRRHEMfFby4owJs5m9FrR
         17A2gS0CqyrHuwbh/VTPiP8FTC0ukIrqH4K0G58Yf28WSNvs3Ja0jacB5OHMeC1FlE1Y
         62pg==
X-Forwarded-Encrypted: i=1; AL+hErGijXcakKub2W5Lr/vW45gRfvG9be/lfP089nwAF5VMFUD/1HUoOnOPcC4n+edhP9OEoTShzkIzsRyHvzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOC9Htm4rjTtj1IONtaRcAeBCSZE4133UXKBjqefMydWHcDH/A
	c2n6P8ZKM6D7eOAbj4SWof3jU929JomM75lkg7p/r225LB6J2wBQb5TEzl2zxRMFZMg116tdyrh
	k/iOr+ZBaLg==
X-Received: from dycqv10.prod.google.com ([2002:a05:7300:df4a:b0:38a:4162:1231])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:fe04:b0:377:678:2309
 with SMTP id 5a478bee46e88-38a5766cb17mr1598225eec.15.1797400409067; Tue, 15
 Dec 2026 21:53:29 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:53 -0800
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
Message-ID: <20261216055313.281856-5-irogers@google.com>
Subject: [PATCH v14 04/24] perf test lazy_load_symbols: Normalize vDSO temp
 path in report diff
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_lazy_load_report() runs perf report with -vv so stderr prints
lazy-name debug lines, and then compares stdout between eager and lazy
runs. With verbose > 0, _hist_entry__dso_snprintf() prints
dso__long_name(dso) instead of dso__short_name(dso). When a sample or
--children callchain frame hits [vdso], machine__findnew_vdso() obtains
a per-invocation mkstemp() path (/tmp/perf-vdso.so-XXXXXX) via get_file()
and passes it to __machine__addnew_vdso(), which calls
dso__set_long_name(), causing consecutive perf report -vv runs to differ
even when both use the eager loader.

Normalize /tmp/perf-vdso.so-XXXXXX paths before cmp -s (preserving the
24-character column width) and print a short diff -u snippet if a real
mismatch occurs.

Fixes: 801c7c455acf ("perf test: Add lazy symbol loading shell tests")
Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

