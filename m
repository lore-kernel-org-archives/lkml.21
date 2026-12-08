Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689957;
	b=xxm8DpTFvDvm+k8eX3PEiqtMMxqFXilMm/8D3x942NXpAwF+VNRvS3lIPbh01xlTIySI
	 nHAiTLYFaESSDsQrHUxQSUTyLB15dn56c3OACtSN6AbnLp1E9V6VSsOP2NZf59Oi9F2Pa
	 5Zg5GcbQe5WW4kVsA2xziGcSh3Fan+6J4bdVWp+umqsmSNyQ0VSbl5d+Zy9P83kaozBBz
	 lThU+va7B37FI984YKWDLP3kifxilz1US1blYk1aSHNQRg/r0KQDxL4BDi1ry26+868bC
	 EUo1S5QFxkIs5GNk/LqobkyDWO+n6nzjVetXPYS2g10AIWZkJ03T8ZezCeLGyLAsmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
	b=XPbbLRgfCPp+QXoJ/S3GFZRGGPfVgqjowj6IFe2jjnfCkkz/r6HkYX8Yrr5M9uR5DbTg
	 AKWcCF9tTPHmmuauu4fRk6Ae7VEJYj8Ea/iKjyPx+J5A+95KHblfnIGtwwlkWiFri+hI8
	 Ihz1E3vjgwhaujbwg3iEL0j3+0QC82YVg8OCwzt+P8eQ67wwXNLnavt3/vtzQxENdt8cn
	 q5/xLmcEJz9oLE9dWVaixhcHz03SZFako6uNriqJF4XsVCEgzO6Aj3ScrZgCmd02R+5yl
	 OySirAfY3HwUi25FwUFz9+1P7yz8mu9UZIlgQ85U0hUVK2ah0RkiLYRvYAItwryayYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ctshao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ltGoZUIa;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1010D606A6AF
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1010D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ctshao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ltGoZUIa
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c734afb8deso4622717b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689956; x=1797294756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
        b=ltGoZUIafopjyjZH2nxTkyDNhlwc4d9norRln7+jB1qk733vm8bDAUwlcwt6XVPBUq
         2aKHX6/xfJGZ43gtQsVAbw3z0j4z0jjlqo0othT7DxMlNap/X+ORSBq+p1lmV6RlqjYR
         7VubXTLMnOV+d4xwLsP3a9jIZ+4DPD28t0jg7m73vDPXjh1RA/UPQP6Rs9eOPATMzVNS
         dJhMUMlhpZAXVu6odqVXZIx5PmQ2GSezb9NYWKS8UJBlnrotsoIlTWLZaN/2ckW/3VFZ
         SLyt2QWT3eliwWELUO7JpuIE5jl4KvXQ/ao4kMLJmmO9ryK4RmrQJVCdf+zpfzlZk1qv
         OHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689956; x=1797294756;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
        b=wDBeQDoqLR7gaygHvhrZ/ATDkkztwAICp8mDDKBiWrETMjSbBowX4Wg37GO941EuyB
         6bv8K6r+9o4pWJ3cL1HIy3KZvOiJAiaLDfwUth6/JZTpDk//wkUxks4piG5yueN+tZCU
         WuFf6aiMoUXp7VtGSaxfc+/gbdQi+9F0+oY9LnNSWQMD/GAhFv0IYcw8KTRfBEAWvzxe
         u45+q4pMAtw77Gw7JcXY80/NAFbcFYwMX+fFFTmFy8fjCSKQRZxa9IxlxMrYxClpWqln
         wD3pXCRlothVFVhohkZvZLcgfPHUFEoD3qZdbGxOhqK6z0OsegXeBYi1bFfnLNSeFB5e
         YunQ==
X-Forwarded-Encrypted: i=1; AL+hErE/BCXDEINZgllCG5KdfQmGIazyRhLloEwp0u6npUZwNrnercE/BLapqjyby1gC5Lcjmzq0e5bP21mAdHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z+LyXQ5PMEzULbpLjmCIEkQSWTFh2EH671xI6VRV3USDsihzP
	afeH5XP5H3+2/lMfMgVEkqlDBgGZU/CqTdO1jpxBsikM6JjnD42GjTJNza+zXvJo9M9Hz8uikDq
	XYbzqjg==
X-Received: from ioi24-n1.prod.google.com ([2002:a05:6602:c658:10b0:9ea:82ee:9a23])
 (user=ctshao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f60:b0:572:f1d1:d6c2
 with SMTP id 5614622812f47-57f205e37a1mr13343876b6e.18.1796689955712; Mon, 07
 Dec 2026 16:32:35 -0800 (PST)
Date: Mon,  7 Dec 2026 16:32:33 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208003233.2129953-1-ctshao@google.com>
Subject: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read hit/miss metrics
From: Chun-Tse Shao <ctshao@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>, Stephane Eranian <eranian@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chun-Tse Shao <ctshao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
rate metrics to NVIDIA Tegra410's uncore-ucf.json using UCF_SLC_ACCESS_RD
and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabric
(UCF) serves as the per-socket unified L3 cache.

The metrics are placed in MetricGroup "UCF_SLC;l3":

  ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
  ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
  ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).

Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate to
max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and miss
rate stays >=3D 0% under counter multiplexing or boundary skew, while
keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.

Signed-off-by: Chun-Tse Shao <ctshao@google.com>
---
 .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json b=
/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
index 9cb964f7c53d..8df2498da49b 100644
--- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
+++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
@@ -760,5 +760,32 @@
         "BriefDescription": "Average SLC-to-memory write bandwidth for rem=
ote memory, for traffic initiated by a remote socket.",
         "PublicDescription": "Average SLC-to-memory write bandwidth for re=
mote memory, for traffic initiated by a remote socket. Includes write-backs=
, attributed as described for UCF_SLC_WB. Data-bearing snoop responses to e=
victions by a home SLC in another socket or a connected GPU's GL2 are not c=
ounted (see UCF_SLC_WB).",
         "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_accesses",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
+        "ScaleUnit": "1accesses per sec",
+        "BriefDescription": "Average L3 (SLC) read accesses per second.",
+        "PublicDescription": "Average L3 (System Level Cache, SLC) read ac=
cesses per second across all sources and destinations. On Tegra410, the SLC=
 in the UCF serves as the per-socket unified L3 cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_hit_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_=
SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "L3 (SLC) read hit rate.",
+        "PublicDescription": "Percentage of L3 (System Level Cache, SLC) r=
ead requests across all sources and destinations that hit in the SLC's L3 c=
ache or in a peer requester cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_miss_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) - UC=
F_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "L3 (SLC) read miss rate.",
+        "PublicDescription": "Percentage of L3 (System Level Cache, SLC) r=
ead requests across all sources and destinations that miss in the SLC's L3 =
cache and peer requester caches.",
+        "Unit": "nvidia_ucf_pmu_"
     }
 ]
--
2.56.1.987.g2ec0ab4260-goog

