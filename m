Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217680;
	b=2+CQ3MPgRlf9/kUkgwKyYDvs14lgyqgwuX+eUpnaIfLNs4ulymkVSRb35Kwe2qCye5O2
	 WGWwGi9bbk05CVGCPtT/l7EQ/kz6tNExtQhSj8zlPIGluD+37Vp0O/nwoBogqRAKNC6E8
	 UVaGREDh8+x1nSvIIBVvZoo1tsR4SUZLCen4aUoaRARBmiAyww37EeFoNFpq8snPhcyP6
	 IMGZSniBn5st7HzN5Cpku6xskfAkyACUZEfnKjkdSpEOg557DUUJGgyF6UVAOs/9nawgl
	 2CJsXGjUD2gXHXiAWfGxioGhMVZhpfjGU4qvN5EEmgoND+Y+dpLBjq1ed8N9DM0GESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DvvWMG387UA/sN7rd1/UF8ygYenjSP4bEmKVrnnLJjE=;
	b=jDh3QtbArUpQsTEbfGMuoeXA7uXeB7v4ipG0mD3Mqi3gbglUAwBNVajMGl9DTBUaApDl
	 xV4bo511YaEZsTxMC+vvKqBGq04afBNbYts/r92YWMF9TlXHTGYqQAzlCniRJ64oW6RX3
	 XesHj/sv268MXkSmQT3L/6kj0SviuArH9sYBZ/m+LFqGKdBoS7pOhIdiUl8xs9sGedVqw
	 eGcRHoN9p1U6UXr9hIMx05qXTN3iwAQINw7R47tcKy75UuYmKsxCDrBi0PI0XpYz35+0Y
	 HaZaPyghT9xKZGbIIL9+Aw7Crwoa4+ZKt2OJlaM4qA56ikvwBRD1fqwNkNdCyGWfGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBclc6r;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B09606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B09606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBclc6r
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so784186a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217679; x=1797822479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvvWMG387UA/sN7rd1/UF8ygYenjSP4bEmKVrnnLJjE=;
        b=vLBclc6rczvk+9ETxsdh7OsfgW2pDVZhkzXxdFQefhq9C6zKTXjmmtMthhZPAmPbyU
         JkCESFg2i8ZrgfOFHOGQrjQe44ohiTNs63WxqqktDpalLuODpjEQDWBLJogkgvdlNVup
         BSzordoR17hjgHOsj9Nzf5eFTQ6QLgqv62O7uSmlX7AJtfdXNQ0sej1ptadRaD7hCyml
         coDDs+yPb633ficdfpSU8YqPeepajSB8EFP/S51Fy/lXTZAdvJZT+0Q6SqSi4TDvtKJZ
         b5bwZV0+UzPit/aH7ycrncOBtGIKO3E0UaV6B/7wBqoYI/zWRu8UZSLuX7KyW9r9VqZq
         Foug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217679; x=1797822479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvvWMG387UA/sN7rd1/UF8ygYenjSP4bEmKVrnnLJjE=;
        b=25gDNbJgMUS56+o7zpG+sMjt2EnlvpCf3gCrGsLvqhIko5D9edkRur1l1O4FwNZrVJ
         TbofoRe7dIZLOSAZpDFge6VTdrK+DO37OwqknwHnlAUA6spVVQ0ZAIaM7X1COKNZLl2b
         GO6da9+bCKSSq2NnR7dRjk6pl7y9sVu/9npSiwlkLB5NU8vEluyiNSQzPAjOJHmJXB3Z
         jqvhzo4j0vj3+i/z8ptE+0AeS7GQL5kRS0GyAiEqLpfQ6e6DuqEQ0XacJmjxfPPetdkN
         ERpn/DQ7hz0B/Vo4u0zGqwbhq2gek0EYtuWaVO2QN/eC0fvJB0Knk3cKy5hh5+nb9jRo
         Fkcw==
X-Forwarded-Encrypted: i=1; AL+hErEH0KDIMRatMT/fXE+rse+CWdv3mv5U/QnMFyPGeZgO7ML0Hv9jc9yXyxHftf6hiTSqbQfuEQYlqA+qe6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl4toHF7Z0ChnjDw/v08vN3mPtHHy8w052zxUKgN5hhRyJmADj
	P1xs1Pjb+aCyiDojtvVG29EUS7JjLWRUwqYwb70zuD06Oa7E29t+B0B1
X-Gm-Gg: AZFdTZcddqZ5+Uq/lgDnrvIE7igqqI+zSVRCd2BP62mSMyeSlyS4uKuy/8vRMKNnbwP
	Jn4rnibO4OGVJWeAPcaZ98cbm1NS+cLbE1+tuCOG9XjPCAH/D32IYoFZYwRtHcCbwfbTMegACEB
	oskUHp0MNw3TRsSSQjCbEyVFoEZxuo2SKkPqcuxfSaNgWT56z9ES88w7jYG5h1fS9gn9CjSE7Zz
	Wf73jqwAdENDsMMweBtW7731yNWVM5bWdW6GZkdjx54op9hUQnBZQw/3Bpvv8pv1q/eg6DxLWVg
	if2i9GVL/jjMZmwKoAxRL1LWfvSMgQXG4sVDJHGbXs3rS3NgZXmc34NidGvn505v0KBCWkwg1G6
	q7zfFkP3iNjKCwRoc8R5oqNdnzXi8xQ2EjqzlHHikFjnvhmjovx4ajHr0cC5SExwRTpnABkM35c
	Lw5a7uOfa4JzC4ocIqqI+T8EgOaQ4CkaYvppDnZ+i+IHIu+dB6KnL3vxgu02j9T97BlwkKfUZca
	z+A4fcLH/1rA/JIr4bKDkSR+t+mwSqWWqf5O6JunMEj2wgjPbg4ZNS31Cl9xtLTuDsc4T02AAPx
	vupAtSDBtpLmMDqpMho6eWzH3UeVziXoSmkNlv56MMmrBY0=
X-Received: by 2002:a17:90b:2b8b:b0:3b3:ab74:cc9a with SMTP id 98e67ed59e1d1-3b8e9b8e4c4mr3423490a91.0.1797217679107;
        Sun, 13 Dec 2026 19:07:59 -0800 (PST)
Received: from nixos ([115.195.193.204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm9246408a91.4.2026.12.13.19.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:07:58 -0800 (PST)
From: Thaumy Cheng <thaumy.love@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thaumy Cheng <thaumy.love@gmail.com>
Subject: [PATCH RESEND] perf/core: Preserve the hardware index field for missing branch stacks
Date: Mon, 14 Dec 2026 11:07:49 +0800
Message-ID: <20261214030749.1724864-1-thaumy.love@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
hardware index after nr, including when nr is zero. The generic fallback
for a missing branch stack currently emits only nr, unlike the non-NULL
stack path and the layout expected by perf's sample parser.

Emit an unknown hardware index (-1ULL) when the field is requested and
account for it when preparing the sample. Events without HW_INDEX and
samples with a supplied branch stack retain their existing layout.

This makes the fallback consistent with the ABI; no reproducer for reaching
this fallback with HW_INDEX enabled is claimed here.

Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>
---
 kernel/events/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..9c51c7a1ae80 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8499,11 +8499,16 @@ void perf_output_sample(struct perf_output_handle *handle,
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
+			u64 nr = 0;
+			u64 hw_idx = -1ULL;
+
 			/*
 			 * we always store at least the value of nr
 			 */
-			u64 nr = 0;
 			perf_output_put(handle, nr);
+
+			if (branch_sample_hw_index(event))
+				perf_output_put(handle, hw_idx);
 		}
 	}

@@ -8837,6 +8842,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
+		if (branch_sample_hw_index(event))
+			data->dyn_size += sizeof(u64);
 		data->sample_flags |= PERF_SAMPLE_BRANCH_STACK;
 	}

--
2.56.0

