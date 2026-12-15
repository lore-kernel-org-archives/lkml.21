Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374463;
	b=SQt6hw88RaFTTJCOwVDJy+7vWXBQpGKwaBJXpSIi8EwL8Ks1xcAxg/96UqDOjp6NFn5Z
	 OLeZi0yV5BKguP9uR2wAk+ME35JoY1+9Fp70ZqjeLYrTgGRe4fEk5qND0YU/Ij2WfEDIV
	 Y4ftN2f47uOf7dN0CW2FqZbp8VDwocIrkhU/f5hXeFbKzSQGDoNvmUqfpfmCUF+3hank3
	 TldIV+8GUgTKKcBh8UjcRc299ku/HEOqHZwAy1AwJQMgVwcWbKpvvvYoCDedcWf56zXRY
	 pxBRm/e21DgYsuGq+Or0Y63UOf6bKklDt/j1AzG8WXPMGhjM+jSQSW4VOjj2ltWsKEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
	b=Qn2iTZ1FTWn3gMBH+Yz9csx+YbPVLIcKx38oJazcIFszUMdHTCXymmjlzhhaeUOVzR8C
	 vHspA+7sGoIEtkOLEtlLWwErNqQcEqsAtp09PAqDxD4luTjU94R8BoCtSEbPo0MRHsMZv
	 aSmbpOmGMnIU8A+7uecJNrVTJmi30S2rVk0XX96cJDjhwo2gB0j8lhYszp90ZPDMRmB8R
	 JEKFjMkO/E829+PlMsNnGVHRbTm+qk2Tj4dtLs64iX34MpGeOgXcvReCnw91x71yjmmw3
	 Qy9fE0coreKP9dZOOQI392V9tlG9SdrT45zkZLDDehlXeuxinhamGNUf8Jk+/nsqqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UD6Y3m6S;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298A7606A684
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298A7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UD6Y3m6S
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1020815a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374461; x=1797979261; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
        b=UD6Y3m6S4qFll6RTYY1gsMS42pfAc5FHmesOzNuZbWv/gVOkzuilVBHoI5IO1LD2wl
         dZ5pWc0Mvt6tiOke195+ikycJWISAdu6VgwvF72C0S9UxAt0w03a699Obb3PvrpkRDyT
         uAQWwIdZxVhhrSg602Dghx/3qMKonErC2oHnDqngN8+l3O6HNUA/eeUkwvJrcJxWesGq
         tEMmLEA/2h/kwRFqbcGkPudzS+fZbuoxEvVXYWAibnBgSHwrpelZsMk6+Bw23Efn8J+r
         3eT155o8wc1O7wbWWQhvMRPe8wY3+SNVwtKqI/nNnY9KeTOqq9ziyDwo4nVuxrjSq74n
         Hxug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374461; x=1797979261;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
        b=MfT9Se7PDDnQJvgnX3c54w73QfwQ8AjXei1lTVMu1YchN7bPYFzfgmPE/mhzAC+6z2
         en99tRRVY5bXoFTdzW2ue9ZwoigUIbEZq8S0IcbqJP0NALZ8eldc+t7hwiU1gkMFqfzb
         hwq9jHRlUxj0J4qq5/v1qx8DMcTUV/DyUFJyvdpg5+Stp3UdMwgqSTkgpTZhucli2plZ
         5FKNVTMYzbNBGWLPJtcDvGaLMlXiCrgiPQ97P26zZtNLy9OMyieM13MZDwAP1hUQieXP
         EN8qagXCN5F5uk5WFG6QmLOwBQJxgAPHjBPWqlDB2QhPq0zMrulKg3Pc++YTs8G2paXo
         81ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGcqRSEw25Oyrhh5siyQiEV+aBx3cxRgO6idQxvAy0fXCLq6UmHfT3ArlxmuBXq1t0J21NRjHhgvEMp7qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE50jlaORaGaXnYZ7PHGmNnNmUT4nNiNV6bb9RA2dLfOm7fkbqs
	uZBF6Z+u5G8i5BuywJSeO4UsSI+F/TrfzK4U5jHFWKmIhgdpfmULb6h1+AlyKeGd+n106NYd3U2
	K7q+UpBRh+A==
X-Received: from pgbfm2.prod.google.com ([2002:a05:6a02:4982:b0:ce1:5510:6786])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7f96:b0:3f9:a6b6:e16f
 with SMTP id adf61e73a8af0-428610c3de4mr271319637.65.1797374461115; Tue, 15
 Dec 2026 14:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:53 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-1-irogers@google.com>
Subject: [PATCH 0/2] perf: Add and apply __must_init in tools
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Mirror the kernel's __must_init macro (backed by Clang's
require_explicit_initialization attribute) into
tools/include/linux/compiler.h and annotate mandatory fields in perf's
struct cmd_struct, struct test_suite, and struct test_workload.

Built with Clang (LLVM=1).

Ian Rogers (2):
  tools/compiler.h: Add __must_init
  perf: Annotate command and test structs with __must_init

 tools/include/linux/compiler.h | 8 ++++++++
 tools/perf/perf.c              | 4 ++--
 tools/perf/tests/tests.h       | 9 +++++----
 3 files changed, 15 insertions(+), 6 deletions(-)


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

