Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796168198;
	b=475GLSGbOq+LpktIOi5GdDJWvdqSvBT9ru3qyhoRYQGXHAMrPP1W7hy2UMi4nK/Esc+b
	 1Oe86soxjPE6itPsPZjmJ5rYrQb1YZAZbuQBb16y+j13TvRWATcK6NX7bHQZAhG3mIm7V
	 gm7SjatSfgUcqoQp1OmzRVaoXp+tmB7RxZuid5YH+b9KUloWfH4SSU70Wa7V3EuLVglXR
	 jPYD0vIef/fokdCgm0XWMrbVRQdsswEute8+LVTdbDuMetdUb1Fl+3DHce1LKW5+kSAj0
	 EqIX9j58SRZQ7ih9QzcpaCdLujvAcRLLLdSbhgruZh6wyCDwczOFeL2kcwV+x+6QtRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168198;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=dUwSDZWywX4zB6kFYHF9nniUmeNbl52LhL6tUCkokFNWBPMVLxciCgiXTS6+9YAlbdjY
	 K4GZg9fgBG6bem70Qf3LXzd3d589UGk1kLIgubdEshy4i2qE7WGVkgPhlcz5pTp4Hwtm7
	 Z/dUFZbNElSzvjihiHckkccRbzWfAmNABHjjhkMr7BOXSQ/JbsK7onY/W9OKyuYUhhhfY
	 BqX9qaNmt9FlBpzUw0kzz1ok6KnQpb9zpVQ8tatMS+1uxPABn/yEveMWkDzhGMkjie+A/
	 v8TdNx6yhnLK87Y59C9Z83mqlPJPc3q3qsgzdcNppSZ3mvJJC9al6UyeFaDdvxU00mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNpBQ3F4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D32606A32A;
	Tue,  1 Dec 2026 23:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNpBQ3F4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796168198;
	b=DkmfaV5V61p3yoAQnawFVLXrAkNzXlFRdBpzEVmz/xfE4qGmeG1DowsQMw/V9ivBB6Mq
	 ojrZ8VMloIT7ec2+/t4FdMPTzFPqe+2/JsN7+WK3VwyvCF7Ossq81+Dc59irYGJ40EeTr
	 IYI18eaCRDFRssKNmKYSocFjFfke0cvtfDCJAfpwdwLYFshxlF1D7vE7L5A7DrMNz095L
	 GiKkM3TXqosDyxKN+g7K3L8fd5/6jqkzg9CJo1t9nENbtPsbN4GBmwPzm3H3oN7MMnoDl
	 tdVhuCy6lHrU+990swd0Swi4AgNUGzTaHvpEf6Y3MV9eFlKcIHxUbyV83FHhAGy3WIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796168198;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=c9F/V19oLDFwTTx9xmmoZZzcE2ITuGzl0GwsNfTne9zV/h5Tj2+YKoJlomtjYT+Ter3n
	 vlizlU5dm8Dtim5/9Zx9zwJGt9jtS8gInVbTo1mFLhoWM7P4E4OZq3grSGMkfVD43imuy
	 PhpPCyHDLO4vHp4MXONF8cG+KGJGQoYPyCG4ZXI0ypFmwwOOHRdp8Nk0N8OYrUN65gcOU
	 N31nfob7wuutYPjeBoqbOrgQoT2FU8EgWPIM/TdGX5I6E0W+JGIPrhiEboTFQUWd5wE6+
	 tG0mXz5Zr6c8qxSMWDzlCJ5TEbrpvg7+tamGRC2IFdZJzFW6Jsd90viDtid606zod5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C8551F00898;
	Tue,  1 Dec 2026 23:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168198;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LNpBQ3F4FyH0nXFQ5XOiJ1UbBYLGDpp/4OW4xeTSshqKxtZEJzlYNwqivvdIs6yAG
	 eOQVyimSdxitjjV6rykfVk3xJyelP/topVrBrErki2uvX8jAcSa4dBZwSZQ/Q0xJxG
	 rHuUoTPh0J9ZecDghoTUn6ErugR4tQx3mvn+uEbTwx30K7W114CH6j4PmMJkmjhGkK
	 Zx9MBT7Q7ueekG1aGBvtGhyVhuLPvDze6IqdGC18OsmASMDzT5VIxQlamcAxOiWFki
	 XA9z4+gl6Ax2T1MCp8Aa0dkor0vSN5Y6syUaZiU+mrOyCfU1OaPb4D2jvEdgkgJbHp
	 1isdURi7z/JMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF6914F16D;
	Tue,  1 Dec 2026 23:36:36 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 02:36:37 +0300
Subject: [PATCH net-next v6 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261202-b4-cs7542-ethernet-v6-3-a8c1905efa9f@gmail.com>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
In-Reply-To: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796168195; l=937;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=DBRJjVV3hiiIbRTZ8foq3X1SNngfkVeImNSp0P0VJEI=;
 b=ag8ZJcxbZWSGmb4/3cUGlbnOGkzXLwNQeaKvV1em2a3BXBRoxujVncbHrtC6PzviWm2D9JL2Q
 GX0OPCiKlJmCF7uW7KkLbrdS78QL50eiDdKJX8I2/JCoMT7b/lmXamN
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
index 703e95e83..53d482457 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2961,6 +2961,13 @@ F:	drivers/reset/reset-cs7542.c
 F:	include/dt-bindings/clock/cortina,cs7542-clock.h
 F:	include/dt-bindings/reset/cortina,cs7542-reset.h
 
+ARM/CORTINA SYSTEMS CS7542 NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0


