Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897383;
	b=gEz471mJNqd70O+V7UGGlHdFCVY4Blxq7yJRSBdyvNV6ecZfVVLyhFdKTEIvrMhYg8U9
	 B8dcdYMeqXEHlqTweh++aTsdNd7VS7bu7FPVaR6RpejUUkEkF3IJc18N+K5kU1xxYm+us
	 UjWsV1BvgwX+8zV9NSUILqf0vYLcPyXePtlXRab93dmNPovIOwltWrIoFTzIDOaB9GvcJ
	 UTy9GhFlKJm38RTqkrh/z6Y+7PvKWPGkz9vYsbhamVeyoW2CRtqWysMb1h0YDWjCkAjXo
	 X+fMs4pruNx+ydVEatvWGnJS8STF43Kcq4bGuWUrGNJvZzH8Lwm2cmchazr8cB+B3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RGUhl/oHBjExcYGgdb65uGHiptjj9soTe3rMOrSTp+g=;
	b=ofWP/s5ffEyi286lzMyubotmiVmFJWiHNCwu7UOsgD0KbbKiF+ccu511NflhWYz9xknB
	 45Q3Dy6iytAZXY9RVkU+mbV2zvbi1gbPaEPO4Bc2UkkDWy5TMo/AbFRPJUSLO9sMBrPaB
	 Hlw96WBlEAwjUgi348GBWX2UkpGdaMDlP/IhQtmFzZtgmHrqZHBCU4winanIOKEMcKDPv
	 kf3JXfKtK67VkeRjB7WdMUlvFQ5l8fwqYnupSq3ea7HuTPqsl4ajM5e5nQfSMYdUEuoMj
	 X5wR209NfQgNRkraIqmIBn/kasnMZoqQniePHlzxvpEOE4C/VnPMwARow0PQdtws/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t3mgKen/";
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CB0606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CB0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3mgKen/
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6df5e315bd1so304159eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897382; x=1798502182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGUhl/oHBjExcYGgdb65uGHiptjj9soTe3rMOrSTp+g=;
        b=t3mgKen/Ag+xdpPLF5Zd7dxFDwT3AzQT8JICxCjbPEHsuH5CkKR0HsUFEOJniwJELK
         ZSMIFMDj5silR3Y2ceBMf9Giiai4xo0i13rvMIS6sBQ2Gv2JR0dy2O2daxiqjO53e5Yt
         N9bhegNup5J2SmgJRYfOb0k3GLegXkzriQdQU2+w6Ji5FSqVlnytyimn+nf733QDpRXo
         rYVxVjqFUM2W64gHm+dE9bkrv+aAbkWrXQp7+/aODQCou0Xw4/jm0Ti8ZfF86sEYy4Dm
         Tlos28TpY0sierp+OD1d6woYpsrj0+gtIOV+fU1K++6s3f1f6MEcH8maKupz4GN0G5EQ
         N/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897382; x=1798502182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGUhl/oHBjExcYGgdb65uGHiptjj9soTe3rMOrSTp+g=;
        b=avNVzpTMwHNrma16fmFukYrJRf7zou3cT96qJiiUoP3Klt6nGPVSI64A3LJDE4jrFY
         cm6Xb5p1y4AmDSsJKCZTrC15cTFQJSJ37wzQhuJJDHUrmnAxEefUgi4OJXARZKTWVHwl
         R/V+Z6gRGyXczsLs3nOzKXjXwbklfvWAgD+w7nIKltDw2DvdGYSOX0RZgZqBFEXAu7/2
         q1mDRcz8Fgj1ZC146UnrhZWJbdLwHMiUokUk24hgLrnqkIrhi3EbOMnbx2MY0L4iV4Is
         eIHub51dBxBUMQEh/2VKg5IwlxAO/MWPZXusxl1p0uZJa9w7NREjKu1Jl3kN0+2Mka4W
         L1hA==
X-Forwarded-Encrypted: i=1; AL+hErF3ciBPvG1Pmfb46H8PSOeAYZvYqMyXSev+UHXOS6UrAiNjL44TA6IqgNphcOYHTjzeQbdhyY6GL+d5XSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwjzaOcoEkaMfpQi9VuZoMcZAclEFtb8y95aCXoP/lNndX1yJb
	cJt9WrTz+ZTZQ2Lbq1B4Jt2IcAN8n9fVfxhJQzcu3sQ3kZKBJwwcdrd8
X-Gm-Gg: AZFdTZeZmow+cHEZ15Gotni6wjsKni8ELq4ZJntQL5bRgfqqAQXvXJGiTfC1kqqEVAo
	BPmsZ3zP3d6PHVDfSmZH3REOO/iXsWbma2JnH7QiCVmnRST5RWTY93eOGvedBE/TbGDup1xkVLF
	VrZmSTpMMckZYve2E5XZ8cwVsoKlEiXqZ03QDOjQKv4bsQILIWHxUUoTt7Ny8/ICPVCq/iLT125
	BzuMxsedeWI9GK+Cvvl0Ceu6wMnxAEzxtVScVfWhma+ehVxpmkDyoVtLCK4OesCUDlUQVSdT7cS
	wEI0clF3PGZsNkTNHw0SvtYW8HC4U6A1w8iHUZlVdPVmyvQwM1BGkxKixSm0TIpjr6IN/IS3scc
	mgC2JjJFJk27UD8M7gm98phaIwOVKNyMCky77LRSZgeL9jGpSHx2UQOPrzUvAJrssNYb2HHN7hG
	xeCEzcERq5RqWNqZZLcPaAsTYdrEpe74aN6rr1JmEaQeTV5fXNj9msW0qeyOCVmONZ4xJ2LGhje
	Kw+gtt1XqVMiY3vwVuosPTZ9Dg8Qz0RzVnbsxVPT5z2lrOYwZiHFlnQDWxef/0fToU2dnQ9sZ/W
	Io14mYat959YDducvNId21WWrgpdLFFHRA8e8jnPwflZoTrcYeGh84fkqWnOIsv8gQYnt+gawCV
	C0eGoHJkBnCXlAeFHYzZjuSB3McsSJhYgxwzrAU0=
X-Received: by 2002:a05:6820:55da:20b0:6f3:61a3:9b46 with SMTP id 006d021491bc7-73ac8266bd7mr205229eaf.75.1797897381738;
        Mon, 21 Dec 2026 15:56:21 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73788b39dd2sm2227304eaf.11.2026.12.21.15.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:21 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Colin Foster <colin.foster@in-advantage.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: ocelot-serdes: Fail probe when the parent has no hsio regmap
Date: Mon, 21 Dec 2026 23:56:18 +0000
Message-ID: <20261221235618.1020782-1-bailuyao1997@gmail.com>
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

When the SerDes block is not behind a syscon (VSC7512 controlled over
SPI), serdes_probe() falls back to dev_get_regmap() on the parent
device. dev_get_regmap() returns NULL, not an ERR_PTR, when the parent
has no regmap of that name, but the result is only checked with
IS_ERR(). The probe then succeeds with ctrl->regs == NULL and registers
the PHY provider, and the first phy_set_mode() that selects a mux
setting on one of the SerDes PHYs dereferences the NULL regmap in
regmap_update_bits().

The parent MFD driver creates the "hsio" regmap in
ocelot_core_try_add_regmap() and does not check the result, so a
failure there leaves the parent without it.

Fail the probe with -ENODEV and a message when the fallback finds no
regmap.

This was found with an experimental script that looks for IS_ERR()
checks on the result of functions that return NULL on failure. We wrote
it for a research project that turns review feedback on earlier kernel
patches into search rules. The hit was then checked by an AI code review
agent, and I confirmed it by reading the code.

I have no VSC7512. I tested in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c
with a test module that adds two "mscc,ocelot-serdes" platform devices
(matched by name) with the "hsio" register resource, one under a parent
that has a regmap named "hsio" with registers in memory and one under a
parent that has none. It then does what a port does with its SerDes: it
takes the PHY for <0 SERDES1G(0)> from the driver's xlate function,
called directly because the guest has no device tree, and calls
phy_set_mode_ext(PHY_MODE_ETHERNET, PHY_INTERFACE_MODE_SGMII). Without
this patch both devices probe, and the call on the second one oopses:

  BUG: kernel NULL pointer dereference, address: 0000000000000090
  RIP: 0010:regmap_update_bits_base+0x20/0xa0
   serdes_set_mode+0x86/0x590 [phy_ocelot_serdes]
   phy_set_mode_ext+0x4b/0x80

With this patch the second probe fails with "error -ENODEV: no hsio
regmap on the parent", and the first device probes and takes the mode
call as before. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 672faa7bbf60 ("phy: phy-ocelot-serdes: add ability to be used in a non-syscon configuration")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/phy/mscc/phy-ocelot-serdes.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

drivers/mfd/ocelot-core.c is not changed by this patch: it still goes
on when the regmap cannot be created, and the SerDes driver now refuses
to probe in that case.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/phy/mscc/phy-ocelot-serdes.c b/drivers/phy/mscc/phy-ocelot-serdes.c
index 36bb5468158a..41a8bd04a9f4 100644
--- a/drivers/phy/mscc/phy-ocelot-serdes.c
+++ b/drivers/phy/mscc/phy-ocelot-serdes.c
@@ -507,9 +507,14 @@ static int serdes_probe(struct platform_device *pdev)
 	if (IS_ERR(ctrl->regs)) {
 		/* Fall back to using IORESOURCE_REG, if possible */
 		res = platform_get_resource(pdev, IORESOURCE_REG, 0);
-		if (res)
+		if (res) {
 			ctrl->regs = dev_get_regmap(ctrl->dev->parent,
 						    res->name);
+			if (!ctrl->regs)
+				return dev_err_probe(&pdev->dev, -ENODEV,
+						     "no %s regmap on the parent\n",
+						     res->name);
+		}
 	}
 
 	if (IS_ERR(ctrl->regs))

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

