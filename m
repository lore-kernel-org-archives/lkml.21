Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106277;
	b=LMXmDYdU+Zr7Qoqq8H1GvKnGOkT8F4dfmYtUM98gGN7jdc5t1oRuXVL1HrJ+RGWA0ncQ
	 o04ws8p2Lnbdyc9GsJq/fxXclQnZd+s/AAfw8wxzetXJf0z9K1zqe87X6MZPNecxq9C5L
	 GXaMQ4sclzQgUZEBSWDexs7KHK50iZFkqk2QaOrnEgFG7gpF0XLQFyq3rCZMT4Wn1HJmD
	 G5oN8Sv+8GRQya7iwsZTg/euNo7+0/gj5WZUpJtD+MyHwbIQTloQge0e93mJWt9zytwtU
	 frS82u4gjpxrYgpP1M2BvYML2ViBGIRnXTBfiBvceENmp15+2zzExaKXePGpPKHAJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zUi1eKiEqEifH2awJNjjotwySuGzqb+to6ghR22ctqA=;
	b=bwmmA4q7lsVAJaJkQHIJcndmK64C7fUXKZbyS94iFWZl43sBLhqxr02rPU0/TKuVsSJV
	 q5+DY/1FbEvNeVqTbNCAqZVd0v12TA3qxnVKMHoE/d1obZ6EOkbhpegR51T3a8j2bVO6j
	 x1MMwE4dDnF8CTqULgHes3LDqVxEh+1DmLBlHodrqysCfj283EfGUzlmyddXrePRziexp
	 yzvTcY7lYe6U8C5EpZn5k7W2dVpB51B1FoeIzPcfHolWhPoNaBHhpnhMDeUZ5QTJsLJy+
	 kdkP/f1Fp+ZUWHpgPQ7iSJn9GCmfJIOuWWJzVh+jQ3rMYrGvt5d+VCj4b7BrJR2tZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4WCleW;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29216606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29216606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4WCleW
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so5104494b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106276; x=1796711076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUi1eKiEqEifH2awJNjjotwySuGzqb+to6ghR22ctqA=;
        b=Hm4WCleWRtDJvDlZAeGb7xI9wCMdEEC96ZdbU20Anylg8m4+DypV5DSchU+K02CNxj
         /iJFXelJd4UZPPWkKsS+YzPKqOMXozjGgpzgTptiaIoA/z6hITs3bs66VCIxDUMzYAL8
         NAuD9UOrybpIp98OQ0qsSXIOBCiYNEYQvNtcJ2TwbeD1ibxtoKOY/YNldusfE/S6nhIW
         Ayee3Qs/fzQXf+rlxdmB80yQnAAjxWWpJeW6GvbP11sPGVNNk4jN1Zu82mEWMTIv65yb
         9lg+UOEd1lWzlN9DwsoWs6LUKuemPek7TasHkALUYdYRdtB7wvsC+akue7imc099d53V
         NTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106276; x=1796711076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUi1eKiEqEifH2awJNjjotwySuGzqb+to6ghR22ctqA=;
        b=l7fzIa8Sr6nW2Ss19xdbAhXfvqxnpriLYIdss0ZOFQQI2l0ZNsyDd+epIgsRNEXUv8
         pZOwahAA03eemmDHBCwsRyCh5KVkS2JJ2j5vbaRT0a4wNRCU9fuKCEEWbmDEjjCfNRsg
         rMo4yO933fT2M5NpK4uJ1gLyTxuXMWQ/sxObqkIuAmDSse+8pCV5DvfbHrq0cMdPJVW5
         KsT0P0Ov0HSU+X60JNgKcB+HSfdHdfeYa+KQl7JxZxJn+8N1jqRPGB1Jv4Q5dQ1NuQKC
         Y/dIiq5M8rfmuAqrV4TeJkPEMVHsKLfbiXu+9oAO08KJDCHt9xkbzzv+oQRrgqgg6q3Y
         13dg==
X-Forwarded-Encrypted: i=1; AL+hErHN7rTDzTvZ1JO7YZSjNd9dlfM4Ne2U7R8VJSWu0I1inqjIjHl6W4NGIERwalsMMsJapZvqpxNXz/GcfAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VZbYeFCXPqgDLsBDVd1LrM4CXMZIArGwxnYbLiMGgRweN1k8k
	8bCAQrXie1N0u2vibQvfAj2fZq36teyjsSfOuBu6cQt5neE232Sj1rE9
X-Gm-Gg: AZFdTZeGlkqOCy77Jt9UjSAl8cH5taNWWvfnTSVQZNpcUQ1opxANx/RW54Ffj6oT4Zq
	Tn6P7CuIi96CuAQewZ+0FxOaLeD0AoeAswDLnF7ZNbZdUkcnb2fdy0RtCfpVMzDHrMQ1D/DqEKT
	c3dR1FJvihRF9ZiMlQsRhXw8CHrP6VW79wtul7pp5lMFXoemX5LWFu4DkbIUooiViOtVBoR0rth
	ZnO83O7SJpE+GJkfE93+oV0IhSsSQwhLktcuzq6wsBPr0qp37Luroj28gCCf0Ug7TjmPpuclPAT
	AzTQ8gkBy7NZE5szFfxbNWFZ8Ya/QCm/U2ct26ToQQmVNildEgJbgE93uQkth0l7cqhYPkjB6e5
	BQp4ZpLxc03XQNMz9LYnklskoKceFji2aQyjk3pJhbp6p2vRx2ucVdPSAFzH+vMa/XPlqoD3vnM
	mX9UQbEjLRsKcKfLNaDtLOIkFkOVMlOFRfcBeYrskv+kMOvjNDf2Sx4pxBrLp3gD+I2F76soqIX
	ClFcYJyOFPPqwaQPVntmUSRKpCSoVUp3njBW7C9pz/2VxMX6YA4yvEql/5YjCNGPDMLT4e5fk8R
	OpsaJCvqcbS8mf/0+SO0X00/A+7cftKoH/oDe36RanTWHKzyNe0SgGKBDimCLxCYsWA5Acdh/7F
	3YM1EVXj+25S/Y04WwW4x2X/Ynewct3Dj0CA=
X-Received: by 2002:a05:6a00:94f4:b0:89f:c441:580a with SMTP id d2e1a72fcca58-8c87ca522a0mr34083080b3a.36.1796106276427;
        Mon, 30 Nov 2026 22:24:36 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm18719736b3a.54.2026.11.30.22.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:24:36 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v2 0/2] kconfig: randconfig: fix 32-bit KCONFIG_SEED replay and add validation
Date: Tue,  1 Dec 2026 06:22:08 +0000
Message-ID: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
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

This v2 series splits the KCONFIG_SEED fixes and validation into two
patches per review feedback from Julian Braha:

1. Patch 1/2 is a minimal bugfix switching strtol() to strtoull() so
   32-bit hosts stop clamping seeds >= 0x80000000 to LONG_MAX
   (0x7FFFFFFF).
2. Patch 2/2 adds malformed-format warnings, KCONFIG_WERROR enforcement,
   clock-seed fallback for negative, unparseable, and ERANGE inputs,
   backward-compatible trailing whitespace and non-negative modulo 2^32
   preservation when KCONFIG_WERROR is unset, and regression tests under
   scripts/kconfig/tests/randconfig_seed/.

Changes in v2:
- Split into a 2-patch series.
- Dropped 0b/0B binary prefix rejection and C23 notes.
- Dropped the (unsigned int) cast in `seed = val;`.
- Listed negative values in the malformed input bullet list in
  patch 2/2's commit message.
- Trimmed scripts/kconfig/tests/randconfig_seed/__init__.py from 222
  lines down to 112 lines.

Both patches pass `make testconfig` (34/34 after patch 1/2, 39/39 after
patch 2/2).

Priyanshu Singh (2):
  kconfig: randconfig: parse KCONFIG_SEED with strtoull()
  kconfig: randconfig: validate KCONFIG_SEED and add tests

 scripts/kconfig/conf.c                        |  33 +++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig |  44 +++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 112 ++++++++++++++++++
 3 files changed, 186 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

-- 
2.53.0
