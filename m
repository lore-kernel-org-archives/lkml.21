Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917131;
	b=x40jJTfY3NYjYkKmr+TX0UMKCCjYogJtIaI/pniLjvrhXLLWdSJIW35Geeg1BqqR7DT8
	 OBrzvnff8PUvaJTKkMT9J5AMqdFa0/CyQzH7prErN/SyJz4lLKunRoq74d3rgz+V6zl+j
	 tP5xqeUyWggpFG8EouXOiaoTcFWbenE+FiUBkcFRq8R6ANbob8KdIX6p8FkhagMDyik5B
	 FmSwRCMRo7XtTBLRBdiMtL2jXLNbFZvIM2dva+or73vu94i31QAFJ+lQk3Z16q06RpS9g
	 OthxuZnUhdVQ/M6Zv8YA2HL14FKwtF4BTij9+7lOtSZP+v2vNInP6GcsbZyY7vOc8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rCRj+MkDx9tWSEaEU3cHSOBNRvtXovlouJeZ4k+0lVk=;
	b=mrw6mP+JC1zMVadTks6pDupYsZDfFbX0ZfXa+6L8kJTdQjUG9qmgnKJx4QnY3iM5rAhc
	 O4yNDfTvAwSw4IpcgpF7uJBgn1b/KDvuwwfXSFvYYfR4MWxH+SKjxrn2mIKCtolNv8cGs
	 ONQJuXU3U7ArGuZfzZ+GQeugW0G67W0OtHIGfbzGxViICIzuPLbezQ2zGZ6U1oEUbxICm
	 VCriBFZFJdagOH44ATF60kdIp/7gYbfBtUX/dv5e7H+maJ+Xfg0tg4lm11FMTnlYp799v
	 diRrIlco9xwK0V6iHF5QnoATjSQD+5LnjlXpebEuj8F9RvP1ULtMGoebRYJfbdqydsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oyMEAOGi;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B77606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B77606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oyMEAOGi
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so555875f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917129; x=1797521929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCRj+MkDx9tWSEaEU3cHSOBNRvtXovlouJeZ4k+0lVk=;
        b=oyMEAOGi0GS6cL555z7s2OrS/cXNlYPZpMioimouFzJ/sXkCqgAz6yA3fG80GzXU3V
         /kN5+xmoYuT23aUC2pRlRdOG63fwr/MHtrGpdRyeqUog0+fKBiR1/ONg5W7GqylJK7rU
         TomK9owVSF5W+b+Nk/ridS1Yd+h8BAkyPmwNP0mdMmw9xh7qWK2LU9OYXezcPEBH+P4Z
         p78YJBMEISUyffSzWJltGFy5NdcmxQbtuqz09s1XAl0LyBJrRNJ2RSMFZvfukfJu695+
         mH3EEkv2PRWo08imgyDHeYHa9gbH8XIqplYTv6WIjERk4RBqQRDbjFZq9zhjLIoqXGu3
         X/cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917129; x=1797521929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCRj+MkDx9tWSEaEU3cHSOBNRvtXovlouJeZ4k+0lVk=;
        b=Fp0Ho90xui2V5rUxZAXP7u9Fklm8RjlcmiF2wq4yDgDeLiy2cyH6VZmRehCXXxkp0B
         gj3DkOJ8p5gSYbHI2su1CI07IXjk14w6AGVMYCZkbUBxAUgkzc8dY8XxyAAvcU+8gwxE
         HWY6E/fnEZcKPVECXvm9x0Rj8FZjiRUxam0yY9jMo4rY74XJJrBnQ7VXgvFa6ud14kT1
         sD4nuG4Iirz+tP03gGujabYwN5Xf+zBG5vGrmnB2+ZwUgtfYlg1JnTU+3wLvTHgRg7cA
         36auSRGiZWOzZr09DQm8yHifFucTnwg5fTP2sDwj1Bm6qA4OlVkPHJ2WtGEvUZSfXHRd
         iu8Q==
X-Forwarded-Encrypted: i=1; AL+hErGWfG6AtRytgJvd1p9oIJ3ybtJRQVVlraRt9zdEGUizZWp3jrg1d+kI5ztYc6Pxodsu9jz6Nadl+L26ODw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXTL38xzSvfFNoLg/O//hYMXcJjA4fwZ7HYrojzWsvPmCahmIZ
	n5nrlVV3+GkMlxroRom3WWGgHDzEDpfnSw2j3J85kbkQXFO51c+xkXWjMa4sW8mnpjY=
X-Gm-Gg: AZFdTZcb1GphCBV+ab8FGr5Ja14OQuQ5ha5CojkqvzBuNQFF54jTxBd4hRMW8XjEkV8
	2oDmu3xNRz/LdkEYvUQxWq+qf47JKjBwGLMvuoCAkABUz7X3R9LjAfz3wz5p6KA3fliyJNLZpwg
	qRwZAj6mDafpd0Tavu6hyRvRudsOx6/UhAo6pj5BZdRscwFrKITkUCduVclXbUXyJFSjlVeM8wq
	OxnKs5DZDXxc4Qhp+B3bBLZVKwOab5iMx8J6qXhrx6N0GYFdhZW/ArjKg40yL/oviLIuVDIHvPe
	ZcrhEn/E8cXJ/Ih/hHuEMrRrwnHMeJ1file2gqa81lY8tXGJHcHdtli22QnVlMdASj0OTDqQjCK
	kBfIDWoQsjhLblwjug95gZUdLxX6OzIYb7xTnz9DFdSW89GvdHBdPFbjJj3SEWqlboPVX3580Sm
	C/u2aslPTRu+sUZHz57YElytlnwb8U2WxVZMbrvzb9Ym1/ukuhTZuoMjQNKHVqbzgvLGexr8K1V
	MN8SpFIqb+JSjEm/zRUkJ3moMNT1H3tPW2qwBTIejjjrRfBZKLrDT+2Z75sCmgugNvcCHELWJ8w
	0Z9W3WqPNyUpbrFt3ivE0dlBZ9+3+svx
X-Received: by 2002:a05:6000:613:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4e04737d6a5mr10712887f8f.11.1796917129092;
        Thu, 10 Dec 2026 07:38:49 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:48 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:30 +0000
Subject: [PATCH 01/13] perf vendor events arm64: Add correct Neoverse V3
 MIDR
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
Message-Id: <20261210-james-perf-c1-events-v1-1-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
In-Reply-To: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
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

Originally the telemetry repo defined V3 as 0xd83, but that is the part
number for Neoverse V3AE. That was later fixed in that repo in commit
58986297938e ("Update CPU JSON files to version 6687b72").

Add V3 with its correct 0xd84 ID, but also leave the old V3AE in place.
V3AE events are pretty similar to V3 and we'll update them to the new
ones in the next commit anyway.

Fixes: 66e99fd5a1a6 ("perf vendor events arm64: Add V3 events/metrics")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/pmu-events/arch/arm64/mapfile.csv | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/pmu-events/arch/arm64/mapfile.csv b/tools/perf/pmu-events/arch/arm64/mapfile.csv
index 7f0eaa702048..5c068e3aafc9 100644
--- a/tools/perf/pmu-events/arch/arm64/mapfile.csv
+++ b/tools/perf/pmu-events/arch/arm64/mapfile.csv
@@ -37,6 +37,7 @@
 0x00000000410fd490,v1,arm/neoverse-n2-v2,core
 0x00000000410fd4f0,v1,arm/neoverse-n2-v2,core
 0x00000000410fd830,v1,arm/neoverse-v3,core
+0x00000000410fd840,v1,arm/neoverse-v3,core
 0x00000000410fd8e0,v1,arm/neoverse-n3,core
 0x00000000420f5160,v1,cavium/thunderx2,core
 0x00000000430f0af0,v1,cavium/thunderx2,core

-- 
2.43.0

