Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043360;
	b=CULTacsF7FK6H/nnGWj9ppfvsdI3daX306GZwkXs7poGp4AyuBcAJnJ/sk0xxooPhxkA
	 FTW3nNEoUrQvgqSuvp4B/DizZDdRHgqpeb4kaNQPhOTf83e3aARkcI9YiVSedN17wGlqM
	 8y2bZ3rL7J4qtN9byFurP/F8myEIYoQd6+HtAMhIR2LrrBIaiBcilijGswdndvRg7LAdZ
	 5Twet9lMdiYbYGxj1pgYG5z/WxvO1vZqbc+FQqSBAtH1Ml9xGVUxPag19IoqOxyLA3tmh
	 c7+nJ7mYgLAS6vLIXv3OUEWFKAON0eWkYiyw2j/th8OFldVmZPSTFoA8Dmm5sX0EWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
	b=ohMp9irx4qMFQOLv0Z8aOnl3R6kHsS2C2NRfkCjQ8ZGtkSyHbsBdSorLQ2oJntmHuvlF
	 dZe7o7wNIio8+0Y4B+mjX0bJccZGNw02E15VB0ezJBfW7idm8b7nAc5bJ+ANc0KqE6yqD
	 zhYtwpmu19BcSjqFyZkO1bQv43+ml9W5xJ1wKqsumsgPA7N2AOSL3uAuYhVKM6k9pMK8+
	 P7ASpX2fCYcEMqFlhjsLwJ5sRPsKzyuT10OblTiZjLaU32h8cLHgxA5FjQ01sVywrIdj1
	 z1d9lWQYpck1P7LhG4Rvvh9rs531p230XOyoVLbYtpBXSRNvM/N0GDLIIOrMiaQhgpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U7GxRsD3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80518606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80518606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U7GxRsD3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so81746315e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043359; x=1796648159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=U7GxRsD37Y4q87nzeoiHcfPpbFDoP4YLn62d4w9xGDX5d4gJc9Jc+MqquJPoRgBw/h
         CrUKUM1StONv99ObtVFqeXjKQBW2N0mjxhWicd9y4FE77/C/1SCylP+cDCKcHDBRLZjO
         oUfg3PgIc7ohR/ONHszfrThPk2QaGUzad5P4ThsmTUA0blfzSCX/19hq6HBE1v2WAE+u
         +mJbKC124cAv84ChggNTlAxYSadBXkQtkyVk+tNAzrunoRMuBPiGhgQjsK+RudmjjWrY
         7ti7PXs/UseEMTuLG13VtWYX5ZKsf97Ehub0J2d4wmvSxtLb+s8aPIJ37Fdi1AriYa1b
         19NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043359; x=1796648159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=se7DeeXYzGRgyOXskSGfnchW7awyvFnkVXlJyKQQLvVxh4/UOEubNfv7i/eNDM6Tan
         zCTuZlalyPqLBMnhJmM8Qgq98PrrecxiLBVfJeGeStK/ySKkcTfax6l1U/iy/BFNMUDC
         hCEztqCBue+/ZWvVmyO69xx6WIxlcaSlDxBcDILTVK589fowUm3Jtk3AR7Q7LbyxPotT
         g5U3A+OC7FR6pmIixyLV9mS5V6CVm2ydw6NRfkEw3ZtnjTezyb+velybuvxgfyFycmIy
         ccLdn07TTZJrfy1GqT8o9qurK295+OQgun3A7W1686+VqlgNlANlcj1xyve4M043TM/F
         yxsg==
X-Forwarded-Encrypted: i=1; AL+hErHBvVYKpAhbaBsfvXZ+hHwdbKsBSJz0XC9iXhdCrcD6sfGhnITLi2FDuhd/WDp1Rw/tE6FNkeEen147rug=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QHiR2OhQlQ6612JPbA4igsebA2j8MX2MJFPj2L7k9BA8pVI5f
	XNqAgLLKptMBTorO692oa26HgRw6DCLTkblg5Q0dunsmpVWlOh+YolLGtLcWFWgZFLM=
X-Gm-Gg: AZFdTZcPHGLV4VaefQMNFIUy7/GIeDPQR/STOTI/2D6ntTRdB/Wfn4H3f9Hrld2RhGY
	315rOCQMLLabWnXCLT4mCWinO8EOhnvTxcivsJW7b3VsgQKMhbG4DThDntF16T78OezYgcUpUo+
	WJjduk3bcf8mwJS9s6a6XnQHK1qyx3iG/dJr7Lgefdw8KG8rjk+CljgvQAvcWm8m3MxrFuByIo1
	zi6GGtWG3qrzubS04aVfIhzEy3N8L6MqcZDAVTsIhbZkf6eq0Czbju9nmlURJFpNn52uh4ev+Nz
	2YZ9Grp6nqlvJ94LqK0RD607hQ18kk2s4P7vwBeCgPZVvVddAetCet3Qk6MrD1Kjr9ecA61bxCb
	1h1jZ4o2Am1SW69EEJMMqdsQEHrLlWI+Vc/Vo2xEHd8F/jMdszfQmjwKMvxGJu7aNTWFRLylM9i
	y9FPFUuyYud/jvv/wRyfylfTFJyduSWYHWisgAYKLioaGTukEU/5yPejSyD1E6Get5Bchkdi5gT
	dTj4i6w5pZ1LPyVhcrEGC7cLIacOOVG6njro3R07eY5OruykS3d5UTdY5hR/RJjZuitOfPt/K4S
	COJFg07aHlbR9m0Y+++HhAql2AtB/rPI
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr681726105e9.20.1796043358993;
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:13 +0000
Subject: [PATCH v5 01/19] perf cs-etm: Fix nVHE per-thread decoding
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-1-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

pid_fmt is unset in per-thread mode because we don't need PIDs, so we
can't use it as a hint to determine which EL the host is running at.
That results in falling though to the next part where EL1 is treated as
guest, which is wrong for nVHE.

Fix it by only returning a guest machine when run from perf kvm where a
guest image would be provided, which matches existing behavior in other
parts of Perf. The exception is when pid_fmt shows that the host is
running at EL2 (VHE). Then EL1 is always a guest, so keep using the guest
machine rather than decoding guest trace with the host kernel maps.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 303e16a54445..6f981ea53ca2 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1102,6 +1102,20 @@ static struct machine *cs_etm__get_machine(struct cs_etm_queue *etmq,
 	if (pid_fmt == CS_ETM_PIDFMT_CTXTID)
 		return &etmq->etm->session->machines.host;
 
+	/*
+	 * If guest processing hasn't been enabled, also assume everything is
+	 * the host, unless the host is known to be running at EL2 (VHE).
+	 *
+	 * This matches Perf's guest handling in machines__find_for_cpumode()
+	 * etc where guest machines are only created and used when perf_guest is
+	 * set. This also guards against accidentally using guest machines when
+	 * pid_fmt can't be used as a hint (per-thread mode). With VHE, EL1 is
+	 * always a guest so keep using the guest machine to avoid decoding guest
+	 * trace with the host kernel maps.
+	 */
+	if (!perf_guest && pid_fmt != CS_ETM_PIDFMT_CTXTID2)
+		return &etmq->etm->session->machines.host;
+
 	/*
 	 * Not perfect, but otherwise assume anything in EL1 is the default
 	 * guest, and everything else is the host. Distinguishing between guest

-- 
2.43.0

