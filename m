Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911918;
	b=pfjZkV+k5440xBZzBxr6WflzM+Vx3toU0AscbySpeEvJo1QY+/Y2937m1OgRcVYnWawU
	 nvF+kvgf3dyo57vwFaEWv401fs1yAI9paNX4yLHOCBfSzi7fOtVq0GhB8xnuVEjHJXBOj
	 bJKFNB837qQxpavL+rz8AAI18PbW+dNaHmNuWh4KjK5y3ix0x1LmJsoqG1ffudvuzGYxA
	 Oum12q3cT8AHQVIULI55/LGV1LbUKLYaKrRB4gfR1bXM8NSQPGrZG4I5iRmDQFuKvg0wY
	 iizEMAUNZXI5xBjwU/OZKDkkzzOUn9TAEB0JzVXTGssPZXEeex35sxLEerhbxeiZldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
	b=SQt/A66qsYMiCD1iIxOczXDn/24qNvmQpusYq+kNXd6EyymR1s5gRIgDMkZTI9dSebW1
	 KhPDfY1uerOwVg5T7sYPJdj/bR1yjf+UD5BKz/q3mWmZdOgfrYDkGvryD7ev+YRQTzNRE
	 iOLdopVaABZHHIukoPHVi8Lr/dsvUSKoknL64NF4IxKYFEnBw/QNAmS28rLBwSDW6irp+
	 uh+xgFiBa8hd5bcCXA17IVAZ1wc6wYeVd91MTtmwzbKO2mNQxuiga8JuYL77m2jrdcZCv
	 75ukaT3Ys27Scb4hjAQ8PmzB+88yGxw+o21BKxIbBWJ6SjoYIw5kHVoYk590FAEz3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgN4Cqel;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912F8606A321
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912F8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgN4Cqel
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so56747675e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911916; x=1796516716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
        b=mgN4CqelNhl83ZzB3Ngw2p9Hq4acPq0frIxP0pKcsuLh/RI9MAAI3oHVpjpYGfD1Y3
         kPbJ5BgJbTF8o374Fzr4JDTiMXJ352r6UqckQ6uAYGm2NdvaLWzdPSQtSgP25gGJuhSE
         13dGEziwwA7NYQe3O5m2S6cEcZ1tXi5GuhXDnY9RKoHAaxyPXIL/H2w+av1kdZQqdn0i
         zkTMcznx4aC8SYG2JUROGDhuqb2Lz0pC8upFy+stmtlVmeY8AW3OjGBdQn0Hw/LETQ84
         BxYltkI27/tDNV1JgIHHD6MY9H6UZHlOgcdE9UUGuIfz7/qrFfFTLX+FFET8W2QZamk7
         NWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911916; x=1796516716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
        b=qxSYhrYiPc3wqU0V0fB9entTH5b3KepvuyPg5/sHDHCnc6dML7Ths8Bnl6+cRxS9DP
         OMxvEA6DpZMZ5zfIbVmFobNqWEzYN2PEG0K+FajtR2tQ6nRDsKPxtEgnPq/LmKwNGCqW
         8/ipYm0vT8aToR5asTq8bDT3H8eP/PIyxZWGoiWBDoFkuXhfwSLUWkIf7rhf5wPLtaTu
         MA0Io1vDZ3nXtSLVj1W8YgLVJSGzktEXMGqGPurFwtg8cGVHQtuZZ/dGzRACusTYVzFS
         DGdO2jshrI2qO7UywxqRlRCVhHDWgFj1gKT2vTsNeh8hD0QpDQdZOocwBdM3y4ByK4P5
         yClA==
X-Forwarded-Encrypted: i=1; AL+hErHgmmSDwNzvFbYIHzkRAnPYjyS1HkFxmbtmrIKObMUXyxsml51fOZS09FPE0s7HXqKz/wGqPyMbbPN3zOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H7YLOa6UAR48L1AtLxmY+W7sEullRRjkeA5zqo649sp+r7/+z
	sJfYNA7mwofGeZTX45W4GELxz4Y+2uKcBpDvD1ca5humjVRE1W0Qo0j5AoIAtUcMb238cg==
X-Gm-Gg: AZFdTZdHgB6DLNyM16h1sHVc/YBa93F3K9x5mjEOtevF+vKGhmq1wDxCWwsQp9Ityw7
	W4Z/EHvtZhGF/Zvbw8hRF/sh+kR3Qtyu4+uvPorTpQ4bUyXxKF7DorXCcC0TuvF3RVWq4GGhg/Q
	PggSedLf85jkjMhm/N2Gz7zs+gGqUA5aOsRZKy+BAfUT9Gxzvr88ZRiJRGUSJAsDjINI5pKRWn1
	7ElHFIFD+Ao/MdmCRqC33KHBRft5nKeXB5MwHrTyjOO9kLBfZqeGKLxewnlckulb1C3iP+B5lnq
	CAgtYUx2hYo5ECS/GrTlKnDzaLYVBqkgzRzsMLDcu/kurrTLGWqT0VRE6sFyc4EjMZYCFnjObu5
	o/inDqEzl7uQDLFt1xRhXB50ofez+aUCzbA9o0uDlghnwqFeXS581e0utm2p6Mq6lAXj5w8VcFE
	AsxFQpyMYTPzR+v5UDlbEbwq5Kj9RipSxYPA+n+03LinNbbdJvYEmDdTgOEQwlImckerO4iyYG/
	1SCl6amEoEEcdLnV+aSG7BSACR7srjnO8R97/Wi76ZTJfyJ72ztm4Ksl+oFAX/Gm+X7gMrjsAif
	QBlOn/dzCNcv432eiZCrAUK3YtKdvzk/nOHoRqhTSANqQG0GwY5VwyPl0Dk+HTr1YX0Sz/KmXVE
	=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr589799025e9.3.1795911915875;
        Sat, 28 Nov 2026 16:25:15 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:25:14 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/3] drm/panel: s6e88a0-ams452ef01: prepare_prev_first, disable, and backlight support
Date: Sun, 29 Nov 2026 03:25:09 +0300
Message-ID: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

This series brings up proper power sequencing, glitch-free blanking, and
AMOLED backlight control ("smart dimming") for the Samsung AMS452EF01
panel with S6E88A0 controller (used on Samsung Galaxy A3 2015 / MSM8916):

- Patch 1 sets prepare_prev_first = true so the DSI host is powered on
  before prepare() sends DCS init commands and reads MTP calibration.
- Patch 2 moves MIPI_DCS_SET_DISPLAY_OFF + 35 ms delay into a .disable
  callback so the panel blanks while the video stream is still active,
  avoiding ~160 ms of noise/stripes on screen blank.
- Patch 3 adds full 62-level smart-dimming backlight support (MTP
  calibration read on first prepare, revA/revC gamma generation, AOR and
  ELVSS tables, HS DCS updates) and adds `depends on
  BACKLIGHT_CLASS_DEVICE` in Kconfig.

Note: on MSM8916, smooth video-mode backlight updates also benefit from
the independent drm/msm/dsi patch skipping dsi_wait4video_eng_busy()
when BLOCK_DMA_WITHIN_FRAME is set:
https://lore.kernel.org/linux-arm-msm/20261129000502.983904-1-vlwwwwww@gmail.com/
(no compile-time or API dependency between the two series).

Tested on Samsung Galaxy A3 (SM-A300F, rev C panel).

Vladimir Bely (3):
  drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
  drm/panel: s6e88a0-ams452ef01: move display off to disable callback
  drm/panel: s6e88a0-ams452ef01: add backlight support

 drivers/gpu/drm/panel/Kconfig                 |   1 +
 .../panel/panel-samsung-s6e88a0-ams452ef01.c  | 830 +++++++++++++++++-
 2 files changed, 829 insertions(+), 2 deletions(-)


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.43.0

