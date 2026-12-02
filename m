Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236862;
	b=5DxXMvCHn+b7L0Z+W9YRqKfdSIE0MZw0Fnf77KGEXhkS8OwFrBO4nON4FNrrm46dqQpw
	 Yf2kupZQII7vUm2omJYM384ULIxPu8cvgjyr3fJtaWaPGRuOgX2x5y83mKEewEeWhkmiG
	 50H7VJ8MhbdrlzTVh4iMDbZvOO0Zl7G2t01lUadN3jGG5lpa5nAVPzr4gPDpEY5IZQHwE
	 pYH4/QzyGjFTsXnOFtqKNldeGnb3Tx2Dlzoi2kxSKvBUsE45RRmh2pfUh//YIBtrpLBKf
	 aV0OuaWM7bYjf3ZF1I5hsFSmLfec6cjR45whrpkidbRaj3YSK+isXK/Uo/g3uHiGcEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6T8othaHg1ITO2RSuqwOcVJQxvQqXk5w3L8fpVMcM28=;
	b=OB4yUos9DcpQMKkZluQ4uXfn2zRTqRD37mZq/yiNtGt3A2BL+RJ3LrroBXSnMKoQ9M2O
	 +w7lineRRJRzSLcYZA4oEKLxUQLTpvoxoR8gGZy9TNIjhll/KvFoQipZpefJ5vxTbswJ7
	 jRY0gSSLDuM97ET4w/sNgHSn7mWYokx/ITHZcoLEi8kvXUPp/1CQPOn8bYGORmGGWi63t
	 tP7nNP4I1E/Cs2Fid808Xr35yRiDhi8eT68N1fubam9ybp4ttwCmlCYfsnsGb7gCYIpB8
	 WjmZQo85juMwuIN2JKnOmkFFtio2s/cxXhP8x0jWVGEpouLkDfrM7d++3X+qWUJp73A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nPN2IUuV;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF52F606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF52F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nPN2IUuV
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so159509eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236853; x=1796841653; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6T8othaHg1ITO2RSuqwOcVJQxvQqXk5w3L8fpVMcM28=;
        b=nPN2IUuVvqPr/CXOySB0NuByUBiMGuOjgrDt1hcUx9iBOj7mSL0qBgtVVfmHJlqKZe
         Iw3Uv4BOhoMZoLAaWJIpE7ZPDRvWQw9TG0JLMTKD/P+piP5tq7zSC+uL2/n4Cz2HwdCQ
         +DzxRg5JcU634mjsS7SeLJZB1G4DvsjP92zOwf0QU1HfVmkPuGhrDZ1q6MKI7pAKvOUx
         WBDfdwaEPuJ7hSclcNWNR9RSCI/k3lTty9Cd9C+k55+qy26UI6plO0CaYOMfpAkT8K8g
         +5szuAmu6Mx9r8KgMh7kePSa6vOTPp0qZOJNZosG0LEOv5ME9x7PK+LWfnCujtOgHa/r
         KgfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236853; x=1796841653;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6T8othaHg1ITO2RSuqwOcVJQxvQqXk5w3L8fpVMcM28=;
        b=EPjZoSAwddt5F69EoUU+VWHe6w7nMZQFaiY7TC9g/3U5ASY3vw0i6T32837N/V0kUg
         SjnsgbNj3NG4jtTJtJBzCQ79KQ1qUS2Fc/iTMSOTGRSZ5CnKf8rFZk4DUvxdJ3JcmEKU
         xkPTV6eG2E3jmVbV0AIdYFzPNRhJdQACIkQwZr+hXv5VlC3wCU7z8aTXsp7iiJn/0Fpl
         NUt/dD1MurpyoRO5SOlWWtmmGT17Dfs+Nu0H/bVHdYg1FVHOizG/u7JPTGIKPTGiB0fG
         LGYqnRDf8YCJrSAfYrl/FtqXFQOxUM/5r7fUyfKD9QDem1OVr3bhUxeuFx69BXrnNUZX
         SVpw==
X-Forwarded-Encrypted: i=1; AL+hErFAeOJrpbDMbIuapVxO+h6EWoYvxYmcQO7nHbUCpY4xDNCK8ynBRjQGLGCaFBdvtOnrIOZHM6c/rOVT6CE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SKRbEOxvrGRks56ZKORqwDCO8bIDrB1By7Kdz68OMTlpKT99z
	DS8sA0ACeW689Ak5BdZMlWcPOyL9v6bEUvz70lBhtUbHea96dCd4zshoNkvFvkU4bKgqEUCYNDf
	Tc3TEU6vUWw==
X-Received: from dycnh14.prod.google.com ([2002:a05:7300:ce8e:b0:36a:17c6:6824])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:50fa:b0:383:9f52:e54d
 with SMTP id 5a478bee46e88-3856ff52e83mr42664272eec.8.1796236852222; Wed, 02
 Dec 2026 10:40:52 -0800 (PST)
Date: Wed,  2 Dec 2026 10:40:06 -0800
In-Reply-To: <cover.1796231664.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796231664.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <ef4ac628f79cecdefbf06ec0cf36d10a0476116d.1796231665.git.irogers@google.com>
Subject: [PATCH v2 01/36] perf jevents: Map cpu_lowpower unit and handle
 uppercase 0X hex values
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Arrow Lake event tables use "Unit": "cpu_lowpower", matching the
kernel PMU name registered in arch/x86/events/intel/core.c, but
unit_to_pmu() only listed cpu_core and cpu_atom, causing cpu_lowpower
events to be emitted with PMU name uncore_cpu_lowpower.

Add 'cpu_lowpower' to unit_to_pmu()'s table, and accept uppercase '0X'
hex prefixes alongside '0x' in is_zero() and canonicalize_value().

Fixes: ba56a910635a ("perf vendor events: Add Arrowlake events/metrics")
Fixes: b8db070f389c ("perf jevents: Drop or simplify small integer values")
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 34325e6d7e05..0a361b9bd8be 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -313,6 +313,7 @@ class JsonEvent:
           'UMCPMC': 'amd_umc',
           'cpu_core': 'cpu_core',
           'cpu_atom': 'cpu_atom',
+          'cpu_lowpower': 'cpu_lowpower',
           'ali_drw': 'ali_drw',
           'arm_cmn': 'arm_cmn',
           'software': 'software',
@@ -322,7 +323,7 @@ class JsonEvent:
 
     def is_zero(val: str) -> bool:
       try:
-        if val.startswith('0x'):
+        if val.startswith(('0x', '0X')):
           return int(val, 16) == 0
         else:
           return int(val) == 0
@@ -331,7 +332,7 @@ class JsonEvent:
 
     def canonicalize_value(val: str) -> str:
       try:
-        if val.startswith('0x'):
+        if val.startswith(('0x', '0X')):
           return llx(int(val, 16))
         return str(int(val))
       except ValueError:
-- 
2.56.1.915.g69d5ec7298-goog

