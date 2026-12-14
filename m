Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260532;
	b=CbQ7kiS4cxeYl5zEdCQ2PfKCs32p3Rmmcv1aPKBclIJCfryxSL1c4Ly01YQAMrRNUma6
	 L0OHSO1VFjTQ+22QdFBzbkEo2bxMmGBb8WnImJPFV4Y15uLStqDI4unBH9DGHeWjFBHA4
	 MSXFMxqfsOFGs2NzTmL8C8TbTGw8Tb84AesDcotZXVJ6Rq3ODmBL7ZbyySj/YUdpl2uVK
	 //R+/r2tWa31K6TdKqgigHprlUGQoByC193NjgC91/pre1caceyTq5xs6xrR6HSChs2Qf
	 h2dgkCcltepwWmb2XvBYZjlp0Dm50WWj+CAUICWrmgfg201q1IuLt+HM1Ktbek/xPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eiyG2wOkGKC7RSHpgDxABxZAmgBaseDeEaKxFKeWTCU=;
	b=X/dOygGJlPzbvbjZZ8yd0o1aGcHfEK+t2biHFGPiEeg8al7wC0tFmy4ENQIEnQfRHemU
	 xVsxqwjfAZDTIjtYsygo7lvIJlgBajthYYGKsO81Adk3LRRXKTaeJ+bofY3qSBVtI+9Rh
	 uY8u28CJ2wFjOAXvFI1Agarpc4gs5oHjYxXb+jdc4JezjRh1KLiqgvoGfjGE3D3KnozS5
	 CA6B2JA6YidNhGgC2JixrUtgU9xXpYh47Gpk92rJSYf2/k4zPFpTGNV32LuL1/9TFcMkH
	 JUhTMngkglL5iTik1wkVuheb6uIGsmatg1arvGaIwityAAIl4jxSVB8uDbI6JuuuSrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZwVgaEgX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC6860A2615
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC6860A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZwVgaEgX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so21057575e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260530; x=1797865330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiyG2wOkGKC7RSHpgDxABxZAmgBaseDeEaKxFKeWTCU=;
        b=ZwVgaEgXSMSMgG0DKNdJTWZu3MeE+VjolAcXqkNCALluYVIfotTb+u2oAaK9/Ap7sW
         5LIWc1kQnhHMI/blE9qGIbtY8MbSVVsZ5D3W7/BAEMvR5XFiC4voOetwnU2Nskl3gfEz
         t/V2wTaJ/2mobhXHY7QoRqpRvr8pwbIEuy7yA1sethePWRs+t7jGozNW1U41PBs/Lr/z
         lnpDPn8wRNgXfGK4dpmkhbQ5+YRg/qvAiUK6zickeNpJc2hA5QHNqfTvYkw7WehPakJK
         rJRVY03RxdbVD73YzOaMtmLOhHdPqbj6A5u6zY8A/J1yw3d8N2t2Jvxl31cX6UbmCv6D
         R+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260530; x=1797865330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiyG2wOkGKC7RSHpgDxABxZAmgBaseDeEaKxFKeWTCU=;
        b=AXGBlqXMs7VyhvsDtvV00sA+/X4njkX0v5mFFHcmiQcMM3CUKRqBqiB9wIRsDHEFOH
         r/Qbn/xqblzrPsD1ue+CLusigMiD3Whsq+IX6OHkfPoWtWPaq1KXKP/hhBRm+EFB6nm8
         ccoZsLnRhD58q4Jw+EKT873ggjxQbq177HSUD3lgh/tPvOB9C8VDJoKqZ24cOz6gR/vL
         RR2bA+SJF/RTdQi/ojz8M+VnwhV0928p9S6+fpX08NIbtM4idSOoqwPNlvQKuhOhn4mC
         NKJoqcZKu/suMlVkUEiDYyGt6lgMZ5VozmgHqAc8jK7XJN5y8L7QDiXjQIWYabqkZ2jb
         QdEw==
X-Forwarded-Encrypted: i=1; AL+hErGoJlTMIHorHElFK0vUGAO6MQxeMptCUUuTqi48buka47Ig3RIql0BFtH9mygxVNwyLPn9B14/OJgZiIkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gOaANV2ybLIin+oUCugd7sPPRBZH+CUBWup7QMbHglDbOXY/g
	ajfWdlhuT2rgIHMqsQm9jDWZ9JOK6N2oPz19yx7X3Y9eTU/J1D3x6qgs/YiJ9JvE/Xc=
X-Gm-Gg: AZFdTZcfSfAFXJLUCQC1IfiEGZ6MIdgtLugG1AnsHmWEh7A/aabp6Rz46t5ToSfCxvF
	GEh6REVik9A6I6adLUVcljib97rsAH+yAw9F/UokISC53cm+1RE6YKDb/uVqo0W1g+JOlnfeFE7
	Z1idNfhpcJMBUOSAdAj5Gn8ivyrMi9BmPi3mnyU4VsC3u02/P0tn16yIzSBI0+HO83shPzEjHWx
	cWyY9THO7QzjmPuTh5qNdHA3WiG+sMgmGYTvZbVwGsVHonGm2RhZ2zh4UrarXNdSU15IqXx1VRj
	68StStqmezb9ySzm4jnpclaG9D3TdyUH4meFJUTNlitD9Zr98rob4grm0mKJVG6MsDlyLVT56IV
	fSCUuIChRo4T3EPwziT7U3dnmdyLxxqV+VvNtiobD2Sq5p91xpL4o5/gCP5zjArsyigntmlsd2i
	nTA7E5EcBF5ZzsEeltuBjU7aJy+tx1Mjyx7qmYVo5TvwomQobdD7vrwdAyWPQuZDfrrGwBsqjEW
	BTjF9Hn/n5BPDqKFziRRzI5/q+k2uv0zYMI/9+nbQAV2AqLvyIj4PALSdFIpPQAKtu27O8/GXWa
	7KnTb5bz43msD4aye1cVzXf8OiDaI1gx
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc34d6468amr136515955e9.25.1797260530016;
        Mon, 14 Dec 2026 07:02:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:11 +0000
Subject: [PATCH v3 06/36] perf cs-etm: Don't read past the end of the map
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
Message-Id: <20261214-james-coresight-jit-v3-6-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

OpenCSD caches instruction memory one page size at a time. Perf reads
this requested size from the file on disk without limiting it to the end
of the map, so the page can contain ELF metadata from the file that
wasn't mapped. If a subsequent read for a different .so file falls into
this range, then it won't be decoded properly.

Fix it by clamping the read size to the end of the map. Now when OpenCSD
requests an address outside of that range, Perf will load the next .so
file rather than OpenCSD using the mis-cached data.

Fixes: 20d9c478b01a ("pert tools: Add queue management functionality")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 0bc54c281ad4..0cc525e88b06 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1215,6 +1215,12 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 
 	map__load(al.map);
 
+	/*
+	 * Clamp to the map size to avoid putting unmapped ELF file data from
+	 * the .so into OpenCSD's cache as map data.
+	 */
+	size = min_t(u64, size, map__end(al.map) - address);
+
 	len = dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
 				    offset, buffer, size);
 

-- 
2.43.0

