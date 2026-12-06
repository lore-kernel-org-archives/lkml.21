Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584896;
	b=3REeKWTUM+G/KY78J/DsytkUlte2XVJyZkGVMjHBKRrGqh1+AjbHjh9NJdhA5su2u2gd
	 5XnmZ9PGPPl0Z10sU8CEJljobhi1+olSSBpqbR6dLwvMw1cifcbPqP3CZMC2R7AjKYWWA
	 Hd08sdJyZqha07daV7bwFtprI+AHAyyrbRQjgES3VhnJGi8drPdkO5OlxAcuQdDsV6cuW
	 xG7zlLwSy7OAysYfWn8eE+/TrUyxt/MWpMpM2QAllILzrBO/65fmButU0Nfp144I/zrdB
	 5AYw4N/j8zuGe3lHwDZ4Cmo+i69lxoh5m0FIlFWuqSn2sorrrMcmvMwKEjAkbbPOJEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
	b=PJZ3q2BqeZLx4p+FYeRdPLfCwxoIcU1Mjet3jnk58RYFhPx8tGDIjiKpw9hxz01TodGl
	 kzEdgQcpc1gn5XtcJN7euXLBt3qSqjpfBM8mkD/Mzvh7KgvnSxYjtiZHRZyiR4qL1KIeY
	 8OwGSAG1TJ+QKwnUr0BgzARPilKrrOgTPN0jxOH2ORbZ8n32+vJgW1LKGFOcvxnk4TqHb
	 r+VSw3WhZM1YhxlzdOqw9N9AZWXwUmGAYqTpYoxUgEUzxALsIkqjbJDWmG94Pbu+X+3DW
	 9uV4KMb/pM0QV4owKI89gj9LcGll80OhLFMYXYJwkdAKIddj5Q/rUz9rfWgb5rEuVLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="JpvyW0/1";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589FE606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JpvyW0/1
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387568f8f14so2653665eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584895; x=1797189695; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=JpvyW0/1qWaXbK+PWI8EyCs3SfhhlY7uURYDaBPwEIsULY1+kO7dURTi6HwqKGgcB1
         ShwkVA417n0UWghQub5MJ2eNAvDKHEEU3zXDKET0gynxB6I8W6AwG8MBcJ9A8X6/Ld63
         oLSUIY1CLTQIiCozjpF7kobEJ6ufMWFMRqnu0QxSsTcNNm2VQPtZlIMN/MdB/hZb/gHF
         wugxbIKGXCiV+pbWTw9o1vGfg5C5t8rETYVqq/39ewvOPuNts8XpyGhnTJT3ac6VWFbC
         7qYbkcuGEmi/z1FSCeCUqD32AnwpEqYPWIOXRTi/V4xThHNLxJyZiCR6IVWEQc7m02MD
         F/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584895; x=1797189695;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=Wx7ZZPFyudv2pzgOe20xzVrWQE/uRmVG79gRWii6D9cbpw/SLjOX7/ESZKvQwuQUMk
         kxyR5JQNADYqmT3xbH98O1SCNBnWT1PC+n/uL2+mtvpKmc7ryrudlSZCsfGI0/LIo4ZS
         RewsJ3oa9Z9e+NQa6WvrSIZvDSAjgcHKrhWpnFKtHyYVwKU41cdHeNW302vWG5ihnBJz
         MDq4e+GqxlULukswzNE6LZl9IAiIHol0AK3kWC3LRo6FThBMHqjOuP/NSBnHxcF56EbP
         2rB3jEBkx0MfmPmCe91F442VORxY16abncyUPfMie51wp8TuU5PcFnWgAfWfRLTewxqB
         Ux+w==
X-Forwarded-Encrypted: i=1; AL+hErHS3+vlgRYs1xSQm2fkY2wXVQcrARIexA6caI9g7mvSShahIrCkUGFet5uNglx4ThdxzKt9uYGfo1XwHSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z97CTBDhv18iMDk7uJYSEZSXS+WE7jpPKOcZw1Ewdc98E9yFGAl
	CPM9wRGnNq94FueRl2hAgdeC4qzFTe8s4Shocq93k4voqDL/Hk9+6DAlxBB2kxey7BnnoL50c6c
	6OoXPABaA5A==
X-Received: from dlgx12-n2.prod.google.com ([2002:a05:701a:cccc:20b0:1b5:bced:4299])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6
 with SMTP id a92af1059eb24-1b5d70e16d7mr8436329c88.18.1796584895339; Sun, 06
 Dec 2026 11:21:35 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:05 -0800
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
Message-ID: <20261206192116.139444-4-irogers@google.com>
Subject: [PATCH 03/13] perf test: Use absolute paths in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

common/settings.sh checks for ./common and sources
../common/parametrization*.sh relative to the current working directory.
When perftool-testsuite scripts are executed directly by perf test
without a wrapper changing into the test subdirectory, this prevents
parametrization files under tools/perf/tests/shell/common/ from being
found and could source untrusted scripts from ../common/ relative to the
caller's working directory.

Anchor both the directory check and parametrization sourcing to DIR_PATH,
which is already resolved to the canonical directory of the running test
script.

Fixes: 241f21be7d0f ("perf test perftool_testsuite: Use absolute paths")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/common/settings.sh | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index cba1b338f96f..9567a5a65f95 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -92,14 +92,15 @@ fi
 
 
 #### test parametrization
-if [ ! -d ./common ]; then
+if [ ! -d "$DIR_PATH/common" ]; then
 	# set parameters based on runmode
-	if [ -f ../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh ]; then
+	if [ -f "$DIR_PATH/../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh" ]; then
 		# shellcheck source=/dev/null
-		. ../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh
+		. "$DIR_PATH/../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh"
 	fi
 	# if some parameters haven't been set until now, set them to default
-	if [ -f ../common/parametrization.sh ]; then
-		. ../common/parametrization.sh
+	if [ -f "$DIR_PATH/../common/parametrization.sh" ]; then
+		# shellcheck source=/dev/null
+		. "$DIR_PATH/../common/parametrization.sh"
 	fi
 fi
-- 
2.56.1.915.g69d5ec7298-goog

