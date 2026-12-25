Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162576;
	b=KxlCxgmAXJ0yGsoLsul1PgzZC7eJJi//x101muK/HBk73tROzQT0iIXbcE6Bryq8k3tK
	 RJ0ZZmK6M8onUIUZISEkZmcNXpxDCwcDZwYT0RLzOCESY2LCeu5no8s009uZcT3IEY8Mm
	 VQ9r/HcPInZNJveCYx9A1JkbkO9pK5nBtgKgfj7zLxalAp5XY+7u5+aAhhPy8Z1CbeKZ8
	 qiKbSDbEQGvDlre6saWomi7jDb5w2m16g+MAqxWEaUOaEepff6yh99TbMHCQoxkqq7uul
	 3ffHZHiJ4FSaKbfi/H0hATAtOPnKUGwbhkocIzbK+V6SABspuiGksohe9yZ17mEsfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Qcy6VlVh2IKwBne7x8LUqiudMk2pMrEPWL4TGqPNOo=;
	b=J2AiYa7VXWO4RTuHbUa+cgznBdpiny+jDR9XBeXJ8VYi/bFv5j+C76FN+gWGQDT4L476
	 F6H545SI7RFAjyFdDopUNz3nSU1fWCvJJh/re7ZmOiwoIqQiHaQKV0ctiJyEwt6bgdWFt
	 xyYG8Vs04QDzeYYHi8EVcTzhV4H97rvpssKl6A007ksrQ/pQAsk214TZvkqjltdB9DSTy
	 muRLVPtKRFWz81fggCHovjLjNjEX9wxDkPh+BiUidDkWzAgSL4T39WPlTevuGZwcxk6at
	 uked0IWoM6odSBNAxfbisXzlXWqc8EeZQzNx5FZjaAF1VZgSbhOYeenC9dQxy/ldDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM5VmLLH;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218B9606A32A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 218B9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM5VmLLH
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bec8902627so31001071fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798162574; x=1798767374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Qcy6VlVh2IKwBne7x8LUqiudMk2pMrEPWL4TGqPNOo=;
        b=OM5VmLLHf4DCKew1+ofv/Mo7KRNdmTKMqO4a+UVXTnIl2GewyTXras5V2mW3A/mqpR
         oTxnNQ+ip0oKpm5XMfGd5VCueWUXbe1o9oSR5Rk0nZTGcaYpt+aaq4PGWtL5zbegAqDE
         2aJOUpzn2xo1Az33BJeDaueTN6jExbtKMgKeXAjthUq/v4/wuuzH6A6uGqiqK+ynkFLH
         l9qozNrkXXurOP5yBUY5Y3hOsreHMpNgyJGTyokZWbA0a9+QxrCJMrn8wlcQWdKSvq+b
         Lcn4GrFWk/oEUzn1twBRB7yHrIAwDqU9Kd/qVWO8suusXayy553BgiB7wWJ+BzueZTJ3
         kA2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798162574; x=1798767374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Qcy6VlVh2IKwBne7x8LUqiudMk2pMrEPWL4TGqPNOo=;
        b=dREzHiHayQfKXagOrbU2M06tqmZ+TsJJ35vDOqTZdcgeUuDfubRNsg6+kGhKXrtZTl
         nLz5ynu2kk+SGSLsdudLSHqIuNipeziesE6dcXshbVqXJJfXG9qMHERT2S6nM7d7o94o
         8UYHolDLy/fJhV5/J9b51LgRpqIWnnSS9QrpAvR8ldQOim42o1a8ewK7JsasqyCzHAAv
         z1fUgcPe+AqXeZETCHRauVqWbGSQfES6mWbwgho8webAeoo/nt4w8UpSMt3r0OjvCoqh
         s4qse3d2qeFhw6R9jVjbsJ2pppZzQ6ZqQMBV/kjYfugnuZAaDA9W2at7nxOSnRtfCFl1
         FAvQ==
X-Forwarded-Encrypted: i=1; AL+hErHev3HOD4jmHLvwBqpH41AzoenF8KmatcAmM15WVWhfc/BvEwtFiWu2K6Dl8AEXQ3hOXTaOa+aJCkkMi0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmg1W+zURCyQ7E6EujTv4+MQpt6C+RX8rDxbMVASKGfB11YLVn
	ZGGI/ZcDo3dV3YXD6jSBC4Bsg6dFk2E4dqJpIKkeP1I/bdsWdG6kkG/Q
X-Gm-Gg: AZFdTZdXCRwIpmduITnDv9BJfxbZph6Q3hq4mGPzDCvxu/eSjNZQopD1Ix/GTLLRvia
	pCMWKEw68P+qHCZenI9mrh+RzcPCNHgaEq7+zqku6kZ3Uaq67hprnU3HcVlmh7pqxOg20R5p4HM
	c7yyOfovuKeJOlzKpC6BlSFXZpumKQNQc7Cyv6J+0r3G2s6kk+DgsYBYL36DaHG4sstUfNfirXF
	Zzcjt7rcXsDt3laHv+IHPhA+PGiQV2KjMYRkvMKOIVXXiYUp9GzPtW1pWOTncGaPrMiX+OBcJHe
	pkbD4W0A7cc8wnKj3XTQo8NK8jHjJ7VHLPqYnB/ONDgDA+GRVEuMTsRP65WFK1NkWmQHvZKerAJ
	Sj+/BpyUdwBy3a8N9GdzmpKJ756I4I9hSjXFWMlkgzhGyK7PSpcbLf9SNQ4SU//WHBD1J4Gb+7O
	SDiD9sLXIPrIgCV08cc8DqAwvusCInCRlPSkIi6bBIiTTseJ8LPFCdhHhC+oqAxwWJk+H4qEmQu
	nttyOhOe/iGViHMhIPtsZSShUrb4ZDGWJstlxqV/vOW5vp0KMhYXQocqizFjZogoagrSf0clbyy
	jEc+N4sHS8h4x2qPKErhTaf4S+jIIMVze5BjGlDFn6VptrBPIRJPRzxQkhtSTgLlh7auMDZl6A=
	=
X-Received: by 2002:a2e:bea1:0:b0:3c6:414c:a536 with SMTP id 38308e7fff4ca-3c6414cb2d2mr1981721fa.1.1798162574105;
        Thu, 24 Dec 2026 17:36:14 -0800 (PST)
Received: from dschervov-lin.yandex-team.ru ([2a02:6bf:8080:964::1:2e])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4c128de6sm40722261fa.40.2026.12.24.17.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:36:13 -0800 (PST)
From: Dmitrii Chervov <fary.ru@gmail.com>
To: james.clark@linaro.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	fary.ru@gmail.com,
	irogers@google.com,
	jolsa@kernel.org,
	leo.yan@arm.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	peterz@infradead.org
Subject: [PATCH v2] perf build: Allow NO_LIBZSTD=1 with shared libelf
Date: Fri, 25 Dec 2026 04:35:48 +0300
Message-ID: <20261225013548.2599790-1-fary.ru@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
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

When libelf.so depends on libzstd, disabling
perf.data compression causes the build to fail:

  $ make -C tools/perf NO_LIBZSTD=1
  Error: libzstd is required by libelf, please do not set NO_LIBZSTD

I discover this issue while investigating an
unrelated problem and testing different perf
build configurations.

With shared libelf, the dynamic linker loads
libzstd as a dependency, so NO_LIBZSTD=1 is not
an obstacle for the perf build.

Keep the check for static build, where the linker
needs libzstd to resolve references.

Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
---
Changes in v2:
- Improve kernel message with more precise details
- Explain how i find the bug, and the patch goal is to
  fix a technicality
- Change the identification of a static build to
  make it more elegant and align it implementation
  with the file style
- Link to v1: https://lore.kernel.org/all/20261222150821.2074925-1-fary.ru@gmail.com/
 tools/perf/Makefile.config | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 78423b0dcc73..71bc44465c3c 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -563,7 +563,9 @@ ifndef NO_LIBELF
 
   ifeq ($(feature-libelf-zstd), 1)
     ifdef NO_LIBZSTD
-      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      ifeq ($(findstring -static,${LDFLAGS}),-static)
+        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      endif
     endif
   endif
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

