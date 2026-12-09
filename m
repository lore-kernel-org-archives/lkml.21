Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809202;
	b=aIUbkeLCb44bXwNQwENGx14gN4YUYVwgLUY77YqgZFqIFqDFwcbELOn8TfM9TlWwbUaJ
	 Vpmnb4m4gvVjmEx4NzjeWL4GsQhkxewE8ZqtgaR4fVibpRRHsK2abaJoiJ2mTMsXNVa6y
	 4pfntUxo4+PxISp8QV0XzA/wkHnSVje+fugI6cTmmgRZEw14hGN68bmDWXUoYZ5GreDa0
	 1KiHeKwrE5nM6IK1XMEzTOfUlr3+VCBeTGnseuqZFStAnST9NY4mEWM5W1UDs4DmsItUb
	 m1eObQIJhT7UNIMLQzWy6roQy0paf15nyeGs43iEk0b/hLCUPFl8J0mr0TvcqQO9iDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mIfllbX/EUXiqv2o8z82iODfbN6nkjBFRI/G+tOxeF4=;
	b=RXLLAYpKKQSJ5Q5nEhvJiM1Yr0fL+9ssrsevh24ZHdQCWQDubQDg1SVn0U8W3TQKTA34
	 3NTu0KNvpfiaiMsf//h6lpGZA1RBQVtofkJsmxmADs9gEhrij1xRWWaG2f+2ywElL1dBx
	 vgb3t6Mrze/GQfXVAGaFFNF10QQtWTBE/j+W+WuNC7SoY7RpQkNMWKKZiER9YSh/5XNY5
	 HHBkww4GbN3hDWpHp6ILFi6vwUuv8sWILc4FY1QhdAnAb6pjdP1sUzoyubNtdxsCwncyF
	 J2GM/m5bKCOpzhZcsFLY3TJozGuPPRS7hO1v2NgvW1zeiXHafwY/IdRcYzTfmaVjsZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J64keRNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE4B606A31D;
	Wed,  9 Dec 2026 09:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J64keRNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A031F0092B;
	Wed,  9 Dec 2026 09:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809201;
	bh=mIfllbX/EUXiqv2o8z82iODfbN6nkjBFRI/G+tOxeF4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J64keRNi3S7Hvf+63KbUhQtXWStDDdD7TK0qk0PdbvF6msmYHePGrfpridyv840IA
	 +XUoUs+skQDc1ywUwIECJ5EUEljafty95rBLz+4ZOpz8OmQdoft9a/xI69k7aE/PY7
	 Oj3injWd+wioLv/FsFeD+CyZqvVHi12D2rdulqkRbg36T/PwAO/mXlYtS/PM64yxRy
	 8gt4EJSnkViEGZTFJLfLZOB908bgV/nS549GDD4wPt+NouWhi9roAkOjJ92g529c4s
	 xzKF/iReFimNROsj32sPPkv7jCQ4+3Ne6gwnZvPA1oRXMBwUnJcDTRtuZKad81jt1I
	 kvJTj5pi3qavA==
Date: Wed, 9 Dec 2026 10:39:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add Mixtile
Message-ID: <20261209-lovely-coati-of-camouflage-2bfcff@quoll>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
 <20261208-rk3588-mixtile-blade3-v2-1-be24817106e1@pardini.net>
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
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-1-be24817106e1@pardini.net>

On Tue, Dec 08, 2026 at 04:47:50PM +0100, Ricardo Pardini wrote:
> Mixtile is a manufacturer of single board computers and edge devices
> based on Rockchip SoCs.
> 
> Link: https://www.mixtile.com
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

