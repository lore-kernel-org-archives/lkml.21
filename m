Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536476;
	b=wJXT6ypzCwBYm3d4z1GfvKHnCJud3AHPAktVUn/uiFvd2Ei01UNA+Yk8OmkKMmod5CeJ
	 UA28YSbLSmWM9b5/+xphumslNcbKMHB2WB5YzouXYi29xqj6NXT9tvDn9NyO/Zyqz+Hmh
	 amPKzxOXwkGUy887Ly4ve7PImsjR5Fs5H7q/VBdYFH9plMBJ1oJ/W0URHIpFJjsQXycny
	 legiUywvOq8a0pHrRyFulxVTMVfkUFptrsy+bo6njMsVVCKB6cYTsjj5R8PGUXNW4AFRi
	 9fzEU14+YV5foktWj7Zj2ic4mo/rKHAbB3bauY9ZW9PhW5cmF8Z226We3fhlhvKtxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7TF9s9QYNdMzE78FOaoLmvRg1enIv7M8Q6YhNrOQP4I=;
	b=dvXO8dzl1fV43kSnDgiEY6QA2sT/2vlC21EYYIPK5pxNj8tjY8ZOyGc5x4W6muY3wc1J
	 /jBmLnD41CgiQa6eZyt1wrGFG0pC8pF5V2xI0q4sYrLMLYdRQdbA0NBZCDNjYBp6ViuLH
	 kVwp2FdGBpfGQRJAWp6DE4B3wYA7ODi8Wu3GTons16FxfS6x4w8Pra+QuD0VNf293nFs4
	 fuDFqNVY6mMrp5CDZn+07471rYbQuw2fTvBAnmFtkMh9zWVa4r0l1cAcvb4Ax4U6mxb+f
	 OGsjPkgAq+ZRHD+6whKvBnDEI53PoW3Bdi3MUAj6EL5qwrqxoWDqSh2BKRXTxwsPhlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbCTMupg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE95606A31F;
	Tue, 29 Dec 2026 09:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbCTMupg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2CC1F000D9;
	Tue, 29 Dec 2026 09:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536475;
	bh=7TF9s9QYNdMzE78FOaoLmvRg1enIv7M8Q6YhNrOQP4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TbCTMupgpKCI8L4fpX+UhqnHjUmQFWI0fBbE9kZ73i7B5fXAZQ7Q/8mdwItULkhtA
	 nINL/LvxUrleTmi6hIncAxAaVPcBLcr5XWZQga3ZVL97hpf0yVY4IvxCjycjmOLWAG
	 eju0zkhmYWD3QxuKeD1OTDLKuNclYDeYbOoCPEVPr9mkNOblsGe91NS3A3nSVDzeKA
	 uZMDRmeB6rOb/GzvjoRIUdcAxndcRJULwhYm6IKHMoJ/A6ayq5+VZndmjYBPN4VfkN
	 d3bJvVbZlzXZoB8TioaUNPsdFaKgVVs1aO+en/Oe87K122ONKMBhjh3DGTxdA4EY0p
	 QHGovmCNFOEJg==
Date: Tue, 29 Dec 2026 10:27:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christopher Griffin <christophergriffin05@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Vignesh Raghavendra <vigneshr@ti.com>, Richard Weinberger <richard@nod.at>, 
	Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org
Subject: Re: [PATCH 2/3] dt-bindings: mtd: partitions: qcom,smem-part: V4
 tables hold 80 entries
Message-ID: <20261229-coyote-of-enjoyable-masquerade-0f12d8@quoll>
References: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
 <20261228-mtd-qcomsmem-80-v1-2-2c7aaee8ff16@gmail.com>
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
In-Reply-To: <20261228-mtd-qcomsmem-80-v1-2-2c7aaee8ff16@gmail.com>


On Mon, 28 Dec 2026 09:47:30 -0600, Christopher Griffin wrote:
> Version 4 of the partition table is not limited to 48 partitions: the
> downstream NAND driver for the SDX75 accepts up to 80 in a version 4
> table, and the Inseego FX4200, a router with this SoC family, has 56.
> Correct the description.
> 
> Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
> ---
>  Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




