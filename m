Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580681;
	b=lZaW702dO4Z/F+eSldPcAhpBKN1gjShay6DNFRzByqzJg486BXRHnIGPz/l9DaodG3I1
	 LSuLkK723U3E0nzvZFilfB6gTkvFodODkUF8y/0y2AUayCBoHSIu+wnv/lYrpWT6EgJRH
	 6tMadOLBaQfxS+0uSQmYDXHM5cFHHpnDXB/JLv49KdHTahPoKaa09vz52QQWBXkBz+ap6
	 QZWECh97AmXKyar3tq3LOyl9scIaCXX5QdpvshvC+CFsOCB8g0LugwaburW4TS4xqPOXL
	 MIpyzrp1OeC9nksWp1+NouJ885asOaiAGogYPpOQtPNwAKb44aZswAweYJc3kUeYNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580681;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LD6aYDinEf6MqN59LkUELe7i7Ld9TR4DS5VMGPhHdak=;
	b=SPFbFrHvvpfdZZjTrjIHH5WwTGSQBU6dRgpA8pZvyPKmnaGyWVHdEERlR7d/yqxgvpq7
	 raC1rx/tyOokCoLMM4H1YKEbS6viZaQK+fxN1AjPa/KV9HPQVyrOPlkwLj1CE1tYJB/m/
	 +gF8Zmq+RgbNUfh9w3qjXhpXTO5UnTSZVsotT644OQ0avifNHr3uRY+gajmyQWwEY911G
	 NUEq6fhpqPGE28z2oBmKGQ+89UhRVoZuz5tko7NFMmVBWaIzvfVomMExRxZ7jCanPQvUa
	 iJYSUe7GewlTqgQH31F5RCG0fWF65R9kddUYVFe9qopiD03PIw37YZEjrm21NS1fsOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M4Xxk3AT;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE88606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE88606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M4Xxk3AT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580678; x=1797839878;
	bh=LD6aYDinEf6MqN59LkUELe7i7Ld9TR4DS5VMGPhHdak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=M4Xxk3ATudDzegRK05k6SZgGJHugFrG5+uFLSSYDucWy5lgSsoMljAyMA/EQ1eszl
	 U+/ylSQxZ9NgUAoN0yS1i3r/d3JzNxXSGQ2EAWdmNEJdROE/3qKfPFDe1h0LNOEJvl
	 Uh2GACJEhZ9abrAf6TpNBSC/XebEViFRAbsyKqdh879EztlnbWZ0a9E6T+6HyYsLQ7
	 vCzBvUhmE4G28ox+khshrXpQTvG8u/+9pNp93HnXUZ7dFqN3GsxqNjNgHmKda45po4
	 5K526+67J9GZLyC21Ft/P/iAbWpCE++KKaXwNTxAwnp+z14tXgbfrwe4IeSWmPF9ZA
	 cuN7yQOKrbtLA==
Date: Fri, 18 Dec 2026 07:57:55 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
Message-ID: <dhHmoLFjapmhQ9HW9YvTPWCKTGpjKVBtBVTDV21s-fy2tAmNwUG9c3rDXclkPHh2hXDNsHS88hCIpZ55FWvcekaz1SBKc4lk4mXY6ru1gZw=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 98321d140986cc1af2c86b703ca2a666d4e7dfb0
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
Content-Transfer-Encoding: quoted-printable

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add a standalone compatible string for the MediaTek MT6835 (Dimensity
> 6300) TOPRGU watchdog.
>
> MediaTek's downstream kernel does not define a TOPRGU reset table for
> MT6835, so we do not fall back to mediatek,mt6589-wdt because that
> compatible implies MT6589's TOPRGU reset lines.
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>
