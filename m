Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952533;
	b=pxp2q/r6kTP+S2qVKUGZSnO64KRra5nPqTL91dzZb5seOaIMGAa8zgbUJpZ255/tBp7C
	 XjiOSkAjGnMsMKLLQ4plDPPbzy3jYMQcuTAZdNWC5SZmDIEP7i60S8NSEUhoAuOMXHEz+
	 U/fotsal9TdRSZVox9JQ9IqHF8+wtZt2Q4YywPKDVNsCTuIQOwEgSQwruiqDIi2yJLb/z
	 7zXXb+2KQsSRZXnq1x0A00MeOARMdKanDDOy3ho6CWN3KCT4F/IYsd5DWq80iZPMoxlJ1
	 Mo7o1gH5vY5iOVDv5DGsUBVsGsoyUT8MkT7aKnQ1qV343XFMD9CFMyukZP3eFxrn8BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GoTr+6yZhelk+x/CCU50KQxYI5OkEZ8GAH4esO3EVfU=;
	b=2ykD6KFtXn/6vYfnMRRCmIxYpxI/voEHhSO7D6fovlGs/KlbPYD25KoZVBQG6XmrFDtj
	 DuOmeQvbfAmRPtmPRveGshw1ahHiBy+Xy7zY1a+mtN5ZiH6FctQjB5sZ+clqZ+sMVozWI
	 D6qTLbO1oe1iIH08Gm7KFPrJPwjGSrcXpDD235asZL2EVIu9yjV2QT4nL+/TMzJ6qiczT
	 gKAg+7+jnTJXbbUjLp9GBag5VLHT8cW6WiDoruq9cyMbJ9+qJnHMweokPvWzkhUaNfyYx
	 7E+lAUuXj4436bzvMg+kwFG3R+I1CnZDkAuZDQ1ePan6CW+1LedssPFsgsWKTaV+BzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5Dw7tzb;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30DF606A6B2
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30DF606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5Dw7tzb
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c353f7919fso523981fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952529; x=1798557329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GoTr+6yZhelk+x/CCU50KQxYI5OkEZ8GAH4esO3EVfU=;
        b=V5Dw7tzbDP8Vw/dk6M1ZpoweiNPomxvMMj48RQa74t6VRbbjQIPRqA1Lyd86YrpcWx
         ZHKGQQO00lL/JCOI7+FaxT16AMlGLPLgvISeaDtR2vswHHqC0fhusLFpWaP+peeAR2XK
         6izgWq9BFDEZwXmLPsSGbLBNaly9deGiyDolQtRvMAoQDf41SwsVLV8WAXti9DTIA2zZ
         8FuzT3iNjtc12rGoxUp7OseiIh4EdX/x+GDqxEAdYSOCqJ2qen6KwOxTFmuMhTbZlYdA
         VVcRUlynO2eBtWziyuBpuKa6Bon1NrlPbJBuuAfJy2tQhkp/NStIp8BVe8PxvK6UzGS7
         HVsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952529; x=1798557329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GoTr+6yZhelk+x/CCU50KQxYI5OkEZ8GAH4esO3EVfU=;
        b=0pgyQnGhzHkjrPD++j3UJEVVXex3Akvgm9iuyfQpfaRHsMRJO0/vIdvM/T6k0s8693
         a9Ui9DO4xzxpJIWXr+Ma7Ey0HHfpgh+iIspV80UiUfK+EVzDxPKX/wJK543wnFrokCom
         RkyD7cwr+BcO+sUvXaa7EONuJ8ToTVWC9fLjFX/fD1ukJuQhcPHerV0aV9EQ3CRw4qJQ
         TzeDX/HTvvm74c/dT7v8ADRiG2hXJVjMrZ+gGCdZt597QLqR65JhtZZkGeN/qcdgXfBd
         zpMDCwT8PPTcp7clPbPKPSM/18VNqDQtCzhbRrkwM9MyBbtq7yU0FmsEkad2/a1H182G
         WHJA==
X-Forwarded-Encrypted: i=1; AL+hErH+UnZeQEVaGHiO5dnrETr2U2rWiVSzWLYRAv5aRio1T5opD9zgoWQUhGRIDNa5Ufdv8AtBr8OCHi8KRvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZMwCCHghY+rMI7OMA/J7el/8lHyNdPA+7XMeh0/Dd7c3zOip8
	XKkawbckbBKHGDnd/be/o+M818XeP4sR4LS/a0705J4pf73/aVq4UhMM
X-Gm-Gg: AZFdTZf9Zo1LysZkL0Eex0mp1qBOX09rFcWr9R+Q2GQm/hFAVjWJbTh9r9XBHi4d1AA
	Lne7yIKQ2cdHvByOXaP+8/Q1yxIBCMSNpVrr7SvD+C3AIuPEwYu+sEreyxbvrIz0ZI6nwNVlJjA
	kqmr7nE/eQw/YH7Hms8qGAj60Bu+1FclvMGBokiqQ5OQc9jPmfU7qas+oHD9AmRAU0sEOy37RCi
	5kd2xlCW5Qa9KjmVqZ3nHWfkqq9IvjatBlKDG12YVgUanqcEz1+ZbfBdqoFchlSCndlXRLaPi9L
	18pHZi+xJYOWAeI8xSvG5drDlwy61WbTnS8kKlDDgT95tXrVjp7kStNoAq8iLr4Bk9/HX2kwsXN
	ZMqSBCihv712XmOMp9yI9yWcbL5VaFDBdaDp9SxoeOcyzSmlmkVDpXiWOMqZf+f9ih3Tefm1VDO
	0TcJRbuGFOLLge2+G9Dtsghp1KP7BLT6PEYh0SqRz+SqQfragThE+0LA+/lhtGx7e421qXO8Y8X
	Scc5k7EaLjoWSrwcuRgKPv/YnsSDzUpP69pHwfbeEsnOAYeQLDETGNM1Ef2gH8H2VgS6Ucvgp+T
	vGoPqx7iVuh4ZGM2wPwypjtas2Rl8H8I22xbOB5DsA1u4T5vBzFq
X-Received: by 2002:a05:651c:a336:b0:3b0:478e:468a with SMTP id 38308e7fff4ca-3c2518f62ddmr6424651fa.1.1797952528687;
        Tue, 22 Dec 2026 07:15:28 -0800 (PST)
Received: from dschervov-lin.yandex-team.ru ([2a02:6bf:8080:91d::1:16])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27bae5sm25285711fa.17.2026.12.22.07.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:15:28 -0800 (PST)
From: Dmitrii Chervov <fary.ru@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org
Cc: peterz@infradead.org,
	mingo@redhat.com,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
Date: Tue, 22 Dec 2026 18:08:21 +0300
Message-ID: <20261222150821.2074925-1-fary.ru@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When libelf.so depends on libzstd, disabling trace
compression in perf record causes the build to fail:

  $ make -C tools/perf NO_LIBZSTD=1
  Error: libzstd is required by libelf, please do not set NO_LIBZSTD

With shared libelf, the dynamic linker loads
libzstd as a dependency, so NO_LIBZSTD=1 is not
an obstacle for the perf build

Keep the check for static build, where the linker
needs libzstd to resolve references

Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
---
My greeting to you upstream maintainers! This is my third kernel patch,
and i am grateful for the reviews!

 tools/perf/Makefile.config | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 78423b0dcc73..7eaee02f0f9c 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -563,7 +563,9 @@ ifndef NO_LIBELF
 
   ifeq ($(feature-libelf-zstd), 1)
     ifdef NO_LIBZSTD
-      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      ifneq ($(filter -static -static-pie --static --static-pie,$(LDFLAGS)),)
+        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      endif
     endif
   endif
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

