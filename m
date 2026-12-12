Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087488;
	b=RH2UUoCuEEyuwieegyXcxn33xoIH7D1UVBq0D+kiVZ5mdp1kf6AXQJFbmqUjizzafaj6
	 MoNHmdCgzmoVl6AitRM/Nf5SPMjXDYFJHWroJcMVK23q8EIEdTuFVUgmKl9KAgKZXk7ph
	 RhoMKoitF/y82+wpdNnL+qMlFvtSMdLsn+cgxCOv/his4Hnh5SjhmEjFMUvLrAlrZdLwf
	 CZXCilk0HyireOSPAeKKaPA1L7lZq6wcrJo+RKf55vAoTWvxinlLix5A96HJvekerf9ZC
	 ZEVZGvQPgY5whgupvZzFh6wcQ0pog82yCAGs1s0Z8FvRmgUR2N+bQ2yrmgXaSdoUekQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	b=mgHubIWS3rvP90DXiHb67hJMDPiwWN8ZN9wNHRH88epmbuCRbXmEIQHYMLp19ZmR4wHr
	 DeSYx8CY7LDbL/jl1JoRGZZ1xolEeDSAPR7S8atmel0ryEHQnEPXx8xbiAocgLokkxAbx
	 P+tQ/BSQqk0p25zPBhmViqaipElLUNtSpadFxL1mHWTJDtAc41BMIYV7DThzRrH+d3Ncq
	 dSIPAbG++eivH+dZLIAcyKa0YqqiKeEgJKF/RrRYKyNiZ4V+HGPn1Z1TQMFCBQVRzQCfZ
	 QfiBgfWjTp6k1EvwFB4jk4h+vYaykHJPuDVWiLgzuMkvvtcnPUjQopWyyiqNJ0shFDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAcAKTec;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68837606A330;
	Sat, 12 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAcAKTec
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087488;
	b=KM+5SXQ/0lABBz9MkIA3FujVsSTrqofJ8UmXMrrAEhf+uBAIj5k/pl3gMch8bYawzRm2
	 RrtH/J86uBZPCwZb5O2mawYvLJbao/6bQzOyGpQ02556hh4LV57EXBq4OGRmKujkxPWcK
	 0jWP6ffOFVgko4J/DSx5nHHYdQ4QxkYJRgOqVYG2YQzbw2G/EQPWgbOPIQm5AbodUh2DS
	 BhPzow3S+AQ2ivTECRfLNYUTrn5Mh7dsQLlw0fBwo5nri2vtIeDItPWao2wyXV28aWJh9
	 x06yY/dFgoaO0U0BslN6xbNSQDo1LUOa5tvWMJ7JFx3oHZ4CpmeCu7XNWCa8RbheLmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	b=hKHqER9y3W9RLNtXSOvWm/+N4l6mWuNYiogKBjy2gCW7/9ugfNalTd6QocBqNl4ryPDp
	 sbQYpt2gyDb5e353ryNQtLSqEjX3Q2+5BXPaFbFZkxWo0zRvUUJ5G5ipZkKLCzzFjvuG+
	 96tTNpfyTVKyv2VfXEIZbsCCGtDdPg5EL04DKuxJqA7uQWR5GqnOzpR9M9yacZG0qgzSv
	 /pWxzLlnu4F004HudR+ay5P1m6jEODmjusEXaoFWpy93BMhhiynn1m7MmAiqh9pwxZSD2
	 OZeoZETqerem0LTeJhh+R9H22bes16yRPaoSfoIQl1Kz3rArmIBneV1/zoyvnZL7R9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 744E41F01566;
	Sat, 12 Dec 2026 14:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087488;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NAcAKTecA18WAOnwJkei01VEWFY48J67XMIYGIDxgkzkW84rCJ2YWWL90POwhkZ/8
	 Il/sZdZ7U6unnH3w6v1SxY7c7Fi8nlOpCLH+RtixDqDx58E2CSZsvZiWMqvYTCfgmm
	 vC73xY5eHTaDdrAwITBtVbBwl2z7Ms44g3vAga/0RjTWVIgCNOf8S0yn+JKDafg4uB
	 GxXaAUxQdGH5ekkL5gmXUQO9i87kVWXocqAkH542J9Oh7al6r+5hrVombaHOgHwxk9
	 3M9humrOc1dGEjI2atifCVfCqjVgzlZJ5IXWVNO3qzql1o6ch3u7RYVtG6YN8HvZjX
	 VqSlgjqh9CDJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1BE852F3B;
	Sat, 12 Dec 2026 14:58:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 17:58:07 +0300
Subject: [PATCH net-next v15 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261212-b4-cs7542-ethernet-v15-3-97afd80ff2b3@gmail.com>
References: <20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com>
In-Reply-To: <20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087484; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=e1YOeL+VQAXmn+uSSl/GQPBC8rKfNBKn34HuhD7KU2U=;
 b=2yRX0Pfc+dJv1JF19MrcvMIagWM1XWGd9K3tli03EaubjC51P7+3LcLt9d2KIKtQVVtjztdGe
 QpuAyaXba2rC2qoLIJ74aaRWv1zQz1HNvjcSD0nVtanNaYFPELBtmRg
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
index 6daf09fa2f1e..8fc40589b117 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7216,6 +7216,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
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


