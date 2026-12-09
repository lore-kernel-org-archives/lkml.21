Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842602;
	b=3JQzIGDvrNev9bbx38UIePLqXj0y852f+Ds8EKpB/Fod0m8upmwgdDOiZ0DRcNtvvFPD
	 yXhZIanFhfi+7dBTCx3+c8Nt4tjxNOgjowfEmi4KVMW/L4QNFaIVVu8MV6bkEIwUxL5Ak
	 LyClhsI20WhC6QdOIEu9Qfli2h3u9ay3G+mf0m+lVcoqXiIvVtd+xoah+Ji1ejsf0p/jc
	 aTiicfd/8x1ZiX+q2FBBuhQhoYyOJugDspnN79PZw1JwCRmApwvoMh63+njGLE6IhUxms
	 IJxfPswzO25hkenL+39GxcBRHR5aCIKaFf1r6h54dBHTAvRvm+4kXQ1oBPx6hwBMe5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842602;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/fv28uLGG3c4rizy2cv2EIr9ZPVdAnbpy8Vo8TZGTxs=;
	b=T2F5mPzB3LWEtVEAHc7o4BtD6iAmjZZuPryc0H2tcZQy6EZx3qB5YC/0roff0V4D5SVH
	 v5s4wmLV5GhYUeGLE1acj9omEodFgHolrBJpqlRBtF574kh2hDpezkMp7hfE+NN9Smzet
	 jxFepMkULaYG0jvOwzGZZ9kvjaTSoXS1BTpzau3BcoHMVU8DS6dmY4CIIaKiaMlci7feb
	 9AYohlux7BDTDxAwN33Cp56ADXFDPfvZfIlz4tMWPGfuftm+fkOtBCEiJazo29naA7C2T
	 sSWOG/RLp3bLbWJxFItcXqmkeLpAyn47b4eHHvWBrgh4dZk1TSQ2SkHUvFWSg/0AjLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkriSExU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E347606A331;
	Wed,  9 Dec 2026 18:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkriSExU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796842602;
	b=nngHti9Uk9erz++Fr804Ij/OfCGeNiHntGKqQoWsyJ3ACKquW57kuXbaU1Bpo6rZ6g44
	 HnhnSx1A3S4Ub46uJsjBUiaUiryyNWOpMqSaLJnYmkSklG7VeiUfcznFWu+NxvvC3zeS2
	 PJZClcz9tmeaCESQr4ACb9ZaJRtvSctGz9kfDUJEze1OlLkUz8RHvFr39vNzD8cp5hjzF
	 eN9qqj5JfSfcehVU/tKg4zaBJjChDCq9MtTZIsEAZuTu8uUTydjDL1WTTPsXuxMznIKry
	 y1B5oz7B6wejAX6BOYeJBvK//MOrTziqaPuUj+b2Zb/f1VD9hUho/A1qDpPGUTMmdog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842602;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/fv28uLGG3c4rizy2cv2EIr9ZPVdAnbpy8Vo8TZGTxs=;
	b=MxxPlYHWduyYieeituuDh1IbHfoY7WPvbk0IusBWUX6iGyFPJr9+q7OyjkiqSS1f+MpR
	 z3bXRJdW/hPAvzWwq1E6hKloKLcalC9uGkH7yDIUxCCwNLERt0sfixM7X5JUvyQ6lfhL1
	 PIzuryAqxnwOkEvUzmtYf0Cbm26f5mhRbLosk1Hcd9pvz9fF2K5gkAQlwT/IRfGZnFFte
	 6bmft2ukHNpUEhI2t1DpqSZ3fmm4EfOEN38dD3EUczcMR7mCeJKjk7067n8Z//AnBljd8
	 T/VaJkIcVCb6RCJqYG32Y6O3cmjQJxst7JZraDrKp09rYyFN2hhwfhrU1v1MlO1UeMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C86C1F00AD1;
	Wed,  9 Dec 2026 18:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842602;
	bh=/fv28uLGG3c4rizy2cv2EIr9ZPVdAnbpy8Vo8TZGTxs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SkriSExUILkySHQLMlAwo2ECmTLD7h/WOvBQg3XunfRDA0YavPUAYlAzddBgJtB0+
	 KMZwSF0RCtXe8m+wtEN2fneMnh+aSWulZYgTvxGLIsR25wEyadXrgpKH7sXo9SK0hb
	 lo0je+H9141ZBjnuSy13KoFrFIx+9vujGBDERm4o7yIlcMHFC/Kbaj3+sQ/v5kaG2l
	 YiQCFerAzTnCd39ZvgDe3UdEfff/mkhBmQ1yJ1XDm8cEUtGq5TPubiM+hLjwbgoDC5
	 YlgS6J1xbPIf44/11ul404WY/uOlcQ135s8q7FsuqdkBzCfG28Hwul9XttBkT2e6sA
	 qTkSLEZG7NbCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0052A51B0A;
	Wed,  9 Dec 2026 18:56:41 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v8 0/3] Add Cortina Systems CS7542 MDIO controller
 support
Date: Wed, 09 Dec 2026 21:56:39 +0300
Message-Id: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzU7EIBAH8FfZcBYDw/BRT76H8VDosItxW1Nqs
 2bTd5fWg02JHiczv/8M3FmmMVFmT6c7G2lOOQ19KdzDiYVL25+Jp67UDAQYKUFxjzxkqxH4tUs
 Dp4BIVltygKygj5Fium2BL6ynifd0m9jrTyd/+jcK05q3zl5Snobxa9s9y038tWaWXHADphOtI
 OWxez5f2/T+GIbrFj7D/xwKVwKNJqek0+rI1Z6biquVa6uaVkQFoI8c99xWHAsvZ9sYREDbVVz
 /chBYcV14aHzjtfRRu+rtZs91xU3hAI6UhBgl+iO3e14fb9efD0IJ6cFSG/d8WZZvWn3/MUICA
 AA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796842599; l=3879;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=z84gKxAidD0DpNB4dZ0lwTs02Zvr5GvCDTf8opuVhFY=;
 b=sO7sPBeD73+7j+8yZIF2gK4riFKi/Qg0BfaYVLmhpPAm7kga20YdRH0tMVFKr77VECNfCkJqL
 WBKFHtakPkhB4PUXbjtXiMkW0LgiR6rEDRIYypdfqRHDU6bWBe6LjIH
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add a Clause 22 MDIO controller with an APB input clock and bounded,
sleepable polling. The driver accepts a requested MDC frequency and
preserves a nonzero firmware divider when the board omits it.

Changes in v8:
- Allow the standard clock-frequency property and size the transaction
  timeout for the selected divider.
- Drain late completions and read the data register before acknowledging
  DONE. Reject firmware auto-poll without writing the controller.
- Restore the divider after system sleep. On Almond+ the requested 1 MHz
  selected divider 75 with the 150 MHz APB clock. Verified read/write,
  timeout recovery and device PM callbacks with a perturbed divider in
  a RAM boot. USB Debian automatically resumed after the RAM test.
- Link to v7: https://patch.msgid.link/20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com

Changes in v7:
- Clarify how the binding treats firmware-set MDC and the absence of preamble suppression.
- Simplify the driver commit message to describe the final behavior.
- Drop report trailers from new code as requested by Andrew Lunn.
- The driver source is unchanged.
- Link to v6: https://patch.msgid.link/20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com

Changes in v6:
- Give the scheduler a 6 to 20 us delay window between MDIO polls.
  Keep the initial register read and the 10 ms timeout.
- Verify immediate completion, normal completion and timeout using the
  Linux polling macros. Build the ARM driver built-in and for OpenWrt
  as a module.
- Link to the report: https://lore.kernel.org/all/sashiko-outbox-251027@kernel.org/
- Reject clock-frequency in the binding while keeping firmware-set MDC.
  Validate the Almond+ DTB and reject one with clock-frequency added.
- Link to the binding review: https://lore.kernel.org/all/179644615714.3146.7992850630581806957@kernel.org/
- Link to v5: https://patch.msgid.link/20261204-b4-cs7542-mdio-v5-0-c9b9b51bf58d@gmail.com

Changes in v5:
- Rebase onto current net-next after the HiSilicon FEMAC MDIO driver
  was removed (Willem de Bruijn).
- Pick up Rob Herring's Reviewed-by on the unchanged binding.
- Link to v4: https://patch.msgid.link/20261127-b4-cs7542-mdio-v4-0-0e37fc0c47d5@gmail.com

Changes in v4:
- Enable the required APB input before accessing MDIO registers and keep it
  enabled through bus teardown.
- Clarify MANUAL transaction selection and preservation of the firmware
  MDC prescaler.
- Link to v3: https://lore.kernel.org/all/20261126-b4-cs7542-mdio-v3-0-35739a0f3225@gmail.com/

Changes in v3:
- Use sleepable polling in the MDIO bus callbacks.
- Describe the experimentally established APB input and allow the inherited
  optional clock-frequency property.
- Remove the unused private mii_bus pointer.
- Link to v2: https://lore.kernel.org/all/20261123-b4-cs7542-mdio-v2-0-30465e831853@gmail.com/

Changes in v2:
- Drop pending-frame state after Andrew Lunn's review.
- Sort Kconfig/Makefile entries and retain Andrew's Reviewed-by on the
  MAINTAINERS patch only.
- Link to v1: https://lore.kernel.org/all/20261123-b4-cs7542-mdio-v1-0-626d0a0e3b4d@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 MDIO controller
      net: mdio: Add Cortina CS7542 bus controller
      MAINTAINERS: Add Cortina CS7542 MDIO controller entry

 .../bindings/net/cortina,cs7542-mdio.yaml          |  56 +++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  12 ++
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-cs75xx.c                     | 230 +++++++++++++++++++++
 5 files changed, 306 insertions(+)
---
base-commit: aea6deaf6b3c8a204242a4ca1fdb26e8e74de5fc
change-id: 20261123-b4-cs7542-mdio-ec44e757e824

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


