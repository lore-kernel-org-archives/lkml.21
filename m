Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661577;
	b=q2Ot09awWFietZgx8JsvhXsapMllyhwnvswV61Ol1+YxHU4D6LUXrJIoCB6BTXcxAMoW
	 ylunJjmtC0iKBnbz4Cc/93BmMpep8iSmLl/aestKohPmMi10FlcyATAlKywAim3ffALG6
	 8152l4cyQz0W386hqU2nzgZvkBUy5xJkbEXZBwZqo72yxKG1ENLXpTe0YmkeLOV+Rk7UM
	 EZ7/iOntupd517JS6/q9+zRFn/zbDBuLzgTScMXCuLIWTQdBXw3GEVPQKEuBZFPyd69JB
	 L+Ge57fb2pZvarTjvDR8fB+mzLtEzB3slmPoRb3sOpMhVoeL5kr+NSMKka/AjNF+7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0+NbSZQGfy6WBcLT6cSopmeqCnn1LnLO2CsGDvO4DAs=;
	b=ukH0bjnkvESpy9z74JE3WKy7FIri7n7HZgDgcw4na6hMuE5FIuDHfxromkTM43utVvaQ
	 ubKt5kFms/WcDMR8cALHbQ8XR5qLN59y8SrudQR3ONVIa/qmsIAqpxOI/uRUXeMDEbmnC
	 dgcjtL/mEOw+lflHtK3W8VvHtP974GhMpVqlCZfpQu2gI/zhTEWCyABGWQolHVXqEOTSu
	 Huvs4nKw1ECCvrymvyNOYluPwEoQtHYK4CVPB9H7SIarAlO59A46kvlzCTzYQtejAOAmB
	 9gImqWl4Y16la1Tyo9wiHaQQeuafiagR7QbGF1rR5o0X9C20kjPIakyZ7qexilqjMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZVq7swL;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E25606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E25606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZVq7swL
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1241255b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661575; x=1798266375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+NbSZQGfy6WBcLT6cSopmeqCnn1LnLO2CsGDvO4DAs=;
        b=0ZVq7swLwXOG+3RqOeHqqEPwfbn4m1pa3bq3ZXqFc0OePbCoHWAt5XTAnguCNvn+WX
         VhlDg53HibMcvOOp5r5EHFjd6xbBjxDFBI/lV3Vw+WtPK4dT/ElTwLK6ujBVyGs6yKBg
         zh1FyDF/N1rADWOjweCYxCi/8ccrgZLLFN3aF/PHD6cVVxotjzPv46LR5flC482ml67z
         foM+gMahIAp60VywWYJVDw2WwsScJzTOgQpff+KVof56n4X40K2tFv/7S6eUmRoawna6
         015ZSF3VrXYtlLKa87+w4NVBFcG5iTIlnY09oDB296+2WvjZeWZ9Igl67QJI8AlH5vNp
         b42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661575; x=1798266375;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0+NbSZQGfy6WBcLT6cSopmeqCnn1LnLO2CsGDvO4DAs=;
        b=Gzb+xDb6TR5yZwLtinBUzwLCvipROQi4TtsyUfdEyBs1Ojk9Zse4WHB6UzNqdeu1zW
         56M/lNVGiqeC4dyeF60xBGulz6HyBdXV7c6SUYIXu5tzlboDCQ+nFjKbmlipiY4gf69U
         ZFZC00NA5e9O+suqSAzTiHiofd30StR4M35qc2++dlILLu/+wIpuabQ+N5JjwOaecJLE
         trWlEkQLk7PkCc+nQHq1GH97YSw2mL6GhddI7q4W5+PT1C2SMKNO4uL6g7YhhG1IGxyI
         aksCFdj8Htj/nxwJaUGQjMvC1O8i4sd/VbCyrqGNDlZATEpFz0gvvGEFZRQF23bx8eFc
         PEhQ==
X-Forwarded-Encrypted: i=1; AL+hErG0qU6giYAMbnR/EYkcphHv8Mf+885Lc+XIO5XDgG0hjchbMl4CoeZxHjgLr2RBdyARCUye5d8KJToeEzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGroV8Z6pRJHBNrwQv3WmqzjtIaK6QTX/8TXTUek3JFaX0c367F
	MmKuEiu58HrE4t0CO8ledC6Y2oS4NGjPvpRewUk/uVp1truvlO0TNSgE
X-Gm-Gg: AZFdTZebadSvXNcx2GNFE2g1566t9xYIribnQIeoHuFARRi18+oI+KrNqTFJzrlfs6p
	zg4L3LSPjbyFzlDGrH1KyTmS/OUy0WzTbwlW2BVrrdxM2blEIWLTn5Tleo8bhWJzR37OytwI7dh
	SYA4EWz7/Hxzu7JvJgT+DvsQmh30OlQcyKhh0TUgrJYQ2SLxN6BkoQipl7vraTlPsF6FE/ePIvv
	Y6Csl/cpKA1mr7ucL/9cxMnBV3YR+nPBNIDnyWgdbIA/hhdjwt1cR4cHIXyjkedbHF5rQymNgz4
	wSO+Eob/RlSEezEjkQZhi6wqnwaPTlK5/uE5LL1KjwwQ+MZ0Jv5UxpnS1aQVlFIcL/iIWI8Cxg5
	4CcUAdXgsy6GpmVBL/7DdkyI33Z12vRsEQfrkZ4VsUC6E2EPHYeB3XMRrmcEskIZ7QUJC5zelL8
	3iMfPt891AiAQvv99pj+cuGgQCpzTqIiuHzLCBpd6nXznJq4ewRjq5wAcYd3ALJgNH5oWu+PfED
	xRpJyAdauBJPoxSKFxs7Z9+A6RX2z/jLgjBmCyQYYC0DzdlMQWygzKBn5w10Uo5yewhMVF0Fysd
	C8L8uwRH/2Q77vCKPvCTt5TxcNzStwAZHrBJyFZCRGtL8S43n/TXpUqkWYX8cv+ilWKsoEFCKm8
	XioqZLUM=
X-Received: by 2002:a17:90b:4fcd:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b9b388f54dmr822920a91.3.1797661575244;
        Fri, 18 Dec 2026 22:26:15 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b461c7sm2506414a91.14.2026.12.18.22.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:26:14 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/3] rtla/tests: verify tracefs instance cleanup
Date: Sat, 19 Dec 2026 14:24:47 +0800
Message-ID: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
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
Content-Transfer-Encoding: 8bit

This is v5 of the rtla cleanup tests, based on tglozar/rtla-for-next
(a3b0ecd75b4b).  The two code fixes are already in that branch, so this
series only contains tests.

v4 added a separate cleanup.t and helper script.  As suggested, that is
replaced by checking in check() that no tracefs instance created by rtla
remains after each test.  Every test case now verifies cleanup, which
already covers the duration timeout and a failing threshold action in the
existing tests.  Patch 1 also makes reset_osnoise() remove all instances
rtla can create, including osnoise_trace and timerlat_aa.

Patch 2 adds explicit tests for the -d/--duration option to osnoise,
timerlat and hwnoise.  Patch 3 adds set_timeout_signal() and tests that
SIGTERM (timeout's default signal) and SIGINT stop osnoise and timerlat
and remove their instances.  The SIGTERM cases fail without the handler
that is in rtla-for-next.

v4: https://lore.kernel.org/linux-trace-kernel/cover.1795262546.git.chaosheng.qu.linux@gmail.com/

Testing: on a 7.3-rc7 4 vCPU QEMU guest, the new cleanup check, the
-d tests in top mode, trace-output and failed-action cleanup, and the
SIGTERM/SIGINT tests for osnoise and timerlat pass.  The corresponding
new cases in osnoise.t and timerlat.t pass when selected with SUBTESTS.
With an older rtla binary built without the SIGTERM handler, the SIGTERM
test fails and reports osnoise_top left behind, as expected.  The
histogram variants of the -d tests were not run on that guest because
CONFIG_HIST_TRIGGERS was disabled.

Chaosheng Qu (3):
  rtla/tests: Verify instance cleanup in check()
  rtla/tests: Test the -d/--duration option
  rtla/tests: Test cleanup on SIGINT and SIGTERM

 tools/tracing/rtla/tests/engine.sh  | 19 ++++++++++++++++++-
 tools/tracing/rtla/tests/hwnoise.t  |  7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 16 ++++++++++++++++
 tools/tracing/rtla/tests/timerlat.t | 16 ++++++++++++++++
 4 files changed, 57 insertions(+), 1 deletion(-)

-- 
2.43.0


