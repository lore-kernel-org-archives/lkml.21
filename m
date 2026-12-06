Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555837;
	b=PTY7ZkPNO1s5qxZ/jabvbWFzh2P8hhJI0MZu+7/lLwACmmizRfLQoLhYeknVHRAD9w6K
	 W/5Q3D2Q+qokheRk062eM1WfNHgws92ER9zTdiuqQM1nsA+GSYdAc3qDozolj90LBxl14
	 cxyU3y4t9HdO5uuMdV7n2jzEVmjU5Dm3DT/r6uCBu/sEuuQY5kBWwpqfknppP6zpQyWtp
	 smUAJJt2ONmdh2b2wPFaqQB8cSqOXiofoBE2KmPpL9J38dhxflO9zadXeVaywHRbTa4uH
	 MapZhdKbNJcvbfoTqlre1cKsEM+BIATVBAAt6dGWxp3E50BkA//g9OTwyQBjrk4JG+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555837;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WR5tiYCaaP7FqnkSnETe1Qc+LNgnDPx8oqXcU5wwOd4=;
	b=tSFstsPa+Q9Ba6BQfcBbDpI3IimaPnPo7zIKHMdNRSef3KENewzSgD2Hhg8nJKUbLBsR
	 7PCtBL9lGmG3VSpDGlhrPUM+wtSiCo1x/G36xC9fyYmA3QAOmYpq3WZ7+9ZAJe5ql69nL
	 ZboYn6goQ0fImf2idR/M9zNzVpGISFYw7eXJugtxq2iv15qxwv9XKSh4Pdo00KKfzHteA
	 1Q01aKivIUlQP244rPWDc4U2sK1gFJUcDQatyHvZUBO1CtqBY10mPBCmL5zfuRXGUxYGH
	 QU/ZcnIovKpHuQYGF40S6EI/nwUTprozeEBydc3iwMSSZMI4MsIc7xOhHW/qxiKRwqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzwPZZ9C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22DE606A31F;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzwPZZ9C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796555836;
	b=PScMtPrZvATFTPuNMFQKknBimR4QjX0ErdvYR1bZPNbka7szMe/sHrHRStKDyFo0Y6WB
	 XKeRdBo2IoNBFK9OBpIqlbv1mPWSNDoe8FhHKp3CIkPOYl7vTY6Ueips6v+NF2D1g10Fr
	 1pvOvHr6q4tyg+q3+62Y6qHrk6Mi2oc2kF92ZZXjnQQLEEwT0nDs94OSyv/rjI6mXc/3x
	 ziq31tnUVk/GI9eH9FZHbWBvXJhVnCo4ljbytu6W43bFOeDLoYhVihIzc0CdKshJS1Wio
	 CCJWQ+9nD53lonSC0S7XMafsMR906yTItwFVJupXbBXRT0Muvt3RdrAIRgdnPx7YhKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555836;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WR5tiYCaaP7FqnkSnETe1Qc+LNgnDPx8oqXcU5wwOd4=;
	b=15DPWHB3zNsXdzOgeSMMeghEXs5MYRqVA7t14kcz7oRpEVYbx4ONjEZz0YUDo1MMLtM5
	 0livrOKY4njn2FRfpgVYmPvpUQgn/6UXqcB+r1fwBk8e/DwtYFpTZmEnclUCBvUks9kZ+
	 65tCYilpQHU2kcIh6rh+KBl/KlK5LFkG6Qxu/6SrDeBy0C7luKJC0/FbgqbP/7w5R2LhY
	 4qsnFaHKw7ADS53eBfcSy5kG+69aNQYGgpU6+13X8X9+JmS+gMsiNI37MlHgwxgAFyPRS
	 BL6MDAn6umu+nibD885PMl164OcSjBqfHO58oJtZPGS97VzgyNKS9tGoxlMQUSrLMaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52E981F0092B;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555836;
	bh=WR5tiYCaaP7FqnkSnETe1Qc+LNgnDPx8oqXcU5wwOd4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DzwPZZ9CyTdD+YiUrWhXPRlpL1TTjJDNprvHBaHPbZ/4/ZAYDBmwD2HQWpa+HgqbY
	 OnveT9TnuGmzL7z1vsx9vsPoQ0321+TCIoypmdqxiVvCEI4cNPuGQW1u2WX3xwCq5z
	 Xquo8wFZEXPewlaC105cUBaJEszgVOvrYGjpJDX1kc52G0oHlv/dIw3d1q9tqzmYwB
	 W9ENfmv/mOWrmw2t8t857csEttoriAvcQPA6Z+hrP30gQYjKxEHRKXemlqI0BK/Rpg
	 2MK5HD66x3lfFrmciL7VBxpytd7nCLpUQMIQSF0mRRM3OUMD4rZlSOfPQvlY4yKW6Z
	 NWFI8GGygd8gA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4E4050734;
	Sun,  6 Dec 2026 11:17:15 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Subject: [PATCH 0/3] Add Rockchip RK3308 VOP and RGB LCDC display support
Date: Sun, 06 Dec 2026 19:17:09 +0800
Message-Id: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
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
X-B4-Tracking: v=1; b=H4sIADZEFWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMz3SQT3aJsY2MDC92y/ALdZEsjA9OkNMNUI0sTJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAE3MmCdxAAAA
X-Change-ID: 20261206-b4-rk3308-vop-c9205bf1e294
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143;
 i=thesnowfield@sakurapi.org; h=from:subject:message-id;
 bh=m5xpNu1aVixnJtFJpBiBIrmFBjTjn2WaTCXnQPHylSk=;
 b=owEBbQKS/ZANAwAKAf0QWRfOSKdCAcsmYgBrFUQ2XjtHerYmB2wzB0BqwchqBvDw6xL77QGs5
 iwceMVULwqJAjMEAAEKAB0WIQTMQFercuRbcSOsU3v9EFkXzkinQgUCaxVENgAKCRD9EFkXzkin
 QssWEACDdlFXAaqyjyx0IjyW+QHZwP4Xxwyycc+Y/WsJk69LgfvGYPQuqbAj50+DOUX3dqowo7A
 bPl/haJoczKPtPv6RpB/l2TEUVYwyO1toJJIUFRnJJPvqYGWbJIo4vX4fh8LImb3DA1RuYI9/09
 0dW8NxE1kmcDUYIR2I7BAJowfvJWXdqAOSGiAPDhhebQAxY4ivP4cza9YsinnrYcy5AyTfy9Y5j
 kfJ1JsxGsYSTQMBq/yovarbD6e/nVTo9f9iFq6GEVEkx2Z+IUTLto9EjM3baG+ejnYP/Scszwc2
 nlPWOdI3M5iARaKLKtK6kh7vLuK52mZfkIAUHBo+9WGch9vwNOdcALJO1juhuF8GaPetWChqh/R
 QTZuLEr2Sj/iiXjqDFk+gl55zQTepvYs6zy698aqYo6463Plk2Q6NCwyxcvSFIY6hrkBrMOD0Dq
 BOPFuBixR+LJowqi1eJvtAj9rSk9dOo1nasdqVvyP+QN9QHAOtrI1iuGOh0VhwtsjopU+U432aL
 QnSCgHf9kCwDQON0DAqHdAexNw97Dkzv0wiUXYMe49z/7vBgVFUI597HgmM8y7nVfVZ+kOmzGzX
 PcaBJhp/YJuRtg3h7OYRT9my5XQ+c1sf7IqQhvXUO+HWCnHnnWy7JIt6hmuhgkYUDpM9UP54+C0
 M0neC7RUbWAHaMQ==
X-Developer-Key: i=thesnowfield@sakurapi.org; a=openpgp;
 fpr=CC4057AB72E45B7123AC537BFD105917CE48A742
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/default with
 auth_id=1762
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Reply-To: thesnowfield@sakurapi.org

This series adds Video Output Processor (VOP) and internal RGB LCDC display
support for the Rockchip RK3308 SoC:

- Patch 1 adds the "rockchip,rk3308-vop" compatible to the rockchip-vop
  devicetree binding.
- Patch 2 adds RK3308 VOP support to the drm/rockchip VOP driver, reusing
  the shared VOP 2.x (PX30) register and plane definitions.
- Patch 3 adds the display-subsystem, VOP controller, and LCDC RGB pinmux
  nodes to rk3308.dtsi.

Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

---
Chiyuki Akatsuki (3):
      dt-bindings: display: rockchip-vop: Add RK3308 support
      drm/rockchip: vop: Add support for RK3308
      arm64: dts: rockchip: Add VOP and LCDC pinctrl to RK3308

 .../bindings/display/rockchip/rockchip-vop.yaml    |   1 +
 arch/arm64/boot/dts/rockchip/rk3308.dtsi           | 102 +++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c        |  40 ++++++++
 3 files changed, 143 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-b4-rk3308-vop-c9205bf1e294

Best regards,
--  
Chiyuki Akatsuki <thesnowfield@sakurapi.org>


