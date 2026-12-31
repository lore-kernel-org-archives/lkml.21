Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798708197;
	b=J1LPG2FmtyX7s45AwWdcpdo27BCc0pWQZjEDdklogRSa34yyAiX+wU/Azzit188ggTTv
	 kMTYiQ0Q4GPspWBJ10PiUruAarY5dQJbwm7q7QERKnyjr3JuChuKyDHXwara1exE/hD5e
	 uIPRbhpv/zfbdh5OlsZ7j4/6APfwFXi4CuomnveH3ku88MSrjZe+JR71SnTpHyXR/wTCK
	 a5z08kCtkJNyHmvCuVjfgai9z61yWTleY4Cq0KSRzHibQ+K1ZlE5eUNzhnmOjGikohZky
	 YsggNJPpNf32uZi4ClTdHeZJJucbVteenfnjpveifIHJAXA13KPSctbxFGLsC7ewGew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708197;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dmShS457zT5KBZwe8Uq5z5tA7zT6mCrmG7HrKk1Ryvg=;
	b=hjZ+LMHPUSl7sQQtoscqt90ZlwcTv0SQXtbSV01KdmJOokwx3eeuFSiTqF8y8wxDqqtU
	 T1/h1Sl9qv7GReLj1jpv0Ks68e4TfaQ5BJCiH8M1t4mreft3N5anEZXx6QyQhya6FMvkR
	 kkrdGbdgTb4JqjWGdn2P0z8Rf+NqwSNzA4WB4Z3nkGqr64tiut4mAsOKxgRTPLGBoKgWC
	 2eg5PtT9WUMOEj57XRCblIHIltiOfuzeJvF4sJA7b3gUul8UnlpeGRFLZKC8XYWJ6LGoR
	 9+rDdI0RdgnnnAgJYBsGwrKoV0VBip2cddhniazh8Yu395FdCOEzO2KIqgWENWnguBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHF+lt84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1789C606A683;
	Thu, 31 Dec 2026 09:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHF+lt84
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798708196;
	b=oEctGc498jb850o2zXwyqD0mMGar8yKvxNOI3xi+EsKGqoFVmv2D2/ps2Rj82tleT7aK
	 3F5qvZaUMV804bCG+T466vxnZ1l7mIrIPaTCV6JJKNL6kw/199rP7HQemMaOWQbKD/Uyx
	 kdEUxV59N1VMVWMgyQBRWiDUIi81rTVin+u9A64kllDGQME81/n5dNZxl6tDFpdEDIf79
	 VseUKZoK2Ap6pQQiFMWFieOfzaycryY+ElGL5taj2lYsS222oEnXMCbcizZ6t7S7QzxVv
	 WPQ01Lux5Sk2da/bUtSf0r7OvoZpuI8mzbJRKKAKOeeXgNDwqQphC07ZT+KZND02ApQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798708196;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dmShS457zT5KBZwe8Uq5z5tA7zT6mCrmG7HrKk1Ryvg=;
	b=xGXq0AG/8cETSH0n6T3AJOkaK7TMCM+GD1OAyo+SPq2TfFHvzIGpk0N2U0nyFrKqw7pm
	 ZkmY3+gTl1uHBUMu2mMpmaCE2oivhUu8mCnptRCGKZTE8t7faGS5RGCUrD9gwQ268hc8Z
	 IlzW5SDi1inwQUEN/KU+sqQAF48RjE3m12TV5h46Fb07fmZTfKimHIZUnw9zbaDvAAoY2
	 qEm6lyVVy9//TJBSTVQacs85XjSjrrTypXlxdBXcDIX6omUU2rfp4CJt3IqxItTymtui2
	 j/FGUw3ejNOGFeKzJLI6qC2dLanpcRP6HZGrerS6e0VHzwrsA3Wh4Tu9Lyz7iVoMj3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BFC91F000DB;
	Thu, 31 Dec 2026 09:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708196;
	bh=dmShS457zT5KBZwe8Uq5z5tA7zT6mCrmG7HrKk1Ryvg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aHF+lt8478Nht4/JGK+Tgd/e/m5BPlkp9OclK99W2a5VOqdCzXeTwxbV3WyQltrVp
	 qRc3AakMRhT36MJlw19gShA8KPyuhCtd3MpZS0M0h7azeu520eaJqVHIDAnTqtUlDC
	 jb8nrIP1EJe/jTVXPzJT4d/Cc2dDQtA0t2Y3iqdo2A4dAWrzXUHQjiQ7KNhh8acRB1
	 TaeqrZsIqKcwmV8/OYbpMRRAZhalCaSJIGDz4wy5ekjDc+iLxIWScKBruK05f+4bOA
	 8r35EKCaZFOzdfhdAWxD2BiH5rPboWg334fGH51m+saRt1638F7Nne79Keh2RUNu1z
	 +C4I/qRTYhmeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 706B958E08;
	Thu, 31 Dec 2026 09:09:55 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/2] net: dsa: mt7530: two fixes for the TBF offload
Date: Thu, 31 Dec 2026 09:09:52 +0000
Message-Id: <20261231-mt7530-tbf-net-v1-0-782ad4fb1fc8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM2wrCMBBEf6Xss4u5YCP+ivQhSTc2glGyqwil/
 25i32aGM2cFppqJ4TKsUOmTOT9LK/owQFx8uRHmuXUwyozaWI0PcSerUELCQoLeuTQqd7bKEbT
 Tq1LK37/wCg2AaR/5He4Upas6FjwThupLXPoUqIUji6/SzbBtP6iLHEGZAAAA
X-Change-ID: 20261231-mt7530-tbf-net-a77f6078307e
To: "Chester A. Unal" <chester.a.unal@arinc9.com>, 
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708194; l=1158;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=O2bBEaBoGWKNNZkINd1wVt8vG67Pis77TqUb2S16Zw4=;
 b=kmDiyKiNGtATyEHur/lbJLk/8X/ndIwabOwcLGWXhB5SzyNXr4tP8jom9dXOGW7UD6DbJHAn3
 ZDQ2o+p0JnYBx+NvmnM82jOrb5UBxUb0rUU2riMvtlDN0qjOE9755KF
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

Two fixes for the TBF qdisc offload of the MT7530 family, both found
on a ZBT-Z8102AX (MT7981B with MT7531AE).

Patch 1: on MT7531 the token bucket mode is selected by another bit
than on MT7530, and without it a port is limited to about 13 Mbit/s
whatever the configured rate is.

Patch 2: replacing the qdisc by one with another handle removed the
limit that the new qdisc had just programmed.

Both were tested on that board on net/main, with and without the
patches; the numbers are in the changelogs. MT7988 is changed by
patch 1 on the strength of the vendor switch utility alone. No other
switch of the family was at hand.

Claude (Fable 5.2) assisted with the analysis and the changelogs.

---
Gleb Pesin (2):
      net: dsa: mt7530: select the token bucket mode on MT7531
      net: dsa: mt7530: keep the rate limit of a replaced TBF qdisc

 drivers/net/dsa/mt7530.c | 10 ++++++++++
 drivers/net/dsa/mt7530.h |  4 ++++
 2 files changed, 14 insertions(+)
---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261231-mt7530-tbf-net-a77f6078307e

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


