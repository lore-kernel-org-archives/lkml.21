Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272973;
	b=YWbYUdiLDxzxCxSS7nRGd59NU0NTzyPcWukGGPDGLe+dm0yGgeShAexmtGGyWvmgKNJV
	 KOvbyv5CzUsvszqi481VVTFNaPVc+4YvfM6UfwqQLs0XwRwoEM4ACCUtzBVJ1K2iO7jXR
	 F56tze/uiEv5c+TNxPh6ZePoptjray/31YfRr75uiJPBlK81AjVHY/J3P7FdwyVT0h+uX
	 mBd1NyXsbFJVfYaePsfSzLsRvpblKEx1tQVnI9E+pwcg57tDwcB516DgdWs0U/79/WSED
	 lYAePoL9+f81c0ArR/IBLxQBf70h7l9s8bF58rj5GUHb1v6vDTV1XoaZaUA+U3GiCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z4kJazXh2xoS7SrAZnvlMLrbDptoZddhA6bovb9TWEA=;
	b=Slgl7+6wigYlYbklSyfhThOL4PuddrfXZAMc+LGyZyRjl2FeC30oFTsu1/HBPiIdI3xp
	 E3CUazjGQOgLAE1weapG+3f8dsdZ8//dTk28xzVava2KTQUUjr3kce/y7vAhrJ/XuImqr
	 xZwe8axrwNT5Paiy1JFGM9bu2V8bVnoRrkjIrSR48dceaNkQC58ir5NPWSCYStmtPV8j/
	 l0GWWCC54Vki7Srxq4/nqeiQByGWdyMFyUI35/0yNMmXeGWAp2K2gWDAgS1l4bS9/FO1G
	 uyXuSt32GEN4r2jnFKLYUMPAGbibZQDIiUgylBFPNz/qi8bFEocsvxO2UHL1elZVoIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YGalTYZ8;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CEC606A689
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CEC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YGalTYZ8
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so5253250eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272972; x=1797877772; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4kJazXh2xoS7SrAZnvlMLrbDptoZddhA6bovb9TWEA=;
        b=YGalTYZ8gn8ZRSVmi2mUBFvw3ZeSL1xdCEC//GBDX/GZtQ6mYPVpsdhy3mENwcJtiV
         o8fDnTTYOdSljT2BKWtWanxzxbNuBjk0iDnMd3d8jYLoj/YfB9DzPL4hHMCTMv8e6CMl
         faHWtsBD1e/xUG+I65l6LyrPZRkBcYEglOwnVsoQ/xCP2rX42jRojVm3PM/GHI7KW6N2
         Vzw0tF+wbfCC/vmiXqHhF5aG6G/TwnhbgQPgY4NfnczHOSZ1grnyfax9yavJxOwj+qav
         Yx1xxSvSsHuqkrrjuVY1EHh1xqJFU6ie68B873W6l3FqRuzclDpyqYUnSz4KFys+3YUh
         8wxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272972; x=1797877772;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4kJazXh2xoS7SrAZnvlMLrbDptoZddhA6bovb9TWEA=;
        b=PmVRvwBY/TSnX4nniJIfcR+wLiesvGKxnDjUZY7eGO3YeUcezEwnN+ztlvk82sSm6u
         1Xmr96Or5CABhj/GAnsqlM9YmVJ44y6OyPqyUUzp8WCGO2xlthhYD3dmd9BFx2eooPaq
         1pD3ur5L6bn+PQbFpitu1gyhJ/kIJT60JStE1Q4h0GoDOdb97uISI3qmnHaOb+uaRR2y
         olTeSNI1rD8JmWhb9JvDkFCMIbuDnMS0YeFjjyUaQVeI+HTjTr/Zpa113I2XoxOYjSb5
         dXchbpVZZXsclyqQzeeJqt5X/c/Y7ca27opVQwhhRHBVJQZmmVlZixBS+G+8wtHUY1/F
         LYyg==
X-Forwarded-Encrypted: i=1; AL+hErEzME6uxLaxDkXyk9xvfHRPRiUknt+Qr6/4IvuqfaG3kEBMmo/PuWMW4zNDDOW2ffbSIC11YWMb8vsOXg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVm5mVfBmNoVdOSTZ7gOdTkdwNZnF/bxGy7A1auQ78hLESuHb2
	XMLHcPcHDscA8iKgEV06G/T5aQ5Mhxl5estHW3sT19CNRJ+fW/+OELCe7QQtmxZixzzMbTPQprR
	Y61AasWHmcw==
X-Received: from dybpm11.prod.google.com ([2002:a05:7301:434b:b0:389:c27a:e557])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4313:b0:386:ea31:7123
 with SMTP id 5a478bee46e88-389fc953202mr7963368eec.25.1797272971688; Mon, 14
 Dec 2026 10:29:31 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:07 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-4-irogers@google.com>
Subject: [PATCH v13 03/15] perf test lazy_load_symbols: Normalize vDSO temp
 path in report diff
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

test_lazy_load_report() runs perf report with -vv so stderr prints
lazy-name debug lines, and then compares stdout between eager and lazy
runs. With verbose > 0, _hist_entry__dso_snprintf() prints
dso__long_name(dso) instead of dso__short_name(dso). When a sample or
--children callchain frame hits [vdso], machine__findnew_vdso() obtains
a per-invocation mkstemp() path (/tmp/perf-vdso.so-XXXXXX) via get_file()
and passes it to __machine__addnew_vdso(), which calls
dso__set_long_name(), causing consecutive perf report -vv runs to differ
even when both use the eager loader.

Normalize /tmp/perf-vdso.so-XXXXXX paths before cmp -s (preserving the
24-character column width) and print a short diff -u snippet if a real
mismatch occurs.

Fixes: 801c7c455acf ("perf test: Add lazy symbol loading shell tests")
Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/lazy_load_symbols.sh | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/lazy_load_symbols.sh b/tools/perf/tests/shell/lazy_load_symbols.sh
index 19f0b3c0e9f1..79d04442191d 100755
--- a/tools/perf/tests/shell/lazy_load_symbols.sh
+++ b/tools/perf/tests/shell/lazy_load_symbols.sh
@@ -136,11 +136,18 @@ test_lazy_load_report() {
 			return
 		fi
 		# -q would turn off the debug output, so drop the header,
-		# which has a random tip.
-		if ! cmp -s <(grep -v '^#' "${eager_report}") \
-			    <(grep -v '^#' "${lazy_report}")
+		# which has a random tip, and normalize random vDSO temp
+		# filenames printed when -vv shows long DSO names.
+		grep -v '^#' "${eager_report}" |
+			sed 's|/tmp/perf-vdso\.so-[^[:space:]]\{6\}|/tmp/perf-vdso.so-XXXXXX|g' \
+			> "${eager_report}.norm"
+		grep -v '^#' "${lazy_report}" |
+			sed 's|/tmp/perf-vdso\.so-[^[:space:]]\{6\}|/tmp/perf-vdso.so-XXXXXX|g' \
+			> "${lazy_report}.norm"
+		if ! cmp -s "${eager_report}.norm" "${lazy_report}.norm"
 		then
 			echo "Lazy-load report [Failed ${mode} output differs from eager]"
+			diff -u "${eager_report}.norm" "${lazy_report}.norm" | head -n 40 || true
 			err=1
 			return
 		fi
-- 
2.56.1.987.g2ec0ab4260-goog

