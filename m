Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630084;
	b=Z2DZC84deuM8RJrKy6ngpezxCLqLuieB0xXljuE9eTrthVT4Mmy4zmaGcWf48/G8MJaE
	 Q5o3lSIWKgh6shRP9kP88JB85HF7knGtxM6BK+y7KPi8Y0yOvAzFerz1+w3Td4o3hgZdq
	 mwwJ6Z9ZDpbKUlfwZB8K7vWEqFdWzY46gf2y1VqgZsbWBsbnaj+Qy1Lk9sfw9nkPC2Mc5
	 byIJdBIrEqe9Gu/CC842I/CW1tIyBWruWNAAvbL6XFc5J8kYeZRSrcbCyeTrtjPa4Ekra
	 /bkDL7YRjgOBlmVibZHwuUnvPUw5bRXQx78fNPFelU7lxl+rFCj1fUc/gFMgRbKgUXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630084;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vSwdb5r+QDyFeaKxDVX/+efTSxeqrTTYy0s1n80nP70=;
	b=VXw874Zb2sjFldQ+0cBhtxOfTdvfdUdI1jeCQMUHRxZXKEPT4WuIUdlI3bKCnn1vDYsn
	 AHmxViCS9MCrk7on2iVIwkn+SmBHNcCa3Y3IatGao5Mq+k8ZDz8nngn5Bt8AwO/e65fSv
	 MjKtMrViy/5M2bQok+oK7vRcc53zINhhX5IBmQf4AhbsI4KozwptplGr1zuqh0ODEfOGF
	 LOcYOR8Zm79hlWHU5fDnzb/j23pPivA1+SaYWVml0N+4IJzpoI66rS33fibW8vXWOZQDO
	 RaSPYI6coryvAcJ+7k7/ifQQyych9VQNlFAAEdQppEH7NHom/xKBCS1R+9LNQbDnlIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKWFoSDa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568D6606A31D;
	Mon,  7 Dec 2026 07:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKWFoSDa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796630084;
	b=audJeHmIcSRTEfc1HMhVCmdoCgfFM4nYfsoOvWUv1OeY+zupaoFOn4qvyrX7Jymq9ZLU
	 7czgHRZoAbd2Mcq25r1Ujsk1tYI0b748rkML1nPSHX4EAboCyl4BmtLPt9SnfFstscABQ
	 bui7u9UOJNMQsaG9woKBVTmXlppdkkbK96AW3+aEcVDxyoEBXCrVQkDvWctOP8EH39cNx
	 /ZagT77hmWlpd2Z+CKtxxB1XzWWzhjAunRy+T2620vl3oFjsvOKLMNRQQG9etOqMzJXB4
	 4aNHZWQmJTDSbTAsXGmOMnVbaNlb78Lui6T0Itr6ZQRvWnc18SBfZhJis0F1FGyoMOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630084;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vSwdb5r+QDyFeaKxDVX/+efTSxeqrTTYy0s1n80nP70=;
	b=wvEBZifa51ZRWnXWVxvTnoapdEl3UTuVul0UEDXo+tIpzCntyzX8q71M1t2jQXOfI59G
	 DWXEZshIBVQGf803XDQfNEYUErTjn+Z2AcVsYMs+4gVyhDBdY5FSWNurkvzkFgaqXLB5+
	 hJ4SS+tooxvmRvUilA/ecieedTZYOH/MjQD9XKxh9Pobk4t8GtemR8EI4BzUIQr7nyTbr
	 rD7ZxGPoEYk2r+2Wbq/g4fxTbMjKtgy6I7IwkVg+xUxRebTLgzCzqoEtZc07d7HBc9GBZ
	 oyLaDfaXEaxUwlD6VwhT42RfWENH/1kwLQ6ZqcqTZh0EKR31WqTJF+6BU2tk0b7nK5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88FBD1F00936;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630084;
	bh=vSwdb5r+QDyFeaKxDVX/+efTSxeqrTTYy0s1n80nP70=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UKWFoSDaFHHLcWulRrEYw965beZAUgv3zQ/wzqLPsBe/uKdG7nCfdW4Vhr3iVXQlQ
	 n/TRJCI5pevht5oKwRpd/TFTjzVkrsO2LVhA7YJ+cpIQbbDEvaTZkML5v9zdyTAcpW
	 nVuh8pHwL5xR2X5VtU1tbhGXyyDuyt2jO+NJ+WxeWD+CU4+mLxtsabMMI0aowgOLur
	 +KsPXLC8Ivq8jH6oZL3LP9ONGN5CkE1Z9qoMHyWVhybbDHUnODOoOolsKcojlLzV+V
	 I1QcJp/i8Ug7omdAGkBDwebcJpwngo+O0Lw71dIJXi1xLmTOe6Obw5dWIFnpIi4dll
	 pIAbqqOSkP+QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE34650B64;
	Mon,  7 Dec 2026 07:54:42 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v7 0/3] Add Cortina Systems CS7542 MDIO controller
 support
Date: Mon, 07 Dec 2026 10:54:40 +0300
Message-Id: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33PwU7EIBAG4FfZcBYDwwCtJ9/DeCgw7GJsa0pt1
 mz67tJ6sFmix8nM98/MjWWaEmX2dLqxiZaU0ziUwj6cmL90w5l4CqVmIMBICYo75D5bjcD7kEZ
 OHpGsttQAsoI+Jorpuge+sIFmPtB1Zq8/nfzp3sjPW942e0l5Hqevffcid/HXmkVywQ2YIDpBy
 mF4Pvdden/0Y7+HL/A/h8KVQKOpUbLR6p6rIzcVVxvXVrWdiApA33M8cltxLLycbaMXHm2ouP7
 lILDiunDfutZp6aJuqt/NkeuKm8IBGlISYpTojnxd12+ZSOWCAwIAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796630080; l=4883;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=UARhLP80h8G4lxpJP1UJMu6xHXvS3lquOVmIzWuSTKY=;
 b=ANNTQqzDtdJsCFcnUn8l2ZoeGkv+FYcJPXEvapwiJp6X2veMXevg8oK0O3LBjWFgB7TkaD+Df
 eMzHziFbaqUAWj/Rhv7kyD6z2xA3i94/jnZZqIXwSF1fm/6KoYDxzAR
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add the CS7542 Clause 22 MDIO controller with bounded, sleepable polling.
The driver is independent of the pending platform series and COMPILE_TEST.
It retains the firmware MDC prescaler while enabling software-initiated
transactions.

Since v4, the driver acquires and enables the APB input required by the binding
before the first register access. The managed clock remains enabled until
the managed MDIO bus is unregistered. Clock lookup or enable failures,
including probe deferral, return before touching registers. No clock-rate
or MDC-divisor programming is added.

The APB source was established previously on Almond+ by changing APB from
150 to 100 MHz while AXI stayed at 150 MHz and comparing MDIO transaction
timing. The binding describes that source. This version excludes the generic
clock-frequency property because the driver retains the firmware divisor.
The exact prescaler encoding remains unestablished.

Validation for v4:
- The actual probe passes 10 allocation, map, clock, registration and
  cleanup-order cases with GCC/Clang ASan/UBSan. The pre-fix probe reproduces
  an MMIO access without an enabled clock under the same helpers.
- Native ARM driver=y object and exact Linux 6.18 driver=m module compile
  with W=1 and KCFLAGS=-Werror; existing configurations are unchanged.
- A read-only consumer probe on the running Almond+ obtained and enabled
  cs7542-apb at 150 MHz. MDIO CFG stayed 00200001; all references were dropped,
  the same OpenWrt boot continued and its watchdog/settings were preserved.
  This exercises the consumer/provider path, not a full live bus reprobe.

Earlier v2/v3 full independent builds, binding checks and RAM PHY read/write
results remain recorded. The transaction logic and firmware prescaler are
unchanged here; the old hardware matrix was not repeated.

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

 .../bindings/net/cortina,cs7542-mdio.yaml          |  55 +++++++++
 MAINTAINERS                                        |   7 ++
 drivers/net/mdio/Kconfig                           |  12 ++
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-cs75xx.c                     | 128 +++++++++++++++++++++
 5 files changed, 203 insertions(+)
---
base-commit: aea6deaf6b3c8a204242a4ca1fdb26e8e74de5fc
change-id: 20261123-b4-cs7542-mdio-ec44e757e824

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


