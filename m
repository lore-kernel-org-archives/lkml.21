Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087493;
	b=YsQXV9N9t6LgtiN4TmTo/9zyZDSm5TH5TLkwUxVK0CYmh7GpN9IQZ7Kmi4cG89VlELxh
	 e2UIl4UkvxQgMYbbXAmxv4jbwBORqgx5a412C7sJKLchOE7yiIXzhm1sUwslrIJWLj6WN
	 w19fY5Tir49i0MhPOcXR+Tp3fBCHuVEK5+xWmQxcuaG1ECZCQYkMC28GZlKsYirVjS+Xu
	 tOEY8+OZEBqknsQ8ZtpAbCzkmYabosveOw7O+BoegB821afeJ0oEbeCUsHWg6H228dcjT
	 tpXAjxzvz992mvnx7eTsrM3FeoHI5w96vUH5QRzd+tU3+VD2UjDWMmnJ/o0ZIv+cRvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087493;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Uk/x8KlOrfLrQdb6ZMsROkgCvJsA70IU+PV1rG467FA=;
	b=F6e3EMwh+Q15N0WkIDzC84Kk5wHSffDpkoYyZz+lGbIZ2IVdUfM6Mh2LNwCT0JuW06Vu
	 k3Fd5D9SSSZVAMYZbVIY0E1YqF6nzADja/EaThD4fELjcvLNeG6+iDsx8SCtuPx0iaqsM
	 otPmjPfpE4QB+y3CH6leT6zULa3k818lGD5fOMMX1YGUIKAFgitCvxMju15WNP/a1B3V7
	 EtT6A7FwvzGInzght4Ltx3icUzDTb5STomFvz2cfWdidGh3AJP/oxgf08mxnZu15XKf43
	 IzmTevYMLuvn3hhnDAzQRmEEN6ThG3cMa5YGpI9+TdYSrsz+uacM1s/wctOByPh2pAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx2HVeRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0AD606A68F;
	Sat, 12 Dec 2026 14:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx2HVeRj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087493;
	b=e5JTtIk9+Wead4kzKGqDpsqA7WsXeuZXzpj5r/CB4LNFup9p4+1yOkmn88oHHDzZwc4S
	 DRt8GdEpWnpyhR4FFxebhT8+m5kTxaWRKT5AtmeMYc/Kmy2RDwKFmP91XUnZuvYmWTj5p
	 sYKF0vZW3AuOMmA7V8qB1+PnQH++67VLvA6as+ZLJxVcAPTNa83O8ss/V303EFASpn6RM
	 XMNo2pE7TX7UfHYWKPXYLORSELv/RVJalbqpL6GbAGMlAIJgfd00AeYkiWhVOqm6+jmLw
	 jPi3k4YnjPSONTwut8NUc/zChgrsbj/spt/sdSZpmS7OalCZkNeVoYqAUGAMIJeBaHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087493;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Uk/x8KlOrfLrQdb6ZMsROkgCvJsA70IU+PV1rG467FA=;
	b=p/2OdmXNxMpsDj18jRYwHoqK8AH24SV1pkEre4jLuIWlNzQI/X5hnb8D+RcVHhRKtHkO
	 h9zrkG3WKomfjPFKs/4CCf0T+MQbCFY0HEY23C0SO4NHx2qN67ZUOVToTBlOw9np6NNRF
	 k1qSfe//bd5J4zq35+ccGJ4F+zUAxVekxSiZiwe7N8Ja3UOBsWnquf7tPlHlB3vC1fGiq
	 RKDV4wpfEcXbjnhhOA2TKUpPD1jxpk2sD5jNZCWiw+o4RaRUW+MFcb47mFCShW3tP/KZo
	 v1GINhuUl4kicSbw+OZwhG+QnTFVWb7pmFcaHznIOwULsz9nXyzOYp5nEmGDjdBrYaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BE151F01577;
	Sat, 12 Dec 2026 14:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087493;
	bh=Uk/x8KlOrfLrQdb6ZMsROkgCvJsA70IU+PV1rG467FA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Fx2HVeRjQuDhp1Poq9GzlTlTff4nP3ZrKOCKY2tAlHDwq5ipqwotVvKJ4IIaJbbkt
	 WUxN+jAdXqoQxSMaJElSp/WHdheQGDPBv2eeoTu/9aWFYhUbeqwMFLDemuqOw2SEBs
	 Xkdx3Umx6xbXRLaKlbMOTskgtgnR9djDJ22ey86rHrcODydXT2aUfVrmY7NYXM1pRR
	 gTOtwyvp08RUnCfmwPGFvDK+9PV6cFPo/8kj1wQtlsevzQo2KQ/LZm+/vqY8VSVkdP
	 G0NVSLfXLG5UZ9Csf4LLxP3YtKQeP921xS8mlwBQt+bxwDYs13zaZeiAsBNVOVF6c2
	 +U6D9j2Kemm1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B00CF52F30;
	Sat, 12 Dec 2026 14:58:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v10 0/3] Add Cortina Systems CS7542 MDIO
 controller support
Date: Sat, 12 Dec 2026 17:58:09 +0300
Message-Id: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzU7DMAwH8FeZciYodpwvTrwH4tCk7hbEWtSWa
 mjau5OOA1UjOMbJ7287VzHxmHkST4erGHnJUx76cgD1cBDp1PRHlrktBYEKLQBqGUmmyRlCeW7
 zIDkRsTOOPZIo6GPkLl/uiS+i51n2fJnF68/N9BnfOM1r3vr2lKd5GL/uzRe4i7/aLCCVtGhb1
 SjWkdrn47nJ749pON/DF/yfY+FakTXsNXij91xvua24XrlxOjSq04hmz2nLXcWp8DK265JK5Nq
 Km1+OiipuCk8hhmggdsZXu9stNxW3hSN61oBdBxT33G15Pbxbfz4prSCi46bbc7/loeK+8DZQG
 4kCemj2PGw4QMVD4Y0BY4MG64Pd8tvt9g0F+Xr9wQIAAA==
X-Change-ID: 20261123-b4-cs7542-mdio-ec44e757e824
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Markus Elfring <Markus.Elfring@web.de>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087489; l=2952;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=GFZgQckrHB1SeHN1/tTiBo78f4OQAMzGbQVt8hhtONw=;
 b=wn/MBMV/dZGj/jXt86ySDDzyGGKyCLeTO4J+vu7ypXhZkpQv96n1N9d2snVdbg2WASelWeorf
 Oafc87FgA4zDNMBI+D8B5dxw5jd2iH0cU1oL2gkhj+kMaokXYfJYUHH
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add a Clause 22 MDIO controller with an APB input clock and bounded,
sleepable polling. The driver accepts an optional upper limit for MDC
and preserves a nonzero firmware divider when the board omits it.

Changes in v10:
- Require a positive clock-frequency when specified. The binding
  example passes with the property omitted, at 1 Hz and at 2.5 MHz.
  The schema now rejects 0 Hz as the driver already does.
- Add MODULE_AUTHOR() as suggested by Markus Elfring.
- Move review references out of the commit messages. There are no
  changes to the transfer or power management paths.
- Reviews:
  https://lore.kernel.org/netdev/b7cb6261-3aee-4449-8756-79775ed712cb@web.de/
  https://lore.kernel.org/netdev/sashiko-outbox-265657@kernel.org/
  https://lore.kernel.org/netdev/sashiko-outbox-265658@kernel.org/
- Link to v9: https://patch.msgid.link/20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com

Changes in v9:
- Drop the pending flag and drain path. No late completion was observed
  with the normal divider and matching transaction timeout on Almond+.
- Serialize system sleep transitions with the MDIO bus lock and resume
  access after restoring the divider. Document that resume requires
  retained manual mode.
- Describe how the optional clock-frequency property selects MDC when
  supplied, and how the controller selects a rate when it is absent.
- Exercise the v9 system sleep callbacks on Almond+ using
  pm_test=devices and freeze. With the controller suspended, the test
  changes its divider from 75 to 512 and leaves manual mode enabled.
  Resume restores 75, and PHY ID reads and a PHY register write/read
  succeed before and after the cycle. This test exercises device PM
  without entering a platform sleep state.
- Link to v8: https://patch.msgid.link/20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com

Changes in v8:
- Accept a maximum MDC via clock-frequency and derive a frame budget
  from the APB rate and divider.
- Reject active firmware auto-polling and restore the divider on resume.

Changes in v7:
- Describe firmware-set MDC and the absence of preamble suppression.
- Simplify the driver commit message to describe the final behavior.

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 MDIO controller
      net: mdio: Add Cortina CS7542 bus controller
      MAINTAINERS: Add Cortina CS7542 MDIO controller entry

 .../bindings/net/cortina,cs7542-mdio.yaml          |  61 ++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  12 ++
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-cs75xx.c                     | 222 +++++++++++++++++++++
 5 files changed, 303 insertions(+)
---
base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
change-id: 20261123-b4-cs7542-mdio-ec44e757e824

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


