Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812865;
	b=vyl+2aOg/2lwKH9pihxiVrkks+ObGVEJENPZ85Krd1cr6WYLalnNMRtq0wkCBZJZ2JJs
	 SUSTbBFA4+U6Qem0EY1I367tAq3sBk/MBPpO/MAIOQsBLYuywK8p4n0MWS8UKl7yeBOXk
	 sANeaFWPRhb9iTRh/FlOztf0+JKR937MXx4MMUI2UEUu0uJFoFZTjszxA1QP9cV0p78CN
	 EqHBbMEjuPRYOKKIXcA9XmEsTFdFUcLxweDO9GHaMU0HnP+gG/JMnctZ50zDVlxI1hLXR
	 4vNnGll+3IZhRxtArSMxSiWRBcsUTTFge7Ia3HWJ3Vx7Ts2LQhqgjDRGtX/6FC82cyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
	b=fNQQTfF8RBpL2CENbe2TGwV46IoEgRFSFSNzSIfN2iKeJytHm6JyuV20ieYQhgMYCEPW
	 lgM/Als2F6GtWlUhI8E21retThOtAG3pyozCD3ZL/QD3pCIGRe0bCv/HCu2AEH72hnc96
	 zpL+MT3A5dxytaAxb2HXZpQxXHfSftFr6pwxHDWQp7Egxx8JaFaubds7fauaOzJjx3B56
	 uy4CInX6VS8lsGysBMU+PkER+dBB0MysalclwFNiHpj1lNiraOj9NwEj66jwdPCSQrKNV
	 vcDdODyIA/OIAYEfyvTrP8wBOZ9IxAdYczZ7z1bqYroGvaR0NEzfTQpsLpGHsUjTDBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEzPHw6S;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DB4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEzPHw6S
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5df1f13so637384c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812864; x=1797417664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=GEzPHw6SrC+l6RU9Po8E4UNG2dacqF/Y1nygqoswMAOjrr1eGO1iOwwGR5WB+Bwn1F
         hNGybfryXZaRIZvNazgAxrwIomu1bbCnAf0bddpb5qTcICaPmKzgWsgqvqfFZmDb8zTj
         fL2dpFvpPnnbBb68IVgdXi3ILqtS2jY9diuiHF2BKKeg1ajVPBJzVmnmAv5cSJ5Mzo+I
         xhuvoyinZWosT5jJQtniCHqb2xNNkMkJ8RgbJ8XVuJpdwob0XEekv8H24hkBHUZAwFvZ
         RWO42/RWV1zLFk4Y17V3qrIJmRU88B7KX5CxTI3AkFbGTH+aNFRteJZqZalx7k4UKesO
         NtXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812864; x=1797417664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=d37YUd6LQxChPGf6a255L3XYu1DJS31XgJBjfZPAdt2VuraqlblX2FbbmmyisyWief
         Q/ng63T4bnL9DSUXNI6Ma/lBJLyQ1larQCI97jXkFdDxkWbhs6X01mEBDqVAoDBTXwuG
         BRCI5lCIZyhaFXtWmjH9Mno+Xvp5u8DGKGAdituQeXryxad6hsBf+e7Jr1yb1gFf6aif
         s1/PhwfeiAaApZ1s0tKU8Y8RyqgTcJFYsAg5vFODd+cownWqZen+O380zXc1FRqQtNJD
         SZP4JZR2z3cAKl5w/EKyOQ5QDJmq8vbIwu2KrLuH7BLKL+L+KJ0sTEBJb6qz823acj5x
         N0IQ==
X-Forwarded-Encrypted: i=1; AL+hErHUVQuwyGPITpQ+wg1SoX0IyPOEPR0INIE2HZH3ZJoxcjK/JK5I00Y5IJg/vHP81g+Gxtzf1GhhIWtSaYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Oi/lU7tHuQuoPh2illcBPJ5W4zyQTcBTkNp0S4iuKmBaZqQVq
	FHHJJNOoaQ81cVC2gF0c0rS/CjBR/O4nCrBmNIDvq7c42mFYfKmiiVVD
X-Gm-Gg: AZFdTZcqjV1ielBSihpzMoYdHI2qwkutdWrDto92OjFbejUp4P0o81SU5SDpAK+a32A
	H4LlZGksTy8sSTLwx11hDm4efqO+Vw6RvEh5T+Vu+88EA5vZWPwuA55QftRo5giHhSQgdNsqh11
	bJeexYJLZzJJKpvOo6ANNJp0A8hTre4LwMpJU7h5qUgndH9XHYOJl5O0U9yeQh01pBzSyZx1HFi
	a9pXZXKI3EI9Zn0n6wLoIFXvquKeOSqSDiMR8aOrUhW4IrwvOdlUlr1DZpVffK0ZNgxwyYCVUD9
	WPW8r7ZCPTCU80NqzIOJD0gkCZfiybfghkix+g34LBL6OmoFziPk+1Y5Te/QOC6RTR/sBYXvodT
	59WqD7xQOplQg84QXprjn9twmzAqVMSgZE7+Qn/z5MyJwwZ35KcejDF/Jf4iMOyvXTjxRMcivbG
	4SUgdBTGHlOz4PtbXf1bkEoDv0aw4Shk/sIAIUBQ0CIkxn4esPeCbqHgwXEj94CJRyJk7CE72Il
	PSFz30wKPTdji/B+LFNPkMFpPBd5BrTQQTK7ASnh/WqRFd/OM751WnKEPJYvnCZaycWhQs5ixGN
	KikiThi/4hVba8gL5wq1yGPWxV4wOE8tYeNxf5fFAkm7UTAtOkNpfdCC+5M8wz8rvzClU8Y3cP9
	PM6zHHuoVLl5m/TC9Cp7BVwDvePYOCfcc7sQyBpDi7ZNQOVs=
X-Received: by 2002:a05:701a:cc84:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5fe84d2b8mr1632112c88.22.1796812864008;
        Wed, 09 Dec 2026 02:41:04 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:03 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Wed,  9 Dec 2026 07:40:22 -0300
Message-ID: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible while retaining the D1 fallback.
Patch 3 enables that clock for PHY0 from phy_init to phy_exit.
Patch 2 is unchanged from v2.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix. It is not the v2 series as posted. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, and local PHY tuning. With the required "bus" clock removed
from the test DT, the PHY probe failed with -ENOENT, as expected. The
USB1 EHCI and OHCI controllers stayed in devices_deferred because
their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. Alastair's proposed A733 USB DTSI also
needs the D1 fallback in its compatible to pass validation against
the revised binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v3:
- Require the third "bus" clock for A733 in the binding.
- Keep the SIDDQ patch unchanged.
- Add PHY0-specific OTG bus clock management.

v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
