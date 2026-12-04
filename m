Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354348;
	b=cKXBeSB5ZPBBbhseCQqJ4kRQ3xm2w84U3Z9nwh6jqCPoszx5XgSHTovxWvSHxfimPWFu
	 ansMx6ClOzM6mbE9DrTZU5jXbRb4YWpKhgBPssVEbQLn0In22nfuWPJg4eHebooyE4/x9
	 qH6FhfOV2u1Mro4iNyDzzKxftZEhiC/7UP32MJi+jNJQ2Ei0br5HnNub9mYLVmBssTCyU
	 SL5lx2qp8qP+nTpU3JowLQh6rYhTqchJQU4OMM29G9bELrmpeMNmv08MHXtXE3j7tU02m
	 imh+d7ObMmjJnOkvCGcv1Qw5ARf7X3Cw5PeltQ3lAtORRqjvB+cTDZ7JYnszIdr+w1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
	b=3la7IgJW48UPr2QDlMDT35f9yAuxuhyxTP0jCjSlV8N5QjlR3zJEeNUrPIl4zX7IVld3
	 TvjwBPmbaMCGuqkCsCv8PpvHUcCZEHePVCdpTbAXisEbJta2jAD8pvltAxnWkMF2MrIHW
	 bQd3Wa8gZoUh9HqaMcZTS/gHJfGzANgDOgd4YPCaiiQIuH/A3/LzyL61XTQ6GSXkTnGpV
	 0kzmaVPp0fwasrkWaQJGTDo3Fi4Zs3hIqlzUDelE/2SqJLt8EX4/P/vlpDraOgRj0xOao
	 1ZrRXhnhn2W3YlqsKZLrHknRuCo0R6ednl5kXULC6qB6yPUusXDBpWnkxTWgbHb1Lbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNR7x05y;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611CE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNR7x05y
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb86da313cso87924a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354346; x=1796959146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=DNR7x05yC6pOARtUkrnewRKXyMgF1WILIexM6OPOlPXB2r02/tnnYRNO0c2hF3M00C
         Ev7rgH0O2zs0K6mFxhYuun98pJpM+1iF6xtP3nnanOtou5A5MgXXDsDV/ERaefIRI+6l
         rjTacJ3DdVrcDQux/W/vZbqU4ptHx9jSsBe0bndO55wU/05uzgRCbVYGQhtu6OnvKyzP
         i0Ydui6938Nv9AuaF2WXsAREp1yXa9AQM3d1jriwS/qum4NcQImqFWqaA0VuCtoGwHzK
         BnPuLZGhlwE9TeVXtb71nNmqbsALnx9FId726dxpyARXCN+3x7E+ug62IU+q3NUTYq2+
         molg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354346; x=1796959146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=v21s91MCs6K6Ofe6i84FTRg10bgyLrPRVAPMngDZwu3pLcnBEMrVgtyVBzgr/bsqs7
         KiJBfSUSXwuDfiE03gitVY1XjGj0QxLivfQQaHN+PXKozG63xGSRg4YnlAh2vPttQQLj
         RJtxjjR16MQ9amC3qaouHxTCUz9fW9Y8tsyfTfTsi3Etl9BdPR0NUjdmyGcgMk0tY3gV
         Cc8WJ2dXLJ3y2vqEYejd513eLSAfMSpPY6p9vMSsflo0SV5sEnYcZZVUilIvg6++fEFd
         tUYFaIZIHPngtxNq+Jcnb0CATlcHzNn3QZJJbnQH1qrZcous3GNXNEK74k5FRBsm7k62
         6alQ==
X-Forwarded-Encrypted: i=1; AL+hErFQgKvK/tgwF6+E3z1QtSqBxpdh6MKnD7m/Oe8eeDq0bwBue10Fid06u16tyUEubUj93wjF5qkgVNUWESg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N7ERZPn8uRy+8wvBf7dTDIlyIWEd1bXDzmmbtq+m1eQKjT3pk
	sW463nalGqxdDLdkAcbc2H8hUPjyaDQbQvI8lvDEDkRMSCvH+HjNxHZU
X-Gm-Gg: AZFdTZeyYMbVWvnhNMP3+6gaX/MnY/LRr9pBhD+Wg++OLbHEg39g++1U1R8YjZOiHtz
	NQSTaUEDuJ17xWd7C2zI9l+kJawwp7jHid3of2Psl7AlrLYsl0YJfHVxfYGB6SRnUs6rSIFtPrC
	nwy6gWuFJKh99fpG3OdEtAAsT/wGgdor+L1PKajC0CyQv3o2vcWldrKPV0dhn1OxAyyNB13VIcB
	eLkVZhwPAP8ynSgLv9WQuR8b5NeZbJu0zg1v97E7AS/PAtHYzio6RsB+fNHTeRuYjq3Ia7EFZfp
	aOFgXIaq/74lRemLb1D6I5aohTie+lsCAnI6OiHD/BLrrE+REBuAgGlAgEh26ffQ3/6Xg6XiW5F
	ssmwTWAWZHGo9fKvlai+sr9wkCZ42pKZPjc6YOr4iQT8ny3As2ggl2ttf9F9atDDuZINXcvqLmG
	7cetKudpG+zKH1U4hnkjalrfoIPCoQqjit+TPVD6b2DR0sRIROnWfEG7foEIU0hFRrbkthQ/bjN
	bwlHmxNHfr8ts8PvXCGkoMjc/Mpot2aab1bRTGPko2zJU/kj90pUCiNQsWSpTziDZNfXJK6mlz0
	ndHt724got46f9Rt9J5b6OTMOEJPRuoiJinV5WIn+XQa07Xgc5Iq68ovSzDSOCxVfa75JXan9+n
	/stp2it3WwRDGx3Opy6+Q
X-Received: by 2002:a17:902:e5c2:b0:2ef:eadc:5c98 with SMTP id d9443c01a7336-2f1b9d16373mr10236065ad.0.1796354346016;
        Thu, 03 Dec 2026 19:19:06 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:51 +0800
Subject: [PATCH v9 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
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
Message-Id: <20261204-dcphy-rx-v1-v9-1-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=aNt6jFbb1EluDVRLQW8cmmY5lEvfVnKHFjZpwctNRG4=;
 b=p03oA5/Yq0AH63pOd9TSos5m2zo7F0ff3XYIPN6Hn5s48cHN/Ulb55a+kJMNjvNPMV11RMRIh
 wBWIHMQqTLEBwXMAonqLudcP4Dz6PpJX9cplf7gwYNUoBdbqrBp9aw0
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

A MIPI D-PHY or C-PHY can be a transmitter or a receiver. Some PHY
blocks have one of each and can use them at the same time, so one PHY
node offers two PHYs. The existing cell, PHY_TYPE_DPHY or
PHY_TYPE_CPHY, selects the mode of the whole block, not one of the two
PHYs.

Add PHY_DIRECTION_TX and PHY_DIRECTION_RX for a cell that selects the
transmitter or the receiver. The first user is the Rockchip RK3588 MIPI
DC-PHY, where the transmitter serves a DSI host and the receiver a CSI-2
host.

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/7425ac83-f6d8-4443-a26e-a47f9306aa24@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 include/dt-bindings/phy/phy.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/phy/phy.h b/include/dt-bindings/phy/phy.h
index 979b5dfd8353..9ead74d9a172 100644
--- a/include/dt-bindings/phy/phy.h
+++ b/include/dt-bindings/phy/phy.h
@@ -29,4 +29,7 @@
 #define PHY_POL_INVERT		1
 #define PHY_POL_AUTO		2
 
+#define PHY_DIRECTION_TX	0
+#define PHY_DIRECTION_RX	1
+
 #endif /* _DT_BINDINGS_PHY */

-- 
2.43.0

