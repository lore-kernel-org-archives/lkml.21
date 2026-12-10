Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917130;
	b=ilpmnaY2vmYkyW7UKUxS6tv8VbafftRCJBVgzcUg+0tk/Ms4YmNzje2f+ge4HwjbbtNU
	 JFeIWXi1bRXVkhMyi4e+K37abhnG09XNCKInQR/P+/xOnX+5XzpAdK2DHcip2kFur1Pk2
	 f/uBZfz1XYkRX7alW+quBV7lt8a2HOUeQiURzaxK39N2b8eVqKgrHznGBZuI0h1iOjfh5
	 K8EPtyyWp9q3kTfPpndv0nGc2WzpaCLlQ3kvM2S+BGLjA8mhjoZPQkZr4Ex2obFqFswUX
	 c1mRYuA/t+e2C39TH0oCMEjzVGyLs+5PThfaRIsLzqAPfDVZFa24BQU+/LDZwzf1cAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5ExNFTnFpGKhRJMpXbc3r8ncL5q4r9LXjYz81+iaUpU=;
	b=0wWHoVKmdRlmJdFDI/kRQpaS4dj6NOnwBqMY5qzE+tRaWZiQZiA4gjlBPCAEOKpNUoSh
	 NNFscEkL3ytP0WIHj0dpT1KKqQ6w2oaOn2qrgYjfmN4Mhevsdx5BjnPMqF2BR8AnW1coT
	 j93mIm1+C4W1/3svbCYXZTYYHGRinmujNhHFlQTPgQL3/6oH+srbjXv5OqVdf40IOL/r+
	 3cuwLtMiKe7d4tsXDR/1bp5IAr4UtDnS+Zwcoeg9YmW6BnVJGBs0/9ltuFY1I4yrP1ccP
	 GsOjRX6HGUM8pwVRloTpO3vgd9/Ox3ZWIWd3OOnlgnAXeogw2UY1QEpKJpBVe9HF00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zg1m5VTf;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E88606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E88606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zg1m5VTf
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso17698865e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917128; x=1797521928; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ExNFTnFpGKhRJMpXbc3r8ncL5q4r9LXjYz81+iaUpU=;
        b=Zg1m5VTfjCb4bp2nvAkBwpC9f9pPkbTC/7hBQk9M/zNog/dOQgZJ78bfTJ9Q6pE22T
         y8Ou8zmR9Al6mSE7Dfalvy0Wef3wNHPbmI5vLWymZLbQT3yJStdPP+5Rn1wE90e6q8fo
         6nNPN2hZElw1QIPuxaQXmwQQiYZFXPddMBtabeEYbEOuSJoYWrjdpd0vj66pfZ8qDF2Z
         ikpUJ673+1NNEdTR13TZIgwC35oy8xmrqUpzsBDcsLUQX9hmYKetiJpdkp51IhoFVqiD
         3WSOTqwnpG6U98fJNH1+P183le8exZce5OZ/NlB63ncB2do3tGcE6mmrDcC2nFN6nfY2
         chIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917128; x=1797521928;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5ExNFTnFpGKhRJMpXbc3r8ncL5q4r9LXjYz81+iaUpU=;
        b=c4/uvvclG7TokACIaYxxMOYG9RM06CYhJ2cfMrvOLY3sVUJbe1wSR9JEsKcXVsEQW3
         7OiGSAbiTrtoCvvJBI59dXillj4qSHFVoK+q31s8ddDy0EgFsXu6RHQVWAoIJ16oVXeI
         LaTrkPUxQW3Opln8AW0XY2vCnLdEkZL1aw+Y6pn74ZmOMj4pTGLEA6NEMMjNewt4t9Ps
         cHy3X4fips/n62b3vsuy+yper8ex1kdZqunFq2m9QWBRaLeHJ3fTYkJJw7XFp+hnGuOv
         udWQyWqqi2GHsVdBkuq4SyfkbnLJYoHHlt7PQgFTXW0Xe5vgxMl6kIUVo69hF0aIFy7a
         JQtw==
X-Forwarded-Encrypted: i=1; AL+hErHGlOTob5c5CS9NZmc7o7M7Io7eeVVfhfn4Hl5CK13qvRKAtRAlgdfIphlJ49QUSvDMFkUbZywkiRkva7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z97YRlEV6CVCEBICwL0Ufo7e5ex1FPS87RXzwuI7maokBO6GgUt
	VUGqRLwZVI9JUs2MmjYgoq4Kl0z2mGKmosB1++oSTW9MMb41UvlkfQlVMzaT3ijt9xU=
X-Gm-Gg: AZFdTZd50pD74K7NWTcnbzMxBaNRemJfDhC7nhD0OWaXxH8cx6PpFT3HgakbWCdTN+B
	e8UDeKxEYluC1iuXi7yyIUF9mKuJFf8gYbbMghDVzxR6qq+G40ZUdtrebPrkmltxTIuuvKU+UXH
	8VLErS5VvhZi0lvQ78RosPpP3bpPUJfGR9BslbU7oSCProAMKiDedRyjsuOBKtDFG0+PRuyI6aq
	oVCyOoozTdZZhZCrFTSaBl4ClKlbQoV9vG+OgjMZCFZL5/X5BEmOhl/BbG2INojsnn1CF2COSkI
	MIOoyGcnbl/nX99CWrZT6YJSehhpFkRhOnVNAUJwGpkpfrCgyHSY3PFaxHObE5F7YXhZkge2z0t
	4HaEQBAc1hxsCxvhzXSdoyIfREfw3L5w+ucXTx330/skjznkBWfPNYuVPRwUQ6MrLzWBPL6wzii
	1HdSL8upN+b5Bla6Xpq3g8H9xK7Ker019kdwPD9hgKk5KG66LKjpz9pIrq06/q9BU9Bi+skLE1r
	iScIQisl2eJrz3lssedIbnpXnmP0q4x35Otfs2tTjm6JLhnTuyM6iSmz+jpq5WLnlp9XrGn2PjW
	k+pF71pRrk+6RIgXr4OtrH6Lr5MRqCo5
X-Received: by 2002:a05:600c:674b:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc0ed1d382mr121961115e9.23.1796917128118;
        Thu, 10 Dec 2026 07:38:48 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:47 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH 00/13] perf vendor events arm64: Update to latest json
 source
Date: Thu, 10 Dec 2026 15:38:29 +0000
Message-Id: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHbHGmsC/yXMwQqDMBCE4VeRPbvQqFjpqxQPMU7aFUwlqyKI7
 26ql4HvMP9OiihQemU7Rayi8gsJJs/IfW34gKVPpuJR1CYND3aE8oTo2RnGijArO28aX1aVrZ8
 dpesU4WW7su/2ti7dADf/W3QcJ3SxizN4AAAA
X-Change-ID: 20261202-james-perf-c1-events-cf18f344a67b
To: Leo Yan <leo.yan@arm.com>, John Garry <john.garry@linux.dev>, 
 Mike Leach <mike.leach@arm.com>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Mainly to add events for the new C1 and C2 cores, but might as well
regenerate everything and take all the updates from the Arm telemetry
repo. There have been quite a few fixes and refinements since the last
update.

Lightly assisted by Claude Opus 5.5 to identify updates, run the
generator, summarize the new changes and to look for mistakes.

Signed-off-by: James Clark <james.clark@linaro.org>
---
James Clark (13):
      perf vendor events arm64: Add correct Neoverse V3 MIDR
      perf vendor events arm64: Add V3AE events and metrics
      perf vendor events arm64: Update N3 events and metrics
      perf vendor events arm64: Update V3 events and metrics
      perf vendor events arm64: Update V1 events and metrics
      perf vendor events arm64: Update N1 events and metrics
      perf vendor events arm64: Update N2/V2 events and metrics
      perf vendor events arm64: Add Cortex-A725 events and metrics
      perf vendor events arm64: Add C1-Nano events and metrics
      perf vendor events arm64: Add C1-Pro events and metrics
      perf vendor events arm64: Add C1-Premium events and metrics
      perf vendor events arm64: Add C1-Ultra events and metrics
      perf vendor events arm64: Add C2-Ultra events and metrics

 .../pmu-events/arch/arm64/arm/c1-nano/bus.json     |   34 +
 .../arch/arm64/arm/c1-nano/coherency.json          |   62 ++
 .../arch/arm64/arm/c1-nano/exception.json          |   18 +
 .../pmu-events/arch/arm64/arm/c1-nano/general.json |   50 +
 .../arch/arm64/arm/c1-nano/l1d_cache.json          |  114 +++
 .../arch/arm64/arm/c1-nano/l1i_cache.json          |   38 +
 .../arch/arm64/arm/c1-nano/l2_cache.json           |  282 ++++++
 .../arch/arm64/arm/c1-nano/l3_cache.json           |  106 +++
 .../arch/arm64/arm/c1-nano/ll_cache.json           |   30 +
 .../pmu-events/arch/arm64/arm/c1-nano/memory.json  |   70 ++
 .../pmu-events/arch/arm64/arm/c1-nano/metrics.json |  821 ++++++++++++++++
 .../pmu-events/arch/arm64/arm/c1-nano/non_pmu.json |   10 +
 .../pmu-events/arch/arm64/arm/c1-nano/retired.json |  178 ++++
 .../pmu-events/arch/arm64/arm/c1-nano/spe.json     |   42 +
 .../arch/arm64/arm/c1-nano/spec_operation.json     |  208 ++++
 .../pmu-events/arch/arm64/arm/c1-nano/stall.json   |  244 +++++
 .../pmu-events/arch/arm64/arm/c1-nano/sve.json     |   96 ++
 .../pmu-events/arch/arm64/arm/c1-nano/tlb.json     |  122 +++
 .../pmu-events/arch/arm64/arm/c1-nano/trcext.json  |   34 +
 .../pmu-events/arch/arm64/arm/c1-premium/bus.json  |   34 +
 .../arch/arm64/arm/c1-premium/coherency.json       |   14 +
 .../arch/arm64/arm/c1-premium/cpu_debug.json       |   44 +
 .../arch/arm64/arm/c1-premium/exception.json       |   62 ++
 .../arch/arm64/arm/c1-premium/fp_operation.json    |   22 +
 .../arch/arm64/arm/c1-premium/general.json         |  116 +++
 .../arch/arm64/arm/c1-premium/l1d_cache.json       |  102 ++
 .../arch/arm64/arm/c1-premium/l1i_cache.json       |   62 ++
 .../arch/arm64/arm/c1-premium/l2_cache.json        |  146 +++
 .../arch/arm64/arm/c1-premium/l3_cache.json        |   42 +
 .../arch/arm64/arm/c1-premium/ll_cache.json        |   18 +
 .../arch/arm64/arm/c1-premium/memory.json          |   64 ++
 .../arch/arm64/arm/c1-premium/metrics.json         | 1005 ++++++++++++++++++++
 .../arch/arm64/arm/c1-premium/retired.json         |  142 +++
 .../pmu-events/arch/arm64/arm/c1-premium/spe.json  |   42 +
 .../arch/arm64/arm/c1-premium/spec_operation.json  |  216 +++++
 .../arch/arm64/arm/c1-premium/stall.json           |  224 +++++
 .../pmu-events/arch/arm64/arm/c1-premium/sve.json  |   84 ++
 .../pmu-events/arch/arm64/arm/c1-premium/tlb.json  |  160 ++++
 .../arch/arm64/arm/c1-premium/trace.json           |   38 +
 .../perf/pmu-events/arch/arm64/arm/c1-pro/bus.json |   34 +
 .../arch/arm64/arm/c1-pro/coherency.json           |   10 +
 .../arch/arm64/arm/c1-pro/cpu_debug.json           |   44 +
 .../arch/arm64/arm/c1-pro/exception.json           |   62 ++
 .../arch/arm64/arm/c1-pro/fp_operation.json        |   26 +
 .../pmu-events/arch/arm64/arm/c1-pro/general.json  |  116 +++
 .../arch/arm64/arm/c1-pro/l1d_cache.json           |   78 ++
 .../arch/arm64/arm/c1-pro/l1i_cache.json           |   14 +
 .../pmu-events/arch/arm64/arm/c1-pro/l2_cache.json |  118 +++
 .../pmu-events/arch/arm64/arm/c1-pro/l3_cache.json |   30 +
 .../pmu-events/arch/arm64/arm/c1-pro/ll_cache.json |   26 +
 .../pmu-events/arch/arm64/arm/c1-pro/memory.json   |   60 ++
 .../pmu-events/arch/arm64/arm/c1-pro/metrics.json  |  998 +++++++++++++++++++
 .../pmu-events/arch/arm64/arm/c1-pro/retired.json  |   90 ++
 .../perf/pmu-events/arch/arm64/arm/c1-pro/spe.json |   42 +
 .../arch/arm64/arm/c1-pro/spec_operation.json      |  172 ++++
 .../pmu-events/arch/arm64/arm/c1-pro/stall.json    |  224 +++++
 .../perf/pmu-events/arch/arm64/arm/c1-pro/sve.json |   84 ++
 .../perf/pmu-events/arch/arm64/arm/c1-pro/tlb.json |   90 ++
 .../pmu-events/arch/arm64/arm/c1-pro/trace.json    |   42 +
 .../pmu-events/arch/arm64/arm/c1-ultra/bus.json    |   34 +
 .../arch/arm64/arm/c1-ultra/coherency.json         |   14 +
 .../arch/arm64/arm/c1-ultra/cpu_debug.json         |   44 +
 .../arch/arm64/arm/c1-ultra/exception.json         |   62 ++
 .../arch/arm64/arm/c1-ultra/fp_operation.json      |   22 +
 .../arch/arm64/arm/c1-ultra/general.json           |  116 +++
 .../arch/arm64/arm/c1-ultra/l1d_cache.json         |  102 ++
 .../arch/arm64/arm/c1-ultra/l1i_cache.json         |   62 ++
 .../arch/arm64/arm/c1-ultra/l2_cache.json          |  146 +++
 .../arch/arm64/arm/c1-ultra/l3_cache.json          |   42 +
 .../arch/arm64/arm/c1-ultra/ll_cache.json          |   18 +
 .../pmu-events/arch/arm64/arm/c1-ultra/memory.json |   64 ++
 .../arch/arm64/arm/c1-ultra/metrics.json           | 1005 ++++++++++++++++++++
 .../arch/arm64/arm/c1-ultra/retired.json           |  142 +++
 .../pmu-events/arch/arm64/arm/c1-ultra/spe.json    |   42 +
 .../arch/arm64/arm/c1-ultra/spec_operation.json    |  216 +++++
 .../pmu-events/arch/arm64/arm/c1-ultra/stall.json  |  224 +++++
 .../pmu-events/arch/arm64/arm/c1-ultra/sve.json    |   84 ++
 .../pmu-events/arch/arm64/arm/c1-ultra/tlb.json    |  160 ++++
 .../pmu-events/arch/arm64/arm/c1-ultra/trace.json  |   38 +
 .../pmu-events/arch/arm64/arm/c2-ultra/bus.json    |   34 +
 .../arch/arm64/arm/c2-ultra/coherency.json         |   14 +
 .../arch/arm64/arm/c2-ultra/cpu_debug.json         |   44 +
 .../arch/arm64/arm/c2-ultra/exception.json         |   62 ++
 .../arch/arm64/arm/c2-ultra/fp_operation.json      |   22 +
 .../arch/arm64/arm/c2-ultra/general.json           |  116 +++
 .../arch/arm64/arm/c2-ultra/l1d_cache.json         |  102 ++
 .../arch/arm64/arm/c2-ultra/l1i_cache.json         |   62 ++
 .../arch/arm64/arm/c2-ultra/l2_cache.json          |  146 +++
 .../arch/arm64/arm/c2-ultra/l3_cache.json          |   42 +
 .../arch/arm64/arm/c2-ultra/ll_cache.json          |   18 +
 .../pmu-events/arch/arm64/arm/c2-ultra/memory.json |   64 ++
 .../arch/arm64/arm/c2-ultra/metrics.json           | 1003 +++++++++++++++++++
 .../arch/arm64/arm/c2-ultra/retired.json           |  142 +++
 .../pmu-events/arch/arm64/arm/c2-ultra/spe.json    |   42 +
 .../arch/arm64/arm/c2-ultra/spec_operation.json    |  216 +++++
 .../pmu-events/arch/arm64/arm/c2-ultra/stall.json  |  224 +++++
 .../pmu-events/arch/arm64/arm/c2-ultra/sve.json    |   84 ++
 .../arch/arm64/arm/c2-ultra/system_debug.json      |  146 +++
 .../pmu-events/arch/arm64/arm/c2-ultra/tlb.json    |  160 ++++
 .../pmu-events/arch/arm64/arm/c2-ultra/trace.json  |   38 +
 .../arch/arm64/arm/neoverse-n1/exception.json      |    2 +-
 .../arch/arm64/arm/neoverse-n1/l2_cache.json       |   14 +-
 .../arch/arm64/arm/neoverse-n1/l3_cache.json       |    4 +-
 .../arch/arm64/arm/neoverse-n1/ll_cache.json       |    4 +-
 .../arch/arm64/arm/neoverse-n1/metrics.json        |   88 +-
 .../arch/arm64/arm/neoverse-n1/retired.json        |    4 +-
 .../arch/arm64/arm/neoverse-n1/spec_operation.json |   14 +-
 .../arch/arm64/arm/neoverse-n1/stall.json          |    2 +-
 .../pmu-events/arch/arm64/arm/neoverse-n1/tlb.json |    4 +-
 .../arch/arm64/arm/neoverse-n2-v2/l1d_cache.json   |    2 +-
 .../arch/arm64/arm/neoverse-n2-v2/l2_cache.json    |   10 +-
 .../arch/arm64/arm/neoverse-n2-v2/ll_cache.json    |    4 +-
 .../arch/arm64/arm/neoverse-n2-v2/metrics.json     |   91 +-
 .../arch/arm64/arm/neoverse-n2-v2/stall.json       |    2 +-
 .../arch/arm64/arm/neoverse-n3/l1d_cache.json      |   10 +-
 .../arch/arm64/arm/neoverse-n3/l1i_cache.json      |    2 +-
 .../arch/arm64/arm/neoverse-n3/l2_cache.json       |   22 +-
 .../arch/arm64/arm/neoverse-n3/l3_cache.json       |    6 +-
 .../arch/arm64/arm/neoverse-n3/ll_cache.json       |    6 +-
 .../arch/arm64/arm/neoverse-n3/memory.json         |    4 +-
 .../arch/arm64/arm/neoverse-n3/metrics.json        |    2 +-
 .../arch/arm64/arm/neoverse-n3/stall.json          |   14 +-
 .../pmu-events/arch/arm64/arm/neoverse-n3/tlb.json |    6 +-
 .../arch/arm64/arm/neoverse-v1/exception.json      |    2 +-
 .../arch/arm64/arm/neoverse-v1/general.json        |    2 +-
 .../arch/arm64/arm/neoverse-v1/l2_cache.json       |   14 +-
 .../arch/arm64/arm/neoverse-v1/l3_cache.json       |    4 +-
 .../arch/arm64/arm/neoverse-v1/ll_cache.json       |    4 +-
 .../arch/arm64/arm/neoverse-v1/metrics.json        |   97 +-
 .../arch/arm64/arm/neoverse-v1/retired.json        |    2 +-
 .../arch/arm64/arm/neoverse-v1/spec_operation.json |   14 +-
 .../arch/arm64/arm/neoverse-v1/stall.json          |   10 +-
 .../pmu-events/arch/arm64/arm/neoverse-v1/tlb.json |    4 +-
 .../arch/arm64/arm/neoverse-v3/general.json        |   30 +-
 .../arch/arm64/arm/neoverse-v3/l1d_cache.json      |   20 +-
 .../arch/arm64/arm/neoverse-v3/l1i_cache.json      |    2 +-
 .../arch/arm64/arm/neoverse-v3/l2_cache.json       |   40 +-
 .../arch/arm64/arm/neoverse-v3/ll_cache.json       |    4 +-
 .../arch/arm64/arm/neoverse-v3/memory.json         |    6 +-
 .../arch/arm64/arm/neoverse-v3/metrics.json        |    2 +-
 .../arch/arm64/arm/neoverse-v3/spec_operation.json |    8 +-
 .../arch/arm64/arm/neoverse-v3/stall.json          |   54 +-
 .../pmu-events/arch/arm64/arm/neoverse-v3/tlb.json |   24 +-
 .../arch/arm64/arm/neoverse-v3ae/brbe.json         |    6 +
 .../arch/arm64/arm/neoverse-v3ae/bus.json          |   18 +
 .../arch/arm64/arm/neoverse-v3ae/cpu_debug.json    |   92 ++
 .../arch/arm64/arm/neoverse-v3ae/exception.json    |   62 ++
 .../arch/arm64/arm/neoverse-v3ae/fp_operation.json |   22 +
 .../arch/arm64/arm/neoverse-v3ae/general.json      |   40 +
 .../arch/arm64/arm/neoverse-v3ae/l1d_cache.json    |   74 ++
 .../arch/arm64/arm/neoverse-v3ae/l1i_cache.json    |   62 ++
 .../arch/arm64/arm/neoverse-v3ae/l2_cache.json     |   82 ++
 .../arch/arm64/arm/neoverse-v3ae/ll_cache.json     |   10 +
 .../arch/arm64/arm/neoverse-v3ae/memory.json       |   58 ++
 .../arch/arm64/arm/neoverse-v3ae/metrics.json      |  457 +++++++++
 .../arch/arm64/arm/neoverse-v3ae/retired.json      |   98 ++
 .../arch/arm64/arm/neoverse-v3ae/spe.json          |   42 +
 .../arm64/arm/neoverse-v3ae/spec_operation.json    |  126 +++
 .../arch/arm64/arm/neoverse-v3ae/stall.json        |  116 +++
 .../arch/arm64/arm/neoverse-v3ae/sve.json          |   50 +
 .../arch/arm64/arm/neoverse-v3ae/tlb.json          |  138 +++
 .../arch/arm64/common-and-microarch.json           |  405 ++++++++
 tools/perf/pmu-events/arch/arm64/mapfile.csv       |    9 +-
 163 files changed, 15310 insertions(+), 291 deletions(-)
---
base-commit: 3dc5484d7309f69647db289939896fe08248ae00
change-id: 20261202-james-perf-c1-events-cf18f344a67b

Best regards,
--  
James Clark <james.clark@linaro.org>

