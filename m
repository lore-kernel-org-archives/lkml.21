Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184317;
	b=EIN5ciXHHVoK/DELIRczmA54tL7qsOKYaz90eAuOTtE99k6MDDfdkjIvN/3V0VFZXVUL
	 0Qe0eoGDXPg58MON1cZFLSFlZfWKWpIoSnydb7cNOISRdYwNDszyk/5edViX6xWN9lC7B
	 xDylbEwaQ4mQx52ohxBHj6wHCL22CPCm/LEfm2Fh9/ECouh2m8L2OnbAqQ400MkQsxkXM
	 4U68BJ6DXlaag8tz8ipit7vcSZqanm8e6ykxILA0FutJNqgZEnrtrtw7dN8kUWWBpdane
	 ooWWlcARXc5ZTHE9z+Q6Fa0/8ri7GMTlifpQnKwm8Voa+ANbgNUHtV/gD1TzI12N7oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184317;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YNEnHNaVDHCzKToTXHRismJgkSOn6ONgJBK8DVoOva0=;
	b=u1XR/pt316E/qSjZHTSlzlTlw3YpUDfAzZAZBhtnNh/2xoIAaWT3p6FR3mt+BUkNRdlA
	 5sltiQvUVanHP66/tdW/Knyujhkpcszg1fgH75RB6cAAQdgRXrwarJSNVWUNvZfFzPBd2
	 Pj6PS+A7UToUYnTxn58hvQOAn1SPm/tvYg6fmdpI//WiNZQecgUwskGKQ4QrsET2PSCqT
	 KsDMsA7inFuXyfbK3Jz0lvxxWaOGgFEaE0s6edHXR1SRyYAoEzeSokDkQFBwV8PaKmyJR
	 V/lsl7QJK06Fx1KeyOAA1BA7mr+W9UHJk696C5ZzIThRszQiUgU9IkfvduTtew+NZDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nu7ZKKJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75309606A31D;
	Sun, 13 Dec 2026 17:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nu7ZKKJr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184317;
	b=22sFS1J/X+8n4+cqBbHiI20iOHxGc9stt3QVn1W2OKsIk2Rk0ogHZEwA0bf2lOca6xVt
	 BeZqgGRSxnS4/JwI4H8If9SuYYAtXItKpLXzkhH0IbYEV8wRJzN6PU/gt2hPSTIDNcJ1R
	 ej84ifmqJJtRFGS4LivoJbdj7sU0N8+bH/IRJTzRCtB9i2Q5LnhIsQuwgiNN7aIMXaIRV
	 1X6lNGELO8oBKPCKrhNrLfpF+MOlIPkuYxWv13IMCBBojaibXmjbfPiXUN000Qbl0DWPU
	 PEkjp+Wh1NBaWwgxkU3yqRQVV3vG5oeMwq5QYll4q1HsEph9QYEWeXIEGZOVobUzcoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184317;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YNEnHNaVDHCzKToTXHRismJgkSOn6ONgJBK8DVoOva0=;
	b=wdX/l1YNW0bh7ETgyVStkw2tB6LyFViTCQWetuHKzHz4oqDvSYGgugO9Jo/+VSwcNXtU
	 dUsf9XYMC8k4fjI/E3PxgTBbQrfI63JYh3vG4Ekg6+o6b+R/n4tduQf+TxSEhQzH8z9/f
	 LqfuO7zBY6WDcIOm8rLdMUV4q6DIz0f/pRq8ygnYTHWowyH/4U77lLS5mGPQWH/83gipF
	 NSX/oVb4YHl8PKKS8sHZfInQeNjlUSJKVUT1RLvGNy3E0Q1FcjnQzzHBH1r0aFdKFqOlP
	 rH0j3Ck9AaUembrCFfNXf+UUHYTncKpHaPa36SjzWTrbPgzFYIcAhOBQCovz6sSkwew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FA241F00936;
	Sun, 13 Dec 2026 17:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184317;
	bh=YNEnHNaVDHCzKToTXHRismJgkSOn6ONgJBK8DVoOva0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nu7ZKKJrobWZs+8XPIsd5T+k0ubWBAje9rPTbwXUI6B5UOaNeloHsTTTlRqWCPpPU
	 XkBCG0oV9KbCPJXok9t1wotrvqeJ0h3uAC9e4ZGbzn2vbTdF3z3G8auz91y8Y9b7p9
	 vs8e4fbXKFjbUZBbz7ppWMBh+LAWW7i9csZeZ+iNqCkcX/AygSTeTjmgn17DCF3xfS
	 SsUXsBXRTt/zGNzLwst72WVhxv/A6fvwedmlAf8BeiiFYd5+lQtvzRRNr1HODdpSa0
	 MQnpBNH/EpYtFPvT72zpefrH22yh0kvyA/ek5Fg+4oJYyRhB6LAOtSQRWTmykcRRd7
	 gmF63nn4FLiCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F53853611;
	Sun, 13 Dec 2026 17:51:56 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v11 0/3] Add Cortina Systems CS7542 MDIO
 controller support
Date: Sun, 13 Dec 2026 20:51:54 +0300
Message-Id: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33SzU7EIBAH8FfZcBbDDMOXJ9/DeCgUdjFua9rar
 Nnsu0vXg6REj3z8/jNDuLI5TjnO7OlwZVNc85zHoSwAHg4snLrhGHnuywZDgRoAJffEw2wUIT/
 3eeQxEEWjTLRIrKCPKaZ8uSe+sCEufIiXhb3+nMyf/i2GZcvb7p7yvIzT1734CnfxV5kVuOAad
 S86EaWn/vl47vL7YxjP9/AV/+dYuBSkVbQSrJJ7LmuuGy43rox0nUgSUe051dw0nAovbZsURCD
 TN1z9chTUcFV4cN55BT4p28yua64argtHtFECpgTk99zUvG3ebC8fhBTg0cQu7bmtuWu4Lbx31
 Hsihxa6PXcVB2i4K7xToLSToK3Tew6i9tj+G7EFhJTI2ai9EHXA7Xb7BmlNXM4CAwAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184314; l=3969;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=GIJhuXDUEi81/xdF4rmeBeDwEqxUDmSwOrOwHipMvnw=;
 b=myYsIVXR3UeTy0sF1rJ1wOz/gwgEouXxMmqqMEl8PyVt2EfXrDjQAyD6ARO2TIjm/3j6BxTju
 cl0senLqsj7CyiySeTQajpvVzkm4paGQ4Ol+9YBDIPSN8KXIt11a7tL
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

This series adds a Clause 22 MDIO controller with an APB input clock.
It uses bounded, sleepable polling. The driver accepts an optional
MDC frequency limit and preserves a nonzero firmware divider when the
board omits that limit.

On Almond+ I slowed down a PHY ID read by setting the MDC divider to
65535 while keeping the normal software timeout. START stayed set
when the read timed out. A second request timed out waiting for idle
and left the address intact. After the first command completed and I
restored the divider, a fresh read of the other ID register returned
the expected 0xd036. I also checked PHY ID reads between the driver's
suspend and resume callbacks.

Changes in v11:
- Wait for START to clear before changing the divider or issuing a
  command. Discard a late DONE before starting the next transfer.
- Keep PHY reads available during system sleep transitions. Check
  manual mode and restore a lost divider under the MDIO bus lock.
- Require COMMON_CLK and describe MDC rate selection in Kconfig.
- Review: https://lore.kernel.org/netdev/179717394912.3136.14724983774892054825@kernel.org/
- Link to v10: https://patch.msgid.link/20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com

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

 .../bindings/net/cortina,cs7542-mdio.yaml          |  61 +++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  12 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-cs75xx.c                     | 257 +++++++++++++++++++++
 5 files changed, 338 insertions(+)
---
base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
change-id: 20261123-b4-cs7542-mdio-ec44e757e824

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


