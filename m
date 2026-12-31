Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798726632;
	b=u0zwC2ULhg6e0AXIvesxRtSjzH0Z2ZFxnjrm+JjZQNJiORbkcZjDgdhBNAcvWLnxF5zN
	 ItTZp828ALx98BbFalZaSwhb8dQ37uuZkQJOLVY/jsGXHSw1KAdrqf+IQvep85pB7D1pM
	 B/uGp0BwA5Eep10RmonvoiiR5Z1kQi/1xIvFKM3yLqSRxqS0Z9tTFZHviHwp4lcH9qUlF
	 RtMJMd7dEIZlkIPvr2dW41ula4fSu3bhNq0eYVeqw8LQ0jfWiF79lTMPzjMZI3e7b4aL7
	 utdCH8w70eHsrJ0wX2bO634EFqf3c+azsfHxGRv3lLNlR9Am64zKSeFd02YPya0/4Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726632;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=U7LpiFtLVDzqbDlvojPjrZxqujr1REaHyR9ei9zn1p8=;
	b=BbWW+iuMA4lmmEAFLdO/8QXL0mMigeNQRsZHDCVllyT+eHSnv5FLI+vp/SWH8sgzs4Fy
	 vYXizaVd/wffeggMgrwcS3giLruhpEkDo7+2ZcBKVFy3nVKC51LVnJ+HWHfwzPPTjrd+T
	 cuI1tpvPtvfGCC4Ezo9xHWw4jka5SbnV8HrRHqVD2O8NsGrVKnFkKRkkBCBU5SW3XFjUi
	 ja6MbG4VcMtxS2hH9uDfkYuCsADkgaOwTrhdzyBG7o9TCE6hiTg3osDNnURMe4WnmtYQq
	 j/Ss/gOTpNr5NibRFtlDR5wlUHy2JWKK0L9XaKgRpWsppIgwYBsFhk7dTsFKY8tiWJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WYveRCm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F069D606A685;
	Thu, 31 Dec 2026 14:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYveRCm/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798726631;
	b=G2oFIV+fBdjKdvj/WyJeV35TkBbmqXDiXUuXelb8LF4X936Sb0iLq5ZGAGVNCje4iH6F
	 X5ifZ9hpBMgYiASJiHatQmT2yp6SodTJ90BaDPxQDDnVJdLA9LRF35IJ5646bBkOBovWf
	 VqUU/737yUbZ5GY9nd+931sBwPXS16on3EwAkMhWLs9cxLjLsqgtfw9geJ+SXDa8nXCQx
	 w8ki+Xv1EkismLpEPFDWUoVwMXjegrijgK2pUmJyvu8czOfj6PKK1fkF0pe2mfFnmpEhy
	 mJ+y4rPgFjaex349kEHoghqtg/ikaFONK+UW0wjs7XdLLDAuxhskT1XjgtRVz4YUvBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726631;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=U7LpiFtLVDzqbDlvojPjrZxqujr1REaHyR9ei9zn1p8=;
	b=IBSXseAeXIFrR4wt5zCUmGv27b6Ho+BmbH64Gw61cQ0+rt+0n0dp75kA8aBZHmz1rXZh
	 iAVxmS4GckV+PIE7DBk6H3SbDDDvQZD9T10WIefjfZpIGmMUQiumY7tGHf+4FGwSEyJwW
	 3QQYwIzy7KFzNM8CuGX1VXO/Md9/o3ba5+UqKOKesdXz5hG8pOvV2BKgQ+y6O9UkigIjE
	 faCVGqOPXKOezLDRIx/g/UrwxqG8TR1EcEK3QXhK5CXhd8+PGdzlaGxX+N4M+vXncVMEl
	 2ekU1MT2HFE8CLS27k1rXRKmWijc6xRW/OTczr82pHlcpfk+BBACM++JhxdJmomy98Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA4901F000DA;
	Thu, 31 Dec 2026 14:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726631;
	bh=U7LpiFtLVDzqbDlvojPjrZxqujr1REaHyR9ei9zn1p8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WYveRCm/8rzu8tzNogXXilvpBwsvkt73+3aQ5iuLMjszHvntQ5rP1m7uUCAzHNZs7
	 arJxa7MkUBdVBmASppEN1f9J6f+8c+IoyR4Gi0+xSAw4umzjsLNpJBsunOY3TeW8Kr
	 sHo5O6iHz3MsnbO8+KguuO476fOYNq2SZLLu/1QdFlu2qD7DeDeKVcnv3zS2wha7Or
	 6dJgf8zVXNbWnT0i77drujdlFUdRywuJOc+Q0NuyX3s6ZyHqiaYG0h13RTWqLwfLr4
	 R/Je4ZX/n8iWvBTMAqd9/WIzMbP8dxzK7ravqxr7suM8gKaacAu74FdEY0F5g0SmAQ
	 f/+EmSBEd9IgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A49F58EB8;
	Thu, 31 Dec 2026 14:17:10 +0000 (UTC)
From: Yuanjiang Li via B4 Relay <devnull+yuanjiang.li.amlogic.com@kernel.org>
Subject: [PATCH 0/2] Add support for Amlogic W165X1 family
Date: Thu, 31 Dec 2026 22:16:24 +0800
Message-Id: <20261231-amlogic-w165x1-v1-0-547e6d36a35c@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIALhjNmsC/x3MQQqAIBBA0avErBMaowm6SrQIHWugNBRKkO6et
 HyL/wskjsIJpqZA5FuSBF+BbQNmX/3GSmw16E4T6h7Veh5hE6MepCGj0ma0IzkmawhqdEV2kv/
 hvLzvB043cpVgAAAA
X-Change-ID: 20261231-amlogic-w165x1-2c7d76fe6dc6
To: Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yuanjiang Li <yuanjiang.li@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798726626; l=2573;
 i=yuanjiang.li@amlogic.com; s=20261231; h=from:subject:message-id;
 bh=oxnpWn4mzhpXkXG029nyWAMAAyCit05dc9CAMYBNZfI=;
 b=X3RStwHkeOCqINztR/ZawNBOpTRjWCve3sq19VIeqZJTlRihIGhBQ39ElSKZjIbO02aucN/+A
 IcLDKubfLLBAd93/T1P7d0KNu46HjIlf/mwRcPUA958YUq+Wd0Cz+fH
X-Developer-Key: i=yuanjiang.li@amlogic.com; a=ed25519;
 pk=ufEk4kD2Osp5lVLYZEa4mcIHqsisXGf23J0wOuS4bdg=
X-Endpoint-Received: by B4 Relay for yuanjiang.li@amlogic.com/20261231 with
 auth_id=2061
X-Original-From: Yuanjiang Li <yuanjiang.li@amlogic.com>
Reply-To: yuanjiang.li@amlogic.com

Add the driver and dt-binding document for Amlogic W165X1 family chipset.

Signed-off-by: Yuanjiang Li <yuanjiang.li@amlogic.com>
---
Xianwei Zhao (1):
      dt-bindings: net: wireless: Add Amlogic W165X1 Wi-Fi family

Yuanjiang Li (1):
      wifi: amlogic: Add Amlogic W165X1 driver

 .../bindings/net/wireless/amlogic,w165s1-wifi.yaml |   76 ++
 MAINTAINERS                                        |    8 +
 drivers/net/wireless/Kconfig                       |    1 +
 drivers/net/wireless/Makefile                      |    1 +
 drivers/net/wireless/amlogic/Kconfig               |   17 +
 drivers/net/wireless/amlogic/Makefile              |    3 +
 drivers/net/wireless/amlogic/w165x1/Kconfig        |   32 +
 drivers/net/wireless/amlogic/w165x1/Makefile       |    9 +
 drivers/net/wireless/amlogic/w165x1/aml.h          |  299 +++++
 drivers/net/wireless/amlogic/w165x1/cali.c         |  990 ++++++++++++++
 drivers/net/wireless/amlogic/w165x1/cmdevt.c       | 1357 ++++++++++++++++++++
 drivers/net/wireless/amlogic/w165x1/cmdevt.h       |  467 +++++++
 drivers/net/wireless/amlogic/w165x1/efuse.c        |  313 +++++
 drivers/net/wireless/amlogic/w165x1/fw.h           | 1183 +++++++++++++++++
 drivers/net/wireless/amlogic/w165x1/fw_load.c      |  358 ++++++
 drivers/net/wireless/amlogic/w165x1/hif.h          |  340 +++++
 drivers/net/wireless/amlogic/w165x1/init.c         |  630 +++++++++
 drivers/net/wireless/amlogic/w165x1/irq.c          |   82 ++
 drivers/net/wireless/amlogic/w165x1/mac.c          |  471 +++++++
 drivers/net/wireless/amlogic/w165x1/mac.h          |  139 ++
 drivers/net/wireless/amlogic/w165x1/msg.c          |  157 +++
 drivers/net/wireless/amlogic/w165x1/msg.h          |  122 ++
 drivers/net/wireless/amlogic/w165x1/rx.c           |  357 +++++
 drivers/net/wireless/amlogic/w165x1/rx.h           |   32 +
 drivers/net/wireless/amlogic/w165x1/sdio.c         | 1030 +++++++++++++++
 drivers/net/wireless/amlogic/w165x1/sdio.h         |   81 ++
 drivers/net/wireless/amlogic/w165x1/tx.c           | 1154 +++++++++++++++++
 drivers/net/wireless/amlogic/w165x1/tx.h           |  117 ++
 drivers/net/wireless/amlogic/w165x1/tx_mpdu.c      |  233 ++++
 drivers/net/wireless/amlogic/w165x1/usb.c          |  970 ++++++++++++++
 drivers/net/wireless/amlogic/w165x1/usb.h          |   77 ++
 31 files changed, 11106 insertions(+)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261231-amlogic-w165x1-2c7d76fe6dc6

Best regards,
-- 
Yuanjiang Li <yuanjiang.li@amlogic.com>


