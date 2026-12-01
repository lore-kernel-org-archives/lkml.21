Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113049;
	b=1xqY25qQPrlPI5yWYWUN9AfDyJIXA0MzJTi9exzrj2e14q5sI+sbwLzbaNB3FjvFKM+O
	 HPijwA5gkR3WFAH5FxkLa9c0efobI+VazHxlSuJmA7BYFDSoJhSmvAtRS7fHCzMuhJLU/
	 oOn/UIg7oaMH0jwzzqT8IzZfXogktDVilSWOC/itxbbZgLEGKwju5DUP/8a44hok5e2+4
	 sBLnf/orIqpFX8WqqYaoO3kfPcq9NM+yTUC/hJtF68hzJBvsXYx8byUpP3jUCYwqABtVs
	 6hnvne2jSJQM2mBF93TQM84Z9eNj7EtISJMkgzXM8YOoqvaxd7LzqzgBGCd3wd4jAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113049;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TZYexYrpSiMACB0N6SZEtjJyqCTUeYokIRRT85fUhwE=;
	b=M30mdhaWtguod8rv2CjCSnGG96k9kjIrgJAnqmiz5/U+WB7RqjxkNlffOGpCzr5KoR+X
	 H7c9ctC3B3Tij/n60V048sZGH0EHUbUSfjz8FmxW3HfLswKQGZZhi/fIoMRYg5YHD1Tzf
	 JbSoC35WG6YnKyC84SpX5B7KXu0+LMK8HDnr/3jLrsKuyb0DPwJqkn9G1uFVcvjNs+Ncr
	 ObWV3ge5wf/zr0Cufxlpa1G6btRjEeF7s42km6Xmzc3XUXF/0k8kqOT6ug2mCkbyt+vQs
	 D5n42PNupw5gf0UuZ0DJDs4GQFNZuCLQ4xw0ll4PbkKbiJwBpkI3TtgUk70H3JGFeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L9EMPoDZ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72929606A338;
	Tue,  1 Dec 2026 08:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72929606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L9EMPoDZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796113043;
	bh=3LjH/9Hge/uFY+GUCbNtv7h5XfkrH7nZJMaz7PdnJXQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L9EMPoDZOivV16DIhUmdtsVog2pISjNU7czvvWjnxQh8FnUe9lvax1poeWGa21f3w
	 I/EP5sO+YR1t/eWxuxlABlo1BFoMyveRp0yEjm3Gbtr6MGndXfxqjXuR7mrqNguH+B
	 YCiV6055R0MvwJhUUPYR8x8c2NvlUE0QfCcjLUIhHERcMp5LUZVEnO/evDcF5+33qI
	 SODgwvatinVR0AUUTIx1Nane5drYg/D2a3CZOKbOt2w3ynHp+csoQERy8/UdaGSkxP
	 PZsoC12p+BCTbyaZPohGfdxShNiG5OQyu1sAi5fn+5nAUcwYQNDWqK9VmEBwsxL0xU
	 gRUMiY30KOugQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C1EBA17E0883;
	Tue, 01 Dec 2026 09:17:22 +0100 (CET)
Message-ID: <75ad0788-985f-4405-883e-c56b280c8c50@collabora.com>
Date: Tue, 1 Dec 2026 09:17:22 +0100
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
Subject: Re: [PATCH] dt-bindings: phy: mediatek,xsphy: Add support for MT8189
 SoC
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: kernel@collabora.com, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 08:53, Louis-Alexis Eyraud wrote:
> Add compatible for XS-PHY IP found on MT8189 SoC
> 
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

