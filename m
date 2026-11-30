Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043376;
	b=wnLaItH0RocUT+Hg85D2YpkyrTLDoUbdyYe9KP89gRCdGXvM/jIJro2SuVaZxLf+UbAn
	 2n+NfDC8+6KJMXdT0L8c/G4bgYjV79euTQTqcEikxVFEryvJ0Ks0YWSY4DArXfamE2f2i
	 8lKihxuTESd69i8ITLjTcOia1qHD+nxriQqzfTAdeSm7+Bv9QlRoxFsBQlQGLUksl4TVa
	 WxSOSPHXhHyFhP8gCTALkOBH0aUGb15ybXhTXCTxaomr1J8rfz2BIzMquAsw4aKXFJP5w
	 aLRyn1+CNVjk9IWEekd4jR7KeF1vNY7I64/1izrq53FR5Wmvjta96p3sE8GZSi8Q7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
	b=3+iF53M9mBXWVCDaPH0QjO4vG95cNcSfwfA2iqoBENCBOj3aYCaEqIyi4xmnkYt36/Er
	 BiDu3VxZkdunVq3d7bYYt/nM64gICBsxqfYTxXig8VmS+kYzbwlyQBCZU9a/fnWRYIv75
	 s3+GdzM+EhVjasUlT2MCuntbuJzjxIJnxEiHDmYwFpDdEztlhKKHsNElXVP/rVlkK1BlQ
	 4tP5d1lusYJQGMG5Q6gQ6fQjHYGGOcenGWHjbcWEk15WOtiHoOieJ+qbbBN0wlb2af6Kc
	 yAVxIbUTzg1B0VeokPLWhhVHqNGnGQ6UqBtDM6eMAm4CqEc9+QA/CNUGo09KqMz/Igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bvB5UM7I;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9F160A2633
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9F160A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bvB5UM7I
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so86846665e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043374; x=1796648174; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=bvB5UM7ICQ0uYIT8FzZt51WqSzBdxUqpg0QfyiNniaPYidhSz34kmJOvU7btjci3XU
         Tu9sBgNoSuqcq9wp4ruK/2hrTXZXpn8+ZcMPaNmHSBu1PJUQLclA7+YI7DVbcIMQ3RXm
         +3Pe3BQdIwNxMlnh6OfnWKJMx2ZStOdeFJmn1iIyUQiZO2Owfm6Nk/gO1uF8fe0nc7xS
         KOoBqazJtq+uZ90CwY58rFqY0IZuVGa4YTOfDAuzFPme/YR7YdZGbesjzbVp4/h0QWYD
         FWHFsyftugAXluM+xs2jc3MxuDyrpU0Y7Sd2oS0kzZog0CWg9M/Rwy3cpIiIMxzwO+we
         0RGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043374; x=1796648174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=eHE0Uw1htMdy2PqlVJnCh6/inH6Ui7LW6FI83EnJdAQdVO4xbk8dJsGvLDHvSPXL5x
         +1Q83VKyOLOVhgPN4cMTUTizMZdoSF7A9ZFOXH+4vvHPRPpaGvsx2vYLiGduuH61AR1S
         nLJLrwQ9tloOD71T0YJnmtFnL7Kb1k7rJWkW+4pjbKOPSolkBvAo55E5iCrHRB/NzJe2
         GfOqh0cI4JjwNiW/BNau2BOBi7ole6jcHGEjvzZD+/YS5sczFiWDx+mwktJi4wkDvX7I
         ri/0VUpJV+m0OslqVNit+l+BU3MRz+A3ExHKK2knLWJ429AmsAuQOg64iApLzpwBPRXn
         hHXw==
X-Forwarded-Encrypted: i=1; AL+hErH1hGIZ4W3rkUqwu23yR0DfbFaOEvDwk5N3IS4+416gFQ4VmH+jXkq/EMLbIeu68DcmtEHlEHbgsya5nVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zGiLD9NJdDmuiwM0t0wox9NYKOIBuVTkZ8jiyervf2HIoBqIs
	lri4VGboqPBmlD3/Rpwlga5wgxVnRd2+Y9dtplcBrjK7ClNonCb8KYQkheEssID5Swo=
X-Gm-Gg: AZFdTZejvCQ/tfbTDxpe9GGRcsQ9sK6oW+wqgTjlBO37eIWfBh868016ZP7kYHrPkS/
	KoIUjwEoZhoTDjGjGoLSMojpkK2576KAwcgL4MvOWwsj16VKHDTpN363oz0bgAykQkcJevbEB+l
	z6H+ZpNUWpmQ3cqq1/wmvNgalmDWA68DpiS2td9VNyYh6IJtCYDIfhXAfPfKdik5/WReKh4uJjk
	7pzMLvDbx4mReWTmaCLhdMNmr8hhpjudOEPyQHjbUe1efHfk5MzY4+DfPhsLTz66RzyHzfj3CBa
	+wys5hUrZOan5gGis+BSVkgDOiJK4GaXpKw33RGNc3rLueAKO2FWLOhSBcHIthDzY79VBroKQ2h
	IOLM1FJY1MUZKPm3+c8H07h7m/2C1SnluNTT9Dnm2EPE73eTh/3FamldbeYQGSUNRTelIVPjHjA
	MvpB9CDwD51fK7hz/Fi/ypjlFsbFLEVxd5zz+XEePmwnfQ5fC99mfh9bauDPF7RwEptLxsp2Gxc
	KzVAI49+E6qjxT4MUczAnYKfGgMnEzNPaWNTXb5mo+R1f9hu6jGdE9J/LUA7I4yE1KZiDu4JOIP
	GAz60mG0KRQlg3eUE5QlkDXnUihorcjX
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr681423275e9.7.1796043373836;
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:24 +0000
Subject: [PATCH v5 12/19] perf auxtrace: intel-pt: Use common snapshot
 pointer fixup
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-12-f1bcc4d18c9b@linaro.org>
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

Intel PT has its own wrap search but the same pointer fixup logic as the
generic auxtrace_record__default_find_snapshot(). Replace the duplicate
code with auxtrace_record__snapshot_fixup().

No functional changes intended.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/x86/util/intel-pt.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
index 4c183ccf4e5b..654da508993e 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -1151,26 +1151,7 @@ static int intel_pt_find_snapshot(struct auxtrace_record *itr, int idx,
 		}
 	}
 
-	/*
-	 * In full trace mode 'head' continually increases.  However in snapshot
-	 * mode 'head' is an offset within the buffer.  Here 'old' and 'head'
-	 * are adjusted to match the full trace case which expects that 'old' is
-	 * always less than 'head'.
-	 */
-	if (wrapped) {
-		*old = *head;
-		*head += mm->len;
-	} else {
-		if (mm->mask)
-			*old &= mm->mask;
-		else
-			*old %= mm->len;
-		if (*old > *head)
-			*head += mm->len;
-	}
-
-	pr_debug3("%s: wrap-around %sdetected, adjusted old head %zu adjusted new head %zu\n",
-		  __func__, wrapped ? "" : "not ", (size_t)*old, (size_t)*head);
+	auxtrace_record__snapshot_fixup(mm, wrapped, head, old);
 
 	return 0;
 

-- 
2.43.0

