Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380745;
	b=uZzRsez1ZFYrOOu5eEmnhpHl/26TTHiHQbnjnzy9XBz4aCelus/oj+nHU/9YpoV6Dwg/
	 ImyjWdFr3fsZOTEloQHSlmXzoVDWYBHxscXUNBVlekG99KrGdgSZfAH+mCkXUKUir4QED
	 3kgSbSH9GYAPsB5yk1p+UdjdVH8l5aZPECBaWj2cVNOd3FuI0WxNMcWmEINy/URasZg8D
	 8BAt4C9XPfE1MkBMKw2eQcmBYpwSx1in/1XjDwpEMlfFPEv5rVG5RgU6Lvw1CNB3V4NYV
	 mB2btfsK0VQuG0rDNL/b6URQVBs3ECNfOgABU8yfkOZxa66HVN6tmNV3m2MwNzeWkSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380745;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=KdHHiMX4v7jfjPxf5zgmM9MLFSz4Kh9rXFdCuGlQbtc=;
	b=B1HPyAjutQUpsioLKfJn/8q4vlxMNLaGnNE/ZBZjSVEqs2i0qsUeSjg+J9DgBHp+vfAS
	 fkbkKZqaSz7+AuOgfwsWzmmexktuNT9kGXz5WtUdGJVN3ex8/znLYzBhL1ZjnTfu/rJIa
	 mk4I3bEdIZdyAjmInjn90Zfuw10S6l5V9MtXT2V7tHnfMI/HzIhqftSYaOO+Z1piKjF/c
	 RqTVrFcQxsM9EFEm6yX2XkIAqPCaq5qJNSfrXd5NV6pl2qL126w9aHVFFay12iZemrHnA
	 Fjs0/N/ETWt7xUl+FVnTjXFq2tAaBlyXgW8T2AdS5jLgVwjappoM7zl2EGT9zs77cNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M47bqvsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B957606A31D;
	Wed, 16 Dec 2026 00:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M47bqvsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA481F00936;
	Wed, 16 Dec 2026 00:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380745;
	bh=KdHHiMX4v7jfjPxf5zgmM9MLFSz4Kh9rXFdCuGlQbtc=;
	h=From:Subject:Date:To:Cc;
	b=M47bqvsKeDpfUO3M0i8BPDCPMmeMMrj2zAyxNOnlppJs/Mx+2CIzClr4MmlnVndMf
	 9oS6QpiCdehID1id/gPibsrNRfBQQKqbZKX+1V1q/op7L0Fua/6BNYoEtk6SszyJtb
	 lys/j3DFB9SGIcdmWS6mGhtiC4bfJfaoYasVK5ViaTGLGgCEzEXO1JoCKlQpiTICJr
	 QpkUzOaCINAt+h5TvtRExk+b+qTPQF4BvWUT670ULmTY8IPnf4qvFWb7ugmG2XVku1
	 dTyNjJpI9ACaX0kz8ZrdBczgcisy5C/Rd9+sDykMUDnvSrZv9sc2ZXwIWJqQO+oUNN
	 Xmn3OmM5gqMiQ==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH net-next 0/3] net: dsa: realtek: add RTL8366RB QoS and DCB
 APP support
Date: Wed, 16 Dec 2026 01:25:35 +0100
Message-Id: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQrCMAwG4KuE/3mBpcUyehXxoeuiBqRKWmQwd
 nfB7wDfga5u2pHpgOvXur0bMslEqM/SHsq2IRPCHJKEObKP1xJT8pW3unKIspRLjVWKYCJ8XO+
 2/78rmg5uug/czvMHJNZSeWkAAAA=
X-Change-ID: 20261203-rtl8366rb-dcb-2318a5c3c1a1
To: Linus Walleij <linusw@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

All right let's spin up the Sashiko (+everyone else) review
storm of this set for, realistically, the next v7.6 kernel cycle.

This series implements RTL8366RB QoS classification and DCB APP support on
top of Oleksij Rempel's shared Realtek QoS callbacks in net-next.

The implementation uses four strict-priority queues and has been
validated on the D-Link DIR-685.

The series provides per-port default priorities, global PCP/DSCP
classification, switch-wide apptrust, DSCP APP add/delete and four
programmed strict-priority queues. DSCP ranks above PCP, then
the port default; ACL classification stays disabled. Initially
neither DSCP nor PCP is trusted.

The shared DSCP helpers select the highest remaining APP priority and
restore the initial IETF mapping when the last APP is removed. DSA
propagates global DSCP APP changes to all user ports.

The shared callbacks use IEEE 802.1Q traffic types. The RB backend converts
these to PCP-numbered hardware priorities and indexes its queue map in
that hardware numbering. This follows the conversion boundary used by
the proposed RTL8365MB family QoS hooks.

The four traffic classes use hardware queues Q0, Q1, Q2 and Q5, following
that layout in the RB vendor API. The common IEEE helper groups PCP 0/1,
2/3, 4/5 and 6/7 into the four classes, in increasing service priority.
Linux is told about four transmit queues.

Example, using actual DSA port names:

  dcb apptrust set dev lan0 order dscp pcp
  dcb app replace dev lan0 default-prio 3
  dcb app replace dev lan0 dscp-prio 46:5
  dcb apptrust show dev lan3
  dcb app show dev lan3

Trust and DSCP mappings affect every port, including the CPU port.

Default priority is local to the specified port. Empty trust uses the
port default. ETS, PFC, configurable shaping and remarking, and skb
priority transport in the RTL4_A CPU tag are outside this series.

An LLM helped out with the series.

---
Linus Walleij (3):
      net: dsa: realtek: add shared DSCP APP update helpers
      net: dsa: realtek: rtl8366rb: preserve per-port PCP in VLAN member entries
      net: dsa: realtek: rtl8366rb: add QoS classification and DCB APP support

 drivers/net/dsa/realtek/Makefile        |   2 +-
 drivers/net/dsa/realtek/realtek.h       |   3 +
 drivers/net/dsa/realtek/rtl8366rb-qos.c | 402 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/realtek/rtl8366rb-qos.h |  23 ++
 drivers/net/dsa/realtek/rtl8366rb.c     | 322 ++++++++++++++-----------
 drivers/net/dsa/realtek/rtl8366rb.h     |   3 +
 drivers/net/dsa/realtek/rtl83xx-qos.c   |  78 +++++++
 drivers/net/dsa/realtek/rtl83xx-qos.h   |   5 +
 8 files changed, 705 insertions(+), 133 deletions(-)
---
base-commit: e6ff604b0f68b5bfdfd24ba65e2c0d7a3f4d5f18
change-id: 20261203-rtl8366rb-dcb-2318a5c3c1a1

Best regards,
--  
Linus Walleij <linusw@kernel.org>

