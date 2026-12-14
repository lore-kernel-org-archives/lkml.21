Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260527;
	b=kRloYTvNQroClrXiRKMnwZYYdUA7115zJ4v2qSGUPPel1VLniSVv7KK51GfQryoaGwi8
	 uXCCbbZm89PSZ93HB5M108eNLlKLgnX7UKHKtiTu8Z+/VlR6K1ApwaG+5NyNi6PP3mPcy
	 FCxNfl+DqPzcM9YffL7H2wkUTrpt0zMf+Nej5U7luWdaKJSdrEZ7cXKxB/APh/3sO0Xwy
	 3E6RcruM8X2WtQqjkzO3pmAqwBv49iaPOUiel3XHJICR6rC19WLo5VimgQ/21PXVZc9bd
	 wEXnpVSSkeqo4c8yaXOStl7iHI8qGjBvovuKU3aWh+v1azD2sq7gbUWwqi/jPmF5SoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
	b=Suj5Wd3Szmo8AshLfn+PKwM+GfWoQaW2NI/saJhDluNh1084G39fwkO0cMSnDJbF49v1
	 agrjVR0Etku7qzOKEZKCx2mH4sMfAGvHUi7rEr7IZzPrbIukT0Fq7HUCXngHP3T6ZzwqH
	 iy20IeRVBBMIs5BXzPMlkkT2ft1fFnjYt8OVV07fJrDbKwExdMzRkEUtNiBi+Jmvp200R
	 wc4fK8FbXpxyaAJzfJaOA15saBij/9Z4hxuSibyEoJRVLQt17v5SXq/uWjP3pgjzhsFXP
	 IJG9SIWr63knK+HWpAaH7V2BHY6wwYR8HrID5orMOSQ2j9W3UbFM2VyRV6B9jMWZaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="spTn2/Vs";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E81606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E81606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=spTn2/Vs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so28623665e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260526; x=1797865326; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=spTn2/VsaLI4i3WHTRrMBBabeBjLgn6dkfhkTRuc2570+DuQoLUSohdaCpmqgSBc4t
         +beqqETC/k0aObH5m6xnfljgiRBvy27anbMfdHjmtMdYTFRgU1cIQI8YfNtcrH8gIGL4
         fEdbJOXh3Uo7z8xFZV54krdbKLJ54mXsG5T1QANXcloHoWFuLizBnLgBrPrGmJT3C7jr
         8nr6uHAXtCdWCIL5mIrdMe/KsT3JC4ihux67W3TYfcXpzg98aU5PYl1PjEJ2DrIaB7eS
         ajVrqLM/Zo94yq3uQ2VSPJrQgmDvfTexA07Yx2bO4kWz/m93sfKhihOEFgMbhUDdHwSl
         EUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260526; x=1797865326;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=D+8w4Rrv0gb5c40yc+aJ9Nj+iQkbnYcE6ochPOUV/MVSvEa4ox7GNKtqmajuf+DJsp
         0vvqOxnV/99mfDIh2DYziRAk9ezZgehkKFdLdGxBIB0tctPU+1UXiBbnQ8HezGOF+DeX
         IBLLy9/v+v8CJ2vX+VpiZGsSUJ2Q3eqf+JqEr1TsNKrkY1dm0jvezytlCv1S3XDc0Af2
         7ai3j5lCwx1Ks5tf6YCFHd2NknNCHZ05DxRiLcI54GMTkHXzfhJxA0UErtegxfROShQZ
         pJY9NWmEYcREeyNW5ii40G9TAPAYzhCPM2278SKlRd3v8jhlUuS1P2Xz7GsPBvA0mp4l
         bsoQ==
X-Forwarded-Encrypted: i=1; AL+hErGSyTM8f/skeYAZ9M+RfkVVFNg+JYMSQlkKHQhfvG+DEv3SIrndQOYA1AZQHTNghcUEoyw7msYk5dJ5Gd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tArmT0MRlUDETiqfApbzbSDbGxnBtui+4opdBd44VwgcVDosO
	zPaXx1IdvVGeWXQ4flmgdNHqArst27Ge1TJhXgxsAnahBITKPnZYnQCTjzHe6j13SN8=
X-Gm-Gg: AZFdTZdH0t+rZJrGE9VCQ+Ew50RKJF/qwyOSTWpJi5f8OZCjcOVuIbFfGVfXZujfNTq
	rSoj58Edf4z1kRosRr1W3S5OwsmlS2xLhoVQeqxmzF1OZB460Kse59UmvsHRROD7/JCFZgspQWN
	a5HhJjMlKoYN1f745XxKpCEb9zEueJXlSTs8LHaSo7filzCIAaJwpq431QaXbweYsW6049FDsyw
	rZ30otP/qB5szt/6JGUKDNsKdsIP0v8onSkv9tgb+55H0AjtRMfQyfmWZCIeSQqvqYoem0KLGQ/
	yEei2+jy4Gen9ObooUmd5QNjwQ86Ry1lTDgRMMG+ellzrft7vXQJQkPMsrTwVvxFdOjfoWDULFQ
	Br/7jd7b88IhFeSV5FtaSGsD14nniPHs0hc4PdXO2H6ZhsgMJ7QhoGijhBzm0NkOk0rdcY/H32P
	Ksl8Vg3aXLyOHiXS64fVwfKgUU85Y6teSKwtVQl+tn1yFqWnNNsN0zhMTDWOX3tfh5nglrnENSY
	MtxAVuhDCpUR6yTzjkjvfZdRjAOkbvPv4kDGis82CVXR4mtyu2bAAWDTl/ioKDi4vpvHPRdnBo7
	iGeCj+b40WCbHzL4LvYTmqPz7L5oOhhZ
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr116461465e9.3.1797260525750;
        Mon, 14 Dec 2026 07:02:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:07 +0000
Subject: [PATCH v3 02/36] perf libdw: Don't look up the module by ELF
 address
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
Message-Id: <20261214-james-coresight-jit-v3-2-ded477841da5@linaro.org>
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

libdw__addr2line() finds the module with dwfl_addrmodule() using the ELF
address. However, libdw reports modules loaded from disk at a fixed bias
of 0x10000, so any ELF address below that isn't considered to be in the
module. This means that source lines for very small binaries and JIT
files can't be found by libdw.

This used to be hidden by falling back to the next addr2line style, but
now missing information stops the fallback since commit (62d7cdc8d587
"perf libdw: Optimize fallback logic for missing DWARF"). So perf script
fails to show source line for these addresses.

Perf creates a separate Dwfl session for each DSO and only loads that
DSO's file into it, so take the session's only module instead of looking
it up by address to fix the issue.

Fixes: 88c51002d06f ("perf addr2line: Add a libdw implementation")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/libdw.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/libdw.c b/tools/perf/util/libdw.c
index 90767361f485..4f472ff9f1bf 100644
--- a/tools/perf/util/libdw.c
+++ b/tools/perf/util/libdw.c
@@ -164,6 +164,14 @@ static int libdw_a2l_cb(Dwarf_Die *die, void *_args)
 	return DWARF_CB_ABORT;
 }
 
+static int libdw__get_module(Dwfl_Module *mod, void **userdata __maybe_unused,
+			     const char *name __maybe_unused,
+			     Dwarf_Addr base __maybe_unused, void *arg)
+{
+	*(Dwfl_Module **)arg = mod;
+	return DWARF_CB_ABORT;
+}
+
 int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		     struct dso *dso, bool unwind_inlines,
 		     struct inline_node *node, struct symbol *sym)
@@ -188,7 +196,13 @@ int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		goto out;
 	}
 
-	mod = dwfl_addrmodule(dwfl, addr);
+	/*
+	 * The session only contains this DSO, but libdw places offline modules
+	 * away from address 0. Take the module directly rather than looking it
+	 * up by an ELF address, which isn't a module address.
+	 */
+	mod = NULL;
+	dwfl_getmodules(dwfl, libdw__get_module, &mod, 0);
 	if (!mod) {
 		ret = 0;
 		goto out;

-- 
2.43.0

