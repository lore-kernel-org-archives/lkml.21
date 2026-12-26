Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277705;
	b=pNfNP572s6C5MVoyC0p2ZY/JcoZLAufjKT/RKMtPLnyu2iBHAuhn1qjYv9ugbj6LKfdF
	 PnlCjSQPSOggas46/cxhUxXz0jpJfHZONn1C7zOtkk7M3rDhQU13eenXIzij824w53xYD
	 YSZ92Trm6OxpctAZfxcXxy2kGcpQiRhhJqHaVY1p6cYw+tlLh50r3NITHLuukqXCD/dMr
	 2SotfsVzHFGDO8+rrsFR009O7bTrzYUl6GvhvTijr9yc7nEoFerkF1jcVZfPFiGK14YWL
	 K9nd9mhinYkO1zEnSXIt0l+OnuJJk1zDj7+hBqwHczdl/30t9G59ZkZn67z9A0SqXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
	b=tia6W/4vW/bfBCGOHp3mhQkL0+yzYkSo0PUsmZ7m+ZATB7k6FBjOeHTDM3iu+TPGtbNj
	 TUQYB8/Z/yJdWPneDGguACKykKOYLddfcGeNLRqbjPes54KE7egQ1sfYa9wlqEdtZltM7
	 NPmMP835PxDNVjv6LbkhZZrdj6w2OkTI+hQqny537HUSMZ5tGdjyt9jrv2HD3fFtM+VTM
	 Y43bqoe2vY6/BTMbxn0E18x8PPgr0tpFd8+uWS+ILHMncs4+rz9YaFBYUGl/Hs37ljw/V
	 +XBwnZ8AyuPBNllbsRstTCoxaCFT1eygEqlVjUkH/PwS3O6t1TePVnfdTcp98OQVZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C96B606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C96B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56bf0629c1so691168266b.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277703; x=1798882503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=ExfDW5ycSCkpnRikmFE4AU/1uw2XrRotcrQKhSkcQhFVAUcPNDVGD4OT2SuKF7+OSK
         VSZAIy2+37UKsICl9lXQmEtGJf+eQ5jEGjLke6IfJ8kTlqzqtMLAZG7wxm7bTo8vDjvz
         sJajJmGzLDttlOLFwPKH/w1yTpcZdNtkIT+Rze71wxV0jw/cGyWk9VrnNiFZB0orckvx
         jL1b8wzZ5p6Tno0owGjuOIom22nGPzc42iml/0DzENkyKbb3s1pIR8jQkoWKoLTIAYO/
         oK/ksKwYP38gFqkIxzk60p3K+wDCD6Gh8RbELAYDfpHIftqU9s3Bf2G1OeaskVgIUjLX
         fPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277703; x=1798882503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=G9Z/KIm0eMr2NUBMxHdBj+Atur9/NE6zE3+kQ6nMo+bhWWyIhqAeERuK5u62UzouFC
         iLgntggvxMUUfpWhkKNezuQ1YY4fLcHP307TNJFgDOaHYl7C8kfj/ooq8GMBhUcLmrS1
         Q1/7PnaA0ohlZxNCy8/WCICt6+W0oSpL0+XuF9I71tSf78jOtn+JqekQ41ck7TBDc0io
         3s0CHIgPE21JVNK7XtEFQEOLesVK3HTZYjP96ZfOB4uMrpfu/yYez6OUgi7AnYBLU4e9
         /8zdWu9mcY1y8hiwKoYi4wx/1YNGUAAtyoq2xaT5BVwHyBuuuVHFpnuhAwGdwqL5DFrx
         nPBw==
X-Forwarded-Encrypted: i=1; AL+hErEkYvZszQSPl4XR2vxR/lo0+vJGZ++f7F2uK5zp8nVZ5iyioRBk9nYppX/12Z/ciFz9KW3wBDjeZQvd8Og=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvn6wmMXSa+dS81ZFvXuUkiNXldlSoCWP7XCLox4oSynGVyZEL
	thdrnxzt9DNaLNAm3Tsq2g/vJyoJFxkcEPuegluk8Q16N+5rkIxgvglBPE0z2VAAjao=
X-Gm-Gg: AZFdTZcVTWQbIAKaHIRTE/EHusLb9XNR+lBFNaW3/Q3R/t9fvRshKDDYkv04NUSgLBm
	FJAepFFkqv36m/CsQ1qI2OqXzRWuMvM7Hdc+1dF7u/9VJVg3N6IyPAD7pHB4Yv1Ic88bgCAyh0Z
	9Pj/Tv7fOVw4zolOp/c8uJ9Q6CU8kvYSM3n9x9+/a3dqAk+52mvttLLdHzilZpYiANqatzVElv0
	+C3xsZatgHTC+uQLr0ofTrW5VZ8x9/DUaS6hjx8zmvaYDpriZVN/R2LijnXHMyvtjblaCkrfsSF
	H7Kgwx0KVWAQRf0mTwqBdYVWLJhtmQZmueEKdHXZPCM+R3rc/h6v6eebJX3i8FlgpDX+9qIRFaf
	Cszp/ynoQ1o1jz5udPx1N4Y4t9EFOVKinpXrcRIaCiC3kik4w7iJub5gbZcGV+yeb/F5/Yqvhrx
	/wNzpkjVWRMZ2NlZi1DwldCHLvtzqHvikfHrXrIGc5C1DaZZejXSMOQ5QvtUQ9lY7pCxM3hikAV
	b39WOWmrVk/bLLWE1aX5jVd2/SFoeilye6w3cyVhW14Rc1GfsORy7RevOK2aPwjRE4cMugbSvoc
	wj7J4kH6FguCUafeVQVTHScWjvuU2wMpwwGXXClx2ywmKg==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr888886666b.12.1798277703262;
        Sat, 26 Dec 2026 01:35:03 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:02 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] arm64: dts: qcom: sm6125: Add TSENS die temperature sensing
Date: Sat, 26 Dec 2026 12:34:57 +0300
Message-ID: <20261226093459.3957913-1-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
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

SM6125 has a TSENS v2 controller, but its device tree describes no
on-die temperature sensors. Add the SoC compatible and expose 15
thermal zones using the existing qcom,tsens-v2 driver support.

This is a standalone series. I previously sent both v2 patches inline
in a reply to the v1 cover letter. Please use this series instead.

The CPU4-CPU7 cooling maps need a registered CPU cooling device to
throttle the CPUs. Temperature reporting does not depend on Majid
Hajiheidari's separate cpufreq-hw and idle series [1].

Earlier tests on a Xiaomi Mi A3 added 15 die temperature readings.
At idle they ranged from 37.7 to 39.6 degrees C. The highest reading
during a 660-second GPU workload was 52.2 degrees C. These tests did
not exercise throttling or critical trips.

For v3, dt_binding_check passed for qcom-tsens.yaml. All four SM6125
DTBs (laurel-sprout, ginkgo, willow and Sony pdx201) built with W=1
and CHECK_DTBS=y with no new diagnostics. I also checked the sensor
IDs and cooling maps in all four DTBs both with this series alone
and with [1] applied first using a three-way merge. I have not booted
this revision.

An OpenAI coding assistant recovered the posted v2, compared the
sensor map with the downstream tree, prepared the standalone series
and messages from the review discussion, and ran the host checks.

Changes in v3:
- Rebase on mainline and send each patch as a separate mail.
- Sort the zones by name, move the vendor property after the common
  properties and separate the L2 cache nodes from the CPU properties.
  No changes to sensor IDs, trips or cooling maps.
- Cite the downstream sensor map and clarify the test coverage.

Changes in v2:
- Use 4 KiB register ranges and move the mapping explanation to the
  commit message, as requested by Konrad Dybcio.
- Add cooling cells to all CPUs and passive maps for CPUs 4-7.
- Keep Krzysztof Kozlowski's Acked-by for the unchanged binding.
  Drop Abel Vesa's Reviewed-by for the reworked DTS patch.

v2: https://lore.kernel.org/r/a3f071d3-6082-47a1-bb00-9d8e72fa3cdd@mswin.me/
v1: https://lore.kernel.org/r/20260821030325.1823829-1-admin@mswin.me/
[1] https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Roman Linev (2):
  dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
  arm64: dts: qcom: sm6125: Add TSENS and thermal zones

 .../bindings/thermal/qcom-tsens.yaml          |   1 +
 arch/arm64/boot/dts/qcom/sm6125.dtsi         | 338 ++++++++++++++++++
 2 files changed, 339 insertions(+)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
