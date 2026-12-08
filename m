Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744885;
	b=UCde0/RZyjqDjAwnjV/PEgK3RSV2SVErezHknfOHzJsDHVALwz92o7MOzhbMHS0I2q1B
	 mWG/rF/UR3ysgu5346jQohXH+g/HpFqyeAb8xpg67pP1Bx6MCIboLKqSklYkOWdqI9349
	 lMCri35iv9HTLdOKkohFsyvZ4mgYaJ9TRox60y3eCBHHbV9uXsKyGeauiHP21vHpCg/0k
	 9gjOMLiWCYVrNF0Q1JJ/d1/KzKnffwIfskUCSc6EJSJCQnWgzIWP02Pl351vHlsJvPQVa
	 dLougkxRU4QletJ7VSo+uRkBa+cdn8HuuiQK99RYpQ9DMEL7HY0WWh3Kww6Kazlj7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zD+OgOVH9W+MFDL5erntW/WyJN98FmMv2JALvI4oYpY=;
	b=OfHKSpJdwN42GFCTZIF81so+aKAQam5eJv6KB0/dNy+dAv4qwTQqCSzkEioZjHya4bMu
	 zbvmE7jb9Z1ImBov+GLj5liNX43Race8yky+QUPQ3T7zGc4ZI9u95/Kwu5DxBbcFueFE8
	 OdOi6gsX/4FdWukjZ//2CCuDT0QdC8iCeTZze6+yEZ8x7RdvCaxFck54fFc7W3coEXBZQ
	 xOkFxihc2MXq9J3w0/r2gxrru0v236/EDb1HXogTzeOdh4LvM9vsjiXZ3Jy9y+ZnJS0zm
	 WK3juyM6EhmOesbRBDrYbGp7L7BWiYxqozf8N6Rlc3O9FP2p131A7nexL2bNMbyEL6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEegtXow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7443E606A6A0;
	Tue,  8 Dec 2026 15:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEegtXow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E5C1F00A1A;
	Tue,  8 Dec 2026 15:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744885;
	bh=zD+OgOVH9W+MFDL5erntW/WyJN98FmMv2JALvI4oYpY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FEegtXowbKPjlW5+Yi4Hya7ZQ/L/JxCQ/Mu24PcP8VH5p2cxrVPy4CfA1VBsxp1Lb
	 uE9Q6ugecKfOZTPw5ayh/Dm0XwCuBLcgV4yB+70mUrST24v3kC6WgusyuQiHbtz/07
	 DIkYwUH8EMXz8PJmsSV5kaVO4fmeHE18/6b5r0Nf7TlPH2ivVs4yPgrqDAlKJGsRpk
	 s5xzrBVixszcQyMNXBgZab9gaaG+mByr34NUViOkekjU/xTef/wcLT7kVSNt3wP+ir
	 FP8KMxtRpsyCgigD5eBQmdyMKdr+ZC6jt8UKCLfiFVybYxS7eYAwm0xQzuF6vNe2Yj
	 iZMsNl9wENH1Q==
Date: Tue, 8 Dec 2026 09:48:03 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Add HP OmniBook X Laptop
Message-ID: <179674488293.406063.17539718768993474922.robh@kernel.org>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-1-48e94b2e4414@kernel.org>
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
In-Reply-To: <20261201-omnibook-v1-1-48e94b2e4414@kernel.org>


On Tue, 01 Dec 2026 07:33:50 +0100, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> The HP OmniBook X Laptop 14-kr1xxx, is a laptop based on the Snapdragon X2
> Plus SoC (X2P-42-100) codenamed Kalambo, which is the 6-core variant of the
> Mahua SoC.
> 
> Add a compatible for the device.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

