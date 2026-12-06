Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588137;
	b=Ma5q3ifTNjVXBI3krYCpjcMN41i+NDxXxOjqPQgSGJHnZtUj+JQoXw1b9GkCtZo1MxR5
	 amUXO4zlKrY/v60pf2KQyOFOoJVbAtIGTOSfBCYEG/+QGn4c5yL1j7edP+5+wipMYjHpd
	 sHkDmILt95oyb0/KaJhfXPAvgXoEdMBNP7vlpAxXJXFy1s9e44pzu2dfRbQBGOzokPxW7
	 czid8jm/yEjegfnGjr+GJcjG7rV4eqigVbI78aCcwxKiplcFagDekm/fwPxXCDPK0tSfM
	 nRfQMa8SmfbqvkBHbN33MuefUuP8j7XefVVTJfh2WL5cd6EeaY3mis7nGJ9mBrkaWPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588137;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4P9YS+0fr8lSsKIw3MPzYYj4L3FoEX2S4NY16FqDWbA=;
	b=PscGTas/3uYC5URVea3H+8yBIXzDo9E/3a5BNp9adlYHJbIUOZLXyhYPlQn0JKdElPEI
	 V0MMPeAJaVLXRYlMaMbfe+INo4fwzZS9xrbV3E0fREWwJqAm4RHWCWobCU7N/7GxDxpNr
	 MwCl8wjc8ExO4y2efSxiWkfjluwYItaANTzb97pzc0ijVmAePW4ntxpEHJ8713btJiVvi
	 CxsNcok5X4N3kWooAubeStTYlrGuBsR8ZdXS1HWmb84285WeNQvPIkBSTWvWLeWgp3Pum
	 GayJVtt0jeaJawyOlTHt640qKk5NbALoj0xkk4PSkjC44SMWI9LOUDPRIR/meh6Q+2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jxq0Xj+l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6549606A31F;
	Sun,  6 Dec 2026 20:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jxq0Xj+l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588136;
	b=o8u62x6apNj/oVN3Qy8gleVV/6RZZL4USTh11yxSw0s8IF1tqVfYNXqEpd1+7b3/gpJj
	 VrO0jDiV1PWCg49WdKxKWPlArhpdx8uwyAMNJdf+tJOIU3GNDGXoCHTy2ER8p/oU64HcR
	 dPlJl+B2PMt1DxKl/IzQUk5e4pr0m0X0FDchwLucqS7/8sWg//+XJoqRO5pg5yvHQVRTv
	 GfHNvET2CsgoG+mdZetGtwIKp6mXseIssanMXnsnOYbwl7LiX6MA1xwlt7OBPkA4aoUeR
	 Z0ODqhfCeZZ29L+4o57fh2GPZuM25igstgdPfkuHITLRSi/Y/d+MY93CK7QSSYw/Adw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588136;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4P9YS+0fr8lSsKIw3MPzYYj4L3FoEX2S4NY16FqDWbA=;
	b=jtUvgbxq14IYUCscjKdO3ncmMgVaPfGGxfxDUaKiWJRV5u29jAVAc4YTB7KIehOX8csf
	 TWJQp3nNP6luLbXu0oJXN+om54yFAZMbuMLOZ2A202wxZTXNSV8cRBkhjx1lQh1j8aAxS
	 BJe95YoyUKDLwHLTNTUgRlmc5NQG8VdA2Rp1onYWsYbl4mL7h6uAyGuU43/35LAuLzS00
	 96Tf1RxyIEWxPWP6XgJMXYqzRFGCjmXqxInXwcP8zwzNNaGtndtExNutap22wvG4B6igz
	 W8c18l4sjXmglQyyTUE1dz/HEByi/YIMVALaNYsuTxjEmuGdIybIRtxMRa5API7iJXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDA0E1F0092B;
	Sun,  6 Dec 2026 20:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588136;
	bh=4P9YS+0fr8lSsKIw3MPzYYj4L3FoEX2S4NY16FqDWbA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Jxq0Xj+l6AhZ4sD66KDY08z37yNqspSwzxtD14L0KL3LSijZHUAOUOQ3Aq54HeCDe
	 BjJOpgxyRSX5O5uqj9jQp0MrUMQnXnt8tnz6AN5JabVxDvQXl4ZJy5zKhu0KLgXjVb
	 rcXWZRiG6RQB0c1fVoQxkTQwKo8yrDYG7C1p1arbAvqtLRumjJDl+tgw4M0Md284rV
	 aiuNoE5XQcwTN2ObVr1X43fNCmoDmfSBQ16jsfpIEzhm7jwWuNHGtjjl7WstWkLT0W
	 a7z7kwcS9k8fKRijlI6x50RAObmnO0MFFhbnEgGxeA2XWbMNu+00RYJ1+A6pAkMlgI
	 AqA4t608Q/hdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5968250908;
	Sun,  6 Dec 2026 20:15:35 +0000 (UTC)
From: John-Michael Mulesa via B4 Relay <devnull+jmulesa.gmail.com@kernel.org>
Subject: [PATCH net-next v2 0/2] net: phy: realtek: add the mass production
 RTL8251B
Date: Sun, 06 Dec 2026 15:14:51 -0500
Message-Id: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KsMf62gA5HUq4QuopmmA8UGlSKE3
 D3Qd4B3oklVaYh0ospPm34LIrEh5PdadrG6IRLYcfDsgq39M/Pkk12ddynnR8hpgyEcVV46/tW
 CIt0WGR3P67oBQpySF2QAAAA=
X-Change-ID: 20261206-rtl8251b-a010bcc96cbd
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Daniel Golle <daniel@makrotopia.org>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, John-Michael Mulesa <jmulesa@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588135; l=1760;
 i=jmulesa@gmail.com; s=20261206; h=from:subject:message-id;
 bh=zvd+8qxGufwrKC2+dU9v9zdpWdL4zrsR4lllv/K80Uk=;
 b=gwytUxH/8C71EKj0ea/MZgSrhesR9HmqfjyaKhotl8kT+Dp78xgjKyAZ/Nfve/13toIv0E1Qf
 01b9qANwibOAKUsInIr4PkuNm+z5UNKxe8xKxJ9D3D5cQdzk8LQfcTi
X-Developer-Key: i=jmulesa@gmail.com; a=ed25519;
 pk=hDIT5BRaH6tSc8yLh0uxKDfmJnrTP69RaxfO3tW+YME=
X-Endpoint-Received: by B4 Relay for jmulesa@gmail.com/20261206 with
 auth_id=1769
X-Original-From: John-Michael Mulesa <jmulesa@gmail.com>
Reply-To: jmulesa@gmail.com

The driver matches the PHY ID 0x001cc862 as the RTL8251B. Realtek's SDK
driver names that ID RTL8251BE, an engineering sample, and gives the
mass production RTL8251B the ID 0x001cc86a. Patch 1 renames the
existing driver to RTL8251BE, patch 2 adds the production RTL8251B as a
Clause 45 PHY.

Tested on a Sirivision SR-S5G3008 (RTL9303 switch with eight RTL8251B)
running OpenWrt's 6.18 kernel with both patches backported. All eight
PHYs report 0x001cc86a in MMD 1 and bind to the new driver. On the
connected port the link came up at 5 Gbit/s, and at 2.5 and 1 Gbit/s
with the advertisement limited through ethtool, and passed ping traffic
at each speed. I have no hardware reporting 0x001cc862, so the rename
itself is only build-tested (W=1).

Both patches were written with the help of an AI coding assistant
(Claude, claude-opus-5-5), which also compared the IDs against
Realtek's SDK driver, ran the tests and drafted the changelogs. I
reviewed the result.

Changes in v2:
- Patch 2: clear devices-in-package bit 0 in probe, so that phylib
  doesn't restart autonegotiation through Clause 22 (Sashiko)
- Patch 2: mention the host SerDes and the testing in the changelog
  (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261201203114.1274260-1-jmulesa@gmail.com

---
John-Michael Mulesa (2):
      net: phy: realtek: rename the 0x001cc862 PHY to RTL8251BE
      net: phy: realtek: add support for the RTL8251B 5Gbps PHY

 drivers/net/phy/realtek/realtek_main.c | 35 ++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261206-rtl8251b-a010bcc96cbd

Best regards,
-- 
John-Michael Mulesa <jmulesa@gmail.com>


