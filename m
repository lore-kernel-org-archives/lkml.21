Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374340;
	b=u8s+yzjAgpE+BALhTavWz4MNpvSacjDPKUpGcVsqEawDkY769qnKOxXnf004US9N0P60
	 GN0PYuUw1dxaGVqMC3s7deJaltDVYXvc8h8CnDgIEJ3S9B67ayJSUbeSeay3bJH1RfYeQ
	 AOEixu691iY5oWIDpT4YhXZhgeDczlmCGBqCGczy7s7gmIEhvyUF/PGODci/Tb09VDNOm
	 eUpc9NXkb1rAk8Z7aDDLY4Dv2QblSmAO5IB7tqW5f8oDegcTfXgOgsuaxFnjDEqKBRndZ
	 Jls82M7uAAcdOC0A91MydirwOnJC0T8JExMXhnmuyAllUGIOlra9PI6oqZ4Cc6uMONw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
	b=IArgCAnGPGe4C4iGtTTHkXa03o+WvnsJSQ1tKUgY3kkHPuwrMDHOCiDKWaP07ilCCW71
	 1j310wIAGcQ1+EZnITkVoBLov2VPfzRMMgdlbZM9lbJa6JOAUDOOQ2zyqWFg9JuQKh26d
	 pB/luAQI4OI2GqlMHKOwbHBzcxy7dN3ldAByX5fdLyPCWS0YcHhxrD6C+M59o4zkDvJIa
	 +jVMO1cHs2zfQkEeo6D6iPNu59duzPmP4XMIlDDxlri7g23VcVqUKWdLBM8w1vEdDyg9K
	 6rWScnCEd3lGdajT0jPy+8O0G8uwQRVCauuRM8P/9nZgKMX8WyQDpcA51Stwv4qI6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By86fEUK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99599606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99599606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By86fEUK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso951964f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374338; x=1797979138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
        b=By86fEUK70vyWnRmKOeJG6KTPi6HaeqcdusXgZhJpBWVA4+ijaoRE20fkwoE5JUKdx
         TPWZdFFcm4xYmEToU4WOXerQ6LAc9u021lundcqVzorzf0Y7Rsi6jN3pdi+4L+GMX730
         havma9DWDGk5iC+KPrp4os3kFZ1YX9Ktf4zqirmItrDwZ7VdqPaEmXetW7bcLkQLBCvu
         TaOV5tTJ/r+YsrdHGBs3SPsDWP9ZIxVZJi6T/vOx1BwsI9Qwafcf7Gl253BORc2lvlhr
         05BAXR6ghdsGDB/AI9zmBxc1pgvMbWo6pMZHhrqONOlgVG4MgCAktGlkxd49lY6EMTn/
         WQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374338; x=1797979138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
        b=06ytGP3RcohJg8g1dO8xmltXDEPj6pezCkJMglbWrgmSV7M+rhlbrl00HFIfHxoxzr
         1FjEmElzpe3/u64L7mWwjCloF1h4zvOEDxqe3dpuJry77x4Y0FPDd64BUt/l2/QPL1yE
         hvpf0QJbmbQjL3aTFIqeo37mYj3S9DTqMgqx8K98ALZbeNTzwx7Wv20k8VqCwUZv+hZA
         gjxZgL0PsbVVjDQ2meh+QE1FNIi0m9fST8fJlTWd1zKvilHQlf27t/r9IDYLyS4heSOG
         XbKJUzTFy+Ru0nf86Wjkeay8HoeVK97RABrMV4x3Qj7ACYwZdHx13Xkz05Rs5N86iUSx
         xnLA==
X-Forwarded-Encrypted: i=1; AL+hErE1BOTpBn8FrNlrH67zONZ5W9Zcfj+eRhpZYAYMakPLRk9id/yDbM938uoPM0DwE36cXm1Q6Se8CmVV8m8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZkA96bBl1j6WLzNVStk3zKQweYb/xDgq0LJ+gF+V9Bi+6GtcN
	PyPWc8YNvlfgKTYOhsj0dPzwFBcAonC9rVsVWnbCu6y5oa4HckDBlG4u
X-Gm-Gg: AZFdTZd5V6Ic1Mw2AgtZ+STvo/r6sLwTeqPU16sNbnu8cVXGHFi4sy2m79WUzoQMpZh
	sL2RihiOhKOahEgOYp1Jn/DMoHYEegNA2lZlbbs8i70kmM5N/Sa+l3WwHwV3EGPB2JO20xOuk0D
	fj0QK8FTfCd/UwhkRpM9EwEW2Ghkojf2rJsmLKRVAHOu33J6WsoVR7b2XDouXoBMk5FURLPNq8p
	1b9aL4mGBW/lr/sKV+cIsLSI2ZeUiB6oCw82wd5Demgz194bpohtaA4Mvf1swDCs/u5bovHk6jq
	qng0VQbnQQ9D9Jvs/hMtFY7q/J67rhHfQ8wFdid/pgR5WPNp1UiPCz/2DVouWuL73oG4jBtUAPy
	fGgn2b1LBflbEsAiCyQNRd/OwXRFFyI7wfFqepbENL5mD3NPhTqyz0CMC5fFo000LvwOaZMRRgc
	nzfJG+V+NwdBC/81sdo2gne7lp2j/aJm4UgSGBFtEymsbYBX0eR6uDoztJoOaMtG5akWSJRcVp7
	7x+zOxsC+j97nWTgJQhPMC2d+h56DBlLvMwEZFyAyBKQ2KAP6bvehAJlqPqalTk3znvFb5EHLJe
	vrjQrBbRXJNoVPJzpT5mjtZifas=
X-Received: by 2002:a05:600c:1d2a:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd936aa02dmr6723025e9.14.1797374337771;
        Tue, 15 Dec 2026 14:38:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm1230157f8f.37.2026.12.15.14.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:38:57 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 0/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Tue, 15 Dec 2026 23:38:53 +0100
Message-ID: <20261215223856.177803-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The BCM47622 has two WLAN slices, each needs its power zones on before
the bus can be read. The PMB there is reached through the PMC3 keyhole
registers, not like on BCM4908. This series moves the SoC specific
data into a struct and adds the two WLAN domains. They are always-on
for now, because a power-off needs the PMC firmware.

I tested it on the ASUS RT-AX56U (BCM6755): both slices power up and
bcma finds the cores, unbind/bind of the WLAN driver works.

v1 was part of the RFC "wifi: brcmax: Add driver for the BCM47622
802.11ax MAC". Jie asked to split it, so the PMB part is alone now.

Changes in v2:
- check the pm_genpd_init() return value and unwind on all errors
- poll the keyhole with 1 us delay instead of a busy loop
- split out of the WLAN RFC

v1: https://lore.kernel.org/r/20261213113411.2139181-1-wafgo01@gmail.com

Wadim Mueller (3):
  pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
  dt-bindings: power: brcm,bcm-pmb: Add BCM47622
  pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains

 .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
 drivers/pmdomain/bcm/bcm-pmb.c                | 278 ++++++++++++++++--
 include/dt-bindings/soc/bcm-pmb.h             |   2 +
 3 files changed, 259 insertions(+), 32 deletions(-)


base-commit: c27fbf5a02c3b0fb7834cc0561a9764e283b67e9
-- 
2.56.1

