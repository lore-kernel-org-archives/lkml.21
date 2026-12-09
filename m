Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812814;
	b=PlSHKLMnAZlhI3/Rg73NtIce0vHzmGpZuk3vAck4xP4hJUbxWu0SwgbXyHYfjsNzWizy
	 dxnRHWl2IqK+cXPeO++6xFesyfE5kwGM6bWeykh3B3Tgru91jo/hvN/tChQtBv/TMjNkV
	 naBnNkuFxsQWuF18IOJtjzu7+AGpmo7KMfwi844m5mBoq7roOr0R509zFbptChh//Gf70
	 DM+eLUIg5b7Objt2Czf4zXMkuBUa3AbfclZk7DWbrWTgVOjQNLPJcuD7tCznHQK03hrWO
	 emVeXQJGwdiKgoNqYKT/JA7EP9ntM+A0M3U/W+hcEUNB0yLoQfVgtMS9df/dTs1PeTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812814;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	b=4VeQ+AGW+4bdOGL4Qe7YGOR9dKnX0JGnhpn97bcs50jmilIolrQY80y8DTbB1USqOmPg
	 E1lKwFE3gA42el9fu2ns/9gUYwsT6Ft/+9AJTMzB3XlZSh7f2v/0ySU06mgkvkyvTqPla
	 iQC90iVN4hHwqaBCcZh1HtoSGsKdZmMGEYGJ7leUDD+zvXY1WSKtParsTng6sj6OiCZAb
	 nywbOdW60hZeHEbowgYMNl24XdTERZ3b+tgXQ91/zViyDwb2UoBTMFndVJHCyy/nBs9Nk
	 +yW46tePsH1MMM6AvybJV+0CcKGtYO076GA0uIIKZHAhowME9RtZyCwMHBYsEbD2B4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPLm5mGD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9762E606A334;
	Wed,  9 Dec 2026 10:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPLm5mGD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812814;
	b=lde59Q8e9zEbwg7LYyZrpu+boD+u0BzWO0bg26/gPgYLzdV3mQD+EOvWs1F/iQKX3GwH
	 +KmAeLap5JxZMLuBOwvM77plj7T0VurJFcYB0EAMPhKhiIydoJJyoUJcjL9MJkRlILHNI
	 xsHAX1dL6HUee8xjM2e4Y8avlgpxpTmUnDFYd11jXCtTwnLHYjPz19f+4hUSDv9kswoP9
	 tFP2QLEQwGl2w2vZFFELDikmp2rXhfDHrFx4Agrxqw9Ff2bO+IkmoQgVLhGsJgUibMUQd
	 U8t8f5q3wj8zibfoJ0Pk9mp+1faiqKfoEZ1lJiP65peSYV9tCp8oFxQrYsjhKaCp7NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	b=qeS/VyfeVw6BiJdCwjn46WgDfviQh9aWOhreP4iQh9CWdkbfM/Y/yXHduP4KWs5lqR4W
	 AXqcD6oVfdlIORkoefENc7Njs01jULF5a1zPIkbtK6gfaCCDLao4pxmTza4PqAvf7MP/S
	 7gFp3vC2CMeUFk1HvBqthtu/1uE3a0aFODZ/5FPz/zNGiFc1VW6HXA/oSpa1QXxFEGFxl
	 TwvC6gBlq4Yul3MniPCmVxICpo66GoygWp6tgm90M1oOp0PegIJLyrW0XQ7DDCTNrtvnS
	 0TT1x+KE6oWK5wG3jn2z7GxcBUm2JU93KT1I6iWEQDO3icncCagAkIXpGUwE6zuTsjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8793E1F00A07;
	Wed,  9 Dec 2026 10:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812814;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SPLm5mGDna4I5h08722zCGI7dsU/+P5YZEEjFNX2jrhYTjNnjFNWiJPCeASoFQ8BM
	 LuQ3RiZvIbNYnU+u2ShZD4DCRhRGMzUtinTRPyd7YkMOkhI1yQ0MfRakOEgUO6V6Cx
	 kM6HYbeEH+tJmg4F9mZDw1piDzODGOKcuLWtlmlDt26VmI+4PM2Y5sscuFlBlz1V/f
	 ss9uMokHWTsVRUneAGlRa5NQVaCmNNoQwVEuHWfzp5yY0dKt2OjEkgIl+6JBqxa23U
	 YUIDywTN/M/suCw8Gpj683Hx+KDlRKAgJ0ah/qimOuGQPAGnoS2jbh4HH87uUB6beV
	 AhT30PLwBwh+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15F8351876;
	Wed,  9 Dec 2026 10:40:13 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:13 +0300
Subject: [PATCH net-next v12 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261209-b4-cs7542-ethernet-v12-3-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812811; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=tAsX2NXLrsoAXUDfKsWxroVnEjUGShzFEi6DA6O7KPE=;
 b=ace90kmyLOytjByt2o+SVAWsy3pGHsShxLN/4HWKV2Tv41kWnTODnXhcf/v2IrynYO8eUfCqJ
 U/TqPtT3K8XDfYlBPHGlGbXxcQBshzObuSVWfPljvqdf8gon88RNept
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
index 528cd2932098..2f0e4d9b6dd7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7200,6 +7200,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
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


