Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541293;
	b=dc8vkydx4rTxPNFILxM6TZYnCo4/6/o1Ul3EkgEtFgVzJ6mHtZjISTBhV3lSloz38+Jg
	 sTnGHc9oIXCVeLHbGju7ap8r8JInWA+K8bAcFr5rlGpjiFfSmCG76/HFvOixQgl5EgoKZ
	 Bqc1G7FCP3Jn0kxGY644KEBE0pXhctBWRje2tw9wyZ8vvR24ZuHOAQDNqWy3XcsXJiGK7
	 9ZLL+NJGQqyoRFkyU9C0TonOqLrxZcVpkB6i+io7BvJ+ROubYxoNyq7ZLzFxC+WFGIghW
	 X05YBUDXIdjWZhulO5L+n/wRB/76+lAE1srsze1Oh+u2Mz7vPz04J0YzsIRL9k+hOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541293;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=Q9/Wy2UyMhDJYcbzkufBOYk9wfAU9zTnRZRdP52qtmc=;
	b=43m8mREiEHk05sXRcCLCrqqqg5QTEYr/zkZ5ku9laNVd+qZS8yvo0sW0zP2yaV26SFxb
	 3teJBE9cSk8DinLVAZLzIaEsyECm99wLgiyPPSPjMY3ZRXFES40BbSuQGdswXLpqMQYcG
	 IGgq1AlAx9Dmx7DOc6ckpD17pMLCjrQ5cax9QNmKSX98QTkrBUiYanDCFTDbusqTuo5bw
	 iBBfFmLTC9zC9U3kX/7LWtGXOVagBCb98Vjoqy4sx07ZKkuWKcXztF1Xc2WiJHc4LZD6x
	 e1nvVkV5nWQ3NjjdYcuXksICcDwq7fFpc91L/egmp7zVlEWTpAswjXSfYh8RwdSeegQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=An53TzeT;
	arc=none smtp.remote-ip=95.215.58.162
Received: from out-162.mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B667C606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B667C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=An53TzeT
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Q9/Wy2UyMhDJYcbzkufBOYk9wfAU9zTnRZRdP52qtmc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798541289; v=1; x=1799146089;
 b=An53TzeTFDaK1v89GQdBeV4cEFqFMKVK01/vYaCJe4gjes2qK6rqf3mxPTn7NvpcOp2Ljee0
 2UwcEJwsTmhTKp+BiHgio8xWEH893kVBjmmxrPE0+rABdJM8TzU0eOe4iHo6Mt2Yd0wZGgS1sbc
 ExIMmf7c5tuB0qW984lAPVKg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23c489b187b79404;
	Tue, 29 Dec 2026 10:48:09 +0000
X-Mizu-Trace-ID: 23c489b187b79404
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 11:48:04 +0100
Message-Id: <DNX5OBUCC0OC.2HF0Q9BERU3S5@linux.dev>
Cc: "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Linus Walleij" <linusw@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, =?utf-8?q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, "Tudor Ambarus" <tudor.ambarus@linaro.org>,
 "Marcus Ramberg" <marcus@means.no>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
From: "Luka Gejak" <luka.gejak@linux.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Luka Gejak"
 <luka.gejak@linux.dev>, "Trijal Saha" <trijalsaha2012@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
 <20261229-healthy-courageous-uakari-6a3bbc@quoll>
 <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
 <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>
In-Reply-To: <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>

On Tue Dec 29, 2026 at 9:59 AM CET, Krzysztof Kozlowski wrote:
> On 29/12/2026 09:56, Luka Gejak wrote:

[ ... ]

>>=20
>> We used the names from Google's device trees. In zuma.dtsi the root
>> compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
>> "google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
>> either SoC there.
>>=20
>> https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/d=
ts/
>> https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2=
b/dts/
>
> Trivial search or Wiki gives you model, no? We don't take downstream
> namings which are completely different than upstream. You must align
> your work from downstream to upstream, so to GS101.
>

Sorry, I missed the model numbers in the table. We'll use GS301 for
Tensor G3 and GS401 for Tensor G4 in both the pinctrl and SoC patches.

>>=20

[ ... ]

>>=20
>> As far as I know we haven't posted the SoC patches yet. Trijal has the
>> initial Tensor G4 and Pixel 9 support here, including the pin controller
>> nodes in zumapro.dtsi.
>
> No problem, this patchset will wait then. pinctrl is unusable alone and
> there is no benefit in maintaining drivers which are unusable.
>

Makes sense. One of us will post the SoC patches first and we'll link
to them in the cover letter for v2 of the pinctrl series.

Best regards,
Luka Gejak
