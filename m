Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089987;
	b=dhwCfY3DgFtkTa3h0bw0j7Dc9umK3zMtpJhEnccOgaBbK6KYJl5y45bmGzn3Dq6pC1NC
	 bmZNsY/LDv4YmLjHGLqMsXaQPSzsCgIuFucTdXt/4FJ12gujMLnEFxsCPKsbEYgAIjgEw
	 PjjLqmRpl0omw3xMGujlzh876xKaXpKOXaTSHs+gUwhO4RhOeCV83Uz7kx1NpWyjJ5WUo
	 kNMqUIoBc2chcNh1VJEArMIVdLZ07N+PedjA1/kuQNs4ukUJbHbegH8IcA5H754k1Jqcv
	 fj3DgygqZW4JlysbKqg7SUZkp25x6OsOxp8cal/DpKFxnCT39yzLnRiH8ky8FC5ZEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
	b=2Kiqbt6x0jn3IiC8bkITfOr4TFWt4ZXPuaycQt37gkDor41s0d8nrckzpcEu70DEsfQB
	 iJMz35iGzYvn1Hb+Ui8x0MUhCwXGygxSdZwADtzYYN/Yh4RqF0y1FU8fLVikOw4KnVnXu
	 QGS6uHiSqbrPazOK2TUw/J8h+SfV4RRZKzNvreUOP8AVHJCZSD6zZBmxU1TbXlAo41+s4
	 6zjiapgencAkHppOfxUDXo4Dw/1GSoK7pyKxBywcPctbOFmahlRO2azFhZ7kX/gLvxk1a
	 9/pAL2eGr0z2vS/+/sKH3eBT0SEk/u4GNaYruh56KIm1IkQKTbOq++pMOXusRp/NUfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdkMYV5m;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E03B606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E03B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdkMYV5m
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7097777f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089985; x=1796694785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
        b=DdkMYV5m40UJozcN0aM40Qrujc+YUAH4IOmPmQ9uQl3WdhWcFXIYfC4xIHvRGN5rA3
         3vVlhzD7OrrnorjQ2h54iQYPRFa3oYd29jUwGWblsPfnSN2KWnsp1LfEXAERYP3GOLH8
         qdcqUCK5KceK4xBSbnhbCabl81euN5VStR4IUXaHQdBjdGssizYtH8yaO4V/2Q2MBp58
         nyPjrXYKz9RKiPvJGbrMT9oZC1PV4D/o5gkxvSWj3x+5ab8syDvZ7HN4BCz5PNQrYVvn
         TfssdFDzVv+xLGCKnuoIOF1u3pDCqRnSLwB9+Ms1lriFq8wfqc4Bi0MW+0tVh8fSXVO+
         yDyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089985; x=1796694785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
        b=q4R/rkJaeV3RqXO+a4J7c0x1BdYC7UbGMeYKFSUU/J8S1CXk3UOeRvFe3hAakMrKUj
         9VP0Tt0S9PWhSSCegLymZGnvxe7iPGZSgkc8OfI1ooTyItdz8PhA9vWZD5Skax3McIbY
         5HkudSxQxq+RgoLmVqjKxEJxZLB/MeP8WBWhDbibzudprQFRUKaOlkJtNlVIZyBMXjm7
         63BGkzrTtIfBecVZ0FQUrDq+U+1ynjrCEdEaRZc3uSZ4I/Bfj1UIIPtEtQITkGmixOcr
         jlyDqh5eJX4akXHG/DpUOCHv/pb9agX+KXrSOL00WvNoRoK0snZW7DDRD/46ldJWak4M
         dFDg==
X-Forwarded-Encrypted: i=1; AL+hErHkGgy7/yV9/rNdN8OzngEr35gydxKfDaiiXRGJNGenm/APKqEq1rNbiEE6JcK22q7M3uFAGhF0BGX0xX8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OTg0cXIRSSXS5jRAOQ71CME9UIBXefXQsmbR/Dt+9LTNduySd
	j637yOBkybZlnVG23GNLO0QHewL1ZmNFTeo9BghQS30joJpq3CyVPh5i
X-Gm-Gg: AZFdTZdy1FXqb/hHoND6g2/d9DvOm1l1WWh6C2tYgKurGLMC3CKLzoHGB/wXrkC4dIF
	rrP2su0CTMLU4mdXT6Kdv+S3T50KDjcDy84zVlGQgXht+IkiTIGUd1vwG13L6kkrTBOTYg20PHs
	SVyr1FMMuzrpR0OgJWZO+UroMhFYO6sg6ifKqrtO4M8fAwJYKAjCjOLjjhN9OqjltNoA8BlTROQ
	jqSSYTSo9H/uVy/eZ87JA9CUsfQOMRelEsJLAiUWJg3Yf59sLZeoyrAot+2aKh7+d9fIFlB+hh4
	wU67AV9C0qDDNmG+rCIPxWPLjtHHeW9ZYVNApqzl7Wnq7l9Hazx/mOnFvPDTI7yM7hfwHM4Uq5O
	6eUrSuMFJWqu0csXW4a2KLJ2LXgmog4NJ37ocxHSFoptpFSR9Qh0f0AFkwCCohGH5UMz9s5GFw0
	C00jCPe2CulF3y6f5T1eNC3+L6qxXeVFhLwqxy0lq4g3js1QiMcyzTnGWqfFSDFk/qU5rSmePVl
	dAbF5eeHSfwH/7WBJxVb0vjYBz1clv0OBcTlyXIVf64H+VrqAdY4gOmUy82jJjATdSJ4kHBze6t
	30wLYDslPt5YUcgDGzx1EMGvV1hVTx/z+TKFHw==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr663445765e9.27.1796089984732;
        Mon, 30 Nov 2026 17:53:04 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:04 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 11/43] perf/core: Handle a boot-time PAGE_SIZE in format attrs and mlock
Date: Tue,  1 Dec 2026 01:51:43 +0000
Message-ID: <20261201015240.1017259-12-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant.

In the PMU_FORMAT_ATTR() show function, compare sizeof(_format) against
PAGE_SIZE_MIN in BUILD_BUG_ON(). The format string does not depend on
the page size, so checking it fits the smallest page is sufficient.

Define sysctl_perf_event_mlock, whose default is derived from PAGE_SIZE,
with DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR() so that it is initialised at
boot for boot-time page size builds.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 6e83c7d00396aa8d86ae2a50b6f7ce156c01d7cc)
---
 include/linux/perf_event.h | 2 +-
 kernel/events/core.c       | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..e09498c9379e 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -2098,7 +2098,7 @@ _name##_show(struct device *dev,					\
 			       struct device_attribute *attr,		\
 			       char *page)				\
 {									\
-	BUILD_BUG_ON(sizeof(_format) >= PAGE_SIZE);			\
+	BUILD_BUG_ON(sizeof(_format) >= PAGE_SIZE_MIN);			\
 	return sprintf(page, _format "\n");				\
 }									\
 
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..41c372980e0c 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -496,7 +496,8 @@ static __always_inline bool is_guest_mediated_pmu_loaded(void)
 int sysctl_perf_event_paranoid __read_mostly = 2;
 
 /* Minimum for 512 kiB + 1 user control page. 'free' kiB per user. */
-static int sysctl_perf_event_mlock __read_mostly = 512 + (PAGE_SIZE / 1024);
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR(int, sysctl_perf_event_mlock, __read_mostly,
+					512 + (PAGE_SIZE / 1024));
 
 /*
  * max perf event sample rate
