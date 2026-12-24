Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104352;
	b=cVTuqQGNP1QmpT2g6W9o6E6gFflgkltKMlKzaNjXClNLCrpTmJwMaZiRulaSFULgKhcL
	 MUp7m5YLpQw8YPDu6CtDew0jwSnhhqIi8Z0PKnK/kzmNB0QZrtbPnOjk7lFF04BFtakbG
	 XBKkxrUixeMtq5zOiXv6aFCJ3ukSrYhU4qz6fTf+EoJ03naViYQSkmj9WVm9Tg1J5YZ4f
	 6f3dpWA0clPHwGv5ekwL7k4TRUHunDlVa3/rMiYG0gLffdFCBAH/GZ+blFuWaD5WGZ9PF
	 qR2AuLXdcKRWD0YmImIbmBIMcKCU6lMI+7cj4LSSXwRAc6SaFuLwllZbgSWtZDrCoTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
	b=Z2a7RTqtdEuczrAjTadjPJoD6A/Qn59JwKmDZaS3zPHLbRvxKs26LZLDlav3F94SRxuE
	 UQc5ldf7rvwoSF35Xecy5npTu68QsfZeQI7pHZqc/jjBAQG4kwLtoUNUrVPkB8ziL/t++
	 P39nRn+cOxXaVrv8N1WQnV4uSrHbgudXpiLp6S+VuBEh3kum31Dpx/bjigDMjb2aAMtfR
	 ookzN119gxYgCcm54dDg4fAI5EKyfUNewXAmnFPAx4Ajnpo4VYBKcbldflRixHzb4xFBv
	 RDj+TA4mXqdiVWxRmOkWQjBaqwxwgbZJrw78Jbfj1dHsp/Gp9yoX6/ze7ECXFx1LNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m77WxpjO;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4308A606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4308A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m77WxpjO
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so14515a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104351; x=1798709151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=m77WxpjOWXzCDmav3X7oFa3V9/MVQx8Fdmh+mtdJLnGwHpSYjeBRyAWcZ7I/OnYNp0
         QcGDW60XD4STkVfMFQk+6qqix17r6M2kqYqAYwIzEJEbU68wA0DXx3lDft45TVFm4xT2
         0tNT8ikCdR8/2SEtrC/GuRZqZMIZM9FfxIt4JO9kJoDP0TUZmTmWqFKQ8wfyU2fKNpno
         aeDNLt1Yzmz0GD16isBl7ADE8M4YmixES77s2/f/OPiGmiwTQp475phRmO+TYReq4SV0
         HpRkw7goCdFtIjKJ0k0a/A3pjTji85KLx2zFLqtxrTB9XowSpqNPrFMLYl6a8/wzxXOA
         VSJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104351; x=1798709151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=uycajT/fI26emCf0nXhOU4RSsG6ZiRbLGpR+yKVKCKDQB92HsdaYMo37rF0oG/S9Yw
         Fj3EP7TzJiWrLHJp2/JY/sfJSTXf1joqnBNLQMsg6n7P88w+EhEbaXKkOeentfpP4D/e
         iBecI4gOBftpTJ9/h9Qzl21Kl7PwtWgJ6URX03Vm3+djw5z0D6drKkhYZYv6t49Jye27
         6l3PV6ydv16d/QAWEUoyOLMfpokEcS5bP/wbFMT0vi6DP1WvP+oImqcdY4oY6yT/Ia5c
         YNL39YbjNTVB5mzAfzrqdOxfCi7wIKqBMbh8e10Qc/Ug4503Q1CslonnJdiv6xe/yWER
         Yb4Q==
X-Forwarded-Encrypted: i=1; AL+hErF6cJWFx5JhfI4cdkDuV2/zQ6b6JFfGuJv0QzJdFZuD0NMX8ufPfMPxxha2UY1r0T8/PjcEgyvf+tsMVdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRMVUDWmfQKUCcPP/4JgtKtu5pIXEsHJzvjdxLEkuoBTqhb6Ii
	1IgO3u4T2jURMupru5CC1ZkjEvLrsDABHfOubbXwros5fEiimCFOD4Wi
X-Gm-Gg: AZFdTZd2dUfsR37+hVYuI2I+mdPOsBB4+R9BtqKvAklZY5XcBhSIF7Y+3AsKb3pPj4G
	GUD67qUSRA2W8CLSaoWlNQjdjf3Mipep4RP5knVKZxFk8vNy+sC3U5xYVBLEum44OGNkYUBcmST
	uhPAkQzeEJKSQCRoYj2mLbSDxtTLI0vP3QnGutDpCcOnG0/nK/W+yvaZddSgOTJbjA54FbPe/vh
	ifgugtCKd2Cnx4i0hHl+BZXO/W2nOJ2tBVd1kBp6WrLSfcMQ5XxLZW7R7mLo+Zm0XTwcWjay8Ty
	gPbNC0jnhwGNo2xCdEsPrdGJEa/OkWx6+yNPL0UN0qSUn+IVFH7KxC1nAp5kI/MUrWoAtMdsFnt
	fBUUvAadWs3LWc4Lya8fJY350uaSugoByZQYiIPsI+w89io/irMkphElV19jPY4DPPCfyDLJ8tC
	+tYr0XeScjkoENUv1SiM4iwLmN28vKAyiBPmxVvs5nMQG5Dl0kjVj7siwwbCSv7IeVocC6015V8
	yVdaCbpwFrkAJBEspHyKaMLi4vn04jbGNTAaK1gQrJ+QWD0ZFp7VeSMMuFCJ9B39U6K6YZnjzOn
	jqRS9r4XhU9sHoF1py4uCmTRgCU3DhrgPA69Lfe9FKGgIjMJ1S1tdZ0Fy31zowmm3UeIn1KwHmC
	u9v0rukmjCBOr5PF+aReYnOGtoLNCOYJLMAh04ym/SQBGVd7BO6ffMxS3XcT/IMY=
X-Received: by 2002:a17:90b:5844:b0:3bc:33f:648a with SMTP id 98e67ed59e1d1-3bc033f6891mr3733392a91.1.1798104350180;
        Thu, 24 Dec 2026 01:25:50 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:49 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:06 +0800
Subject: [PATCH v10 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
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
Message-Id: <20261224-dcphy-rx-v1-v10-1-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=V9Jl4j/8wH/cPL16mM4lDIZcf3D7roBRf/wZlCPTwMk=;
 b=0JIS1q9VYh0jtCxRpzeMREU4pY6s1pA1OdpUWSA95D9ogmVlgfMTXOKg4FgESMCrb9Fg9o4PA
 kgDyDx8SU3tDHpYb7RTaKbOkpZ+pllfQ+on0kaMcYCka3bISAaYozhY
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
2.56.1

