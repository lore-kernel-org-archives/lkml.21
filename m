Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274620;
	b=PzyR/bLLV2mHOOWEsmpgABs1auHeD8t+ulhMuD9EFrsYyFE3lM5V+FxpY2zj41qJwBtV
	 sNh3A1p3fiJJoG3ziZ/6gGuBjYiuI5GY6AqwI4oWfO1glqNRsWI0Lxie50b1i+tZHA+nF
	 YDTspYK7fDGyvw5NWeevQ9uSzmbbcm4f30wmzFRgDb1iEqnonYlsFKmSkI3cpqkOZcj0o
	 WAtRQRPhi25u+Oppbt9ibF5O3oIflRAMR0/eL5UFQ1cf9MX0wEc9vrpv32h6qhv1VC0a3
	 ZPzl7dmzJzrABoXUInpa6tye2HmpxRSKHlQr2yoXzzVhlgVo1BJU4raP3KsGd0nJrxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1VVxEBQquIn6p1LzzzlPh6STQuHrHup52pH13VBztf4=;
	b=i+AGS9Be4ryCsS5P1Z9M/sddwf07MjL1i+CzK3SgkGmMdizCEz4OPDI/i4pMGUAaFqFJ
	 N24bP+CM5oeKz5Ay1/LtcDoMMC3xa8CZXORULvko2VmVDvYmbZ7r2G21c0a9azNXH8rbY
	 We0UXE/21L8bqyzH8cZA4zFluFWC+V6709xiwCIX/fWZGSF5PWCVhfRBwbc9ZIscqPKTj
	 /DhGVChj7SabSQdK0yShd+RcUWgQtvEQD7YqeXySc99/BTlOkNifRLHhKSOsFwB5TulyQ
	 09q77HcaYTiNXH7O+YgcmEfeNNIyag1QWnMbkNBRszTG+vzkx7mDRz14AmNYgYp812A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBmwQ085;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DDA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DDA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBmwQ085
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5605058b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274619; x=1796879419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1VVxEBQquIn6p1LzzzlPh6STQuHrHup52pH13VBztf4=;
        b=yBmwQ085DYR1Kzc4gdkV/2vyDxr7lyPJuJaUGNjTdEF7IaHPIcLLF/yxlAOWnMldlh
         b4oRQZcnXLG53YMYpsfBKSvAByZl7Rkl0c5uPflmsy4DlWoH9WOPjUGt5Y739PMZ823e
         FFI9LASuqAqltZauzimvU9KdqXkzcQV1DfEckHG8MlpkSzvtFOgnaHWmAL+W8QMbtYF3
         +VnunyCewUg06uoAOa5gF4mWKOmV6R98wdLSvrw+XDwgtsvjH+E+8t38es419gXYokYN
         GtdRnnnmSQn/E1uWbjY96lTmnQgM0q6TbpoqWh/5xnI3SE/LmtolvYHP8R8IpUzDg9mU
         yqxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274619; x=1796879419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1VVxEBQquIn6p1LzzzlPh6STQuHrHup52pH13VBztf4=;
        b=spDMg49cC9KgcSXvcbMG6JzyiKhouqfSniCJGqlGfTiqKQSWj8vmLj8VedPQHR5Sc9
         QiBCbD8wGncLnXN0txXJyjdeqid0khSOMaGySK5dLG1msQq6p9wV4Uj5q7/zBNmRTzlq
         7QakWtD/D4PyPb43uwLuH+TnTzYIDWqlDGTg2vkPO7TE3YGLdxVYhTKyCMh64gtTkJK+
         hYUwhfxRc11rvj83BEeWzGAiMLbPZ1pnGs/7NIuKvmfzkmX2qjks8jEM+uI4nuGOQbHq
         Nf6vR95ehbfUJfFJ+RpxQjlfAcO0gwww82X9XiPTXfEJ4bSvR98UfdGhVaiW/HR2t+bt
         tJBQ==
X-Forwarded-Encrypted: i=1; AL+hErEUOmFfF9B9WwqCmwsfE73z2QThJObZrrH589zS3yimGUb3LYj3ReMe2G0yQfCbwhKUNIWqazqOZldghZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bexgIO+R5nH29WzV8Ig3v8QZsG+ADmfLomUnlWH2NJ2JovYAv
	oFlFRHTkfEEnsR105OTGDJWUsaqODRvuKeDYqRJCLoszBocdOMD0NAp6
X-Gm-Gg: AZFdTZfoM37o/0IwHiEkBUUCHfSIAhGC691Us+JElnrGuvGo2o1RHErnkL+slRdIdKp
	7xpnBjvOvGeb9gCZHt0JF625ctcrrW+0E1ztHIoYZYjon4czloSUb4lyav9mFhsAn2j3am4FUlt
	Fo5RoPdxMO7hfhuJVkN3/lbDeU7LLre9BW0+EV6Ug+KvF8/hgD4kA2mcAianL+5KBMKusNILsJ5
	xovSzaOjsF6ZFM4Yi4TgVfUVL8lbJsEFZjF8AhiJnK8a6aYYUNdvRpl0fyg1FVWNp86dPderjqx
	KKfMVovOoZEfh2BI9DGuKwrhGAsyMjRjkQapNUlwuK94NVbal6u3ZvoD5eKS1dMOOxMIvmy/4Yz
	zXLztLk+jZib1baaDoe215yUsgx15cwCaNf6rvG7sJHDUpcJ/YvTM0pDDpVdH2Nvlce00ZZVAGQ
	kAEASxBq95Immhfw1VvKrCa3nvtpLm5ad1kPx4aT2+yUxewKE2Duz5WvGczujO4mflc4rtO1jjn
	3ay6MBOcbDcjC9eLCcpaLFc+oR3cWG0QEtoWSpDw3XsWoEhjU7vs35iaLcaqazqCk0v+KsWNzGJ
	aC6+xmQ+tw6wqHJtqTPyeeigZgnGFqLOahd8aVa4Z6pLJbUNtmkH+n1DGkKl7RXwxOmuvdUMl+s
	ORZ1Z8eR8OLFUiHO3CVtzbVa9hD21uACuRrk7P2kfdQ==
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8c87c6712dcmr40082261b3a.28.1796274619195;
        Wed, 02 Dec 2026 21:10:19 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:10:18 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org,
	akoskovich@pm.me,
	luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 0/3] drm/panel: Convert nt37705 and rm69220 prepare() to _multi()
Date: Thu,  3 Dec 2026 13:10:08 +0800
Message-ID: <20261203051011.447841-1-hungen3108@gmail.com>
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

Both the Novatek NT37705 and Raydium RM69220 panel drivers already use
the mipi_dsi_*_multi() helpers in their *_on() and *_off() routines,
but still use the non-_multi DSC helpers in prepare(). This series
fixes a prepare() error cleanup bug in NT37705 and finishes converting
the remaining prepare() DSC setup sequence in both drivers:

- Patch 1 fixes nt37705_prepare() so that failures in
  mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode()
  assert reset_gpio and disable the regulators instead of leaking
  their enable counts.
- Patch 2 converts the DSC setup sequence in nt37705_prepare() to
  mipi_dsi_picture_parameter_set_multi(),
  mipi_dsi_compression_mode_multi(), and mipi_dsi_msleep().
- Patch 3 applies the same conversion to raydium_rm69220_prepare().

The existing *_on() helpers already use their own
mipi_dsi_multi_context and are left untouched to keep the diffs
minimal.

Compile-tested on arm64 with W=1, building each patch individually;
not tested on hardware.

Hsieh Hung-En (3):
  drm/panel: novatek-nt37705: Fix prepare error cleanup
  drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
  drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()

 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 29 +++++++++----------
 drivers/gpu/drm/panel/panel-raydium-rm69220.c | 18 ++++--------
 2 files changed, 19 insertions(+), 28 deletions(-)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

