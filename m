Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617637;
	b=X0CM/l1y3N4FcXAot4eonYgGwfdZtsTPnqPduPCI6NoFuQQBqLvfdC4U2GEnAS10VP9E
	 bBODumOs6gSt7TT9HAqDCcAWtQrx0nMUZaXHw06Cs4PkRBlKkFSGtp6z1EoCC4SwhzKbX
	 P69FB5+Su+s+IZqChx2XsYtK4IBH3xx4NROi7d+TWrLRAQNhuPufmjw5Q0RNOdMM9+r25
	 jieNuPaax8w0Ebg0SWcPABn+WrQYOxmTbjc1sZAQSKSUS261hEettJ+vQPbiUxPIqK4tx
	 XF7fhY6VjQIHiknDvQxEm9Q67jvhH2RDWzNv70JQSMDE1SlOsyopbxQNODpBXJjxoxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617637;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=5Y5vjIpPMKUJ7JvmkMH38ptGaDNVO2iOXmvFwvrGigc=;
	b=hidTtKN+CCt2HCCHvrVEzZhtOGibbkdnykheynlcCGwGo8u2ZSn8UUzNyQEEYgdLue5J
	 CHb7aAOC4CERR3JN8hvALV2V1e8+66oj6Qa8WwsD0h/wJOn1PIu6KkPrHyuMcb8iYtVcm
	 o+r+i4xfC39udG6/eQtGNou5NKWEAc+76mg1Oy1XkqVSdwt0Z+jhr9aHxf+KK/Fbp+gEQ
	 DKl150RewdIVI/u4NoPsNvIZzE3VzxZBi2rQq8+rnY0Oh83mrAe0WzJlhHnC5f8bJbaPj
	 LfKuTA+CyZm+arloVECT/ewkPSsnqGP3ICC0XOl/I83wvHZJhCyTm8xHhq1uXPQPHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB7m4aNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB969606A31D;
	Mon,  7 Dec 2026 04:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB7m4aNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5D61F0093B;
	Mon,  7 Dec 2026 04:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617637;
	bh=5Y5vjIpPMKUJ7JvmkMH38ptGaDNVO2iOXmvFwvrGigc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AB7m4aNp7H92+oAKSq3bfwcvd3h/fit2e/DLnmz39w7UxdsM2xpcyYwdQKPwyYB+1
	 bRK/OnzrkeC5cSdo2oBwerSnlK9aX2TL8nFX8R6Hc6zDpotasOJy7ZuzwkQciFiSoi
	 Wg7kaJF0pLVj6vBnHZ6bwr4CM3Ls75Rf92TjNTUQFalhq3uTz7ZvF8W7B2Kf+Bp6RG
	 r5KVpbP3tE4up1V6zILdLSa3xPgWicN7dYIWCswt7LrC1rWJxA/bCDo7DBJa6T6w7T
	 s7E9W2eZV7E/d6dtJ18tOrizyupYnf9tEN0bo4kb7uemhKklsTze7TfGzdoSKzsOiy
	 LYm/oTzy33jEg==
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
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Meibeike
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206034545.183825-2-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
 <20261206034545.183825-2-jerrysteve1101@gmail.com>
Date: Mon, 07 Dec 2026 05:27:13 +0100
Message-Id: <179661763354.531324.4128070993843023598.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-06 11:45 +0800, Jun Yan wrote:
> Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
> Co., Ltd., a company that develops and trades electronic, smart home
> and cloud computing hardware and software.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
