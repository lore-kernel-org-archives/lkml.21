Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796479486;
	b=m+PUdJP9dBPdB9bh7WbtyezgCGbk5LKW4cdQC5W+Y8Ov4r0xqJnidoILDk5iLMUAZlRt
	 k5gmhgtbR4ibVqzInG9IE/l3wAz3rYR6axL1TeegFzFP01+8lUovcKEVTcsNIrR6jKhXo
	 u8HnVqDExQcFIORysiGrD4wtB4rviCD8zFvY7ux2elRD+NZK5oCLmWuo8QMl2ITIpklVa
	 y1i46Z8pLYoeTkThR5bLbPh1ywYta4YBy41mh0J+TI16r3xW7eJ8GzssccSDiUl285Imt
	 a9yapHS02irbT6b+ms9JXDn4nsP+T1pyNGYrdYH4E/va+Nf6tiohPxW4lP/K7LM8qUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=0QYmEH6RHy88c2w1gog/T/uT+vdxNT803/iMzQy1EYXcMiOyWlHtfKyh+72ErUUHpZML
	 ypzKwY4duVZRgSb7LAZMLEi6p5JqSErm0wXFZ2cY9SK6YrUjKqr3lSJe+e44vFhtFUBvq
	 ndDQv5/05Bf8/Gcj3wAlAMHGVzWrmpO+VdAzpaSatUoyMxPU7RMMZhO5PUlQFwYHtY94j
	 LBDCHSK0aYp59HvAs2ghfrYGO+o0/q5eO6WHFombZSDGNnoi5q9Qb790mK4tg8V0mn3I/
	 wob6xE7kQvFUu+qXu3INCqqT+OA6cqP+5y/Ad9PsRgKDZ+X6qDYjSZ9FW0GkvmECstA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXscXrKo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A58606A33C;
	Sat,  5 Dec 2026 14:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXscXrKo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796479485;
	b=N8KdBya+VpoED+A0X9JjqYJlFWFhQYfuv4hC49fKqjlhf6svzcVrlksB4MGCyrPbdUBQ
	 K9R9Gy6eBcGyFIWBmpHZmGdLlx1LOfdeMVL0plpSQf6sP13GaFChoTo+CwPzOP27bjc2U
	 eTa0NoXCNB2z11ccLxtNP8sw4UPMzr5ks47WA1+E9WT1+1nCqv+Dsechd2leEBTzogBkM
	 e6FxD4E/EmCPLYZDN93kut6uxKHTmRM0zlix7RrbnajQOYmC5f62oPNMNnhAzFYDIh5qk
	 KaH1DWvQevJpVHLtHqMhUgLmS2QGjepcBmBdHWlCmjP5XlxWsPvKrfhjVv6uZ/tMrzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=S8rlDigcxvjVsCsk1I+UIO5iekJTtyE5oOEqgRA867h+Apln6gVGF7sLcxP6AzRn2t9d
	 NFz16mqOeSR2H44yysHme3UP9zTV/kGqb+AM8YVl0U7to66VE3A7amNWlTxJn1VHj9h6t
	 xhzh3X9qtbQHdGEh77lp2fcdLx2NhdPtllVlXZAjpf7RjtY3e2I4/Tm5ADKqZNUSM0w+W
	 jppcUO+w0MQKywhOspUnpOCxL4Vxrs+3nUQAfEAQQhw5kktXDDoTW2TJ91lTUOcxkBwwA
	 EcEbKYRdDiSUOXLa+J6zQ3WqjfTjAovmDkmoGbUsVZVA0z3/y6u9nNVNIQ00uODJKZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA6621F00A11;
	Sat,  5 Dec 2026 14:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796479485;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YXscXrKovoHkC9G5lkNDqBES2y1hMjFafjpC8DtSAftzj3idR72LHTSN1LM9NOkoT
	 JO8DKSrEfCcKBFG/WHQVzwMqXu7XV9lSnapF0hhzhTxGtNwa8g8EAtO2oFBVxNS7+H
	 ISfYCePJNTdiibOo/57Bdwf8gmP3bxZxZJGZAWS+SOAQdXYFpmcWnrC3xNeeCf+GyU
	 eu+i80V8pLyBsV6GYBid2yY7bZcdd6Yf8GqMO8i3Sfdr52t4E24JDqyuWPzafN1+Y1
	 0tLKc8WKFGgLZp9sVCRy8zhCezZ+BNh91WhJ89YqAoAVzDt/nOQbOtslEqJVxY7QHS
	 OtHfZxmfV0P/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 652C55035F;
	Sat,  5 Dec 2026 14:04:44 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:04:45 +0300
Subject: [PATCH net-next v9 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261205-b4-cs7542-ethernet-v9-3-8fbf7e3314a5@gmail.com>
References: <20261205-b4-cs7542-ethernet-v9-0-8fbf7e3314a5@gmail.com>
In-Reply-To: <20261205-b4-cs7542-ethernet-v9-0-8fbf7e3314a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796479482; l=837;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1KzdVs1Yll9MRoVg6D16qVSbPengZL8v7TXQaaXdssw=;
 b=5lz58/4cak/HyarYi2ST1+iQrwYZpEzrlE/++0dxE/E9gyvFhvIMcgoe12rhzPb/Pee+7tXHR
 IMtukokERrsC7aFQfWkMT/8jnXPED+eUZCq0zzOmDWyNemLdRkIP0ta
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


