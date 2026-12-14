Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260534;
	b=IgONRtUgu1fVinz190qxKCh2gnIGNPjsAmEOd6R5RpqJ+AN7qqAHCa3p4Lui/RNCgH/i
	 V/c4ZoW38vblnp+48rthcaeqeNTzD6oTpQql80HcUyfMXoAPKYri8r6LyqIS8jIIjQVt/
	 G/oyUVDoRy3zJ206Z4fInEZE9T1q7tyaLYS4DRu++RCKFmj52hy8Z9StguAuhufvzVPNC
	 t+F2bFrldb6gF5LXezyVBhiPVy1tYAg5gLv+KAvXpWQ4jsh2Q7iMGzTj8qyqb6L3xTW9e
	 hKUHI5sAjQ+rsnBZfozAA4VUEg3aztPpqsYcfFccp3RzlDUfKIzBNAYoDPoWK+BuLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
	b=YP2csYl2X2EuW2iSG3fpJREYxi+VPdyTSj+bfW/UkXBQVDmiPXvCoN0773KR4YX9MGHp
	 VDAtJQBfAb+ByyUHCKhLaud/T1mJ73rsLArd7aG+bOsNgLIxpNxuhCn+nx/tYs0IJASQA
	 g3aETD7viKC3gTaZQRFsMjdU5vsr+PZa5/6RtcjIjtJDvYWgSA9hjNLjPRAPA7jnkG4tg
	 5rKKBqg01UCa5xmiCChMnuEYPFw04gc7XWTcyrKZpq/t1cRLh9e13w2LnaoSQI9HVRkf4
	 stQwiUS/4TIiV4QrYbrI+ScWWXfyijvH/sYZA6Y0LJnGMao+vduHTxbPe5ztIx2LusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ib5s9LSR;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E532260A3802
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E532260A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ib5s9LSR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso3051485e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260532; x=1797865332; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=ib5s9LSR89CrwbqyMeNQSShe8ZnX71YZaqOSIqvde9uz93rtNIwDcwqqHgufvzcE5y
         ktweqU8v0hxIgH8GZ6CoKV9BBsG2Z9zXZXsJqStm37dXEOcrduBxXnQwifgyV4OY/Epw
         zRIiDicvJiMzjaqvo3z3X3j5HoKBBH0dX87o/UQevW/9I6moHMuiYJZSbWkXBZEUZXBb
         8NFz7l0IgpLw3KY+bNfvnRRM8pW3+92ixUUtJwzYMah8aX6pqx6M26zGK3hC+F6iQSLF
         CmOwDXqwgr2bCjWsCAMlE+IqLb1eY8/0C3qqwspMTP0kZZUDqbMl1sOkz/fGBxmYVkgv
         dmkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260532; x=1797865332;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=P5lukh2p0r8sT7cjW5AdE1ktn3J1fwB4gutCN8uLho55SVmJhpZ0asT5xIiQDbYtv4
         x/bVt95yqzVP2ABJfCBI9CLQtEfzQ302FGdTQ9qofh8+49V5GzQDikmZXpGFuF+dCR/R
         Egx2C/hYIUlamddaZRhSUAXzAAor88DdDIKIjlUtE1nL5XMI1i0a98veTXspY0+XK8ik
         zEmWc7ARzRrPGWXf7sarsurch/FF53C55PSGY1F9WoNIjEYqPxoVf6wI4pRf0KfFS1Su
         f/RUF5ZWXMKOSXAoHIFF93soMTXt89pulDMppFXbUck+LKJc7u5q9B+gf4KzIoosLfIl
         3Fvw==
X-Forwarded-Encrypted: i=1; AL+hErG5caM2M2Z/qIcIMAzX86Ubo7+ZhVPgaBuKV6G69XJqgUPaqZzTmxVjLp1VRUhYdBTZt3yH9y3QuGhUhEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m9l+UHaiqeIHWxb4JjMeRWfIRumbcjcsTNWYVf3Z9ctvl0ZIt
	20G3hjmDPj6VntNexlKgpsSMWN30LsEcwKvfQtMz4ixJy0Mx+yPM8jP+EmJoMebro9k=
X-Gm-Gg: AZFdTZfeTzqnxLZxjiwRyH5rstGa09DoqR8lUK/43L2sGdBH9VekwSTxRlThMS/p/KN
	RxQyMgky38HE9+xq53C+9woLVxelLzUphUuNag/82WUFUDlakXlQSMjU4abr889hbhCO9WxYght
	soBq7xyu+Rx8QQKP2nsx8Cd+U+VUDz9An3UMHkxF/S+LEOnlrQ6XmU3o7z2kFY4Bz104wszs/hk
	xJ74QwGgIsHzRLqdc4tMG1qIZyxaTuHwUXApygucxDeZGpQMXfOoTTh+ypFcSZOfZIGZIHT4tuJ
	1IJsoUSG+abLxHShfWUTXOnXpRbkk4faXr/wQvTh2d1hrUJk/ZPK9lz4tmjgc3MYF/6xKy4QaLQ
	UDJNp7B1v2ekMmYJLdvmkQeNr3HsbVOhDT8B4g6+WWA1ypIrZKCAlK/s9VlZKkJpiUR/nr5k9Xw
	uUk5ZcaCHdWyHKcLlptIFh2wwbAff1xr4YnZp00ScQ0/Dmr8Xfu2q3ZmpTm9rgLYb28+gnjoN7m
	toP1U7djQ5+SZRNSNR5jiEfGiJi/thpz4qDwfjulZKrcQG7VwtUdG27ngA0K8wlxHK1jVwFZBOa
	bWQNvIYPFe6JeWQ+oTPmuRRUR2CxIdo/oA==
X-Received: by 2002:a05:600c:4754:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bc368765f1mr117235885e9.16.1797260532189;
        Mon, 14 Dec 2026 07:02:12 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:11 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:13 +0000
Subject: [PATCH v3 08/36] perf jit: Add name of clock in error message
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
Message-Id: <20261214-james-coresight-jit-v3-8-ded477841da5@linaro.org>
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

Use the full name in the error message. This is also a valid form of -k
argument and says exactly what clock is needed rather than having to
work out how these numbers map to clock names.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/jitdump.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/jitdump.c b/tools/perf/util/jitdump.c
index 8232c58d1101..594bd74e4524 100644
--- a/tools/perf/util/jitdump.c
+++ b/tools/perf/util/jitdump.c
@@ -220,7 +220,7 @@ jit_open(struct jit_buf_desc *jd, const char *name)
 	 * validate event is using the correct clockid
 	 */
 	if (!jd->use_arch_timestamp && jit_validate_events(jd->session)) {
-		pr_err("error, jitted code must be sampled with perf record -k 1\n");
+		pr_err("error, jitted code must be sampled with perf record -k CLOCK_MONOTONIC\n");
 		goto error;
 	}
 

-- 
2.43.0

