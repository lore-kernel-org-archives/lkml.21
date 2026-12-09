Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818788;
	b=z5TylltTLQSh/kWN2Jm1abFmvVjE675J4tdJOSJghyMtjIfuBl5h9A0DQ0blSpb+YNyg
	 abffSdQ9Hh4722vabeYiAX6ZjylyF6NLOQewlhsBhGZ2r+JjPOT9JHVn8Ey7tr3QKWE9O
	 z2V5jkz/UzHOaYKa1/Cn7IhS3QG3QORWsdNCSCzQsAYMeUUAFzzIJYjPtgGYl4ZlqjPk3
	 TEdiWBvp0UZzEI6EWSkuRXeJ2lctE2W6tyHpx5rJumDEO8dt4ZvdDH7rttrZCLmeDbOk2
	 yoRPJn+XlYg8HrItsgplySuDkw7/SQuvzo4WW78u8VXcfnvoD+kr75fiusY5fEKTMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OXFIW1zOfGvBDeizwlfN9/WWii23YuYgg2xftrlrN4o=;
	b=EWddoesUe8CXldBo35ZGvK5Iv7WX4L/tX+9B1rsc6UrmeMHXd6o+V/lXV/+eg3Ngq+fL
	 6bVYlBml7LJMu4L/t6SithnG92xybfcbSCx0zjbRV8oheL4oC+QWqiyZBoFhkUyK4rgf3
	 xoXCuV8sa8WJJ/gqTErVYCZEIMkhZQsEuWJD+lCTwtUqYASAk25sZaQ05qMTjO1ky86vJ
	 zFok0oqwqI3Rd+E4LhmPa/0KODRuoyqljnyw+bInK8ITpR1tZkmwAOudzUKtT50V/qa0E
	 TJpAAu7ge8kUlHwKB1hE7z7Y4cZnYYc1XGiFOtE63bIRcRZClxYPn2qXqz/GLAGQKdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lCzGj7oT;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D0D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lCzGj7oT
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso533783f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818786; x=1797423586; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXFIW1zOfGvBDeizwlfN9/WWii23YuYgg2xftrlrN4o=;
        b=lCzGj7oTn79FXPT7DFXzTbfOTC74oPeyOr7wAOgISujk8/kCubI2tcfGzAl8hqPo1S
         Vy+RhGfp/y5/INa5DmrlTCT+IhA2E22ecXv9FkEmJDgTRiF57odiFT5zFoAKF2zH9/8S
         kwsIeoDwmTeMbLZ4ciosSSIhVwxaMouxCc5rBdMpM3Kfau0hrb8r1OPoi/iSE7So0TIn
         xyWjAK5bUPzTPspSZdhDbFGtvcVhvaRX/NnBXoyywDNACwJFDt/1JWs09TlHnH9lWaVB
         QgjlgfcBxNeT6sgl2kB3But5yisyNKbWZrsirw1vLbadVcIdW44ri7e74DCf1EyQRdeK
         bITw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818786; x=1797423586;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXFIW1zOfGvBDeizwlfN9/WWii23YuYgg2xftrlrN4o=;
        b=ocJGQT3STWLLtHpaavlXpQJfM+qkiPaZ28uckO940eCaN23Y1yBTBtEoVNtSTeMOAu
         NKiy+RHAkjboGb5ssrJxfP0ZdRYH2HViGrtuijuoRq5+jre5baWjNkznynDFPjnnf8hr
         4o2MdoB1+juaaVI8HdQN0mwR7alBXjVt+F9nM/vF75MzU618pWtZ7vt7Hl770ldkf5kd
         /EyBLnpE3JPwmyj421PnU6kKULnvREpzms/He8FztV4rzAObDPfW2R+6RsFsVpw2Io2H
         rMWJXEqi+WXSQTIIC0ONatIhUKkyXBqmTT3EBpyQArMEfpRm/lGWXknHsjJ1DbIPittM
         ws6A==
X-Forwarded-Encrypted: i=1; AL+hErEigAbaO1P9oEZs+eWoap4OdRitRAzksoCuE71G4UF5OnN2eySMCSO3gNXZ1TTkgtsdimS/fNHEYDxUgf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj3FDLUZidkvkJBRWbhIXcw9i+B81o93a5xWb0pglze0+eoQ4S
	Kt5esDL127zcPQYpFWjPBGtBBu61+eQIrbCheXtkX6cTnhBP/5E0AKu0wgGRoWn5j2o=
X-Gm-Gg: AZFdTZcXD1L+D73Z32NYP9+m7BS1L8K8/LPqSd9BXDrKH7u2Q/zHPwVESUC/rKIRcPJ
	KckC6LbaZy/V88nvIJy5BctT4CeL2JqJ9ToW722edOdiI4II7sx40i/ty6phzVs0z5ztZqQGY4C
	/Jm6ff/TZ/PtwngNuVgwotJc8xCCSOv/I/G7PTuJ6DaZ5ZUji1fN12OvOX+fZst0FaqRwQtaY1/
	eUJnOmA+aFDXZ+Osv1YcVv1oUhWkrLl4v+kzLZ2ucncAO2tJ6Rui3RI4arskHYqUOP5iYqnGCPi
	53/2RzwP9xAGJ6F0OyLHNWdW9F7GoGxGB1u29EO/reOMpZPz2rgt+XySkbcM8aOya+kJPsvHkqh
	ZGGTfgU1qEnxgu7nN64ejhZJTzNHMce3y3uKlSW5e9FK6qNNKo5hmKZExhDKnIBAia7vQFNu0NG
	0ACUaGoIV7vMUq3SwywgZLlgd7AamTePUL1bHQ80ZpAy71rUoMsxCsOjwfZCNi/IGyoRIqK3h6x
	MN/VG/xF1MaIkB5u7+umCQxpaFJIiXU7ZYtf5Q7bCDxXogEjQmcplajVl52JeP1VtF6C5rrMCCy
	RbnohaRWG1lUO8oRGKIoTIPxULMkm7D1lnB0m1biPpw3TE6JUwN6ZYaddGfKZ2C6Q5F2Bt1E/5l
	ZpeYtLS16UtLsEFTUyVvv7xmv1xDIDdq2jRD5QAnTw5ejx2ExsjLYXlQx7gJqWQTWBUYiZJrJbO
	PxC/wuiai9cmgLsg==
X-Received: by 2002:a05:6000:2382:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e0467009demr5336916f8f.27.1796818785963;
        Wed, 09 Dec 2026 04:19:45 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:45 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Subject: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
Date: Wed, 09 Dec 2026 12:18:05 +0000
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP5GGWsC/x2MywqEMAwAf0VyNtDWJ/srsofaRg1oXNqyFMR/t
 3gZmMPMBZECU4RPdUGgP0c+pYiuK3CblZWQfXEwyvTaqBFjOg7rMK+FDXo3y46t9oPtlGm1VVD
 KX6CF83udQCihUE7wve8HYzelxG8AAAA=
X-Change-ID: 20261208-stmmac-xgmac3-dcbnl-41d7a50241a0
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3494; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=rETtrcUuMstu6QFiUK3ddPJKTVId1gDwu4i0Odkp55A=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcAVWmPLKlezW0OnMd/btgYUbvM3UjWnTeI1
 PE6XbEHkXmJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHAAAKCRB84yVdOfeI
 oSHvD/0arRJvtmkZbInlMDkZLd2ownDRS2sUDD8VoqDBx3dXcHEidVuzMbK6JBy6KBQCVYLAaI7
 XY3VAMk6P/2+zk+DvYSJ6lpe5tAYkT9nL2q3fpK4uY/biUdfQtE6x1T0HKiQenvuIdyo37m0cA2
 KiCey6HPgI102/BT4ABqZytkn4kFYuUhHFYYfYfEcneLeqhaZDXDw2jYuOH9dsP6jVdth4b9cae
 jegm3t3IUGU8lAFJJJ1SKdwF5C772zLGoprOpUxR2mWFmB7ic+1ffr1iAZEvpALEgjpayZV/zJ5
 gMHVBBk/YwMrBTkFbTXi7CFAuE2dGOQALLznDDII30HTzmwHjoHOdQquakvopnHd3nd068hoAe5
 6BMANDCiYdy+QxkKFK/kuaoW2B0j3X11E5S/O9PYzvhsK3SNLyFYsWmh/BtYu3MdRqOxhKWwXvM
 kiciBNJgSn67K2ys6WuvaCLFiPJCI0kmFZQslTDg+tLErSCVXQ13k4zViaJUWz1bsBlGW2/BMz0
 lUQKXfNy21ML+nnmL5xM/op+MuYU4A027DUSOvR0HR8AUV2/0mugf+yyUw3C1LRrRl5YltIzt2c
 V8FvEWDp8Dau0eCB+ptWrFeXJ9F7kwbxgKqVn5nCiBSGCuX+d42ycerHud5XKvyRx1P2MMTDU14
 sQ7r0/OKISQlR2w==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

This series provides support for the dcbnl interface. It is motivated
by PFC. However since the PFC interfaces are not standalone a lot of
additional infrastructure had to be added.

As a result this patchset is larger than I'd like but I've arrange
it to introduce things gradually. In fact I think it could be partially
applied anywhere in the patchset and still offer some improvements
(especially patch #1 which is bug fix for something queued for the next
kernel).

The first three patches are foundational fixes, although admitedly
these fixes also make it easier to add dcbnl support on top. For
these patches I hope the individual commit messages are sufficient
to justify each change even if it was not laying foundations for
the dcbnl code.

The final five patches fill out the dcbnl interface:

4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
   support to strictly prioritized traffic only. Whilst not especially
   useful on its own is a minimal way to show how dcbnl ops interact
   with the rest of the system. On that basis #7 is the most important
   patch to understand how I have integrated dcbnl ops.
5. Adds support for ETS
6. Adds support for mixed ETS/strict-priority traffic. This is
   separated from patch #8 because it is XGMAC specific and supporting
   it requires changes to the hwif. It also marks the point in the
   series where we start adding capabilities that we could not emulate
   with offloaded qdiscs.
7. Adds PFC support (yay)
8. Adds stats counters that can (and have) been used to verify the PFC
    packets are being issued for the right priorities when the RX
    queues are overwhelmed.

All testing has been on XGMAC 3.01a cell found on the Toshiba TC9564
(which Alex Elder has been sending patches for separately). However
this series is independent of the device support code. Other than
providing a test platform there should be no other dependencies on the
Toshiba hardware.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
Daniel Thompson (8):
      net: stmmac: reset priority when a VLAN flow is deleted
      net: stmmac: reapply the VLAN flow filters during open
      net: stmmac: refuse to reinit queues when taprio is offloaded
      net: stmmac: add strict priority dcbnl support
      net: stmmac: add TSA ETS support to dcbnl
      net: stmmac: add support for mixing strict and ETS in dcbnl
      net: stmmac: add support for PFC in dcbnl ops
      net: stmmac: add PFC per-priority counter reporting

 drivers/net/ethernet/stmicro/stmmac/Makefile       |   2 +
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   7 +
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |   1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  66 ++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  17 ++
 drivers/net/ethernet/stmicro/stmmac/mmc.h          |  11 +
 drivers/net/ethernet/stmicro/stmmac/mmc_core.c     |  27 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  35 ++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c   | 294 +++++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 192 +++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c    |  49 +---
 11 files changed, 612 insertions(+), 89 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261208-stmmac-xgmac3-dcbnl-41d7a50241a0

Best regards,
-- 
Daniel Thompson <daniel@riscstar.com>

