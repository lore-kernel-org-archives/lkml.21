Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800985;
	b=2w/0mP6QeNwieNKpu4tTIVSft4xy5JJR1Ypw1qwDee2jyDG6vIkkR4Dm0XwjzxU14frs
	 Jgn5igtWcqo630InZ/STVUdNMZNVZRN3nGIxUaBUvl88vzdBbZ03uj6K6nN1Dnrugp0Bd
	 IMYUaHSuyU5xCorrOPV6FwArRR/i+nfL9MJKNIJwc2B+jFl0a+Lvcu+m+V7WzbUBs4tR3
	 8zYOh8i0sVou9dKZt4kU85jQKeE52CWBtr5cYP/lSoo/5TcwlzZjQJCiZ0itVlJGdcMti
	 w+HS8ncrZzOW26GA5idHRZXOe29xrOgQklICoYm7owld+luEcRLIX2peeUcJL9GKHKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3TQbNRdaRsizHOPOiZkMIK38mGSsYWIbrjZlkzh8jHM=;
	b=eDfSDjOLnSnVDqmt7NiHXcwnkNsGAQDF7tRkgLTAkf6WS85jPhu23EGCnRfEN56o+Wqh
	 V7R4txm2eo1NzWNbgPasLeTjMoaQjHmjQn/PBid/l7cFThgVevZ2nYkj24nFeBFaDWUUm
	 C0qZeDvXYkvnUhtjn+cUXu2KTz4MkmMt4TrqiUq4JBQ5m/YacCWAJH56hhch6I+4wPSUZ
	 CA6Th53eO9jEm4z5s6wW+rebZENMRiW4tin8zWug3EipCg/eHyuRNP2sUvWgtZ7DSbrjA
	 PlwQBc54Nk2/AUnCNIpq1GsFnBBPc+SmxRjo47TjXKRT4AQA5SZnfTmWEDSeCsyUSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8FEocMw;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6F9606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8FEocMw
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso930843a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800985; x=1797405785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TQbNRdaRsizHOPOiZkMIK38mGSsYWIbrjZlkzh8jHM=;
        b=p8FEocMwUy5JeCzY5yKx3MnBBQS1NVq4+RzsYD7GQ8bvpHKmY/aZj+EwmVbFu/eHF2
         EElgMhh+E9t9LAoqB5kAWXtzRCHvpuY8rfwvwkzgbBPnqgailK/fwaNNmzKCbg8LW0Rc
         z9JF13JCvLdiBv/jn9hpA2lUerIiOqs19eBONtFekyFU6jZWSA/EpV3py/wL5wQ0drcm
         QLGURWSIZGCFHmWZt3LtXwVW7TW/9O9x0Amqnd8mi0eW1zufpc9fHsbUTivfx0u8LUug
         jkbYZHCYOl08uHz0ULeLhTbhGYZts8H9eSB1k79nyn1GonH50sGzKHBUR1Mm0B8dtMDV
         8p4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800985; x=1797405785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TQbNRdaRsizHOPOiZkMIK38mGSsYWIbrjZlkzh8jHM=;
        b=t3A7gR8bnZW9cwUrgbu+kBQw5yYVQ1EL2RNjCKw+zYNKQbSoE8fDF0s9uFIhJMFNH8
         u7MNe7s6e9Il5LnImdx9C3attntnyRHO3HjI7cMpDTte2R31d9f9CmRvGIZYdT5t1X1t
         XuzKyXlFZF3/H6KTtiVjBQk2XIkUcLFHqJzWdDXGXsT3iFQUenUnh1PlC6Dkuyy6SOic
         9Ae8CC0ywV8n0fflW+p+POKmtZXVI9LiiJxvXNe4Nmsh0CNXnwufdvFljoj2udv9ggOF
         2AN9pon2bP2a+NCqxNA4ydfYzT15l2zd6UmIzzEmR5KK39H6/vbkqc8muFicT72BONYU
         1Ddg==
X-Forwarded-Encrypted: i=1; AL+hErF/Ka3ARZbcfoBzYRp0eUGx8B80uTldr9roSsE9BGn7nqt03XVEk0hRgfdBrB2jwxDOhJV1vrwCUFztLco=@vger.kernel.org
X-Gm-Message-State: APuU4Z82iSlRFGNYes/nBJsAC7HNNnbg195mclHRmLWkIMlHBYGJnYY8
	UN33eoRciVqCTr8ITW3BZQJI3+HMwdzbH5rMLF1AGu0d4RiHNT7PEBqn
X-Gm-Gg: AZFdTZeOhTG00w4ra6bE6ttRq/BCU/HUgKuRRrhiXxEYGEK4MYkoZ+63aE/FJOF6rFp
	Gwnt4NeQ48SVxi5iXKwhACBntNVfJecBs2JOX1ZTGCXmNr1oOBtaI2e8gdabsyA9ezk6TwEaAmv
	6D2JQQfSWDblBEJIB5InhafNOKDcatI4Z+CEES0pHhTovpLgwwXBrVJdfE5SgwFBawRG5gDLIMF
	NzZaq9rjFlJXt+e3uB6usSpD4fRY4ORmZDY98vrCKpgs0jIXwRN8jGoDpoXdGrSgV4b4t0nzPdW
	fqkza4RAsD07RwlmVcc1w9bEHsapskwKcEAHudLE+3ZThjM1WLcfxE+sR8A5dejj4znUR4asB9R
	1W0lHrDhq9dLbBJu52kfNfjWbfaTFOhoP4eEumiXlpPgkynMtqDNp6LCOa5Ke7h2tjjBnvlTYUH
	wEqxT9a51hk1GawE85MFnHYA72gi1XTXZfhA6//ra0ks3tSdQsnGDyIcC5p4RmWvzn0Vzt/XhUE
	Rze8OCEF640wzdqzLm3PS1i4kqpyVV7Fw8L1Ap0I19pJH6nL+ZXT2KmmBdP6axybuGU1M/kVS7C
	oUm2Or+GQoP3L2DYcXwYBkpcLz9gy2B61P/xsijvKWcZSPxuepqtwr2rAq154cywyKxXTRHa+++
	+U528B7BWZt7InX65rFW63lE2BKqRfwWZHA==
X-Received: by 2002:a05:6a20:ba84:b0:41c:6206:c84a with SMTP id adf61e73a8af0-41c6206f0c7mr1121768637.21.1796800984750;
        Tue, 08 Dec 2026 23:23:04 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.190])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm877118a12.25.2026.12.08.23.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:23:04 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v3 0/2] kconfig: randconfig: fix 32-bit KCONFIG_SEED replay and add validation
Date: Wed,  9 Dec 2026 07:22:49 +0000
Message-ID: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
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

This v3 series addresses review feedback from Julian Braha on v2:

1. Patch 1/2 is a minimal bugfix switching strtol() to strtoull() so
   32-bit hosts stop clamping seeds >= 0x80000000 to LONG_MAX
   (0x7FFFFFFF).
2. Patch 2/2 adds malformed-format warnings, KCONFIG_WERROR enforcement,
   clock-seed fallback for negative, unparseable, and ERANGE inputs,
   backward-compatible trailing whitespace and non-negative modulo 2^32
   preservation when KCONFIG_WERROR is unset, and regression tests under
   scripts/kconfig/tests/randconfig_seed/.

Changes in v3:
- Patch 1/2 is unchanged from v2 (added Julian's Tested-by and
  Reviewed-by tags).
- Documented why `erange` is cached in patch 2/2: `erange` captures
  `errno == ERANGE` right after `strtoull()` because `fprintf(stderr, ...)`
  in the warning branch can overwrite `errno` (for example with `EBADF`
  when `stderr` is closed) before the second `if` checks `errno != ERANGE`.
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

