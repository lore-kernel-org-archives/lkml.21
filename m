Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999712;
	b=xiWLhMrAeeXf0Pmy33KoNDI4QJ6QBp47DRMQby1YhfGbk3SaAC5smEUmle0vwborTziG
	 a/hy75b0y2cFKJi7p9chykDFMrw0NBkZLI9IaSrnij82UZ44RWkb9/qpI0hBIuLS27dI/
	 vn4Th9EyhwH/LS2Qk7+6GF+wQsLI5ShfL/WC0KZvqNyqBO+Tqpgc/vup3+9ARVtufqPj0
	 Idft3HAjjOV4eaml0sL+tK4DUEvLPyFsn7fT6cXvBs/ZKEbps7ZaI96bIKRPxP3SWgrVy
	 T3ZxuTkPzDUVnWVv0v+CSS0mazUVvwMjlVAE1ElwIXnGvfHtaKtTL7s3AW70rio3KRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999712;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1AHVRzCL8782T+A1JE9Fcs/39YCjsaI/dGsoqR0j2Bk=;
	b=KbAanqKy6xqYT/WTvdxG7f+3RIMEPaucGn+L/jllOija2+Y1lPD6GbeaHepT+QIqXvyi
	 kUYVzNuyI5K2WcY4oKPxmNj+liEHDma7hbGR2uxdpFHSNpNkiN8kcpHoFWYKmk4S3WZh0
	 nKerOMK04v2srLqhJ5A0bIdbrD3cgp7iHPU3Hspnq9jOkOrRbfhzhcKmhCglKEyTVmvyg
	 ewCCyNdbIc5zBXJ+nGLgXCuCYFGkpnUdelABMY+SS5BycA50wH6xzV5oCLTFKd6EDl/Fz
	 1OU3knBwHFlUPtxwp6Ejme6+8A42BfUIGnR+jFrtx+0Zrd3PWmJ6HVwbahw8UewxoSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WakdlWCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D806D606A325;
	Fri, 11 Dec 2026 14:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WakdlWCV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796999712;
	b=SQhTsPhHmgjFruT59G1jtvfzVrJlctIS8OGwhyMsWm3jiB+2cysa95U52sonq9ypCWq6
	 giUcqDnkkrNvhA/En1cpuslIb1UjQV0bjLfyWYH+jL4wwNhedE24Da8eXnS2frGDvmSOz
	 tBI4fhkkRSab8QL9b65xkKXbT7nHK/NXYMV1M9Hyj4A7KOFJKMtgTuCGlV/sQ3ZJpUqT2
	 kQHOTrvW05pwB7BDKTZjIduQ5zva4asTFVYIMYvGB8wFMKaOVD4nsk58pO0UrbQGrxsRh
	 w+qOsWFOnmEngKXgJABgICK7hHbAVtjROmSdNXyhma3193+X7ZU/8sKI/g/5njL3FoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796999712;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1AHVRzCL8782T+A1JE9Fcs/39YCjsaI/dGsoqR0j2Bk=;
	b=UpLUvlt3/PLUHBKuWZDSvT+VVBF3lCIkqsPZ9LG1eeoq+Q2XajqDARGDwKu9GxR1oSJI
	 D1GIMvEkzl5AFr29iprfKJDyh0qRQxHo+ezhf9By25nB2JsAGrVFg9+xiMxTOG2F5A4NY
	 U1bTFcRASjOd/D1XhL45YluBZlHGStCrXZxgbMY6FtMFgJxv6LvvpnCC2ntTFxU1AF3lh
	 nF3zthg9s9/ugYaLBx8DIn8dT0qtEOjZ8znDLiO6kyXz+qdnlRmbtPZ6XFpcq5myYf61E
	 jy258DjsfpkfUb8SL2Gec3j+hX3JuCJFv92dPrP5/fEZNIPRIxJY+RRRiRqZRqg0N+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1EDAE1F01563;
	Fri, 11 Dec 2026 14:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999712;
	bh=1AHVRzCL8782T+A1JE9Fcs/39YCjsaI/dGsoqR0j2Bk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WakdlWCVcB7dj8nr58ZL18wVcAvmWBkrlaSQzi0XqsL+5oLM3TMNDBpkS2LoI+zFB
	 kns23ma0EeDwoCSSswDjvvIxKZQVPpZqKcy2PKWNg4W1nQLMLZ76Xu+K4qdgakE8BC
	 xdRFfcV3DteT6b5Vn9wmZCzM11aRYQ5qerP6RuhjJTD2b9fwlosGE1kwHFQgza3xF6
	 oRXLKjvybXf/KL6eZdA2toxRxb59BPYjGM/dOyVQnQlcHGNEerjCbF2UX4LSFDhVIO
	 bi2ifqis0f+HiI8HFC7rSrUaaF92RWyqQaci1FOYFDrKLWz5fXfJD0EVrLAhEOt8MO
	 KO94cU5YguHug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90D6B52885;
	Fri, 11 Dec 2026 14:35:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v9 0/3] Add Cortina Systems CS7542 MDIO controller
 support
Date: Fri, 11 Dec 2026 17:35:09 +0300
Message-Id: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzU7EIBAH8FfZcBYDw/BRT76H8VBg2MW4rWlrs
 2bTd5fWg02JHiczv/8M3NlIQ6aRPZ3ubKA5j7nvStE8nFi4tN2ZeI6lZiDASAmKe+RhtBqBX2P
 uOQVEstqSA2QFfQyU8m0LfGEdTbyj28Refzrjp3+jMK156+wlj1M/fG27Z7mJv9bMkgtuwETRC
 lIe4/P52ub3x9Bft/AZ/udQuBJoNDklnVZHrvbcVFytXFvVtCIpAH3kuOe24lh4OdumIALaWHH
 9y0FgxXXhofGN19In7aq3mz3XFTeFAzhSElKS6I/c7nl9vF1/PgglpAdLbTpyt+dNxV3hscHoE
 Rtwst3zZVm+AZbgZASBAgAA
X-Change-ID: 20261123-b4-cs7542-mdio-ec44e757e824
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796999710; l=2244;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=0lgshRHrtUnOoy4IZemRNF2hNqmoMIACPxoHxmx4NdI=;
 b=k6WN0DppAu9TIR/oJPUyll7g1eWU1tgU9ioYdMfoe/+6JL88Ki4tBj0303+5WGPKkauyJ3H8I
 VgL8mZcoLfUD/DxJARIuqyyK5PJclgQYi9BnxZAFw374Oh8qiWJbGZY
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add a Clause 22 MDIO controller with an APB input clock and bounded,
sleepable polling. The driver accepts an optional upper limit for MDC
and preserves a nonzero firmware divider when the board omits it.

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

 .../bindings/net/cortina,cs7542-mdio.yaml          |  60 ++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  12 ++
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-cs75xx.c                     | 221 +++++++++++++++++++++
 5 files changed, 301 insertions(+)
---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
change-id: 20261123-b4-cs7542-mdio-ec44e757e824

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


