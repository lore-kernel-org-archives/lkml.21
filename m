Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415003;
	b=XFAmSjxFqnnp5eS8rl/ozCE5i/yXGksU0Z9S6oVVkNNhyH9cqbzhD2zwuZ/xx3tF4cJ5
	 6pr4oqwj8XwJTSshnBFyjPf7GV259/0QgyF5gB2jjuBqxD8BQkYZle53wWFjlWKjyRYXt
	 OHweS66S2VQSj5fHlWPmZmFhIkhaK2lH3+LfRr4CSo+1278dhb8tvhZiyVCmqfyN6gRKh
	 n+lmsV5nNbmbRPOPiIklYzrbrwoOxIXg8JCSQL/sxRwvnQSFf/T7e8EXmw9IadtqXVrOk
	 Ql+p2tYdgz3Aj4v4lv88i1652rXvrJK9rv6/5j09Yv7z+fE0nJ8M5IYwGzAXadk8ffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415003;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=IbRsEtoT77xCxCWLDSflhT7XYbXF+YWFygzvC4zulGM=;
	b=A+Y1Vkm35unv05GbjPnhj7+oNQFdSuuj/NATtuwy8nsVRJ07iACrLa/FMzwnPAY7MQEd
	 YoAH0D9wEdlgkmeWinwebslFk3vKrZru5JXYiRuZSK4MIAQu/2S+4G9spOoIApQGKyIzw
	 QHobQ0K2LnBh/ITKliyECrl4x1HSrULDJlCcZann9qMbmmSGEsrMFhXD1imKbb6rT9d1m
	 3Aw9JBryVdZfOXu1YLXQ+1rpxoAYL1+ENv1KwWkTOKGju/05YUXGel2smEMh/1Wt/aFh4
	 w+5SdmcoPruNYVa45PjxvLfxuTIX+2mGfQl4yXdgKUDMPZug5T1EI1KLs4uhgBoRaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uhxiET8Y;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5F9A606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uhxiET8Y
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7BF7F176A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:56:39 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F23C13F86F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797415002; bh=fX1cKoGiKiWZ8mVpzIhlWTMtszZxUgONZWBx2tH77Rw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=uhxiET8YIj7yVFm/2dqYUcxUmeHSKJMJrz/WM3/gfZQRbFM3iBrlvJDUpy4ZtJW+I
	 W+ZSbd4cichEzZi7zA+ZzGAf8tCXn92ofqTwDY3jKYJOQqNjKq5nJ2LPBxWQFBXO1S
	 tcUTPGuMFG5co04mD8a/koFe7RplRAq1oDDmdqlQ=
Date: Wed, 16 Dec 2026 09:56:12 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: venkat.yadlapati@yahoo.com
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>, dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: gpu: mali-valhall-csf: Add MT6983
Message-ID: <ayJgPCNbij_Oc1k4@e142607>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:38PM +0530, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000), whose power
> and frequency are managed by the GPUEB firmware like on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b..be2512873c0d 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> @@ -18,6 +18,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - mediatek,mt6983-mali
>                - mediatek,mt8196-mali
>                - nxp,imx95-mali            # G310
>                - rockchip,rk3588-mali
> @@ -127,7 +128,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: mediatek,mt8196-mali
> +            enum:
> +              - mediatek,mt6983-mali
> +              - mediatek,mt8196-mali
>      then:
>        properties:
>          mali-supply: false
> 
> -- 
> 2.56.1
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
