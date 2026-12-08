Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756963;
	b=FDvA1HyNRjvHH2KL+dG1Yr3XXpPQohcbdrAVZliNPTYT9sLz1Xs6qbJMb9ElK8th7Kax
	 CTa3SzbFhjgXtjH5NPpwruHMigRKS2I7z7BfmcxHBxu9BdtYv7DylUyZtpxyjdgcOirbr
	 FjjXQSwxyImV1iqnWy+CtEdH8BYUc50LQaFk5iLli3zwGCf+WYI3mNbiUayGWOvBG+5GW
	 3Wx9oAqNRJ0SX/b1dcAcuRewPe7ZaZxYxYe9+K1ApG1EaqR67MT+yZGP+O7UsPOJCDHAd
	 G/dD8pdDLD9C9orphhv4hojqzg8KqnCdFPhuI4Oh9BLVzdubs0kdG3EMl52fAt0oNDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UapNcUejj1hvWQArHQE138kOI5EnLqIiQiL37Biz8DE=;
	b=1ApBMO/+VR2ExAfIuN9SHpP6RTmBqyC0qrugbnehiSLgAmoIoxqWa62ZHdk7V7azOiVH
	 yDigLZ8Cxu5887Dnj95uFa8GeJcuYyq99V7H18YLDUv+EK7JsNAnQ6aoV50jKCdwvlSy/
	 bm4ML9CscIk9ayVJPpMX0hbSzDFHEQTg6QXLiZCzo4cfSKtYDl88YaNgoMGaDyKon16Rd
	 ezrb9wHyDusgSI674R/B4CdeDQR3NHNMYGZZnWjxUNduddN1U7pJBaTQywhtyCyFpidTa
	 iVrBDbRdT3lr2Bbb2Sj0UCKZIMAJWEI45stJsZ1D4TIO2BxPuWv0/3XQVSlVwcqwtvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+N0OC5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BD5606A336;
	Tue,  8 Dec 2026 19:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+N0OC5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D77B41F00936;
	Tue,  8 Dec 2026 19:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756963;
	bh=UapNcUejj1hvWQArHQE138kOI5EnLqIiQiL37Biz8DE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O+N0OC5cx0nMx4iCV/pBVEkAIh1XSQ49l7Rp7KyYUKR8Hlg6uvFiVC/Ze08HuQxcz
	 1RDdGd7wjbuRpiToTFg/MAtPXSy31UaR+S3wVa7FBLBcc4A9REDN1/AWj6ws/aAkdC
	 kjxX/5SDRuubQShMazjhyuznugkNARENv8mUhJA5MbW+3eZILbsB8b+BSPExjXGIf9
	 0ow8qdfn8/tFy8m/Dq3s+dlO+TfM+/C21E2Phmqc29EFIslCLX+dt6CFZg4E421qwZ
	 4dHX70VO5gYr4j21qZlHNw6xQRjEEEJ/+E+QG3zVbZW7C9SbCetA/wxqB3FFKXoyE0
	 31M1dvEwZ5j8w==
Date: Tue, 8 Dec 2026 13:09:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>,
	Pierre-Hugues Husson <phh@phh.me>,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Shenzhen GPD
 Technology
Message-ID: <179675696080.1904195.7758553535832726994.robh@kernel.org>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
 <20261202211233.3024959-2-romain.tisserand@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202211233.3024959-2-romain.tisserand@gmail.com>


On Wed, 02 Dec 2026 22:12:31 +0100, Romain TISSERAND wrote:
> GPD (Shenzhen GPD Technology Co., Ltd.) makes handheld game consoles and
> small laptops, such as the RK3288-based GPD XD.
> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

