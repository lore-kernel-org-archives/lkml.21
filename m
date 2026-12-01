Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099647;
	b=qwTxUW2fO4Tbowa2lCRxRY/v3/qHV6NwzsVodYxMRcz6MyHP4QpwDwg+8XSRsMA+rRuN
	 g87riQ4hw+3FkdgriAPBAyrB9q5r00RRIyZWyOMvg9avFf9qvqq3A5r1ndJUNE5oBtErk
	 rZxNCnv0rCeGO2Rvv2wSgsvwBZ9zELaRm5D1XiA5N+Mh2QGL//TFxRLmb0Xy65md71RmY
	 KiMeLTSG8FnBaMRl1mBvCgmrWSMSi4nPe5N1d0dFh8ExYHaSnp2C3JWUsZwin8+NkbtaG
	 ZGl4yNJ7uLTeUZXdLuoErhZm1v8HHkwH+9WTUo6bbXNOtigH5UjES5Gc59Dqg63w6bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
	b=385ibncUdZpzqSi5x/B3UFC2atDC0RrN/10fRA8xocHluKAJaV9wtMGbKtIR22nW4UGY
	 TXY6t6xRURB+B1lbyIEF9ray2NGm+DXsprDdeF9Brxwj1kYWHeXlxft1q1uC7G10+kPQo
	 C+QkWPqZQawbz2/cWqBAFY620dedoFZ3lYGL4MfuqSZAEvAjvbVYdKQDwoxviGPNGEBuX
	 Gu+BTdWHWOkcibkILJXGyzj+UC/nOaGLrN02KnQTwnm3S70gXP9gCkDd3KHUfE4wSHkhQ
	 qqfkXbKXzsyXs04jDuYKRZwt8F+KrKUCZ0L720lkmT9im3PwW9bAC0+Tv4rTxka4laA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iblnHY6Z;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E641D606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E641D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iblnHY6Z
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso84523515ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099646; x=1796704446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
        b=iblnHY6ZkZZecezBwAwG8Ey5J/OAAFZXdmVVwEQxBeRufUtkC7Lcl3tTwE8PyPmtQp
         LtVAagyG/LB8jOIcUGtw4JhrHzkkiOHQDQLsGP6F/xnOYBM/sYaLMPsn7oYWzbN51O3i
         Uww3iXxF9WSxN3Vd/iawFIFaV88yPH/PJEwoT/s3TD5TobxvKeSbrO2RtvUmjiEMzsXy
         tXO9JDBrMK8qShEkfaPVaaSZYDHIL0OuLxBMGt2Jt2euwVcq4HCZtXIDzFdNl4E2YDIB
         lBoW8wg1mHgeYGG4Hyt9NP5qC75GIfnmm4JzKaEiyttsZSsr2d+yHVjGoAAYh8tVi/br
         QYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099646; x=1796704446;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
        b=BgNmh5qctTONiGCR+du6DA2KI+/Iv43HSBS4YxWCek/1Ynx9P9Nos5+q0WuiXy/8nj
         MxL4ah4nuL74c4fC+9fO0tIIW4WGY3Bwrx98mZcy/Jt65UTwjkfPL32wrBAksHSHiy7O
         0KDrMcZ3WDedAn2c+9BNKuXGQ0/jZ4Sp6tymfA+giPLY5nfLhkWiqrStLS+zQoFJTMAK
         J5wykxGYP1PYG0Nf7Zhvf5lzrkkXeCLPsJpEeirLk9AZwTid8lc1e2diwbcTi8KE9Po3
         +EZzaP7f1mi8uXKTQmOkqX9qfd6FvVp03rKSfAfUuN9vnU/bchwM6eFuSEwBfTV9i5Ey
         tG7Q==
X-Forwarded-Encrypted: i=1; AL+hErFH2XPbCPY7sgIpLZpDd9OsAxjilLBXh8PDEh/vHtV19rVeMkb/w9V2S8G2PYy5NFaMZndL3HpsP9JwJcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RLYvwS+c8UfYnF1wECijTDqjPTUQglbK1YOW1FjmHrG9RLcaM
	duy/2x8ABn+Rm4B66D+OjiyhoDuTl91+XYvAJALmh0d5PA7bR9WrrJiz
X-Gm-Gg: AZFdTZfF3m6XVXxVc7tNvUm/Qy/WS2cDCbGmQ2gIIDQAtIf9YAXhwITybIQ9EDGFGe8
	BG11j+wdURFM2Cgew3SyFql8SRcnEsfPWT1MZBJB0G7c0vwZOEJ1DfV2PhVqnpnPJzpGDF/T/ZW
	r+HqUfrZE7+RBqFFwzWsn3UqGhKAzgl+e8qTX+/AezBoNVCVf0DIhKKOgwxjCTPr1naWzUZ6Re0
	Rsk6DA9RLb8GpSjqM+0pAmCHT3ixRUtY421SGZumQJ7WA5xe8fOKWGm4/me5WcS9pW/e9i8LAMx
	0x9pNeGIFmwaewQXPL1qDGsVAcLPA/aslwssyrcKJZJ8Ilsi1Cx4c4uQ2Ek+8kBCc5ujDPMBDdp
	M6ICQ83Z+31XZDJl97fwqd96/+0gfoo+WEsM21NM6MYHLZSDeANCJ0EcjFoOyZLJNOTIxUW0p1A
	9JaT/QjvflfMWD85oG75YvWf1jlq+OOzw7h02z9hcfVjG8IuZLqCrg4RinZNbPh7gljj3Qadgs/
	B0jWb+nL95OoQWn65va2FBKoM6eDCHsPduhtVaEaODJPbH3AfuNuX8kfoZXTAu4je9khFam2jAf
	SaEd2vhqTyd2OWorsa8zo7+ar8bvXuFkRpCpsmdLWL59RX8ool7wFCyb1j8Df822UlJ0zPxkaog
	nu/sU5474Zdt2i9N1V+fBgMWr93pWWFnztEGxGaGrGw==
X-Received: by 2002:a17:903:1ce:b0:2dd:ad74:ac1d with SMTP id d9443c01a7336-2f03f1ea44bmr381944325ad.24.1796099646230;
        Mon, 30 Nov 2026 20:34:06 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm180000515ad.1.2026.11.30.20.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:34:05 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	hoegeun.kwon@samsung.com,
	human.hwang@samsung.com,
	dh09.lee@samsung.com,
	treding@nvidia.com,
	andrzej.hajda@intel.com,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 0/2] drm/panel: samsung-s6e3ha2: Convert to mipi_dsi_*_multi()
Date: Tue,  1 Dec 2026 12:33:55 +0800
Message-ID: <20261201043357.2064027-1-hungen3108@gmail.com>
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

This series converts the Samsung S6E3HA2 MIPI-DSI panel driver to the
mipi_dsi_*_multi() helpers and fixes an error-handling bug in
s6e3ha2_disable() beforehand:

- Patch 1 fixes s6e3ha2_disable() so that DCS command failures are logged
  and ignored rather than returning early and leaving panel->enabled set.
- Patch 2 converts the driver to mipi_dsi_*_multi(), removing the custom
  hidden-return macros and deprecated MIPI DSI helpers. Patch 2 is
  intended to be a functional no-op apart from error logging; see the
  patch notes for how the command sequences were verified.

Note: While converting s6e3ha2_enable(), I noticed that it calls
s6e3ha2_test_key_on_f0(), then calls the brightness update sequence
which ends with s6e3ha2_test_key_off_f0(). As a result, the subsequent
commands (s6e3ha2_aor_control() through s6e3ha2_test()) are sent after
the F0 test key has been locked, followed by a second
s6e3ha2_test_key_off_f0() call. I intentionally left this command
sequence unchanged to avoid altering existing hardware behavior without
access to the panel. Please let me know if this should be handled
differently.

Compile-tested on arm64 with W=1, building each patch individually; not
tested on hardware.

Hsieh Hung-En (2):
  drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
  drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions

 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 286 ++++++++----------
 1 file changed, 124 insertions(+), 162 deletions(-)


base-commit: 5de4885dae61a0e1708402e1fbf8f9d600ef1f4f
-- 
2.43.0

