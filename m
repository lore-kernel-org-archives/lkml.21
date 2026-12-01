Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167684;
	b=PqlAyhtN/KBOWUPASwKbhq6vIlax7wgL+gPfUmcsRDjjXJw/EFz5OabFrsbeV1ZHp0JC
	 F2+1RKJqT+9geh/+yWaY+G7k6YkOsP76ots5185tSrScL3X+fxjt6NagWTN8P5EvfbZTb
	 HZRv9r5NpVIJgBq4CX3LOUjD38DldIi+rIf9kBwtnJX/QKEWYMv+geosE9LfzuO/OkkkV
	 i/0dpg1CP4oI7XW/5ziQ+pUJVWM1QcnDkU2/5F67AOvFVOkxXPUEH54T9/XMNz2pvuKfb
	 R/80AjWvY6rYA7qWJJdaZWBS20Lowd1UpswNCtj59t2Sv6ebAnF/4VG+fMLWQXOgbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lf8KyRMekAngnHCujVTB4jX9+kbich1aXFBVqO3ck/c=;
	b=4DM7mElf9okt/NwJTP0HOotMkceBLgvPkx7jomWZAG4ZVxEcDLDWPQNB3wnrpH7qRhVI
	 Q2F4EG7nH4W6RM0Mc8/b9x0BAQQiW1JmNqiDZ+fOjij00OxJ8XjgK0B37tWRUVR3zmXj2
	 haQKBazldvell1/dctAuHO0+FnJne3e+2JwMip3wPtf/GVSeKkeXaqrIcZLKNXp11cFdo
	 wPK/gT7nzUAPggklA5uq7Fju+zDUw32ibfiLIhqDQC2qSJ+KjtHsmY1ST8o4/i6a2z5B6
	 YwD3PA8MAI+i438rJk7FMEIv0/d7cXWn850l/LJlwp1B+Ms9MpGnisb/gSW1fEr9E6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDKUnOe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D03606A6B4
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDKUnOe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222BB1F00A15;
	Tue,  1 Dec 2026 23:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167684;
	bh=Lf8KyRMekAngnHCujVTB4jX9+kbich1aXFBVqO3ck/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDKUnOe3mLy7XExAxDzrrDL7F7F77TYv2xIpM68P/ocW/As36afAQPXA/RcWMytVo
	 oTiA7aiDHWSly0GJej9PzktPuuetfkQll861KJLUiAxOZxzgcCMiPV0uwHk3S5gk4p
	 LKNXLNnSQA4urOV/6tSji6mEWbvk4bfoFjHIXYSntsFWNpI6ifmb6ZVrNXrcnlWRtu
	 4/khj8AgSjAz6ByZw3diuQAhwtoshti9/x4ZYqxfz6xO8/uZh3EMlrIiGUbhkFfcnU
	 AQuYhmiPPcOjkpWkZSB6fxeaqEi5ueEQve7bEzuZ/ZS10zqCyvCa9uD/qHwjgk3bzD
	 bWR3bdGMyYHfQ==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 8/8] dt-bindings: nvmem: SID: Add binding for A733 SID controller
Date: Tue,  1 Dec 2026 23:27:36 +0000
Message-ID: <20261201232736.537847-9-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232736.537847-1-srini@kernel.org>
References: <20261201232736.537847-1-srini@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>

The SID controller of the Allwinner A733 is compatible with the A64 one:
the eFuse values start at offset 0x200, and the fields in use (the chip
ID, the CPU speed bin and the UFS calibration words) all lie within the
256 bytes the A64 variant exposes.

Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 .../devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
index f67470b8a2ed..52de91285ebb 100644
--- a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
+++ b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
@@ -28,6 +28,7 @@ properties:
               - allwinner,sun50i-a100-sid
               - allwinner,sun50i-h616-sid
               - allwinner,sun55i-a523-sid
+              - allwinner,sun60i-a733-sid
           - const: allwinner,sun50i-a64-sid
       - const: allwinner,sun50i-h5-sid
       - const: allwinner,sun50i-h6-sid
-- 
2.53.0

