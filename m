Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322623;
	b=IoLXD47JUahxQjKrl/veIzDoos1yPf5vG9nXIZeX/zCIx8buYGDe+6ISGo6KjW1o/NXw
	 T+gFYDZRmTIcl2Pn3c0rjXcZxNKvZj75xZFwUqUS1KEsZFHLTbZw4DBLlusF8pvFrFk33
	 tOz4UrBMVcyHE1a3bziimjNCpdfiGckG/7eOLUhsiPIbwY7htNiqUf1UD/WdBsDMiEuUy
	 NpPHEaFEHbjJwFSjiybNM9k+UqFJAjduF9FsWomWnsRmM3XoqhVkMoDX7ul4NA+JmIGVI
	 iQUPS+0yh5BgriZ2o4DZCYEmcKaymWuvANbYo8FnMQZ2Bl36/JrvcoJBim4QlpgmUGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
	b=NW0vVOIvsoZ/xgxdhPB/+vbGJMAUu9Wfy6E7yXy8e7IsRFXfsM28gkp4P8snvZOITbCZ
	 NXfqKp17IC9TDYN5gbLCUOxsUhHluJUaSD9rlQXNLpUPmkDuedW9nMF10FmvtJsxja5f/
	 guvC7pPSWTMMZqHTZ8O6hANOUxyDynSqaiX0Ij0NESvphRt/nzoXuJH8wEksFNFUgkIXB
	 /yKFEomCLC0NDQ3jmP7GSAW7zDpp6yS5gXLZ8C7AvNRzgOlUCbrwX9mN5N/DTPoodBfAF
	 k5tvCJ0p4g7n5rR5GQzvh2use7EzuBUu5Ikegsb+Bw3IQxtyzm1R0k1MKtuxFSu73sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzTHhTea;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC802606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC802606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzTHhTea
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67bee1f693bso104395d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322622; cv=none;
        d=google.com; s=arc-20260327;
        b=gh+h18H5jkz5lkeAceKdBgu08cYdwgeQ0ZTQm7i3JN5WuzqaFGStBxRetH+YV+1tkV
         8cqVL2m9p7e1Wik+6HqygZ1wnc80N8CoIYKL6TPdc/nd7q0+4tvK7nF3acVhtIfRlo49
         9mek0F+CqzJ7v//nb9KBZyMvj5dfxrpuEmcmB7vV3QQVdbDlyJtKXTnU/2ouJqhUSftd
         t87B2wvQPzs1sd1ws+fvAETu3GTRIe3SySIrp8zjwWFXbXkI5SuvxfIYqRcIk7zwSec4
         IDSPrXxDjRPeqLNJ+a6YFmlinOaGsqBzxf7f6hAIdYpEe81p/LOVMlEa3/60dPYpCQJM
         p0Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
        fh=2+JX6nQbYGCKTJSFusMX3oHf2V+6LbC89VtL7m6t2MI=;
        b=WdzycXJX69pc65qsYGPkmuKZxC7i8yMks1XoYiv/DdPHrpHXTZOxBSmP+8VsCL4tvl
         MUJgoa4OKngQ2ZQq4QOLnTMKEaOXWM3KR3zWfgXz8iS25FSFVKZ6/pfwSDdfKbE4r/GU
         yNGrc3Q2GMGSOfPvrvej5v/3+kJ/OkHPa0wrQ/is8SXnjeGn62RMpeDJiX7IfE44g+8l
         B1RY0Y47k4LiO5XxVNyWWrU+syxTFyYEN/Vtwl4v69zA2sbhUZM2/0wAA5Izp4CcTYQB
         RKhOdRS6H6T3UkY0HTR3LGBThqr7vTBNKY2I56RpjzQQ4rL89DcjavTBpXVqLOtwXE1n
         hCsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322622; x=1796927422; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
        b=dzTHhTealnixWaa/ocZEOgyWDe8pru9mmwxndCCPujTUMeuE8aUJ2UuUS/0v/dRUN+
         2IS81YAhC06ByzL9uv53QfQ79fyFlF/FC9CTrL9woWrLOG3vnxx7QH1Hlcd1Lqz1+Hj+
         BBomAKS+dm7malS9GNbURWAmH/VfZVWmtkuEIg/Al4Zi7VCLBzcEn5WRWH1N3W/vujZD
         z0OugTHhSiODzurIU3zWJyaUkUNUeIYDIWO36tTtCs2YWjzPUIA5dwpOZUEPELtHl1L/
         7FXVLQR2JSyAiyxtOeerM6G6tke3LQv9ettz0azhsk1MG1Q7mg0jVEsdH77gSPyqigan
         Q14w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322622; x=1796927422;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
        b=CAuoHtXNNUbPAs3+Q7GbfxibAijlfMPQ8/emoM3G4N8MYfajTK1CQl/EXtA5oqQtLk
         W0XG+SKH+RVUTM8kXm1GmuMxkzrOJWG1fRDvIOVbm2ShopzbNTPHFugjHnNc38DWDpyA
         EL+PRHgJnOBg01mBtvQxJcWnEeZFHGIzGFcXFqC7CgIz65UTgktGUezO6tcsNElrs4gq
         hMtRMPdc36R6NoDU48zPVOH+fx30zJGLZlLjqkGQY7SK5WfI/4zXFWKwd7D3rO4w/cpr
         znuT4099VX9juIuguB+P/+D4JYIBUEKahBFn5W0WTQpBpwyqOp2pvt4+u0nwHq5vNN+u
         cytA==
X-Forwarded-Encrypted: i=1; AL+hErGBrgnPeOcmlymbWWjRpoT6I9qCTWoX6yD6vcMKYNoWKNcKxF4K1191nL+eAF7i2IR5Hardnisxzwoddok=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uHXqJZfOq0cE4/GZr8N1Almd2uSJP9sLeSHnH9TgZC5Pq5yYn
	0RVhiLfyaA61bIHz+bqj4UFAyYTlytXI+mlhkw8mWBGJZYaSL76U/bP0jME998KStuEqLuKMp5x
	qNVCy5L/rUGinTkC7p87TmUXI37Nev6E=
X-Gm-Gg: AZFdTZcvKH6E+PasmoUoISFWJX/VpYCoCmUcu1yRwENIWAoh+OJgrwsp8vvaO1sV8rz
	oEoCL6Rk93QwWlrvZE9LBAdU6gnALtSvQyY0ZNn1/s22PCTBVFEIUtMkqykqPOW+I++zt4hwr4A
	B0D4wj7ukOnStAP5uBI5PMKeOz3+v0RE5/fi1j1Om2zywQrI7oKEej1ECtE8zOcdn4uJ7nmajWy
	gx4B3N5bfgb5KeY7hpsaCw7CnKcKwxDmxpaq53krnLfVFgUZsq0RTKCdVthzKBWmqfkvHerqOsU
	2tkuWXTBnwoktS27iQ7skLIc6+OOcClv0KO5ZITr8Sxx4mFS2ok8VYRpSDP6TqXdeTdsY6AgEvD
	hd0rz8PclQcU+Kfm6DIUjqDB/M1xQsjyegA==
X-Received: by 2002:a05:690e:80a:10b0:67d:99fc:2e48 with SMTP id
 956f58d0204a3-67df441fbccmr16874316d50.47.1796322621756; Thu, 03 Dec 2026
 10:30:21 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 10:30:21 -0800
From: MuXian Chen <a18165943161@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 10:30:21 -0800
X-Gm-Features: Aa3M54pzV3HpyYWBGv01ml_Ufz40FSqIMPHNfSUzHrGzntvtf37qiyMgijBR_48
Message-ID: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
Subject: [PATCH v4 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The block shares
that clock domain with the HDA controller on the same PCI segment, and
HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5529, which contains
the amd-s2idle reports for df4148a5a3cf with and without the commit on
this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only.  Patch 4 makes the probe decline
unlisted boards.  Patch 5 adds a read-only module parameter for boards
the list gets wrong; it can be dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v4:
 - rebased onto the ASoC for-next tree (7595ea9); the board list carries
   the entries added since v3, and the patches were compile-tested
   against that tree


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1028 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  897 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   30 +
 5 files changed, 939 insertions(+), 1019 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
