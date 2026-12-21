Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854653;
	b=ekQoIDhSddW/9uJVOdAx69a6f8Ttb8YvB3PzMpo2RYGXWlJ/iw4yVhXT5DkEs18Xz3I4
	 R4si2Yt+Cubs6TEnVHvCA67OhKNZXNDU9sBky3MOLs9muwm8U54o6+/E55t166Lu/LzMe
	 liMMAvkAza+gUP0EbIEEHvNMPM6vfT9y9KOF5LJ6WjL5Zf5FCln6emq5po6OOeNvs+v5b
	 sHHSAah/7UDRgcl2awwpN8+Y2zC1wFsu/v2AnsJagF1CVMf6AdtdQKYwz4dTqEkiPVf1i
	 8FvUOeUGoh9/gHhNmXFVF2wJCgkouB9Lxs3zWPZXgy3B+DfTn16uUbG51M8ft11ijwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854653;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=A3ZZsL4Sg58B+cTN2TmVCaC+sk/UWfmJwSeBtUquTNQ=;
	b=TyfvmXVD6RXc8ikD/nJGwSQURHbcEVeh8J9NAeHyf32RFsCq8HSrhZEgCCN9y/kfBLhj
	 XB3QC4+YGlmPhmmGXkRCwa1eo07LmkMpVVhXE5fJw8YMO7YtG2MELfYOOuDgmqT31mjwi
	 gAy/SOYwkmu1Rd8fct7dNrZX0460aElKGqwgrSrCMmi2+1YIiXjUWwfGPloBfAzPNjXSA
	 4p+xAG33nEA8bU3dmKWzNhtM43FGfRkcJlbL1H2rY/Q5g82mN7nGuBEU/HL5smyur/hqC
	 eYRUjrFatLYQWtOmgVxnZv/8ftcNg9MYPVwH/ixw1WSXh3Iymr76r/elWKQXfodX6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="i/lLxugM";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D345606A336;
	Mon, 21 Dec 2026 12:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D345606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=i/lLxugM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854651;
	bh=0g3ahJKHmIFU0HvnH5Qn3Zv33fRW5J9QUlZdyLzcI1Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=i/lLxugMXOMnTK184ACKNReN7vpgNLVxV76BzKJKAO+o/jvyhB9tSgsH+FUTgtHqG
	 vzPRowRH9vz01/qwgGxe3U38FUKvHCIRMF3scqwsa83kPouBFNsKpKBnYEz/PT525H
	 jXM2BGc0T+K/gYcaSZT4zytiwIhev0rS4PUe4mrat+pYMSEJOoFGyKMqdCeBIJLSQa
	 k16jLz8BnpQiBZUjp+PSXQ3jPoeH9RPoZx+wzaY0q59xfkYUsEKzJKVXm4QU/oYydr
	 F661YS0x5NfN2kb8BGGNmfjW+Yyf2cP/YTVNmQ9575Iqz+CVB1uXNNdBtJyizoOi7s
	 cleRKVQA3MaWg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3E6C117E0F3F;
	Mon, 21 Dec 2026 13:04:11 +0100 (CET)
Message-ID: <43481919-016b-4794-989d-33595a94eab3@collabora.com>
Date: Mon, 21 Dec 2026 13:04:11 +0100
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
Subject: Re: [PATCH 2/3] dt-bindings: memory-controllers: mediatek,smi-common:
 add mt6797
To: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 19:11, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string for mt6797 SMI common.
> 
> While here, also wrap 'generation 2' list to 80 characters.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>   .../devicetree/bindings/memory-controllers/mediatek,smi-common.yaml  | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
> index 65931adcc6fc..a2544f5685fa 100644
> --- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
> +++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
> @@ -16,7 +16,8 @@ description: |
>     MediaTek SMI have two generations of HW architecture, here is the list
>     which generation the SoCs use:
>     generation 1: mt2701 and mt7623.
> -  generation 2: mt2712, mt6779, mt8167, mt8173, mt8183, mt8186, mt8188, mt8189, mt8192 and mt8195.
> +  generation 2: mt2712, mt6779, mt6797, mt8167, mt8173, mt8183, mt8186, mt8188,
> +  mt8189, mt8192 and mt8195.

Minor nitpick here.

generation 2: xyz
               mt8189, mt8192 and mt8195

(in other words: indent it!)

Besides...

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

