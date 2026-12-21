Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854652;
	b=ugsUc1aUnUd8ZPnqA4r1eLVhtnTyXC4C8QF6c0znZsBS3VEkG6fxtN5XjNAsuUI0UI4k
	 jCfOwapfUx/3e2ZBSAHrnpJJiXwop2ebIubHIlfD5QYyEZn5ZWv2FEnbckWkYPmSmSq73
	 jjWEse0qbsiCnHoFtKnvfctwSEu59DjUdGMwp0K3GLEAkYccwX8HPVPv1+eVCCF25wo5/
	 SnzO+z9fsCpxx1ZgFaUWgahN35kB1avKI3peKVLk6pBkxo7XKnoU8LMOjLmpffHr0R5AK
	 dCyR1mX22cALyhRb6O9vlNxVjGcA87pRmyHyH/AtDTsns5ft7fyKjqSxA9HAZWfCK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854652;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=H3G6xe/RoaItbPRrSt+sQq1XkcJB/s2lDpgoYcbUuRM=;
	b=MfuzZJyvsvmUHa/A3Z2LX1oAQJxUO6u2tNiHGuKpH+xyRaSfy9Kz8NTf/QlBCNPWrs2U
	 fwmTPOr/8Bxpr4EfQ8tVD+1iMofgVU3tg7crBmsczbEpQxX6DfC/bf/bGUJaoLk9Au32P
	 IjBWiaBhe2uBToLHEuejyRH3KKO0+9MmN5IqXwstBlitDF3/XrqKOGfBEZoDWOnkDxPqv
	 iLEB7rxnTL9mvS8GVxbleblzpj8KBQQdeeHv1rjB3AQ37j3+9uyoPRrXtizaQUv+K6nwH
	 Xd7APJwB3cIFMQkHcViU6fjuz8wX5Sl5RaXaXdGxTiux07mPWPI7wRvgyw+toqp1fhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=E+PxYgSK;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20804606A31A;
	Mon, 21 Dec 2026 12:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=E+PxYgSK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854650;
	bh=L7DDMP4NLakaI3HhYrDNx9odBi23UhAXgl313kpTfuA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=E+PxYgSKP9rSd//lJ/+9i4gxvYEdtX2obKQ2spS6Nx3xBDVUMUk/DmnZnwxMTz6Ow
	 EV8kya59QgwE6dqIYx/5gtyecrkYNv1cDc9U0af+QUAI1S4ufbrO1Yh+anci3P2rVS
	 BoLXVnaautqcN8S8PD6MuhQubQHMzsJeGOVPxzKNCwRFIh3V1U+QwUVjaEyNLMa4X8
	 XwPJ5OWKx6Sxm9eop8CIhsugrlqqNr22w+cE8jV6bXRarmItekNl9ddtEdMvwZkB8x
	 caVYeUF3MgP8QS69u9ei3JUNnFKMeDQsLd3CZqcfbe5J037HGD+dOId2lGOOzrNz51
	 35ZWjaE9xqIsw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0AFD217E0EE1;
	Mon, 21 Dec 2026 13:04:10 +0100 (CET)
Message-ID: <613593a1-d38b-4f0e-9f38-c74dec81694a@collabora.com>
Date: Mon, 21 Dec 2026 13:04:09 +0100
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
Subject: Re: [PATCH 3/3] memory: mtk-smi: add mt6797 SMI common support
To: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-3-993ac3c36b8e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-6797-smi-v1-3-993ac3c36b8e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 19:11, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add platform data and initialization settings for the mt6797 SMI common.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

