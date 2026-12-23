Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035342;
	b=XK4xLseZyaD/aty3Zf9X8pjH3mvwxvmFD2UR8ZjUHJFlvavWsChbVi2FC41DpgG+cOTf
	 1tV05dCwczTUvAKfVss2eEnM1okaxElqCs6uLe1R8AucHf2ky21vvuvv8a0ZdFz8P+zy6
	 3NoM0YQRMBW7dFYbDyJxe3Txno5/3bn8Bimbv7ZMPBSNFCrtIa6da/vAgBzg0Mci1LbWP
	 wVyQp9LEfEbkzq3rMlyM+MKJak1IBkq7BxaGKRDN8wW1VXjZ8od3mAMm7L23xmjSTTOTS
	 8FRGLzlXikD3gbaR8Ex4SgHbpK0pNUUklG+KeG9B0nK6f/nfEZYCVR7sl6gtfR9N3jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fOt2qGA9PelTLHlRqLzw+qwBzO5yc3NRIG3pP7Eu09E=;
	b=GKp/rVBj4q/4j0nUgJ5BY5MSofEnVNbYclYgalw5TlSCZeqioXVu64Gjk3jSLB9sKnHe
	 JJeiagYEL/ijkLS8ABe4uHyRboqIUkkxzBRNUpfxKnCHsk27Mao832Nnj2RJYNicoIIVx
	 71QLyaeW84IZ9OUIsjBK4Ea5VZnip0xjd8hw76XygvpBajfkE18XB2fsyfkX154FbwX51
	 vWrjhCqhXAs3cK8lkHliaysbHj0MS2yg4KJ1D0LTXjauITxfa5nZDgddDpV3EuHzAo0f0
	 LwPp6LqFApRz1f5UbUfKEaF0Fu2uufd4aJt88OUfu2qqZNM/hE2uQaI2XZ3mv8MtNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUdNBrSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FED8606A31A;
	Wed, 23 Dec 2026 14:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUdNBrSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F251F000D9;
	Wed, 23 Dec 2026 14:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035341;
	bh=fOt2qGA9PelTLHlRqLzw+qwBzO5yc3NRIG3pP7Eu09E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CUdNBrSkcJewdn7jiANm7DfPFLCr4unwOiFaHpE00G0ZpzHaNa2gbBD67iIT88Byw
	 GphVHh76cb5Z34XVkLm27D9O6KZIuS37sSkblhahAhWPOaJssdwizmSJMg0jZSKZuj
	 w6o9MYGSfDe2vQLA1ugpI/qsFEfI/ld2v1xZhny1N5H/7frNPYxK93a30eXTtGcZv4
	 1ScAmMcXirO9VYArvxGYghY1KRUgAYhOTc6v5Sk/tAGNhYroEJLz2CaNytjiahh6Hy
	 4goppOXLGujDgNHABgh4r/Gb0TLhIlhqPJsRqlOGpBhLS31YbxifwbQN98PJd9EqG/
	 0SBHTRc+BJbMA==
Date: Wed, 23 Dec 2026 19:45:35 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: sgmii: select REGMAP_MMIO
Message-ID: <ayvXgRdzobFahTG3@debian>
References: <20261130131150.80498-1-hppiscas@163.com>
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
In-Reply-To: <20261130131150.80498-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 09:11:50PM +0800, Pengpeng Hou wrote:
> phy-qcom-sgmii-eth.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_QCOM_SGMII_ETH does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 601d06277007 ("phy: qcom: add the SGMII SerDes PHY driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
