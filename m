Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323503;
	b=O+VmtnoykkJxXx4idf/AXu0Gqis5xRoyrCS5Z6CKmen3+30sVoSvoPkWIcf+UDWtvMZN
	 YGMTNp3+GpKJiqcHaUo2S6rW8QitJ7nCaUVlA56GGTs0STShTllOeq5Iy3kAVBZA5P0fb
	 lpA2VvjVT0qwDQhs87fBDvpM/vWATpGLMirq4MCQqa4QdaO/JYb7D80YyIM/0NfWdrbbv
	 0f+VUohNEMEIJJwJPG6CW08umvvOiG6SydWqwP4USax7iIIT3jTrdj4q5cogpmnr87JS6
	 kyo2N/KfBWjkMcQ1uM5jNcpJrPnDoDl2tseeFSJRhO7ktnW/+2bWSrWXA0nBq6hlOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323503;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GfNWFKpDgyC7bopPfY/igrg1o9QqrwM9yDEHWW4/+LE=;
	b=4RXCqbT5LGg6rclqys03ajk/Wez7FNP1uiSIOnn2GBYe6YnqBV1cpwCBPGhFnDaHcFCk
	 /C3fB8qdFq1uCZ5vNWgGtSw07vn0LpE6mKTUjF+dPvZYQDqfOwy0l19376THFdU+oeHeu
	 o7K+J0ZDu4uytpUqiqcsZOW/IUBjZcwHz8CDXvcbI3rYpRvL89xc+8fwMWtVicF/U4IrY
	 CcLAU0riKRV7bsnQLIRfBHoqWH0x1Gv/qrY/jECU9qO/rkIRQpqlh3ytxE7sPyy26/ZVw
	 BtjLlt5bFHv0yEPkm4y4Pnw0xmI6bxqyI89nRtRtJR40ruJaKXtSNFA97qgO5q6hwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtojCA7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10A6606A322;
	Thu,  3 Dec 2026 18:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtojCA7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6351F00893;
	Thu,  3 Dec 2026 18:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323502;
	bh=GfNWFKpDgyC7bopPfY/igrg1o9QqrwM9yDEHWW4/+LE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DtojCA7VkH8BYKPHrwObVODOJwbTf0tmlK7iMqSrCYUB+DDaYfEpH+kX/9KHndF0B
	 2OXESqBNFic29CUqx2JnL5pJe3qOZFe75eUQeMSXLrW+g2gOiDzEXAXdwYoeYuAWdA
	 HiSCgGuUITOCHnulRFnQU92zZgeCaC2LaYR+ttNFBGb+mqy81vLx8MzJIPVoMFTtzx
	 4Q9P1FpSEpM1ltGc6elxG/pfKcuB8hfVwgdunVfMacYfFMdx1h7Q15OZGZWKFKp50h
	 AY0wU4NeBV0LU+j8cV4nfdMHB4oX88CJNruUeUulIsfiFobyphWlvlbyiBTG6afdhN
	 vXj39STuJGg8Q==
Date: Thu, 3 Dec 2026 12:44:59 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: John Crispin <john@phrozen.org>, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Vinod Koul <vkoul@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v5 2/3] dt-bindings: phy: airoha: Document support for
 AN7583 Gen2 PCIe PHY
Message-ID: <179632349936.156226.15365164783862200370.robh@kernel.org>
References: <20261124222452.219832-1-ansuelsmth@gmail.com>
 <20261124222452.219832-3-ansuelsmth@gmail.com>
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
In-Reply-To: <20261124222452.219832-3-ansuelsmth@gmail.com>


On Tue, 24 Nov 2026 23:24:32 +0100, Christian Marangi wrote:
> Document support for AN7583 Gen2 PCIe PHY used to make the Gen2 PCIe port
> work. Add the required register to configure the PCIe PHY and provide an
> example for it.
> 
> Similar to the USB 3.0 PHY, a dedicated phys property is required to
> configure the serdes for PCIe or Ethernet usage.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  .../phy/airoha,an7583-pcie-gen2-phy.yaml      | 63 +++++++++++++++++++
>  1 file changed, 63 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-pcie-gen2-phy.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

