Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773173;
	b=WYdFr7ddUvOEE2KvVAT7W3Bx/z3wVHBPXb2eKQQLgNzgjvo0/xXq6oyECBz47N3bajFs
	 YWqWAtQyLPT7OfiaCPoyzzDTcet7Jkx+pwxh8dXLJpNgr4tu6+sUN9J91P26pspAI5og7
	 /135cpVOZMck2YpV/oTbK2QuCEvmSWWcgb9L59MnQm4DjEqj3Qy5i/CAV7d8zwdzNLLwr
	 eVcZ492RM2dGX5NlUn5aXjiDcWRNEEdkL3dY3BebCmdnO8PC/s1w7pCVpc11H94BfwP2X
	 ByNIt//6B5vjNWBj9sNzun7wMgzV9ErWvejzSC/fDJaHn6JryWPhizi4UUQyQakCsCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kIiAjIuVaFwqgJDmze3GOyZzjIR98x+2e9+/0MDgNhU=;
	b=O03lQH9HiJgHKzFRSOUfZ93DFtm7yU9WNIeHIK7y7GVzTeatKviG4pQHO4F2RswqQkSk
	 6thgH2P50JzsOgLhDo7Y9AVc6g5WN9/9dyY1zbjE20l/10Z6iXhA4Sa1ywsQEvdeFeZj8
	 JUut7PYjJezWOHMrE89feJG2V6T9Qu3n+zyf4TaIDAupHHxNgcXrTUYRTngcuvjhecljy
	 EL/g3XfMfT0EhPJcQWafTV8EYBRU+vQ9hclCfyZG8CA/oqT15JnwxRAE91DBVVIogFqg4
	 HaoGbN9/1hkSw29ak+erZmqjlRi6oZedaImgI2V1MxkT7G7PrdVabPUML7tuCv9wO+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AECozTbZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0224606A325;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AECozTbZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773172;
	b=G9tqtbKSArZwEYheoPsDf93keoA35e1KIHAVn9MjiBEvjQ20jpPyORZrzkuuvaNDy4VH
	 W9m1c1VCg8hySqh1mBJqZ0Y60erXKmZUek75HdSE77BPKmRY9nf1oeqodo0IM7dhtq6QJ
	 khctKbqXMxskuSlPma/KvecvIhvMaGHM/vrDtDVispeliPRuex08h/3ARmaO5hnhXwAbW
	 f77xPmVpX5tABDUSo4EHr3g+sFv1c5WITCT6vhgAXxNWCLFW16sK1PvGuvQ3pA95GOuaY
	 c1a+aCpkwWlkIso0GB6kea6sLbrf+DMXaVWVz2XGeleY2/dpP9Fucy47yOcvmfW/DGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kIiAjIuVaFwqgJDmze3GOyZzjIR98x+2e9+/0MDgNhU=;
	b=uP801QutZkqeXKhZUl8Xrbq61a5cNNH5NwQwkFUoraGTI352zdxExBFLltz9+OvlzhU/
	 WcERpko12osxGEo/AvgVbtoqqtWWEWvBS3Lxub/OuyCLnPSvf4Y7gAIFTGZp/XWPXqEdw
	 i80jZRHt6Lt8nYa05k/YpfnzpYLDd377/fkhwxxYT5tQzMAScuavTufxVqyCAaFeHZWv2
	 qNPDI1hmK+E2YLpXB7EHMCinu6JPGcaWIF76WjCB+Vy2FvkGg35qO/hAik8n4yU5K0QAX
	 RFhF9zjO5a+wUmLuxykxAPsLnBTe580l2cIcZOoM1DDgQZbhl6O+3smdvGJgLOeCTag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C65F1F000DA;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773172;
	bh=kIiAjIuVaFwqgJDmze3GOyZzjIR98x+2e9+/0MDgNhU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AECozTbZ4mSmY6HPANXDjXoz2+QHYlleV6TbmIZjEa+QtfHIk5NFSiRaP2z/YvHT4
	 0nY/XAL/rtWtbPTUeD221PV2r60/GBattf560bG7ZQzd/ie6ChH51X5TReZRc6g64M
	 b0Ubjkkvr3xvXhEJH8cRHNO/Q/MAax34dtyLawNatlqyym/JVP7xiv3/Z/K9ixeDJ0
	 hcfQ8hxy79bRpy/VjEOklK6NQEGIBlwy1sxQoxFsrW5AS2CL8DPRKJ5n+khidhr/bs
	 /DojoMfZVjME1RS9I4dlroTau4P6r2I3v9/OEBqCgPUsu1beWW4FtfbKgjNPlA/i+4
	 XysDY0Burt7gA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CF9C55CCF;
	Sun, 20 Dec 2026 13:26:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:26:09 +0000
Subject: [PATCH 1/2] dt-bindings: phy: amlogic,g12a-usb2-phy: Add SC2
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
Message-Id: <20261220-sc2-phy-v1-1-302c33ba949c@gmail.com>
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
In-Reply-To: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773170; l=826;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=m3yetHzdkNHs2hfk7fJI9je6IuRQP12ZcEedVpKgYOM=;
 b=G/a0WhIbtNd+uFzAFA4bjpXonaWV1mtLSBtfAtMeXEbe/adLsOb/MR3wIFTwl+0jOWw/gxXQs
 Nx0ULeT+UvLDWp469bj+nuPV9+s6dFetsCszfBHnnefYaw+MyWgxn6S
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the USB2 PHY of the Amlogic SC2 (S905X4) SoC. It is
the G12A PHY with a different PLL DCO clock selection.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..267d1a23a4ba 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,6 +16,7 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,sc2-usb2-phy
 
   reg:
     maxItems: 1

-- 
2.43.0


