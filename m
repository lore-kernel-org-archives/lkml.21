Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663764;
	b=m00jkJ0h6rF8WheoxRpidkCrYuTNdN0622QXgrq7gNJHvFiHes1lawpLfVtdU3fjhxXv
	 7SBzF8dTuxTjnmkCrTLStWYZCmeYylSTol4oeXsNznH+OyxSs8IuPlLC/OcjCXU0lgvpI
	 swgG5xJu4RalaXlsA2D9qBYSkQkt3KXNAZeAW+Gdpad06MlBUTK/VOish7X+OZbFJIvGZ
	 iv57qWuzKLSFtxfrmVAjTlSvnNYpbu6+L00TgyJXcVBAsi08t7qqJzMUvs/h6VkHSLHiN
	 FMrUsew53ZndVn4uJTstV9pxGFQDEOE7YwNaVgZcil3bDhTWhpzkAWy3gLsnLHebA5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
	b=PHAxa+Fkru7Tli32KWzKfvGy+ufAVtUXjDtoOyyEUsfRM58YIYKMKOFgOkTULO/iC6E6
	 6mSlumr5a9lLYAOq+MZcCM9RB5WEYot2PnptA8I73LlvjO7Cq9nm+4fmn1uY2EuDNLnSv
	 eRgDsdxRptgha5gD850W9Ze6Af+kB9uxD2bPU/SEyzNomb+aSSlemrFhFER0y8A+s7j7+
	 9zI+CdXzzw7Y2SoM2JsSZ7X3aVxoBYerWRx/i1gs5e1pmhImBWI83MqDu95cMm+xJMMcm
	 m6NF3ne3f4Vlpgy6/z7y1uHzDVp5eJ3UvtOGNhsaHbfysZ3LDYZ4n3vhJm4LmBL7w5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=y6MWf7aq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC88606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC88606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=y6MWf7aq
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67df3b1ca06so3644052d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663763; cv=none;
        d=google.com; s=arc-20260327;
        b=W8W/CDlToHkxqAyFWbNSc++mV3Rs+qdcTSeIVrf/uCsyqYHwdpvl3zRzY4IeAgfZU7
         YMyMZ+1m5UaFwVEsbYRsbU5rtauYZ90MVF7I+NbhMFccaObyPhwPR1AoSmYCutPUn+Xe
         xQickGiiWGj51IeIoc6Cm06YOVPCV9G4VQj6wiAZE8RIydQKwfVQCsEBmaL1lLqI/SII
         p+ZG3Zkc5IrARTO1WjVn5j3wB6H1G4HpzZDt1Pbn83USIZu8VpqAHsOFGP68lpMeLq8p
         vRx3eXJDRy1BqspqrxJ2PP0w8BUKOCOUvItUgnKRg9KggkRdgpwZtyByTmEfeveo4eXC
         KJ9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
        fh=KRMHsgl/2FoVZzKnbLlQGoMRpfoQeNUvE1TpK9v23BE=;
        b=M53SdTmcAiOdmBlnFu+dM2T4jmJgEX6zwv3OXM0+twlit3QYBasE+0ZrbjUoPAYgNC
         7LWXFkrpd/f5KwB8VV0pzNijWyrPZ7y2C9DgHk1zuvQotlO93FHrN/+RlxLOy8BrD+ul
         HeHvnWJNYpWonMU6ZW0BGNyAqUKSTZGbqPKbE/zqPQpCTImfJAFrxBMDdqz4AA4g20Mw
         zU2s7bh1khr2OYy/TLVuAuzRFp03Y6PbvEnwjCSBIFPZEhcUxrZ4SVQn5/3XHApFYso/
         aUl1EdIsDfp/KcZLzMfnZeUGAUrmvXn7bfk0vRDuUr5PaRZxofl26LXQ+N52PAGARVX+
         C64w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796663763; x=1797268563; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
        b=y6MWf7aq02wlQMDDTmYNqJVSFrTPhWCmOmFHW5vGY0zY72TaCvCvCU6QVl0XfEYZX0
         aO1KbNKgi/3tyjVkbxt5dnStubv0sJmsGOyP/hIRAH3U6svyfG2FBE3rL9bJP9SxmxoF
         QwjbRDWdBEYoOz9loMRBugaQGZx5SGCp2RsAE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663763; x=1797268563;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8j1u6S9NiGSvFxINsUisgOZoCiQbkNHrNrd/GWweZ0Y=;
        b=hXtcHjr9DxtgSjBcJ2GSP+ijaOdIC1FZL3zJXhzBlZtCbwRl1G7JXwyDrPq4DXIkYw
         eDJ3Tm5rC0kUCVUzXbjIWyT6lIzzZRN53sarSMZnfae/Vs9x7EcvwzAHJ+TN5wGABBRo
         X/OgV1JFrR+uasMZkl3zhFgnNYh8i9dNjejnvu45CWGmv1F0iBER4NOSDZ1IlEXBTdKy
         SkseJd4jT2baCvEGPR52EleyEZv+HiOXTZV03DOxUBF2cqzQudMl5zCu2+VHx9Q3+Itg
         /QAI95TbJzoaOv8xsRppFxxxghlLizz4m5fTdTAeh0Zqg1OJeeg4Aud67EJzsPTVY1Cq
         nPbA==
X-Forwarded-Encrypted: i=1; AL+hErGUbOkOiEU4nzTG6zJJXVodYxUXC04XV8jpXK+2gRnaw7xYr4fyFjfMUJcjwD2kw2k4J4KzMedke3R/5MM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuxS0lgzfO23+8kqf9DYeF066AOtGie82Bf2UPIZG903LyjH+i
	jttGpg5SOMq+gVNogXYvzMDchv5ScG+VaEDX3fVXcxg8ISi2pYVzkxZhyuldsE0/VIoNsUelLn/
	FI9SmeLlWEbOkjMm3D2qqQ9y16hKpRBECWba01ukIsA==
X-Gm-Gg: AZFdTZePrzfGii4nxFG3wM1ALApAq5YbRiwBXG6D+XgJe5GFuCe3WbgDP5MFXaM2qmf
	pD/ShtpakMlRYzZOhNkx1NDKjaaWh+z30Y3KX9/7GbUAsv5PPwlU1VAGC90JMZ0rSEB5wfMvxDC
	wVU4uFlcutchKqDMy+b+c0xntDikmASyUbEop/AwTxSp5lClXoAScTnX+gWe0Ua6DD/IlckAvA3
	X2cp27MyzM1dEn1EnEoLrmtOaf3NU/bCnic+UIeVovpoBxeTZPubVZq08m+B3v/+u1ywdj52Btl
	oZscfVYl5pAOgPpArvPbAmXJz44eNck1oVWNhV1pLSNVzLKWPzGeG3awGViKx8CZZ141ERVNjAT
	VWtYGz1CDZKrMmj/S4Mvh1EIqekZRnLeooJV0clmZbzi3pTZ5/55m11azHzmhI9Ubi3r/Bw==
X-Received: by 2002:a05:690e:4399:b0:679:93e2:2002 with SMTP id
 956f58d0204a3-67f724505f3mr3157128d50.80.1796663762637; Mon, 07 Dec 2026
 09:16:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-4-irogers@google.com>
In-Reply-To: <20261206190053.3584-4-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 7 Dec 2026 09:15:46 -0800
X-Gm-Features: Aa3M54pWUCKkcqRSlFtvyhxf39LGhP77bJ1xOBersjdo022mNkQH7uEpQlc0MbA
Message-ID: <CA+w=M=ROmGZGp=xphJx-sb2zbEQdBsjL2au_LgGXDJAPj9ck2g@mail.gmail.com>
Subject: Re: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO
 temp path in report diff
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 11:00 AM Ian Rogers wrote:
> When a sample or
> --children callchain frame hits [vdso], vdso__find_or_create_dso() sets
> dso__long_name(dso) to a per-invocation mkstemp() path
> (/tmp/perf-vdso.so-XXXXXX), causing consecutive perf report -vv runs to
> differ even when both use the eager loader.

Thanks for catching this. I could reproduce it without the patch: in 1
of 20 recordings of perf test -w thloop, a single sample landed in
__vdso_time and the eager and lazy reports differed only in the
/tmp/perf-vdso.so-XXXXXX name.

One small thing if you respin: I think the function here is
machine__findnew_vdso(), not vdso__find_or_create_dso().

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
