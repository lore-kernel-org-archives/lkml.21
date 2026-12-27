Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411627;
	b=AEsjir5BMSc7qE/6ncBWoe6ofbEuZupEKTPbsAhgjBlhGwcxdabg3QjfAen/XWD21y+R
	 uRiPxVg5NSPEkQbH7QkRjNF6iCuG5fwNF+TCQKX15i5XEhEuXdAZBtas+IYhSkPez+WHJ
	 wqJQtrqNYyrpoRGE58/Tb2+8WTU1Syzp5M0YLpOhV0prxzfgl/Df+bPSYUKgK/1CI6TAO
	 sw1SIr5zE5Y9Gwp21HJMyVeItfk3Nw0nQXPxAoTsu5kFdugZw5760jBeUriABoxndnVq5
	 7vhrb0vRx/jwzR6B19gVOtN2oq2Hcm1hzMhw2dJfkJ3QYlD0+1LTaBUCm5ygjgaYsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
	b=DXbrhVd6xHdtQ5Fb91g/lqEPwlZX8Bhjujei4Ods1bbshe0jsjHT6KOmCJHzeaN3AS+T
	 SWdIZGLufSX//d2K5VkuKMyXxEYv/TgLNudGNCw27TqcqaQ3BK71aNukHS8PXNwsS9Vvq
	 5zd6X1dfWQ3ib2DGD/dgpr0Widxqm3GlYQ78vNYjeOFGjLHA7eroTVAfds/ODF7zMrLqa
	 of/Db54om+BTkPgcu77/f3/kdqCjpysqvlZBorMM05RXLcXC/UG7GGH/1WVUATRceFaAC
	 QFGBtj2O2SY6lLYlt44PrbePuRFLxSRNcP+tZimTOzyqQl82tG2NRVxbjMP/Bj0rZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oYUX3yZ/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E12606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E12606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYUX3yZ/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so44623655e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411625; x=1799016425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
        b=oYUX3yZ/UIt18Dp8Z0pDUaugXFXte/Wjk4XrjFKXLntPZaI2gK2Ru+cHgDBrGPiuCg
         bNfsFbIsQ/x5pY2tBUQV3mpePBpgomezTMTg+9ahifnCknBLInnmVX79Uum6fPpNfJoB
         xKgnoY+Hme4yYfloBhsUsUK837JncICMEhozwQUBAv1Di341fQ+42ww12Nq6ouqVP8Z0
         FAzwveDaKIf+JcKZ/u8dIYYpKX9qfwlFU5sDTEIaaG15RImYwWrUKfZxin8aDJQpmdcb
         h4m5jAv5VGUiBZs4xrxRxzK0uVxr9aoKSbBSCFJGGgAYzM7Xn1KmrcNcs1V0B4ifP64W
         kDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411625; x=1799016425;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
        b=Uw/Ho+H/avg91IvzV70FSaLDaZZpaVXhcDBciAUEXl+MZN/heZwp8fPitu9tZTSZiL
         C0tqcRXwT/4rO6MABDF7438o6EUEk99THUl4WDLpYlpvpvzBw09JiHx8j41Qh6SaES1U
         0NV2K1TImsKh/eq/ZeekKTnTLKszzXggHnBg4XO/HrdIrngBDQGbvlg83/DfUF8SSGhJ
         mRpBXDTYWplfdbSglXfxIK+phB3FqG/Vf2mLouFZF+QyOGQjF0tUSoMNNO+/bqNUTKp5
         EHpI7WBjKpXkuJvEcLtAaK/+Kthpth7kvd8obwj4mR7zbckmClVoTeyOTZMikmrJW59i
         Nf4w==
X-Forwarded-Encrypted: i=1; AL+hErFKEpg1ooP0KtVDoIDJACdUr6kkC6HT8MnLeLBD23bWnN1SSuamOyfnxNvzx5sYk0WWdoqcNKTq35/OJp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLpnWiaYOvKoMumQyJ0DWV7CQt4npdwRo+Z85xD57EwVn0j4aY
	CqmqBPrWROCbbQHxZ1XjwXaYsq2PfENgQyQUG0knmKhRgBsh8Oz64mvTJmIUmxh7
X-Gm-Gg: AZFdTZdUkQ69wAYl0Qlc5fDzQLUQ7GZ+06LYVo8BlwCVDVU8GPWrhx5R8Qb87Xf2/8D
	LL+v6wqLScrUhYUwlgHdGgQOxjOqT+jqOD6TvEJcd6oqiVjJIrTUQ3wV4zOHDSwH8Zc9Wtb8SXk
	zPjzAUJh8FcYmXuQyS0ow1yKd/Ihvf44G5Iuir+o+w2hE5Nk7wPba+IVlawwIMqRu7xGXWjuA37
	STt2IeCDY+j4TL5+rQf/ufzmHS8txkFQVvyZdB9Qg16AW7cVnOZmDAaJsyQsjr4so65bC29vwcl
	nuvdL8GDKlxtrChtYIL8JNHyWjqGFy6zCGTaiLqlzLkLjHDn9bP8o5JA1vjfy6MbzvnDo3cT97H
	E93i6652g/i68K8lwFR2q7SfHic5fZw176M2cVpW9rCx7+t/2kc/AEnyyTYsoU+yYbbHNQ57KUS
	Gw0w3bNhxEbmh4RYh2w0Cc5dV/adQyIm1s7yhBWkHkP7Cnb06Eefj7dT88nnmzWx1/0QitXn7kR
	yDCU3H5r1H3D/kS2pH7hsnldY/2GJ7VSaT1CvOWdGUKu5/kRIbjRVltA6E4Oey94/Bnx7wgtg03
	yJCMnJXO9v8OGuFbC406Jf0/ISWTIJTqUks+6rsbsoS2z5eS6A1XgaNcR+q6ToQjr9f00N/CHI6
	ZOIZeZV6FFiYC9RPCYUtJ1CcoSBCUj1LWFAqgy783+9+HH9IdFUcg6ByTxPBdSyFNGa1HuBsZ5z
	ufLuo2R+mYqGsOLkRpVS+IXHY/jEqdUw==
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr185787725e9.1.1798411624557;
        Sun, 27 Dec 2026 14:47:04 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:04 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/7] PCI: rzg3s-host: Hardware init, link-up, and MSI fixes
Date: Sun, 27 Dec 2026 22:46:51 +0000
Message-ID: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

This series fixes missing initialization steps, link-up handling, and
MSI scaling in the Renesas RZ/G3S PCIe host driver:
 - Patches 1-4 and 6 apply required RZ/G3E and RZ/V2H(P) equalization
and PHY settings (EQ_AUTONOMOUS, 8.0 GT/s LEQCTL presets, RZ/G3E
XCFGD10, and the 250000 PCLK RxEval wait time).
 - Patch 5 waits for STATE_VC0_NEGOTIATION_PENDING alongside DL_Down
Status before issuing config requests at link up.
 - Patch 7 enables all 16 MSI receive groups on RZ/G3E and RZ/V2H(P)
(512 MSIs) while polling only groups with active allocations.

Cheers,
Prabhakar

Lad Prabhakar (7):
  PCI: rzg3s-host: Enable autonomous equalization
  PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
  PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
  PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
  PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
  PCI: rzg3s-host: Program equalization RxEval wait time
  PCI: rzg3s-host: Support multiple MSI receive register groups

 drivers/pci/controller/pcie-rzg3s-host.c | 264 +++++++++++++++++++----
 1 file changed, 217 insertions(+), 47 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

