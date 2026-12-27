Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375779;
	b=WO94mhJXuUDViiXro+Wp10lVbuxHgHCXzO+rikSFENEJwEwR9r6qjolouaaxVrPaFhNV
	 CERhHBzmCFMcpFNu3RO6kQMAKiaBMmZEjwSqEWffsL2BIsK+0VGNCyFoXFkOK+NeMqDfA
	 bHSKR25+lCUIXd/ZUvM5l4rzO2nnZRrTUK1N4sq2hwqIyZfq3jV6PfXE0LRFY5cR/jJM+
	 gfbD5fCr/MDaE6HtjI6jp1HwqvGL6ho1+Ga4V8TBZAlgiIZ9NJuQtphjJAtAv5tezUvhv
	 XcaabeYjEAAr3+7hodOgkQcRUJfbMY3OpgapY2vERkFUXVnrBhqmHL8624UkeTXFIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375779;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TVWnR0dX+T8ox/rr5ugoRL/sppVYk4Nktl8r1vg+eBA=;
	b=T5XFqwbXPA/9nXyzX4/Kg+WhbrUn4nlS76CysLmDFDoo486g11qalxlmVbPgpzUaXkI6
	 LFRiV7hiFGFpwKbbc3OcQOcdI4E8GAFTY4LRULE0RQCcsXujMsVKSeK3YgAilB4S7/TWK
	 hydDPRHkzIu5WleCaXn/U3PosF+GudKxmKwzdPkh5IOx2Od7eNDI53dvPQKIJ89aBadmF
	 zyxM9GDl/NT1KWeVxhScqsucQ5+S9Czp7wDuOvXBgA8VVFHCm8T8nIuGyEyd+Pq4vEv6E
	 3fqp+qXPl3eMHiAfA7zhBniIXtBRnUiGG4Z5bZ0eYiu1QFdSNcbcUeK8OoieShYfINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=TM6Q+nIY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q1TQePu2;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD28606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD28606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=TM6Q+nIY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q1TQePu2
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 3BF8EEC0281
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:49:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sun, 27 Dec 2026 07:49:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1798375777; x=1798462177; bh=TVWnR0dX+T8ox/rr5ugoRL/sppVYk4Nk
	tl8r1vg+eBA=; b=TM6Q+nIYUZNha7ZeSD6TPtoLVDtcup07dNacH9vwGp+ISwJV
	ekoHEgOlsnr6UqSRIZPISSDeilbnKT1Ow+imqaNErgPgYmHg6lXO4kne5SStDOMB
	+UaOkWix07zpEx5L+N16tVUgd2gfyrRfHS3FgkeGGLtnBhskaFOgdTEqy+jD09sh
	TWhpet6a1PuQwDkNUF7WAAyNG/25K6rJsO9bBsda/HhVqtVki4wD0G17TM2cs1Ui
	rmjxn6YE5AVXoIWa/aEsuL9PZDD6b6GBZN+SRKEsFrh6s3RM73rF7+hiWOn7Cr0w
	Uh+LNpPNlQO2JBug76cBQ2DehQ+Xc+HBQTZwzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798375777; x=
	1798462177; bh=TVWnR0dX+T8ox/rr5ugoRL/sppVYk4Nktl8r1vg+eBA=; b=Q
	1TQePu2wYiy68+NVVntHNvW2jF/U+mAall8erHO4dLjEHCNe4JQffxwAjz7ISXeW
	yEZO2aN+Yr+dVIwI8svvgLoBfYlPdr4Hk2SXKz9yXH/R0yoWS+y3lwugj68d9dmJ
	5b/1RgHWdothlG7WyPRkJOJGAZHSvudcROoJF/h43muCMsMzRVy/miRwdEDtLtjU
	rZqWGEXFTkr5ddBGnm+P2arP4LJKOitXEkaeGiSF9S89B/eUV+I0dx6lHd3a8xnf
	xRY0+X2WFBxC4D2j0PVFd2HGiItp4wHDGfqYDdwh+/c877Zudca+piJ1SExHqZ0o
	QvLKfKCSkV1yeYV+LgU9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798375777; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KpHH7vUDSG2MwXX2WSXpcV9/DPe8D9ZTLjm1C+3FwYN+lt8
	uZoHNtePdSf+cAewt8lCGlyg0B1mN7kRdwHHXys268ZkkzTxKRU7U3Wnu8Ff1if4
	BomhfiWWAvbW2o8MqlgDqdXzCVuoLot9xWDBjpecTXlit4dzNRBN7eEaB5MXWryw
	MUGpMk0lQRV/dvmm/lERhy9x10PYm7pyNNfLgwunSqwvAHjZsbpipPx64zFggSyS
	V6tHFb7gmzhvv+4MEu+u659QBq/59JpeMLSrhVdhoahmh6gD2hPbjoOefHteZC5y
	e5QzAUB92CNLcSzmsqENwARbS9kjuJETCpQJboA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2gHfiJoqY5SQAdvNgI54v4eF2egkKqur540PBzYdY4k=:9Ltjo5CY7OOQH9rHkJtbmSw+9zN1JyOyi5jn25p13xY=;
X-ME-Sender: <xms:YAkxa3NyPeXNyVua_3HPfpULCmIAJ4dWfq6yeIkDnJziVxfh2_oZaQ>
    <xme:YAkxa6He_zZuBhLFV-DkBqqHqJ3oAE3eSOOD6LlosZ9jSZUSUhWWXULMcoNfkoveA
    oMTOaq-_bZCpqjYmrYhbBawMKv5pBHwW_0mhCw9agKt28LuCC9VJdZa>
X-ME-Received: <xmr:YAkxa1x--_ChxY4kDmf5oD-am3gXAal0v3l1wv90LoxIberXf7v3_Gv08DJLm0sP-w>
X-ME-Proxy-Cause: dmFkZTGIWdR6y75oF5vzo1ZGTk58vOH1D6LW5R4qj7hCFkX8oEwDMCc6x67C1n05D19ngF
    hqxlYMs1AKMUKnzIks0a85eezgBGu9yFLkinm+X/+b0akB4wIlwSerxufLzaB2rUQ9a0DD
    LORtQAJztvxEk7NGwBQWVXgngRc87siP4TPXgUc4IrzQEzKltPZTiEuYc16X0e0ixATaVV
    P6EE2YV/S9xg8SZHVa9+9GKox50oW6pIhqRcoDsUrd8mARaKQ+DrMDlghrfVwh28UN2Ksj
    IeaFUYUfDFEeVUMg+T2raFpl8qtz8T0TVeXn/ZylCCnWczn/hqZOcX1PSo1w2ZUfpi1sBj
    0neq6WhcqAUmiKdF1PhmFyVMzars6Lk9hmR9dhsmT/1dPmPhN/w2+Ns1IiEErDbC7+8NSG
    cVlBmIsMTl0fP265dkAh7yCABn8j8nhwWVLiE8bJ68L+AEY/eKgIn28GS2pAR1T9dLM5sU
    dMV+uUxhevBoXjV/+BMgfIztBGkKGZyjfY1rhCqOYxLksMXK+9MSDugg53CFEXTp9SuSnN
    W2xCKTaqIiOgXyTHoFhVCUMMGdxOpV/9iaT8x9DdZHbSLTUAeY35Dmt37Q7fNBRow9YZvP
    O0+BgQ2X3qZRGNV3BxOMAVhVFywmVyCx8MyoRkqYdtDXAHCV3hdnqsm5xXzQ
X-ME-Proxy: <xmx:YAkxa7rz1SXLYGtYp9G2uLRpNI8END8g0dreab07GEHQuECaSjLy3Q>
    <xmx:YAkxa7kDes0bmOwj8jkGDh5nLawJ6MDCQtWYCLam1YBBDQeaStsVcA>
    <xmx:YAkxa1VrRV4H6H6ij-fBSt3meMwW8NOZWU66uUJA3g9bFNcTrfdonw>
    <xmx:YAkxa_obQ8OjKWpJFtsQ9bKftLKaMtm_v1gsdjQ6ma3hn8Tgl8AHkg>
    <xmx:YQkxaxWuburbE0s-7ttZur1QiQdVzjf8c8L7n8_c-Hezxz2NGjstXXAH>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 07:49:33 -0500 (EST)
Message-ID: <513f178f-589b-4fe6-91b9-b0865d864a13@alistair23.me>
Date: Sun, 27 Dec 2026 22:49:30 +1000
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
Subject: Re: [PATCH 1/2] dt-bindings: net: bluetooth: realtek: Add RTL8822ES
To: msingh2127@gmail.com, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Vasily Khoruzhick <anarsoul@gmail.com>, Max Chou <max.chou@realtek.com>,
 Hilda Wu <hildawu@realtek.com>, linux-bluetooth@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
 <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>
Content-Language: en-AU
From: Alistair Francis <alistair@alistair23.me>
In-Reply-To: <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/26 19:29, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> The RTL8822ES has an SDIO Wi-Fi function and a Bluetooth function on a
> UART, like the RTL8822CS. Its Bluetooth part uses the same H5 transport
> and setup sequence, and the driver identifies the chip variant at run
> time. Document it with realtek,rtl8822cs-bt as the fallback, as for the
> RTL8852BS.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Reviewed-by: Alistair Francis <alistair@alistair23.me>

Alistair

> ---
>   .../devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml     | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml
> index ffdf13b0561d..9a871c37f5ec 100644
> --- a/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml
> +++ b/Documentation/devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml
> @@ -4,14 +4,15 @@
>   $id: http://devicetree.org/schemas/net/bluetooth/realtek,bluetooth.yaml#
>   $schema: http://devicetree.org/meta-schemas/core.yaml#
>   
> -title: RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8852BS Bluetooth
> +title: RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8822ES/RTL8852BS Bluetooth
>   
>   maintainers:
>     - Vasily Khoruzhick <anarsoul@gmail.com>
>     - Alistair Francis <alistair@alistair23.me>
>   
>   description:
> -  RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8852BS is a WiFi + BT chip.
> +  RTL8723BS/RTL8723CS/RTL8821CS/RTL8822CS/RTL8822ES/RTL8852BS is a WiFi + BT
> +  chip.
>     WiFi part is connected over SDIO, while BT is connected over serial. It
>     speaks H5 protocol with few extra commands to upload firmware and change
>     module speed.
> @@ -29,7 +30,9 @@ properties:
>                 - realtek,rtl8821cs-bt
>             - const: realtek,rtl8723bs-bt
>         - items:
> -          - const: realtek,rtl8852bs-bt
> +          - enum:
> +              - realtek,rtl8822es-bt
> +              - realtek,rtl8852bs-bt
>             - const: realtek,rtl8822cs-bt
>   
>     device-wake-gpios:
> 

