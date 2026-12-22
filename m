Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930466;
	b=2RK2y6C2Ol7Ui5SZOCyDtZYO4TPNNJMdAK0I4hkgF8Q+i6r5GcX9czMUFblO276sFnEP
	 SiYJvzsu/0vmQ6XGJ5Q2adrPoLtogzraG9JFpXeSoG5QRV6r6EOJbV+KmkydUiYi/54K+
	 nvgQnva3ayfbovinnBNca0c4xhuOG5UN2nAZBJG/SEEHxn6H50x9a5JyZxBCvvVnin3ly
	 MxJIizF/cKc5YZFRHOcXDyYibWpb/HkJ4tPhDwTxgikD9nz3Jom+pPk3d95BLS2iwqa3y
	 gBKWYkKeISK7zDqOgvS6sMuaSVD/Pv5uK9IDI9bsbiuNVc+A8gXbp1f+3SyyTihxcRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:
	 References:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=ynKso/1a7hXDnH5RxmiYxpXz9DPYb6psNl+pJA6OBeU=;
	b=u0btG34hwDXIz7wljQiqfoikzY1YddxyTnkpcMco23TN7zo3Cw7H9lV7lQGy9ZjK6L0C
	 eCMSm2xnQ06oGiHsX4cIrxHkTTfaf1zvUiSOFAR9hNwGo3noCSl/q6L8c3uep6JtU+lMk
	 8ReGVd4OMqnbldEil4MlYPSPo9JThFuB73MeHyH8p2cBQby2H0P+tK/FIsOB9Lr9WreQV
	 JobHD1EzpSM4FoC6e0xGITcLuTpe6YXVrIXZbl0bWbxU/taG66pPiKVprwzbasPjbd6h/
	 xrrt1n6f3tbBCagEME6TyWRh50sbcaktgp8A5LunUiCdNmDtnJodNtO1hErsIGlcFSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuseFRMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BA5606A682;
	Tue, 22 Dec 2026 09:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuseFRMA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930466;
	b=nJ3F+/VQk+WndWqwWWldErY107XMRNFjtLs02fVPqH6seQQrenAVzwICt5TmI502w3y7
	 pu/SQgowr1Lo18oiwQ/J9/H+hiYDNgkociKe9lgD3qkZMiQqjetebv8GQDZQoPDLcAnAX
	 AxbroRNXolshGYuzHsBQSTF4QSt6LFrDPU1tOPQ0VpEekJbLlynss5OAJsDg+yY4s2020
	 TouImpmmuhx9QwaOWZWhEW/VmsO0jxtATg2GX/HPodqbhP7NIE0RUkwXyaXxzLkbsI6WY
	 PvroVEw4w1ubJ8cKbSM+grj6Sh9Drn3SCUB3h9OibQ6+nfn8s+8wfxsBfOyk99apHJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ynKso/1a7hXDnH5RxmiYxpXz9DPYb6psNl+pJA6OBeU=;
	b=0NVmAuoqKCRnfyPzYNtBfG6tTC6xT9GFEKOdpsmC5JE6WVrkwrZREw53wmUhiGZVy5S5
	 XL3PJOGkFOOs5nQZD9whsvO8cvHC93fmivVjiVJnZUxgmWUHQr7VeQ+13zxKCR3i1p1z7
	 yIexmDupmU88cS+BP2KZDy8MIqXNdBJ40kLEsWzpCGD4G4cTbECeoMbD2ksAGHWCbkj/U
	 NiDS57HNc4/GtnPuYbJYRwqmtddLa3dO3Z/7onAxn0ZcyKdqZoU/yZdw318Ir0AyJ62+l
	 e2b3ZQIxC9beEVC39TFXmpFaWqETl9j0udprqo30pOne96IajBK7OpEgY7mxFl0U2Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 948951F000D9;
	Tue, 22 Dec 2026 09:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930466;
	bh=ynKso/1a7hXDnH5RxmiYxpXz9DPYb6psNl+pJA6OBeU=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=OuseFRMAjrJhIz5xCMVbUlK4zh708UIw0Hby+QEs2YmaGbZ9YlLsRJYK4r6wm12kr
	 vwhaS0Og1lHOn2gEc/pYnCqb+z3CMmKqQej5fuUR4TGI/PCVyrHAwYRzvht2Uz7FZT
	 CiJ9q8bluFHVm0ODJr0a9afGnmmTGaugB5pXqRrMPmxU4edQeR47QAjAQWK0aG7XCj
	 r9YPsnpi94ZpH1meowed3hZ3RcgFXs531RHm6h5+v2OlojgrATtk5KpBu9yfvFHtev
	 jux5ZFMt7swTLkWBNOR8F4ZmS01bsK7qWqXkjbSK4dUtlkSI0Q3rIkv/0+XdrOPhr+
	 4LINxTERQdcVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20DF1566C5;
	Tue, 22 Dec 2026 09:07:45 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:45 +0000
Subject: [PATCH v2] dt-bindings: reset: amlogic,meson-reset: Add SC2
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
Message-Id: <20261222-sc2-reset-v2-1-e9f9bf2457d6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOA9KmsC/22OzQ6CMBAGX4X07Bpa+RFPvofh0C4L1Egx3Uowh
 HeXokePs5nMt4tg8pZYXJJFeJos29FtoA6JwF67jsA2GwuVqkIqWQGjAk9MAVA3ssAcTVq0YvO
 fnlo7761b/WV+mTthiIFoGM0ExmuHfTzFlMnA0Rzg1y+j1lsOo3/vP00y5v7NTxJSKLNMVtVJY
 X7Or92g7eOI4yDqdV0/uLbbltsAAAA=
X-Change-ID: 20261219-sc2-reset-cad16c5cb06f
In-Reply-To: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930465; l=2185;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=VJkIKLQ/l9w3RA9TWD4Bft8fh7IQc3fVWGYzgZ1BZ08=;
 b=jxqk/6Jq+ZC9qsuZNXD8FohE/JUOU9YWVjlLRmL7VLnx6beGwE1e+OuHYWdSy5u5S10JIAUG3
 eGRErjxD6mHCQOPgvJqQ5ofJrvL/Da17yxd6QyJdu9UUZ0zPU3WMvL5
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The SC2 reset controller shares the S4 register layout and numbering
for common reset lines. Use amlogic,meson-s4-reset as a fallback, as
on A4 and A5, so the existing S4 driver can bind without changes.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The reset controller bound using the S4 fallback. USB gadget
networking worked. Individual reset lines were not tested.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.
---
Changes in v2:
- Use amlogic,sc2-reset with amlogic,meson-s4-reset as fallback.
- Drop the driver patch; the existing S4 match is sufficient.
- Link to v1: https://lore.kernel.org/r/20261219-sc2-reset-v1-0-74419932c585@gmail.com

To: Philipp Zabel <p.zabel@pengutronix.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org
---
 Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
index 150e95c0d9be..572e93040e80 100644
--- a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
+++ b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
@@ -25,6 +25,7 @@ properties:
           - enum:
               - amlogic,a4-reset
               - amlogic,a5-reset
+              - amlogic,sc2-reset
           - const: amlogic,meson-s4-reset
 
   reg:

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-reset-cad16c5cb06f

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


