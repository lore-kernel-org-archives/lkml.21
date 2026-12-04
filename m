Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356680;
	b=u6GvqsqEOSDm6/C7mQUNnk9W+vD0bwExZz9jczsX9X7AkXYZfd++reiKSLuudgP4CT1z
	 S1vynSFNTS7z74cWDn8FSh/qJt5sqIJikiE9XrCxdSxCt9HlvFL9aHmUivWtwk/uSK4FS
	 SIZ36L35AtRw7vX0by2z1q24oHrnzFT7JZkC7APVSgdE+a60GaBgni0cT615djixcJc+J
	 kkK8Q/Dk/Gv9zmPOmpfQoXLkM5bZEc5t4DsG0YSPmifiN1l/AdIwXlNg9Xy8KckF4oIPm
	 KPPpQXVgi0ljnTgxLkXuMyCjz/gAgT8WPZS6NYdDcwiRsQpVOskVMj7DeALjeLJQhsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356680;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=nqFCPHy2vToX8FV2L96rvdzQf0j4VVvA5nQgcplz1RzYMueh0bCKVAkwTnQPABh7JfrQ
	 btVJ3YgARb6T2VhlscVZ0jJo+sQxKj7Oam4LhjmCE4bJIwS+e4B/QOGvFhcsgDMDwlS3D
	 fy1KlpSHY3H+DEH6/8GzxT+D0oVU/p9wKbDGDZTEISRf3/nJ6M5dSidZa3pW7zXZLmX/B
	 U0CtkiZioYlCigGtOSDA2k6xnlSjpyi3Lgxhn5uyqHmY+S/Fk82zISd3vwMZyO4qDvwg9
	 JcbXplAxywCdDksZg/cHqenu2Vq5Hww6Outced/+N1nUEBmirvMnU2A8vFF1xDRFGdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyCN4WW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DCA606A6B6;
	Fri,  4 Dec 2026 03:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyCN4WW0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796356680;
	b=l/qHfgSrSNBczrXjTJwnRIwKCAm6u69g6zkH2nCIbvDZMilRXDt/zgAWU1NGFi8XB+WX
	 bQ2CfU5yUcPahRR34ksfAkyPVJriYtJNanRVYfgb9Z5bo7ttAxqNfhjiIVxY7jpRC8QdV
	 FqizpMoeAB4u2QU4rXDffkEiok6CyzUtF6RC9CHh/++9Scq+Z2ab7G21JTKFXfjN0Wo4X
	 06Kf3cwCUzb+J4WMSIvOjp6lrPUThCLUH+Z72K4P4Uw1BVIwfMSS/mdGO35kY6p3+46Nl
	 Ac46pyHPkGkYKVUzoaaFvGvhr76NWuzg5/dBTRpJOASKSS0mE0rc40k/eyQqbJ8hGcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796356680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=Ss38dP+vsNt3PTCiI4B1Sk+ycfeRmjYLCP48POPbcEXpaHbL6UDHSXjfKV+Sg79HOSQm
	 pYUFE7ZVxleRwQjQaIEkMPm7vKFU3KyeqIKpvMm+k5ZPnu5OeOHsMJirLwzv7pw05Ss5p
	 9HEUD3tHJiFkbUr5EnS+UItGX9lt7pXik8vsyqzZtxKBYL0rG3VzHarB4oK6ItlyLGFLB
	 DNyVD7RcCwQcBY3hrtheNqG/p1haniGeMkOswufh+ibC/6JR5hMCGLzIhQuSrLsZvAbI9
	 VPua7unumvj5X+ZRlFvbli+BqV+pMR4grUJyXo6hjOJ+u4H4QuLW1wXxOkr3KzRGT4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 211D31F0092C;
	Fri,  4 Dec 2026 03:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356680;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jyCN4WW0G5YUxXU66RSZrJiOClbkfvFJILuP7tMpeWf/X8wj20yOC98a71gOlWJqY
	 ZwIyPZCWQ/mYofhy8dKh5YzZStL282zJ2Vl/O+19juTyGuOtr27PM3F7gYnED2tzl0
	 mf8X6i9uu6A6xQAFJFEQlShoCn8yXYIc1Ly95ooNJkTPasnkfs4CKyHYbyXSsySy/Q
	 Gm0ocRRvYrcR6Zy5nmvjmsW7mrBPdodwBSxshKNmfyYk1FOlDOJst6c4RmsAbi3qHg
	 eWpbR50gz/K80y9cshrApYY5LH47Ri7nJSZpYjFrZJLdqEIe2DjLa5tnWgkSM+ZvPT
	 0DxHYVnSiWy2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0DB04D8EC;
	Fri,  4 Dec 2026 03:57:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:57:59 +0300
Subject: [PATCH net-next v8 3/3] MAINTAINERS: Add CS7542 network engine
 support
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
Message-Id: <20261204-b4-cs7542-ethernet-v8-3-4b625ce9fe82@gmail.com>
References: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
In-Reply-To: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796356677; l=837;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1KzdVs1Yll9MRoVg6D16qVSbPengZL8v7TXQaaXdssw=;
 b=jUiYibkSsUuvWGpLPEQoA9vMKAs+aik0xPxivF2Ezr0uq9U9p0KTtYpRhha8+cW72Mwcgf4WY
 ieHEJeRJWdMBN7l5encCau58UCj9C2xlxIwCvYKkqQkqBfjLQHRB+LA
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the Ethernet binding and network engine datapath. The shared
global reset provider is maintained separately under global control.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 27bfe399c..7268b0796 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7213,6 +7213,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
 S:	Maintained
 F:	sound/pci/cs5535audio/
 
+CS7542 CORTINA NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 CTU CAN FD DRIVER
 M:	Pavel Pisa <pisa@cmp.felk.cvut.cz>
 M:	Ondrej Ille <ondrej.ille@gmail.com>

-- 
2.53.0


