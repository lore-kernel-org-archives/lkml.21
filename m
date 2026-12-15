Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376588;
	b=X+AfMjlGm3AxBiSwBQgf+p3jkKUlDN5VwCjh0rE9H/jALVumEqgCu6/D04lMx1xz4Osg
	 XeMy54ZLyGCQ7Aq7mf71mHUUOT5lgAbRcCdkaOaCWiSYb1+r73CE90o+fV0NXtwQCewcN
	 hpZeONBHBHm7lNc5zb49fk78CmfhKe2ieTPNpMXtqnWPCREHo968Cj5jk4HQBeL/YwFUH
	 DOABUU9VInqXCkDpplTBwDfvIu4qj2FY1p/WuN15oQ5bxPshOwb48FL95JmvH+yYxWv9R
	 6Hve0nMzX6V1Oj4xGlgrsxLlDbYgQ/0fvr35+gxQg4XUWF+WXTyQeZduLVfMJMEvcXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gil5viSK00wODZfo3FlkiCscegXziUBzAEK9vKN5CY0=;
	b=1i7M0MS5t/Zbieoo9inav3hfZXinHsGGGWg263SE3JofnRFx1P/z2TbDm83WKw9fWoqZ
	 Uv+Cnw+UegM6TC0J7mduadHw59CsC+ip8WmU2Q8OJxLO0fj3AbFxFYktjj/eQbmDTCfyq
	 XNg6pA/t/Lv0EBRUmxvMS2EVbvAkbfUKLk3i06y8QmHM7PxoyCddV7uEoktdHxiKuciwA
	 6DFfaaJEnxyyzolWWiFPlLzkXsB0iyTSLZSWSjrUye+9711v7xL4KuncJisavfR81ty0g
	 Aj1QcGSkdGwY2S9kEoDCaBafI+uHquIr7J8j8HO0GQ5vyCTDHTuOphX3Qe2J1QGtd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFQCqMdp;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4A4606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFQCqMdp
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso831800a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376588; x=1797981388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gil5viSK00wODZfo3FlkiCscegXziUBzAEK9vKN5CY0=;
        b=hFQCqMdp3Frg63biDRrjnGG34o7g3bhW2VswU14dHzYlZo5sR7MMINHDqnPO+xoaMv
         BT2F01RNtfIdRvMyQtqWPp4oSC4XnW2KxJXqqXxKtwCikcL/oIdeQGcKoruT/LuqbMSB
         5r9AqY5fI6w7ju7YibPqZQNkZ7wTWYXoF8f+tA908dHsukEURBKa5Xy/qr53bkVyg9Ic
         vMMnHt61rwAXZuxwHwXlcWnH5DFTdl4/we2uCSTOuimh+cUEdMqgFneoaqsMRS8VTcGI
         rdABlG1rGg6IV7+oJMSjmzKCc2GqKg2Xd1hkt+TSGohLVtf6En8fynk5krBOrEhs9OgT
         m4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376588; x=1797981388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gil5viSK00wODZfo3FlkiCscegXziUBzAEK9vKN5CY0=;
        b=KkL/roTxa9TOfkszxGut04nOLmlrC0dc4bPkXLMM/GwuKcfhfLefHDnuvh2RqDiKil
         dD2zfdnddJYQbhdJSAFcxij5aRr/xxUaKc33IR80ei/ITN60zun2ePVBhxlpmaqBxw2e
         B2NCRDfX+4UyjWKQcOLhhK22IcEZUl+EEH/StjBQSPCHTDubLxbaQnYlygASGB36BiVK
         +NjaC+vgeVTVbFFCxkViB/QmtwxGa+shlXG42r9GpKrDEQMSmey85diAEpOcpdS51S1b
         eWWpPvwNGTyj2dUOZhJRcLZLijaa5K904kDlEPNL7D9NpvSJiqA5ef4E/QTI6OMsPZIh
         adRg==
X-Forwarded-Encrypted: i=1; AL+hErGoCECnMcUuzYrOtY1OGIv1LjSlkGyDoYH/EKqZZB12L6CaFfD68pmIdPG+rXi1enRuaod7PxkcJhvoNuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWqgLQoAm7Pp7hSAh8GgeEGXS9MuNIyZoWtbC7skDhJ/r2kwY4
	peM5Am/5m81Rftyj1C/SdrgNyOfNGZhTdsJuNTxCUCOoUw+QwHXhJsZA
X-Gm-Gg: AZFdTZdyrR6siuYil854GQAyC49MJxCVSJEKB7ya/y6Tt2Qdj8pABurLHzhZ41rbfwP
	ZoMf2FKPtrlPjO8MinYr27gO+K2evQbhGpgYvYRIW/6upqxM/uRi5X0Kpsu3LLohT5tcT2a65XT
	4RzLyWFjWIdBRowLz+JHwBIt8xmq35F/61ve/mKawfnnZ97kywR9Wy2jdkCqE61AjvKv4WP7pWo
	FZ4efQub8skeHZXQa8IwN1PfvtwauUi6DUIgyYWCVrVnAatHOwD6LyEhtAzphRQDtsjLrf/foN/
	r+c2+E8giytNy38eFaDzzYNVpERayAsYPiMOfK6nxd48DBdVme4ZP1eFEiTA/Fcm+zL2TotJdzO
	ss6M2xQzD6yVNYwWUYwF+vcHT0A2dTtz9CcrrGDfSh3VsZvjTJ16DAbWzhqwxXiS/AgYb7XmIG+
	yYVyqPzO0RPSXT/ZgGhGeOjFjKj+HKYB4CGrnJREjof1C9xiEGwB36SRLBfxPgb/tGJV2LBxH7/
	6f9vd8ml5mdcOXJPoU78qf70jQGWnDL5q8ZYP2ZJl65/1UaWXf+f1J3H07wPBvnMNzr3w54zOmF
	htntJ+qyJDA/vVgKfA64WOBhy9bjR1QEUZWluWshYuclXsiJGxrRRZs44icu63lqbv9qcNvkG7H
	8Yj1TtGux9G7Tn3Ac2jhmULu4TcpBlp4bFAqcfN78tFhkSo+pi2Xwehg=
X-Received: by 2002:a17:90b:2e46:b0:3b4:a90:7f3a with SMTP id 98e67ed59e1d1-3b94619dff5mr835953a91.55.1797376587750;
        Tue, 15 Dec 2026 15:16:27 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm28889065ad.16.2026.12.15.15.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:27 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v4 0/2] kconfig: randconfig: fix 32-bit KCONFIG_SEED replay and add validation
Date: Tue, 15 Dec 2026 23:16:13 +0000
Message-ID: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This v4 series addresses review feedback from Julian Braha on v3:

1. Patch 1/2 is a minimal bugfix switching strtol() to strtoull() so
   32-bit hosts stop clamping seeds >= 0x80000000 to LONG_MAX
   (0x7FFFFFFF).
2. Patch 2/2 adds malformed-format warnings, KCONFIG_WERROR enforcement,
   clock-seed fallback for negative, unparseable, and ERANGE inputs,
   backward-compatible trailing whitespace and non-negative modulo 2^32
   preservation when KCONFIG_WERROR is unset, and regression tests under
   scripts/kconfig/tests/randconfig_seed/.

Changes in v4:
- Patch 1/2 is unchanged from v3.
- Replaced `bool erange;` in patch 2/2 with `if (errno == ERANGE)
  endp = p;` and dropped `const` from `p`, as suggested by Julian Braha,
  and removed the corresponding `erange` paragraph from patch 2/2's
  commit message.

Changes in v3:
- Patch 1/2 was unchanged from v2 (added Julian's Tested-by and
  Reviewed-by tags).
- Documented why `erange` was cached in patch 2/2 (replaced in v4).
- Shortened `scripts/kconfig/tests/randconfig_seed/__init__.py` from 112
  lines down to 98 lines by dropping redundant `conf.config is None` /
  `is not None` assertions, removing the `KCONFIG_WERROR` loop from
  `test_unset_and_empty()` (since `conftest.py` clears `KCONFIG_*`), and
  trimming overlapping test vectors.

Changes in v2:
- Split into a 2-patch series.
- Dropped 0b/0B binary prefix rejection and C23 notes.
- Dropped the (unsigned int) cast in `seed = val;`.
- Listed negative values in the malformed input bullet list in
  patch 2/2's commit message, and fell back to the clock seed for
  negative values when KCONFIG_WERROR is unset.
- Trimmed scripts/kconfig/tests/randconfig_seed/__init__.py from 222
  lines down to 112 lines.

Both patches pass `make testconfig` (34/34 after patch 1/2, 39/39 after
patch 2/2).

Priyanshu Singh (2):
  kconfig: randconfig: parse KCONFIG_SEED with strtoull()
  kconfig: randconfig: validate KCONFIG_SEED and add tests

 scripts/kconfig/conf.c                        | 33 ++++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++
 3 files changed, 172 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

-- 
2.53.0

