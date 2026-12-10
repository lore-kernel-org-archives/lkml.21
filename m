Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919990;
	b=HxbsslPQTU5G6V7yaABDT61y4BQ4NL5qgO3ZgaACxfvUizbs1JFMXz1RkWtCUKh0Lknj
	 rbKQ7fIi3sa0/Ya8WKPeLo7e0NDs5OrTEyO1PplDFIjBf92dSl6K9iR1yaF0Os0z063dD
	 HCYrmxwHj6peAAwUN9wh8v7FzFU6psraaGthnucXRseg8ZO7bCOb4n58deldZQLECtaAm
	 WxbQ1/JWaFIN9pb0POlcWvJPijwKnAQX1n0IKmk+D1r9zoV2zGyyzfpd9UHaWmgVRLZ0r
	 EsBNsHqq2xPgjAHXqNiJEPQesXHTHcpzYEfKXddS5x2way4EVGgk4oegYTjAXnDZwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UQ4wQeB8XHYx8BNI7wd8QleA2AwneesaUdu2aDELPew=;
	b=r5dgZhR43rT1xVXR5aeduWItaQmNA59zGNH0Wg79QMJ/5Ix/3AWvrZE/alcMvpCME3ZZ
	 /emDQJe1cv7v5qALuXyr50G3MPXOmMzAIKgtcdU7TB3Fgn678cBCWIxXiu4ZEidPw+XW2
	 zxlFpHttqmpoxPvZBl7W4tZV9G4S89vPaoBLbbO5MGm9DnGr6LbC868hYv7MvP1I7jDKK
	 0TvIT4jpy/RacBgKB9v/YEqbESN45RI7OgyRcNKzrTXP9NMK/ttgVlXqkoYCRJ6MLHmQm
	 izfvvTPKZZIg2SgkE3zf2GyY8dOw02IHg3LBK+HtAXmOF7pst6HLmV0a2L2nx4FI2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G4NllDyd;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C2960A380C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C2960A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G4NllDyd
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso829849f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919989; x=1797524789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQ4wQeB8XHYx8BNI7wd8QleA2AwneesaUdu2aDELPew=;
        b=G4NllDyd0DLlPMlRZQ7KdkYOEVPCJqUbf99hnkV/Qs6fu/HnrZFk6if+t6wiR7mza8
         QoFMpRTKgK0cs4wUPQkav2HRfbPiu+OfFsUY8KKGY4TJ8NoVAx9HsBDT+JB1AMjeqSpp
         kLDCWgFAUaoaGwl/qePslHRb13RQ/5bb9qlWNEbs/cMNDNmTuTdfmiJ0CEhja7gHUwfd
         GYY9L32NJD8G7fQ1gR3acLy4DJlRwm7aoqf1XUrc2eaW1YPufGlB6yYYc3zdQKnbScol
         z/iu1eC4oSIj9qSf5jTZE+LvVwoz/UO5ylVjL+oADMVFQnmFrOBmK7LIKVrLHIsnG9j8
         khUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919989; x=1797524789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQ4wQeB8XHYx8BNI7wd8QleA2AwneesaUdu2aDELPew=;
        b=VvkIwHipBoUWI7nxWZKArZe86gb/dbMtKyJCiULdyD6MHBMtWb1rp7n6QbQKUKXsWX
         I+lpKhj9y9duphsPuhuP7yqOekhvNd81ErwYnK9FfmED49Fh1hl080VZtd8gdmAHb+dX
         zLoAonQsnxRw0Ex1+kYTkhWZIvoyW7k03Hz72yNibkHgesWVXsWL7Es1sVV2CgAIVhD/
         xCKtY4oo4FRL/ES/pCzPDz2n7TCaP6gYHXppcyQFNXslwVKSW4lMb43qAiAUQXXN35FH
         C5p8mipJRXY1eS7+egz/fgiQNiGGTsn5YS6LmjvBQyZcqeHtloxAx46A19SRKjo2ua9P
         ZXWQ==
X-Forwarded-Encrypted: i=1; AL+hErFRuX1me1mI/1Arwv8SvzP84dRgTnwF0tGdsKl0jB95PAZ6c8Foyn0xsDcSSd50hnrveF08wEyhyGZmI2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+9T1h6L1KRZo45TwNtahL+8STN6Ho7ur6rZa50Bz0xaPDEazl
	+QlGlUjYZVA9P5PKGwBhARn4+EYMVLJSRggWlykcbO1n+HApJbS0q/CC7W7I8kzH3MU=
X-Gm-Gg: AZFdTZczSeZre3zvs9eIHt5NX0CiYRITG7IDl0geJQ+zmb0tk4KDJ5vQgGIj7I4lvnK
	xLVxz6iDA+xizsVegc+de3FMa5RFIrzKDN2Jg0SSeByonInqTgW5M4tZU0VUBzqFH38V88caVSZ
	lrl4c9R7aAtjfhzphTjbq3kosrsmwJHqUDKJ99uLC6n310+7l24OxFsKkzfwjp5ooI7SxopRgTW
	vcLLYywQxuhT0T3G2mC0dLUTpMEtnUMurbEgorEx263MfvZ9n3oFzO5gF2zREq6ggLV1QmQ6CiD
	3WbHnXbImJvdTbJQLbZySe6CllPjyhI4m0OWdfyZHGH/yO033sJ7oeqzMjB+X1UhAuG26djejUJ
	m4NWn50oQU6pgumQaNeB3wJkG9XD/UxWd1I2LOTSJFTsHaKMFT02FGMGf4HiD7pCXajNQ3yNtVP
	7je9qnPwT1Yq1cWCPGw9X1i8ORT5V8DPCZAwx7UnfAFKnMdh1qkuj/Bsb2Qt3bgibAGzPDf2ZDY
	6EGXzYxuaFYqc2vylXMPinZYpY67UVTFeZdwyL3rxdTUAJaIqxEFPTVA4iuKIrrb1Esb2+YGpip
	A6hXDp9MbyuAJZmKKw==
X-Received: by 2002:a05:6000:2505:b0:4a9:6c58:1794 with SMTP id ffacd0b85a97d-4e1b8c48b1dmr6548575f8f.10.1796919988975;
        Thu, 10 Dec 2026 08:26:28 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:28 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:50 +0000
Subject: [PATCH v2 30/35] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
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
Message-Id: <20261210-james-coresight-jit-v2-30-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

This test only runs on systems without shared sinks and doesn't do
systemwide recording, so it can safely run concurrently with other
coresight tests. Later we'll add some new tests that only run on TRBE
and also don't need to be exclusive, so do this now for consistency.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread-multi.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
index bace76cb6a51..e4e3a8d01a5e 100755
--- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -1,5 +1,5 @@
 #!/bin/bash -e
-# CoreSight per-thread multiple threads (exclusive)
+# CoreSight per-thread multiple threads
 
 # SPDX-License-Identifier: GPL-2.0
 

-- 
2.43.0

