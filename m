Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854654;
	b=qODkKO6VAl62anacMBZeSUTyhtRgcYFp9dN5QCyw3V/K0OocRzNFjAqYN9kfHEEc05zj
	 PYqVqGXI8Dk5oPt6SJl1Zugnq4EQxFmC/5ZwIfwYOoxem+feNXqZ1HkLW8pnE9vFghutN
	 A1Z0LWzW+7+SHBZX9xowVEUCSpHdqS9YQABAdEYAW25cPlWejq6wFE3b8KSUbfjJ4pIFt
	 XGBj32Rw7WqfKauiMrnCwmE7gPMBBU+F06QHIT0yDCh8RScOF/TgdTDgLfL6Q8MLRr4Zs
	 uhjl3/COfT/EbegcfdTAI4lDVWDfOayTLNYfoJLdz1Y2FYMAE04VAezYcoUNskBjQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854654;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=66oCQE4jXGKYwCw2zLlbklsCdraEky5yuSE//MJC+0Y=;
	b=uEVsSoEOR/28ocWUi1P/lc4rXfs/KLuaVpoUmK2kr/kFMIDXa0bMuE2JiZZNamdhydWE
	 vUujBkqA0JzLmXMIGzEwAMIvI1kvf42Npl3Y6eqd9Jjq9IQCwvmeKddD2MbhyQ4az3805
	 D8nYdUlXo6YnYNsBpixbM4PuikFhHScr0X65X69DSsI9noiK8mtH5QD3FOCksmIIEHX0X
	 Rz0tSYVavyYhOlz2Byidquvzfv3ukQDrgZJXfMpsl45AtmYVgUZKeHHHdtFpUVvXRZwA7
	 1Xmml4m8lK8y+7Jcp2x6pTf5tehTSs5YlDgVxGRxpcOT1qUdsn/K8ulaIV0fk0DeUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=l3Tiloj5;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4380A606A339;
	Mon, 21 Dec 2026 12:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4380A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=l3Tiloj5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854652;
	bh=caEEf8clZD3RASejT0zfmb6H5YwZY6Z/ZK4cV8/5Mig=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=l3Tiloj5HWoGujD0eXACZc/Ikdy14w8yCu+2iMri2qp37nhH4+iv45ka5y9eFCyzb
	 pZPpU4dRrgLLy7V8uMl3B6vYlJCoPsP7fzEalicY3zRK9gh4ZBYmDepZvtdlYFo3yZ
	 jpPcuQgqYZdR94YecoMZeYFayMoSFXHrSBQCDVb1X3chOG2+fkeuPQOAupswDZ7S8N
	 rPWOgaqPowL3TPMqk+0xoQ0H4GU40ovNp6xB3uqP0wJwV3zh+kbQu5j1w6Do0T2n1u
	 QJODIlB3XVPjTgOfvKx3IP4/nFawQkc3GBcu9zOUNaMSnOxVxid/f47dgBpfiBw7/w
	 WD2SwK05mBS1Q==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5CD1A17E101E;
	Mon, 21 Dec 2026 13:04:12 +0100 (CET)
Message-ID: <d747d7f7-7f7f-4ff1-80db-b51c9d81833e@collabora.com>
Date: Mon, 21 Dec 2026 13:04:12 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] dt-bindings: memory-controllers: mediatek,smi-larb:
 add mt6797
To: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 19:11, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string for the mt6797 SMI LARB that is compatible with
> the mt8167.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> ---
>   .../devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml     | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
> index 79ef73e52c5d..fbccb1bea277 100644
> --- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
> +++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
> @@ -31,6 +31,10 @@ properties:
>             - mediatek,mt8192-smi-larb
>             - mediatek,mt8195-smi-larb
>   
> +      - items:
> +          - const: mediatek,mt6797-smi-larb
> +          - const: mediatek,mt8167-smi-larb
> +
>         - description: for mt7623
>           items:
>             - const: mediatek,mt7623-smi-larb
> 
