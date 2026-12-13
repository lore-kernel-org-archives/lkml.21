Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196846;
	b=YbIXQHs+VJKI9ZAZOgOMD/B1DIZVNWMrpSSB++oqZo9HiFAiIph+LfySb5HRMux/3lWX
	 LxlDA6HslTQY3uYdj0d+H8+g2O1dwPgUM086ekHERnxFsFW6rnP2niSv1II9yK4dl3qW4
	 Xp9xz+mqU2uAjW5qGR+L8yFQyLe5cmLgJ+PdtC6p/kjIMgDWtYMUPNz66k5U+spm9oId5
	 73iAF/PrLsEPiAQavAa3kOX3KRLpp+uSr7pVPow07JoTqqYDMGHvwe5m7tP1kcaqeQ8it
	 eBUg+2RUgzHFCl6E84CQXcTLMnvqHIo3GrtHdBqcmT81iAUmgiuYIQaVNAkHiL4LM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
	b=R7WRs4AiGDf719uYEBefgmF6kBZsgHtN54IIDingQUI86rEeaMG1QHulQpmDw2Y42Rgm
	 wdCRPKuNWm+9ot5OwLBxeIttN5qYGJNH6zR7z/C3WgSFs0LWgOi2W87qnE7mX4aNu1kQv
	 DNvbBbVYcdP3ja0FycISEXZlF+X9aN8943yHYgRO3sIjnV7h3flQqQ5+4VZa6WBWttg9h
	 5aypv+mEstIaZTDZ+lkhDC4VRSVe9M9GbV44Ni4lMWs26PDBNy0uUFuNTsTW0WjPEaDHd
	 +HiVT13URnalyfd4iaAhmMHvJWaGNlMEdTWsLLhRq/T28GV7VNjX4OFgEWLXqtcz52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RE42BBQk;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E373606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RE42BBQk
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so459297766b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196844; x=1797801644; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
        b=RE42BBQkqM1k0cwndb+lxmm1+w1PkGKF19ue4uJD+NL8YG5clS09NsW8hs/LkqAFms
         zVAzk8bWP91h98355QjSK4Ipmwy57ymowg8hPtIkzyQEWHjOnH/qGijzybSHtOsuzgqF
         wMyC5BinwvuGRYdVWG2l4r7frFcpkUJwEFJTVKHorgU80X2ILH04qzX3YcOmtoxqbY8F
         2tL7ht+9GSN8ubyqqsN1wnaIz6ARj4CgNpNnCrvFr+kAgujXoVOWkQ/onYxQ56LVJDA/
         wXKCKfXnTBOgDd7vEf2JEqsD65pOaovlMyR1fDj+zK0tGRccSXNUaO9P2aHDVPXXTcRv
         AxKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196845; x=1797801645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
        b=rdhOQrYgyFIwvPZFoTsUlvaVqkBFIOXR9sXWMGAjIIOLI8Wc5yFI1FcbHILhTfcIBa
         EC/4Kigr+vjkEnbZtatSYjGCOWNxNLJLfAkj3KRWlXjVLV8NpH9Dl5WOPWjY3TNfvMUH
         Ft6odedlqbEwexqLns3rSn4jHP9hKnXDNyvaz68zykTOSa4fgAx3MFxv0TEbalozeIRS
         DJpfK2W9ssTquXiTWN7WWhb9ogXDyG33fj7R16GrvOnaLv2zEsOw+RZfUTIO6vbVairE
         pBQcALmPnML67qDcssdDwSHzuqA8D3kQb0GAA4jZoytjrQvUvoLBcK+EKkEjJPtlKma3
         YQwA==
X-Forwarded-Encrypted: i=1; AL+hErG+JUPC+mGMjGJlplx3W1Vv3u10tK8frSpjYJYuVDXUOD/23n7iw93um0jYxINAEfaXRDNp4QuG9sUktbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjUWLDK40oLtuIS579eUXsCDWJ4wmvOStDNBWIJhfPV98xpGTl
	cWOTD03uQ2oMZAuF1eIkXz6+lUkYDpmKlX5BnwiwcYRimDazlOM9wW4Y
X-Gm-Gg: AZFdTZc+0CLav2LRthv+s5GkJXVBp2RN3RJ/bET9JnAtvhSetCWvqx7e3Nk5Buroz9I
	wIoQaBzGaR/zfymprthAZEHdsIYFG7OlE0xed/Ib3/FCkFnT/U/fVd8JNabVP6k8zxcFfUh2Yil
	NvWVk2EVu24SEtLz8hY6P6cZKNtKYrH1xB7g0cSuiO6yo5FYgdUYht5MULIh1MMj4sRa57Zh19q
	kWNN+tdx2nVig+68BcRcwXrdQgymCWf7Cc5ku6XwSPOaKpmwZ7jlPi2xc4nukjNpILhTXrbilPH
	fXRA+wVPD/LQ7jAPQFoJr+AJ5FKiCUWV2JKAmfNAFF8BhGe2Qh3gbhnUpKpd34AnAuXZbXc/d/5
	kdmEqlP9Xs8cjNrat5IDMbrZD66HGlnI1+KY/7UJiZZ5ivPvJqVe1FBgGIdqn/SHXUh9ozIXkAW
	ZzYXuMtQ7g+2doiMiFhZ8e3MAAazH6hF0eWhKHSvP3tkWz6crsdaOhsP/r0wnzExDf8ANehqybO
	qMfZ8BnoG7FH/ydRPyztIyiPB50vSags8GeOo2wuoSouEpkB6Uo4lasJIhZilZbaq0jxbKTy+Wf
	xUI1Q71AFh9VMaTDxkqp5Fw7Txe/nENryA==
X-Received: by 2002:a17:907:1611:b0:c55:8df1:4045 with SMTP id a640c23a62f3a-c55eddfd289mr285507866b.39.1797196844338;
        Sun, 13 Dec 2026 13:20:44 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:20:42 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v6 0/2] drm/panel: Add Novatek NT36525 (Samsung Galaxy
 XCover5)
Date: Mon, 14 Dec 2026 00:20:38 +0300
Message-Id: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw6DIBREf8WwLoYLothV/6NxgXoVGh8NoGlj/
 Pf6SBqXJ5k5Mwvx6Cx6co8W4nC23o7DBuktIpXRQ4vU1hsTzngKwHM6BJFKLmmSgMjKDBTTJdn
 Sb4eN/RymZ3Gyn8oXVmGv74nGjT0NxqG+GhlAAozFeaYgURRo0LXtzOS3N4+217aLq7Hf+8b6M
 LrvcXWW+87p4Ez+X82SMqoq0bAMUQiAi6JY1/UH/SoFD/AAAAA=
X-Change-ID: 20261129-nt36525-44137b7180ab
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a driver for DSI panels built around the Novatek NT36525 display
controller, and describe the first such panel in the bindings: the
720x1480 video mode panel of the Samsung Galaxy XCover5 (SM-G525F,
Exynos850), made by CSOT. The board DTS of this phone is not in mainline
yet.

Three points need a maintainer's decision. I will rename or move
whatever you prefer:

- Compatible "samsung,xcover5-csot-nt36525" with the fallback
  "novatek,nt36525". I do not know the CSOT part number: Samsung's kernel
  only has the vendor "CSO" and the model "CSO_5_31_inch". I read "CSO"
  as CSOT.
  The module label was not read (that needs disassembly of the phone),
  and no part number is available from Samsung's kernel (only "CSO" /
  "CSO_5_31_inch"), the vendor firmware, or market listings, so the
  compatible keeps samsung,xcover5-csot-nt36525.
  The name follows xiaomi,elish-csot-nt36523 in novatek,nt36523.yaml.
- The panel is added to novatek,nt36672a.yaml and not to
  novatek,nt36536.yaml, which I named in my reply to the v4 review.
  nt36536.yaml uses panel-common-dual.yaml, which requires port or ports.
  nt36672a.yaml is single link and has the same three supplies.
- port is not required for this panel: it has no OF graph connection, it
  is only a child node of the DSI host. I read "Drop port" as "do not
  require it"; the property is still allowed through panel-common.yaml.
  port stays required for the existing NT36672A panel so that its schema
  does not change. If you meant to drop the requirement for both panels,
  I will remove the if.

Michael, the driver is now built around per-panel data, so the Moto G10
DJN NT36525B panel can be a second entry. DCS backlight and your reset
timing are left to your patch because I cannot test them here.

v6 is sent with b4 as a new thread, as asked.

Tested on one Samsung Galaxy XCover5 (SM-G525F, Exynos850) with this exact
code: the driver probes and the DSI panel is brought up. The vddio, vddpos
and vddneg supplies resolve to the board's regulators (1.8 V, and the
+/-5.9 V LCD bias) with no dummy-regulator fallback and are enabled on
power-on, the DSI connector reports connected, a backlight device
registers, and the display pipeline enables and scans out without error.
The Moto G10 NT36525B path is untested (no hardware).

An AI coding assistant (Claude Code) helped convert the vendor init
sequence and draft these patches.
I reviewed and tested them on the device.

Changes in v6:
- driver: on the power-off and prepare() error paths, assert reset before
  disabling vddio (previously vddio could be dropped up to 30 ms before
  reset was asserted)
- driver: use mipi_dsi_usleep_range() for the short 1 ms init delays
  instead of mipi_dsi_msleep(1)
- binding: unchanged from v5, carries Krzysztof Kozlowski's Reviewed-by
- Link to v5: https://patch.msgid.link/20261205-nt36525-v5-0-8c3f07ee3311@gmail.com

Changes in v5:
- binding: no new file, the panel is added to novatek,nt36672a.yaml
- binding: compatible renamed to samsung,xcover5-csot-nt36525
- binding: supplies are vddio, vddpos, vddneg; port is not required
- driver: per-panel data selected by the compatible
- driver: devm_drm_panel_add() and devm_mipi_dsi_attach(), no remove()
- driver: include <linux/of.h>, drop <video/mipi_display.h>
- driver: generic Kconfig text and comments, MAINTAINERS entry
- shorter commit messages
- Link to v4: https://patch.msgid.link/20261120114100.978148-1-tadilhusrev@gmail.com

---
Adil Hüsrev Tepe (2):
      dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel
      drm/panel: Add Novatek NT36525 panel driver

 .../bindings/display/panel/novatek,nt36672a.yaml   |  70 ++-
 MAINTAINERS                                        |   7 +
 drivers/gpu/drm/panel/Kconfig                      |  13 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt36525.c      | 514 +++++++++++++++++++++
 5 files changed, 587 insertions(+), 18 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261129-nt36525-44137b7180ab

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

