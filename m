Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307105;
	b=Wxxo6G/Ss8jQ/+bkk9xWAzQF8KpPuY40jahVpek9wr9faEkmHS2r6niTxKmp429NJPKW
	 O0fhF1pY9Y09rjYIyMe26TOHDXCqGLSY/6TObquSRhoG8WnCWw0AwCuYeoZEqiZ8Jo7sF
	 PRS9VuqC9GGNSK9FjNaVv0DCqFCrRGRFpU2R+5rBOvwMEBtTpGdthVIR/oBbZc4CWBTzv
	 Ilh3SfzyvBxAmUrWNOAnpsa2/IFsilT6sG4RB25PJDeB3Q10UYlgNd8yQLqN0Ti8ERdrs
	 zLvUDo13ikVBOTji5QIaAu+JPpVr/6No0+m1OcjWI49b8vFM92EmoXm7r0JVRlZmjXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307105;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=o5kLI7leut9QpmUtO8k5hIBbm6shcVKp3gcV+21BAe0=;
	b=OSi3+lmrvhYzFvMRzf4ZmR/Pzj42YSMoqhWUOdCaLBR1772VifvRSO9IrytUIks8L/1n
	 dLe8qsMZvApwnMmDA8QKF7IP5UQj5PAvwLhXzQ4Vrr6MWuH6/H7uoscshzHbtjuA2gG1j
	 +rGEIR7mbQTCXICVCVuvmutNM/f4BZRVXQ0bMViuLNbvkEOXRpj61Po5F9VIIb/wkgiQG
	 y9xJukXleTo9AQqn8ZaltePug3CLVEQLt/iSE5bWe7Ll6nJtyrIXkgDsdric1ELDsZLML
	 c9/G+1ZGcGCQno6cTbVXqGtEraW/1vxKJn4Vyd3qlhWcNRQXGOBS9//f60PeBe1YahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es2+xRWd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFED606A322;
	Thu,  3 Dec 2026 14:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es2+xRWd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7803F1F00893;
	Thu,  3 Dec 2026 14:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307105;
	bh=o5kLI7leut9QpmUtO8k5hIBbm6shcVKp3gcV+21BAe0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Es2+xRWdQfjYeKb2Xjpk38xlCdpHslDj1YzZr0yATwmlnGYxU0A9+OCyd/+D26uJK
	 X1Ytm+oXupqGi8JjIHpsGKGwpwyK94XPB1P8T/OCRUKM4F2EgC8ZXiWA3cR4W/yGqD
	 buVWsxBXntG2t8aTfP8CaXsyGt5RmZ6NTX1jKfuc3quGk0F6WuTvL9yBZh67prsUsj
	 aLDOlUqjKH5YGdqOd3OLs6lACg6vmuRBa6bACqTPU15xL9WjZGrvYCwh15KWqtDnoF
	 oSQ0WWEqeLfFmxkeGg+xaOwBXGFrWZ31Mkwd7678J6Mc5XI+KoFE1lDfZs16ImrzZo
	 xl7HVj2ohcOPg==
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
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer
 AX6000 v1 based on BCM4908
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202100006.157858-2-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
 <20261202100006.157858-2-kudzo51@gmail.com>
Date: Thu, 03 Dec 2026 15:11:41 +0100
Message-Id: <179630710169.127483.10323915302146635816.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 11:00 +0100, Kordian Chmielewski wrote:
> Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
