Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942256;
	b=jek16nPhT8juHGU3OiU7MBzinHZAFj1EIo9QJX5EPXKXSaUblds9s2c1E1B+Rrd6AoFf
	 t8gib+P8K0FAxcgYADFZ5iNMX57l48Lo3V9cTOgWcAb6QDDUioQm4VQXCBmfEdnp2frsP
	 vAWqCBBZZmdAPKrNIfmKnsSlLRslf25w4yRObGwY2hjS9I6xbatALlaOTJfHObDD7k+jm
	 DOfJ9n4wVdj6MorlNR9bTG9lKMws7xf+J2xXOnss97eDBz0J9fdAsJ6yCzDGIc0rv0Zcw
	 VLVkviC0+EESj5BROBPCVOHRujoFE3kZfKDpEXOp9GIqMfCLs69cO25p+VrT8sLvYOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8zOTHGLo8esG9sxv0W4qPXDbWNDJZFDJD+5B6k75NEM=;
	b=iIQ84OPRlXkUWx5qiNpeBQhQxIhg4lc6Z1Ul1mID2e/Av523mL8UFFUg9zUJMjRv8od3
	 LU7uoB3hzN/EiSNnCeVNP9bmfMHeKYtrZ9ZhVO0KHyzOPzPyaSrNIl/g3xP4aIoepkHi+
	 bN+OO1RGylNAs8ts31g1ypEt3sHRLChuyk48UD15OhVcB4G1wLYiP0JfH7cvViAHY/j19
	 BfkD+dVlpltjAUmN0u3etNliB10ZuQRWUGuxm1T0HBI3fTX10luXSgkEyk6A16yYVz6F2
	 oi/VoNgqWGPHsKg+ACaYrBinTczDD06LPfZpxGLqemfKN7mzW5V5bySKWh0MUwKJ5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=VDqasQCj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AB4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=VDqasQCj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so148495f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942254; x=1797547054; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8zOTHGLo8esG9sxv0W4qPXDbWNDJZFDJD+5B6k75NEM=;
        b=VDqasQCjCmOjMvJbJJvhyh4Y85WnzgqG8EbAUd2fb9OUKMV57O8M1ZeV/npADRZ4Dh
         EwgIm43MF7PaYwkMdVgCJVrY1DHLQG9/wB8i0V4e3P+rykUkvYD/X9fvUH1QcRPk/4iG
         th8rfeJiYhlL1ByBAwl5VWO+d9Kng+gBR7AJX8dfHqTCtbXV/Gw77wvaMam9GbN6R0SY
         KWs7BiRKvSFXOqcbmDRLgwRC+BumNcl0Da8jFWDkRPiVRlZ5LkgvFPXSsHO9pw50eFTU
         CfdPnz1WRvVJ9+BfABI2UDdl9yoV0W9WkHlav5GPiE3t9pNZ1wSbkX1BOjmUYZABDhLd
         LqKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942254; x=1797547054;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8zOTHGLo8esG9sxv0W4qPXDbWNDJZFDJD+5B6k75NEM=;
        b=WZMvWrNG3GrnUPkDjDNaeaLzpIqPql5oAMmml0gS/9qz9P10Ui8+3qCJhhNw39PzgD
         4z8jRbULN7QK9UDIqIB7NcCmb31Qz0u/eqvma2gpHeP/pWoxyJ7TftzzTyspwD/bZBt2
         nptvhmnLcPxQI7B6q0IFMkQM8vDvNQp9TB1YovE/GbI53enWKSD1CnXGSFAQNvbcuBM1
         ZHYS2t5YijsNQTpnpfWhvAZDL/lH6Ts3ymThdjkI3ho4b9SXfuPEfFrODja2smQWP45l
         gPWUFhdTnl6CXEseIqhA30k7rWiMudDKyid2VY2TcozLExPYZVWYXb3wFPCLtPFXRwE2
         atmg==
X-Forwarded-Encrypted: i=1; AL+hErFjo4SwTrTMD11DGL47z9zGcy2goVO6Q0NTOCMu4cRz6JHiKF2t67Ud/RxpYGBbcU9Pv5xTz0tmT01X8LM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnlGR/damf9xg8Hg64lGlf8Si73qB02Lp5gkX0Zpz5CsBV+vnP
	jFveNW92tg8pshPEuMvoh1GVDavD7y6XVVn0T7n6eDYJrVroeAk6wSQHeqoNp2aCqA==
X-Gm-Gg: AZFdTZeC/WOPMJ/rZmTyDZfjI/0EZ27y2Gd3tOUiM4PZmk2rE+7hJACp24OULaNviLl
	d8UYgzR5hYmQqGcXve9ahs0bk9kJHmn8dAT0mAu/cfw6b33aCFGEJxeFMwsNZ80zj3aabDc3Zj/
	wWNKgj2wb0fsENu0HeHlHmDN34VJnvjvjD4OWwbq0gNXkNuXZWG8A0lxFwfGOvkQq9njIcw6K8w
	GLL1fqEW1oOHfYx+knRxjihLqO43CnzOy6wOTQywce7sRVVEJbem7By6zDbqFouGYHRV5z3PvbO
	70T+LpVwaoezlXznXV8JES+lzvYKnbBt9BscGhm3n/LUFhN4TxJmqvu/HoORA66BKHWmbX843IZ
	5vMcm1YUXsyGOI1wT8wR5a4T2Gfc53Upi4JUJ6c80hotx1o9z/J7MCAC+/fKde5/KvCszeP9XHW
	cwyJkzM0i6FWLYHiH3iqmCixyaixKs+1ReW6Ln2E4tUJhO6dGSjI2iGrCWTDpizz6ROdYw2+tFY
	d8YubJuDClZfGuBYyGX5mE2RLqMp5JZOLSyLrbTyi3ahYy+3A9+QrE/XfWXcamgZDGyEhdN0HaP
	CDmLGw6RnFexTz+RjpFF46tFVtQHi3DCT2SsXXr7YMY4tBgzhPTrK8uwo8qX
X-Received: by 2002:a05:6000:45c7:b0:48c:7386:af18 with SMTP id ffacd0b85a97d-4e33acdabb2mr646212f8f.8.1796942254069;
        Thu, 10 Dec 2026 14:37:34 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:33 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Subject: [PATCH net-next v2 0/5] net: add HPE GXP UMAC support
Date: Thu, 10 Dec 2026 23:36:16 +0100
Message-Id: <20261210-umac-v2-0-a046cb62323c@9elements.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ6DIBREr2L+ujSAirGr3qNxgfS30lQwgMTGc
 PciXXX5MjNvdvDoNHq4VDs4jNprazLwUwVqkuaJRN8zA6dcME5bss5SkbGupcjMG95Ari4OH3o
 rmhsYDMTgFmD4JX4dX6jCYTm6k/bBuk95jKws/uWREUpo1wspBbZMddce3zijCf6s7AxDSukLf
 oEjm7gAAAA=
X-Change-ID: 20261205-umac-b33a66122424
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 Georg Hackel <georg.hackel@9elements.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3378;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=H9Ndy1E7MIpzMv0UsDQlUyWgqIlnG7XcNHhpSlUO3qg=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymiYbecIiRu80+mOx7/Q0aV0fxfomRoWgHun
 VvOOgk4RIuJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxspogAKCRBimpLMgN6T
 y+t9D/9xWoLAAz7jzhEWxI5n7OWGc0FBN2+XZmLt2XYc1kcUtMSL3Vn6zG7980OAb3xVR52OQKt
 eth+lekkDW07TO1FxLa6wuiGa4vfsuX/Twrrn1+Df3z1Fi5+v+wevwOZA2LYOl6KYv/L4gLm09z
 cWJ4/Jqekn8UjYrSx2LbmQdP9rwi9l7i92yTqfAkfwcHA1CC5gN/HNmCID8MADbTrGHbU2w4Op/
 5B1vXjQdQ0ZWjqr3rROOYBAT1vOd5k3Uo8XUjcl7Hxi2ixHbovJgnsOvqrvwTTN9nPau2RyBoWl
 KNJvsVlqyMN9gjjPcokKa6JraIItoNFk/UHYLq8PUo3tJfw92BNCx4RVJUBvO3dnFnOb6B5bXMr
 Fs1KRs3M93P6pZOfogCJAKht+08zcmtglxooU+Jegisu/QLg+QPt0o1QWOryp2wlBhyXHSHPere
 UQ3xEr6oH4IptWTNKzaYNYwQ+k/wp9+UWbeDZNZx7CFfFDe+Ebt1dg5TATiR1XodBoo3hgQIA6E
 zwHr9yZsxL9tsb9OaDrP7XRkpl1TBOWqrqMBTjN37gBcSeQTuVAw6jDaubUlVZEB95htw2NZ1s8
 SfITnLicboecTvIjhwTCBYnmzbX3Wxa8wkX0Pm6xbkN1lPpf39DE9SSFAvJuKYgO++mLHtamvHE
 XcEuzzkNNbPomAA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add Ethernet driver for the UMAC controller found on HPE GXP SoCs.
The GXP includes two controllers, first is connected to an external
Marvell PHY via an SGMII interface and the second one uses NC-SI
for sideband communication with the host NIC.

The code is based on an implementation written by HPE in a hard-fork
downstream that is available as tarball [1]. The UMAC driver is
currently used on the HPE Proliant Gen11 boards that run OpenBMC [2].
Parts of the code were submitted previously back in 2023 [3].

For stopping the interface while the traffic flows, and for the timeout
handling, also add reset controller, so that we can ensure
that the DMA engine stopped before freeing buffers. It uses the
reset-simple.

Each UMAC block contains its own MDIO controller, however, these are a
bit "weird" on this hardware, i.e. the internal SGMII PCS instances are
both reachable only through the MDIO controller of the second UMAC
block. So the first UMAC uses its external PHY and the PCS from the
second block's bus. This was handled the same in the HPE's downstream
device tree.

Tested the following on DL365 Gen11: multicast, RX/TX integrity,
repeated renegotiation, unbind/rebind, no lockdep reports on a build
with PROVE_LOCKING, NC-SI traffic, 1000/100 full, 100 half and 10 full duplex.

[1] - https://osfci.tech/ci/get_custom_repo
[2] - https://github.com/canopybmc/canopybmc/releases/tag/2026.06
[3] - https://lore.kernel.org/all/20230816215220.114118-1-nick.hawkins@hpe.com/

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
Changes in v2:
- Clarify comments on cfg_lock and reset_lock.
- Return error on reset failure.
- Return error code from umac_wait_idle() directly.
- Use dev_err/netdev_err on fatal failures.
- Offset RX buffers by NET_IP_ALIGN (Sashiko)
- Remove redundant umac_free_rings (Sashiko)
- Remove redundant write and mask in umac_set_link() (Sashiko)
- Check for !netif_device_present in umac_tx_timeout_task() (Sashiko) 
- Reword comment in umac_drop_tx (Sashiko) 
- Link to v1: https://patch.msgid.link/20261205-umac-v1-0-0796aa6e51c7@9elements.com

---
Marcello Sylvester Bauer (1):
      dt-bindings: net: add HPE GXP UMAC Ethernet controller

Michal Gorlas (4):
      dt-bindings: reset: add HPE GXP reset controller
      reset: simple: add HPE GXP support
      net: ethernet: add HPE GXP UMAC driver
      MAINTAINERS: Add HPE GXP UMAC entry

 .../devicetree/bindings/net/hpe,gxp-umac.yaml      |  156 +++
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   |   40 +
 MAINTAINERS                                        |    9 +
 drivers/net/ethernet/Kconfig                       |    1 +
 drivers/net/ethernet/Makefile                      |    1 +
 drivers/net/ethernet/hpe/Kconfig                   |   37 +
 drivers/net/ethernet/hpe/Makefile                  |    6 +
 drivers/net/ethernet/hpe/gxp_umac.c                | 1403 ++++++++++++++++++++
 drivers/net/ethernet/hpe/gxp_umac.h                |  117 ++
 drivers/reset/Kconfig                              |    3 +-
 drivers/reset/reset-simple.c                       |    1 +
 11 files changed, 1773 insertions(+), 1 deletion(-)
---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
change-id: 20261205-umac-b33a66122424

Best regards,
--  
Michal Gorlas <michal.gorlas@9elements.com>

