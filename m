Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106841;
	b=OznoLf7Ok9eTPl3Gg2UeOOkJn8V4tg/j7oDTul0eeVQdO6/FOi3aN5nmMUIKZmaL1GEL
	 KWBxiY+drGxvRIS4F1xxuU7r0J9eum6vRcYq/l17e+5+q0DbwUaVXLouSM/ok60TKSs9w
	 N9b7gCoy0MG9mGiGOPXMVgS7IOzfQvhUMEXrNcxH4uSoGIl+n/3mkzUTD3tCTE45MiU0U
	 uvXRrydraaZHhUbrSkL/eud8GHXemoei3hHxGPwsLdiF6kT+OR5c9xJW2Kb98ELqUW5H8
	 euzxN7gJEyFPlh2j1TKh65TkJ1HXpvM8Cm2owLova/f8P3kZ+wYfCK075Y+kCvgUVzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106841;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=RQAOKa7bCAMcUbc5BGSONQcMkRUkj0nxFPlgJVyaKTc=;
	b=xewZsXdGwt1ZA1d2j7Hfxvkm+s7MKxflndXf58+ql8SDSCn/XeL8M9Isfq3c8UeiGiao
	 m8MiGWhdUjFRHvny07H2UZlkF5tkKRTLQnclRiM4yRUn3xyhitLSCd8wSmcQ1aSMUyjqC
	 xflFDorxUpRFHoIPPXLArM/MMw0fWRHHnd3tYRSyD1fvYEQJQyfr2PtqeX/oEO7l1kNzY
	 VOFd8amcwWlJmxfW+EUSxhwbaQatqb78eWOEfUuxMvsIxBqiaAdEqBAVAUN66b31J1Mdq
	 tmdUSo/+3StLSM8rPgsOsNL+Ihg9H7r7rEhUIZ6Meg1U9xbIhrdc1DKFMsOf0kr0oEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilRYpt0N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720F9606A332;
	Tue,  1 Dec 2026 06:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilRYpt0N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796106841;
	b=E3mHGuhdk3m7dJ+1ikFV5UHn9yMxYjAfTn47ROPw2Sjb1hdVNrayHxVMxCB81K33+mf4
	 SgD7N26xCRCXZJOb5TEMeQO72Gta0c/YKIgk57Of4yahupytP532uhLgvUqnBwdQYjxnv
	 U+88Q5+FgeulpUW4y9tiCX47FraoCo94Mqz8u1BVhDn95Sdk+N2E0HPriQCLr3LwrgtwF
	 xnlZO+dmSPpJbSO5XmZtC8iL0nWqHGrDMK2go+1KCFTIi0st07yqy02f+sUcaM+Y5iaqy
	 BszrZX2tV2ozjGpPJWXS+d6zpodMCktdnRF7mg0mXFSz5Zb3Q2Vlj+zYe1uORO8C1IA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796106841;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=RQAOKa7bCAMcUbc5BGSONQcMkRUkj0nxFPlgJVyaKTc=;
	b=BwZhF8P+rTV9kb4NIsSiEvGxh8MTl2MrnLGSD/TS3dmSXsMjb7n2XHmBenpyjPzC3EHc
	 vpR+LeM6HDzm6lnhcw6CMXbWxpdYzcBOqtE4KTdz04mVK6qYanYq8XwgKJBaruf2g7w/r
	 o6ZfCaNoPmNNTjEB7iOs09tL5O1f77GJra1WsJDjdaphWj/s+s0asvnj40J7UnQLH1DHL
	 k0Lt93iX6UDSFSzc1wM1OsAokOO2/tYUBHEy6MSXH9Am+dh3nzt/E/WxSMV73xwmiw1FI
	 cT40UjG5x3jOYe7tCK/kbM1/QyHkRIdxWEebwPew50wrzMx+Rg2BO50Fj3XSv5GZlfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 576991F000C1;
	Tue,  1 Dec 2026 06:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106841;
	bh=RQAOKa7bCAMcUbc5BGSONQcMkRUkj0nxFPlgJVyaKTc=;
	h=From:Subject:Date:To:Cc;
	b=ilRYpt0NBIeH3HJvAu/CP3D5E/2WwmoSeHZpBkhrWVvDiNqFk13mBNRJWPaWvfvn8
	 4TSxWql6RZNAErP0INh80lBKyt/B8RVQMtO4m6uiJlqGWpawPtE8REd1oZAcZ8tx/N
	 ZRMFBLJjPv4+WkPzLB25zEpy1lPOJ+40Xty4iA43jShvkXFdt5JZ+BZVKjC8uXE+0P
	 WRVLVNYzBEQmjYISXPDYiVIiXt9V3PcLGZXLRomqiWe5+pl+WQuTyTdeIIkQ2spWXg
	 kSD0fBnhPHExH8bl94s53kDaeep+aBoMvr2mQqurNEr8pYzR3ulLRg3HrkiVsoa3WM
	 qkwyc2QvzJfdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9F414EC08;
	Tue,  1 Dec 2026 06:33:59 +0000 (UTC)
From: Manivannan Sadhasivam <mani@kernel.org>
Subject: [PATCH 0/2] Add HP OmniBook X Laptop
Date: Tue, 01 Dec 2026 07:33:49 +0100
Message-Id: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAE1qDmsC/yXMyw5AMBCF4VeRWWvSuvMqYtEyGKKVFpGId1csv
 +Q/5wKHltBBFVxg8SBHRnuIMIB2lHpARp03RDzKhIg5M4smZczMlEplVuQ552UCPl8t9nR+V3X
 z2+1qwnZ793DfD9fqEUVsAAAA
X-Change-ID: 20261130-omnibook-bb5a68770094
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mani@kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619; i=mani@kernel.org;
 h=from:subject:message-id;
 bh=UpcF/tZmQC2UCrYP2Rp8G9Aaiu519AjXYmYFfHnQteA=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDmpVkqWc8HxQtlxcCGlbBCRlNB/QijleXSJCb
 FCS+/LvljOJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw5qVQAKCRBVnxHm/pHO
 9adbB/98E1bJ0F/eUDsCTdtweRkL5oMIpWEMW1Ni4TVv+XgQpTWkv+yWj9ZM0WPZ0rowqnbUdxV
 RIxcAVosWCzjI67sMzhE+SnIIciFi8sCi675FkY70tOE9aC5FydudmXTZeD0fP0FU/oq0I5X0zE
 7t2Haso/QIGqBMbTTmuEw/eZUX1HeIA/pcFQXpwTvG3AaArFovxnKNX/8wrUycpU/Tkm/NaWMJz
 LKFwSfK36cz58INjn/BTVW0Ib5FqdCNeXSOVxZOQSdiFzG+kXPnbEa1GwPzkf7zwfUk3r14jXq0
 eBoLoy3mrKZebnQjUxCCSsv/3JT/Xk8lBfwgNJcUA1gVLQvq
X-Developer-Key: i=mani@kernel.org; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for mani@kernel.org/default with
 auth_id=787

This series adds devicetree support for the HP OmniBook X Laptop 14-kr1xxx, a
laptop based on the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which
is the 6-core variant of the Mahua SoC.

Product info:
https://support.hp.com/us-en/document/ish_14274700-14274744-16

Dependency
==========

The internal eDP panel stays dark without the eDP fixes below. Nothing else
in this series depends on them.

Posted:

  phy: qcom: edp: split power-on sequencing by PHY version
  phy: qcom: edp: update v8 power-on programming sequence
  https://lore.kernel.org/r/20260622-glymur-edp-phy-v1-1-814b45089ac9@oss.qualcomm.com

  drm/msm/dp: clear force_link_train flag when link training succeeds
  https://lore.kernel.org/r/20260824-qcom-dp-typec-reconnect-fixes-v1-2-2825e5bf8a96@oss.qualcomm.com

Not posted yet:

  drm/msm/dp: make the eDP 1.4 LINK_RATE_SET path actually reachable
  drm/msm/dp: keep eDP at its native lane count after an EQ failure

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Manivannan Sadhasivam (2):
      dt-bindings: arm: qcom: Add HP OmniBook X Laptop
      arm64: dts: qcom: Add HP OmniBook X Laptop

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 .../dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts   | 658 +++++++++++++++++++++
 3 files changed, 660 insertions(+)
---
base-commit: 6a53a618c8f193eb5d8cc30c03565f9190f34e9d
change-id: 20261130-omnibook-bb5a68770094

Best regards,
--  
மணிவண்ணன் சதாசிவம்


