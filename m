Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818663;
	b=R+BvaqIRCjxZcRK/Pxmfwn8dkBf/szoIN48Go2Ump9SuBHODJiThuTa9in/90wjxz79O
	 AT3sHcJSJCdVmBJP4LNWuhM6kWeLNf3pQG5dpNPdA/5a+L/8wy/Q//usTTS2Om0xjZf6Q
	 CWavPciHorPUg2TDVbuyNZngYIIXYyS5e+gG3jOXkMZqnNxuSb0GAIaD+ErrFh/CYNfZ/
	 SAf8cnFUb27+PLwguX4Zbcpw3uWk1eWGxuwfzhHf0cIpb/szb1vIuJlr47C72zURtvlGd
	 pevQ1AP4q3M3DJ1Am/6ZCxHF/V7R8GPqkSfIRdtBURvzSzHpus9cGF+NtuaBuYGBweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818663;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=w02h1ROQrIMvEI3+oTyHFLzpRqZwh4Lm3ZBGGbWVaXA=;
	b=AeH/YuMDOSpMLbrwIA8khMXfMJYpHMYaUdg0I0c/ktIsbjRblFHqgWRLCQ1OFkYxsNbG
	 7spFXKx6eFvpU8JGEcMXgpBgMzwQBWEy8z8H2Y+pOKyQOkL4nbSmPMjq5bNRR+SkgyULO
	 A3pWRmgfjzG6/zbm2x5O43AoOBOrtblUHq3+qzng1rR0Ac4YgLrOqN8YnNXIFpsZzTWx7
	 KKKznF45x3nlZUmpvEOh/WmzKeI0LOOpCDx7MafExw6ubBS/ARRWD8CMdYpBnQCs9V/p1
	 cYmsSzZlCm3/IfuuNCGRs/gafzz2wvV9Xl+WPLkV/u2IMCvkBIJnX7ntPBhzMfDSWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="h1+Ko/gV";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150B3606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=h1+Ko/gV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796818661;
	bh=j0CebIXl8JW+DWKXr4lbUPHyAwBIiXSi1OxC9uX5TxA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=h1+Ko/gVx8Q3/A4zFLrs6xA1s3pJPD2pf1e3nmRofOK1DDw5qIDzy7uBjd0pnZVuY
	 BPK1C7pTZVfa5JxR/9qbZvFky7IqchiNXi1STKoG/N0KcjxpZQRZqqAvuW98pvRc5C
	 lSUNUx/tjQJUZIQ4w8vRkkY/HbivhYgunSmnt1cRFKa5wtyRnA3c8wcCEHGcS2xo8d
	 yTn8mpatnGQ2lYZsy+nKXKsVGA57eWDa8bhCDCVtqLnBJuwWJCBb+bXAFMgjyeaXuz
	 M0pElY8oyJXt9D51K5saMdvlHyqLr8iHIZ0WX++lINAxajkcRA8+2znPlGNLExqOmc
	 d3DfnIpsBgb5A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1E75617E0183;
	Wed, 09 Dec 2026 13:17:41 +0100 (CET)
Message-ID: <218ea0d6-e59d-4d32-ba08-24d4ec9c2ef1@collabora.com>
Date: Wed, 9 Dec 2026 13:17:40 +0100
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
Subject: Re: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
To: congcong.yao@mediatek.com, Yong Wu <yong.wu@mediatek.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 12:41, Congcong Yao via B4 Relay wrote:
> From: Congcong Yao <congcong.yao@mediatek.com>
> 
> The MT8189 memory port binding assigns IDs 0 through 12 to its
> 13 SMI LARBs, while the OSTD table uses physical LARB numbers.
> Index the OSTD table by the binding IDs so that each LARB gets
> its own settings.
> 
> Signed-off-by: Congcong Yao <congcong.yao@mediatek.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

