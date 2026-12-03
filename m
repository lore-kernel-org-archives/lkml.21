Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268725;
	b=NbO4zzHnPyDV/XyfMEljkvNW0XK8LBUR7S6RTwljqYJT+9kJmUvW6nHN8MRu6cALtwZa
	 D0gVjVVnpRhwHXlcexiVqFZIRInViuWYHRxsnYOAV27Iuf6r5Clbxs5l7lcr8SxvquDdJ
	 OENrzQZWSGzFv4O3ZcUWT0iu16yzaKRbxj+aq1JP0Yr+H6j06vetv1bp4ldmZcU/8h7Qz
	 wpQrHyzuWaA0V+6UXoNmOZRCFh0O5eHCzSFZcpsV8aS0LAjRGyo21FZsDDvHvwdidlkey
	 7Jdo8jG/Czgvzxe5uht4OCw2RL3tbQQqHfFgG3zAJ0kxQbhEYSLsG9Wc1zVSfF5OlAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RJ44f+CIfPDwRFde2SKZmAaesM2XFwJ2V2P5sxODg0M=;
	b=3rQ6aVHL0G88ikdIi7eKcdOONwbVFIJV6JO03Hq/uCweZVfdI/zkqSmhsF9pKXmn+eLE
	 J7Z1zzHaSK48mL9fstwLxrESAr/8N1ScElL4wsY+F0sc5ZnQ9rdoTsHdkdVwt1VgdE5u3
	 qHeozfGJWZAKdnmf9aql/8qkKCV2t/mF1AP3GWbkN8QvY5I1J7jJaGZ3GSJIYPox7+lE7
	 /SFg/ZAaatBGmYQ1yvhRRbI7fhlNz2ccUZ0fVXvPZk+p2DgLuoTaRdSvYMwS0Yn6O2cb8
	 /9ik0ZcsmDKy5QjWJu1flehnOMe/ht9wL7Iy6kMe0jPqJqTnWMRxmwbq35vaAkBxdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9MhIMIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E671606A335;
	Thu,  3 Dec 2026 03:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9MhIMIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26C81F0089C;
	Thu,  3 Dec 2026 03:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268724;
	bh=RJ44f+CIfPDwRFde2SKZmAaesM2XFwJ2V2P5sxODg0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C9MhIMIij8a7h8V3TCrCBh7rYiI/HGXHrwxInfGUanxqHsyEJmrh3fPZxeQYpx9tE
	 llg8F8+4geFdk68Zpg9+KmcYSMVCvY5LH9bgxGRPXPGYf98IfTIxuxwxmP6NzubUJC
	 QnygAgLRNzigj1+sP4CGZ+TBdRbHeptPJkbh5xrvBfFugLRNKjjJAylp+QNPugMZqw
	 Ydmk6qZSA1LJkVLCja+TYw53d43clb8JNU25Xdy4rCpi8VeT5u1NpslzBHsAZa+8fp
	 EKnL33uC8JmlOlpSi9+A5B1sa2WrLT/TqJL/ELeQ2TZsnJR0YjLBSXlG9SPvMylx+E
	 XJNog/HvdfQPg==
Date: Wed, 2 Dec 2026 21:31:57 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI
 engines
Message-ID: <axDifvgQfaRaZ2Qk@zenbook>
References: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>

On Wed, Nov 18, 2026 at 12:24:07PM +0100, Shawn Guo wrote:
[..]
> @@ -1229,6 +1241,10 @@ spi17: spi@88c000 {
>  				reg = <0x0 0x0088c000 0x0 0x4000>;
>  				interrupts = <GIC_SPI 585 IRQ_TYPE_LEVEL_HIGH>;
>  
> +				dmas = <&gpi_dma2 0 3 QCOM_GPI_SPI>,
> +				       <&gpi_dma2 1 3 QCOM_GPI_SPI>;
> +				dma-names = "tx", "rx";

arch/arm64/boot/dts/qcom/nord-ride-embedded.dtb: geniqup@8c0000 (qcom,geni-se-qup): serial@88c000: Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)

?

Regards,
Bjorn
