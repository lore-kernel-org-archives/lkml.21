Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076446;
	b=Wqnt4S/Voot29XD77+cEaHrUuXBRKTMMJBh5hmR2JvTPYPyVOLXUjKUZ/iCaNnlW/Bvb
	 FqCnR2keclv19ZaTaGyVmbhEDeFpIfF6kB/dOhnZKaAE6o+26pNYrq2y4ibwF3jOHV+y5
	 Zr3zSpFBB+uZzfPcjTDbbN9/vAgoZiI4DhkfmEqFgu4tslAyWoCWgNKqVRFhPMCEKldqi
	 2PYw+vTr0dKSCluvO0M3oSmxvzKnkre1lsncoXBqTZhc//TZl158T42sUumkyNztP8EbD
	 VheTvLJBd7O6uEThojGrpqWglPfB+v/tfmW6zghLv2XWi1GsZd3zbS10HPCgKgioHNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076446;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=s9Ik4whF8//ADNoETedAHnJs+f0xD5cIHhebvwD0vNXRGPVAdKXZ2RQvNfpO4x0We1l3
	 G25khK/TtT1g0yBKdFEV0RVcfBlfLiOgxZP0Pbq9A9ZVGpOqigA6Us0JbdSvLvJwRBj56
	 8F1wNWaukpAjIK7FYweNc02cFHU9P1O+2U5EOiBOkw94cXKyJkCv2o8j13HO7T26B+TDd
	 Lk4JOFThUsmH7IT6eB3iIWwjn/S9b5auYhjU9JNBXlZUg9K1uGNl62WBbWKzhQw7FmnZ9
	 PiWPbYAMrETFqWXtwuVpxv/ap4O3fD9TC8UD4pxC6AkI1RMJDfuMUej1DCnXJ6qLbgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD6Si2Wv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C1F606A32D;
	Mon, 30 Nov 2026 22:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD6Si2Wv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076445;
	b=URIf/TmqZWiyXRITLmdjrVU8p+n4mSBgYlQoyMqYp2y3sQv2G7drIi8KAgGC/ORwReyF
	 hMX1xaxOydECG2XgVNVyvncjGvzLI+yNBMVm1IFcwBVPT7nwRqBroijeUpGWtlZV4OLH5
	 R/03sauxjsDC6vwdgMO004NQ3mnvcnI1YTGt+jjZyf8p51abMffoiPsPdZxo4JJTOQt+D
	 082psEB8SV3Lwp8I3eRC62yadBxQN53vkYnt6HzwtpXD9LX2nTqjPx66l4xRnijMjcVVE
	 K37kkPDpm3ktwvONsSdbsd9vNWwUxY8aHMORPRO5c24upBAo83FPBMyQFtadC+v9KwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=pRAwCIXxHOeVAjUWSUmvmUcrTRUX063IUeIuj2c2Ujj6CloKYl38bhu1177Dfb48MDlo
	 Te71Cq1UUXYI8W5LboiObb88/34wPi7puTHWVmoR6ok+tKQqxbEQ90drP5PKrMxDXKz6H
	 9JqZFt9HOYwmHo7PCjohiSj4WXhFsIZ9qCMmr3JPBv7GtdUB0yzS9I5lBJ47L7c4kxkVp
	 Q0rUW4uDV2fA0u4BhdVJWXv1yzJxWenFwJTavan9FT1PWwTbHcDOQP0t+pj4rsjvFGn4Q
	 euUi0iWGx+pK3Cfu2U4eJSg7d8mxtlGFnNPmG429B0o1yYafIQ/3S4DmdObrr6GR80Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9FD911F000C1;
	Mon, 30 Nov 2026 22:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076445;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MD6Si2Wv9L3n0Vr/ZQxTSz4e3d9tXtxWGpK2s6cnUKaleXyhq0JuVWwNsV1FSjJ8b
	 1scqzRANxK25UO+tTK1gyxX4m4vfkiZTxqMLNfZpFyza9KEA9+JHxOacQq1D9WyZVv
	 qEKzqMyOnEo2YeMPmJsKvlwImp6YjS76bY2Lov0Ep1lWTqCeUjVFWIqq7qxtJRiPfe
	 ChAj02LQe/7JOO1D8xH8vZWpVCcLbs/4pyyuf0xHUhsSeXxwL0kFVkphT9tk59A+ar
	 QYMcSiDgIrKKpDu5zYbgZC+Y+svYyFQqtNE/qPUvSgtfGq6A/aRcZBS0Qo83kXYI+u
	 OY3CsoK2obgGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C47B4EA64;
	Mon, 30 Nov 2026 22:07:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 01:07:10 +0300
Subject: [PATCH net-next v5 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261201-b4-cs7542-ethernet-v5-3-0c079f9c8b1b@gmail.com>
References: <20261201-b4-cs7542-ethernet-v5-0-0c079f9c8b1b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-ethernet-v5-0-0c079f9c8b1b@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796076435; l=937;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=DBRJjVV3hiiIbRTZ8foq3X1SNngfkVeImNSp0P0VJEI=;
 b=Iyb5su0Yi3VcdXDXrXW005xzRPth/CIYfAq61hW7Lfu0+x1C0VRMw3EF0cUKQ5oMYN1uebnqv
 XvOx5hDGzE0DpaTKsTzRcRol3SGsjAYzIw9ybIhQKgO/nOq7R+1DLGH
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


