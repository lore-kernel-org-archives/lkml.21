Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540146;
	b=nO/3heDNIMS8DSZRM2r+l1TCDPIVVlfE+iF/3atMXpja51MrLxlZupbgkSWldU3PLLrj
	 QihMeQN6MEPm3pDwhUulxLFP9xzbMBD3KmDH0ThGOrhWc+pMdDqLadZqwBFVY3AgMOhEm
	 HqVdTJ/UBzKionlDF4RsYt5eMr38vj3sZ50oWZLrB5MFavQdIUHUX8wPp2ubx91uhu4bD
	 rfzSiRsrQENPJu+15uEG/C9YeqzL/nhniyru5jyqBsVq4NQU42Fo00AjS3vkEinWgxfel
	 85I2izwpl3ZCwLK8++vOUAadNl4xAYNGueNlzwMTm/bksELIXCMRPx/tMmSrxjBpHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
	b=dUDxZO490hGQXPKm/BFd9oO5Fn9wTGXRq5dPBwRilvUQQyxvXROEwwt/CHkBD41fJ/AM
	 H26wqXkhLKyiuyLZwURS4Gp6SafGgsBndEE1a3d2oRY+dZW0GX8iBG1Jhh9QZ6g26rYTV
	 GfmRA6k0ZV/KXCtocVKvHMTAsRpD42GD4JZvSJdLVOjOy5m2b5qtNRvNGjVMFGTwU90Tb
	 TeIUEuKV7ErY3UYXs7mcuVZBjtIwKUDV2hFgFIY9DWJW+3i0xgDw0wfPmEyqx5ciAC0/G
	 L9oA/NnTSV7FHOfuZUWBqXsYmYz9kBScMihAFPurq0KqAAjtujS0V7iRyLzz4Rdv+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DmVwm/9H";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C7D606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C7D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmVwm/9H
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c3441515fso132531485a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540145; x=1798144945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=DmVwm/9H48yK8JVwLG4Q/B2cZ/HgPgEwlbTVSoX1HARU8jMQ9WmKd2afCfYF+5Vl6O
         c3H/qNnqTq8YIdFcHvQ27v6rWTSoF/DUsgGMZsOlIV8qIoW512jb7MrbO5wG9e5Pl0cr
         tt4YWaxX9h8JSb75O41i+wQGQE2FiTNmrVa5BPCLKseiEWsUiWHvsUh9h5m44OsEpKvS
         SJTQYUDxf9oqNhN+rPZsVNIIMICYYJkUIafwigzB9Zw2ZswGHS/DeHUeMCgOAfBIuk2u
         K5DBf9ZVIbdAMzIr5MDtOwuwGIsuSowuK8UPscXvoLzVDQGoIAi7dWA6v3WunJVsuuyP
         pGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540145; x=1798144945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=iZaSMYB6LWukvfSjjMshVJrbtvcByF9AoYyHaevNpVnaCm3nKgLpwg2iR6WsGOVDnN
         m5naXRvEeOemXg82yM+OohM6atE3jaHLuIhWQc+749I8g0zkYJGehe68/17IYKN4qX9h
         37KdSDFlAjxodzboKDO0T4fv1dHRBI/8CyyPyncIAWD4eJgsZc3cqKigHqLTDFPeUz7j
         X2Z77Ypa2+/FasaBrwUsnv7/zh0buUHvW6CT/bZUPKlUJJ9QnGuPpw0zSpm/M+ATCgkz
         0ZGnDYCFOf+B6q+t2FSE838iRQi7a7PLEsijWpc4zH0Mh1z5A3TuYYqss1sJ5qZGb7Ko
         0Feg==
X-Forwarded-Encrypted: i=1; AL+hErHS8UZtxJnzgxM/y6zsucy6J2LJW1fJi/ps5N2XFTpImSh9rRhAis18+HgNM0Y4R4eMLjv213RVw0WYen8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3yUd3VO2YqT4EGCpNTWyzbYvppO4MbZSFyovLC45dPL2obWNX
	UNFkCj/uh4fbcf5cScbtQgUTvMG7CpVQ6EFdzxtbAfQH49JRO6wZH45o
X-Gm-Gg: AZFdTZcQHgMkE6i5cl9xKyNHIxSMDmj/8ty5qbeZ0kWU/bxzh9jt44bS/Se8G2almOy
	ZIl30jDlK3mF1dZpHuxktcNML1oAOoQ+p06GvoFbZDWmCINC7NSVmwGGZhyLxytVuIZ2mtiD/IG
	fikwva+onEXWwzk6anFKefWYBsH+K0WPoIRM3J0igCXrNEFGfaEkZox7gOkZ3ztM2lNf/3dhRcw
	yVbfEct6qQ5N8QmoVEAXBMxgQZirjmMl385tNQHtm3AOYEHbLF+MufYNaA2KW+lN8QIA+89dryP
	eneKfw8ZS+ppEU3pwNf2Uxzm049rqH/5X1fKiVg/NCPj49FP/dW0NrB+/qga2o3Xfmx6HmgiIfs
	rMz+e1oRKAs81tipeKSxUHfdGOSTYCblZUV+BHxyBm0RrVz+Ed+dc88FpHBk+THrwPh4ktjtWw0
	Ls/thxVHYkHWom6XQVyiwtzHFWpSZyw+O38S8ZTCKr087B8UXNrUOHrYT/Fr3AOqgfbTlYcQiw/
	0oaMPyJy9cRshbLZWX+v/IU2YN1qMeihtAcTrsD1BKi2j/oYwjw26GTyfyOnss2iaZ/CZzOSMEu
	LPOyStWsLAjfhVFgNwuiaTu/VFHW7kaU0Ok6PaUVA4Vyx1mn8APnulHG5lFaGN4sNEc7pj3ezqa
	yWTmBAQN6a9e4KDuiJmiZcE9+mxffKZV1brcqgfgQ6awZpEN2Z1mLzVYUjq8BNfDvndSAmSWJox
	Q2e9zeYYrQpW03nKk2yeDqLhj8KIVYokMXBvX50o6/dfT34XVxeWaia0prwSaQfsA1/UBib56fm
	fKsbtCrzV8ma/HjD0oMABNAM8pB/ibBq131WZc6xCUNSopJ7+bRD2+KnIw+9OCNFQ==
X-Received: by 2002:a05:620a:178b:b0:94a:7620:2bad with SMTP id af79cd13be357-94f11ffed89mr536687485a.15.1797540145161;
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:24 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] clk: qcom: gdsc: Unwind power domains when registration fails
Date: Thu, 17 Dec 2026 15:42:21 -0500
Message-ID: <20261217204223.54227-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

gdsc_register() leaves its power domains registered with genpd when a later
step fails. v1 removed them by hand. As Konrad suggested, add
devm_pm_genpd_init() and use that instead.

Patch 2 depends on patch 1. With Ulf's ack, both could go through the qcom
clk tree.

The failure paths were tested in QEMU with KASAN and lockdep, using fake
registers and injected errors: 32 of 52 cases fail without this series, all
pass with it. On an ASUS Zenbook A16 (Glymur, next-20261211 based tree),
boot and one s2idle cycle show no new warnings, and unbinding evacc-glymur
and av1ecc-glymur removes their power domains.

Two existing issues showed up in testing and are not addressed here:
- Unbinding evacc-glymur prints "unable to remove subdomain
  eva_cc_mvs0c_gdsc", as gdsc_unregister() tries to unlink it before its
  own subdomain. The domain is still removed.
- Initializing the same genpd again after removing it triggers a KASAN
  double-free of the device name.

Changes in v2:
- Add devm_pm_genpd_init() and use it in gdsc.c instead of removing the
  domains by hand (Konrad)
- Rebase on next-20261214
- Link to v1: https://lore.kernel.org/r/20261110173354.41274-1-jesse.casco@gmail.com

Jesse Casco (2):
  pmdomain: core: Add devm_pm_genpd_init()
  clk: qcom: gdsc: Use devm_pm_genpd_init()

 drivers/clk/qcom/gdsc.c   | 27 ++++++++++-----------------
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 3 files changed, 50 insertions(+), 17 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.56.0

