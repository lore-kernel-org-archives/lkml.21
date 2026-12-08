Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740812;
	b=S1je1EN5x1Z47sPu7dQ6UZElT9EFdwkXmPmeHnudxUVZSWkzK6ND7g/LY0pqI/fsQkha
	 gaL4c1rM/Lm7/s50wq1IlDFCxYt2di9V+ug/JgdfTVdHh/Iai6/eYr3r8g7DnGwBo++23
	 sy8V3RNt2i8gfBpqzJR+OKYxxou4liw6yqh7QzemZsqfC9uRJ87WM06kti0IhUMbUnSmA
	 emo3lntnVTH9/5xXKhse21rhgMfW9cVFh42fGfCkwkyOzKjZHOYVRSPUfwt7CLfqb2J+z
	 U7dLQ/Enco3Icjd2AnOVMetaAb2jM5ceJoBn5RwcJNf5z5pM5wA2DhUI5rCnyaJVG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
	b=pRvxebsm/fvjiZeAK8Gp44nzd5I1ptXm7CR12TTCD+TYzARQigN1BOdOcIqgGFvFV4Y9
	 oRq/FZH3Y95HVKR8c1BKnvGD9agh85DY6fIsZnld/DXw1l1/hccHJtaX06vGUm3ctsKLy
	 EUj2bMzYrvv9FmvIFGfcV/XfsJUwyGqYufpJEs2bNUn8i/e+lSgf4xrpLHRFmQ5Dif3UI
	 VZSapsIzbt/USlZ0m07yCFup6zUit2/FE9Cu8jtbNxCRM9tWMyy4O0OfdcGeYt1UgBF6l
	 W6s2LptSymDmbssuXPf9Yd6sXbJynTibSE4id1fPfLpyGzBrOp9+mZRjsxwcKOYF5JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4443A606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4443A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso3345333f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740810; x=1797345610; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=fSwXdIQAtuVnELqmGk0sKogh/Q/VFkZrTEn0eT/rBKPy1hWRNlSo4nWx1Gb4tfy8X0
         6w02f4WPjm4I9uEDdtbrXEnGfS/BapQL0D5IoIgUQxRjMDNBTrCUSEudGu3TJYyn60Cd
         9fdWg5t8KuU0F0Bci2bjvPrP3eP5bwtdiRAf3ot6WoYIMv7BwpSXRayE1iNQbsQVSlgs
         OTC1pUw/2UHCkv2yFXGrVTQkboE0nxJF5Jz7OiEm2NXAL+nWaEgVJQVQutRBb2wkFXuP
         G+Z44ZRzioXeXy4YmyOlLUcffDFypys9bQmt1Lxusq7mCkLPt9xZ4G1TDP7QgtZwdcfi
         1i1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740810; x=1797345610;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=xQ/5FM9LkSInvCXn6EBPRyXWZ+I2pFzX/q7v4IDvcjci3FTsceYmpjecrsd1uxXV+I
         44iLBlSpC2sRWdQBoKar9/mQoUcJaEPwTNCn9tEQ/cvmCVbbiWxOVocD3bljGQL+p80I
         p1KEPwCn4hisXuvZv+7j+rKInE34zyfyxCYwaCCI3sZTdFu/B91DAEbFii2U8zQC7uWH
         XvmdY1huv68vkhcN2yI9nF1f3Ngo92Mhm95UFEhCkC2vEqL6Nla22ZHAs3PoH6Ceyce0
         yLdyZBmICOk4OQZH7sm8lSltIxXvP7/T+h3eU62fZN4cr9gv2CtkksGuoE1kboON6WdQ
         TXag==
X-Forwarded-Encrypted: i=1; AL+hErFCNP8sFYj3urp+YvJn2Jw+Ej7cWw5k93VGmP6qtU2L22HdSF9/MolEGd36elGp9Zp94yoXUsHmaUTlFFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8Xe6zNTW4JsZvsXmVDG+OwWMcGU9C/nAP07KdY4W7gatahL3n
	Zc9hwJOF/TosCm7Hlr8tt9Fb6BKa03LN8a6fXUTn9nQJMVoX0dkSlWKiEin1veQ4laY=
X-Gm-Gg: AZFdTZfieU78cPuzO6Xd2zFBQZWn61TjT43JVNNoTTOd3WvOFAIaaolGMtJ9dN1WPue
	yyTRttxjc4U0a5QG42/U2cJ+l3G7rpqD02SZqWAZnL+oKMSx8QtNaRpZgb2aJmmYK7v5qhYPPaU
	KGu8JL1Lx1QFLA46l8MyFGN9dJE5DODFCoYZTZYDI5ZWy2UYDD5cVygqmDpY5ZBBgkYm1hDpx5w
	eET6eCoLYEb/om/fby4ra86kaQA1uyHKJS/k+cBJdwNs2ACgfdmrDEfy4fN3S7ncOQ5HPy90S00
	YR1kmtZUZo+I0ImkpbOF51vTJ5Quvk0fC9SjjX4IDTVbEbFuJ3AthV7r8Inqud/XzbvBFe9RzJD
	Bqa9gB/0OZbQqIuZ9HX4/CBq8Gzvr0aAmv34TatMvdFEpaEFsijoA5n3dQQB7mzPh0UPor/6U8x
	ERzQMJKQWnLDhbR9KLn2qD7CnIoBl5PlqwnAZOStd619OdFu7n6CPPUaGYqHFHf4vIRN4OwvOBn
	sR5OYWagn1HuicRJFvtyM47ilPPj9qNU8UkUWiNB8yVkiJ2g2o7fBjfkiSAMqANdfFFTwnkyViD
	27Extwg4NS6wqO5VqsGXB0JXrOV22R+cQutJyw1r36YWoZFNif/9cQSg1K2Ok4GdqNyG1GpzM3m
	WW0eLZDeyRcB2B1KKMb7RO1MKXDv/cnFFX13SSHJle2wgBL8ahCJlOX9mzttE/dsDx2OCKqLvAY
	gedvdF
X-Received: by 2002:a05:6000:2b94:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4d1eb03039emr17267495f8f.35.1796740809578;
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm32681115f8f.51.2026.12.08.06.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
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
Date: Tue, 08 Dec 2026 14:40:08 +0000
Message-Id: <DNFFGKACNXMY.1WNINM6YF719M@linaro.org>
Cc: "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: google,gs101-acpm-ipc:
 document Exynos850 compatible
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Sam Protsenko" <semen.protsenko@linaro.org>, "Sam Protsenko"
 <joe.skb7@gmail.com>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <20260929-exynos850-acpm-firmware-support-v3-1-473a69fc8a3d@linaro.org> <CAPLW+4m57BbhsuVaJb382af6b9Ek-raHoftEO9m8z62Z=DEzkQ@mail.gmail.com> <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>
In-Reply-To: <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>

(adding Sam <joe.skb7@gmail.com> to c/c)

On Wed Oct 7, 2026 at 1:27 AM BST, Sam Protsenko wrote:
> On Tue, Oct 6, 2026 at 6:47=E2=80=AFPM Sam Protsenko <semen.protsenko@lin=
aro.org> wrote:
>>
>> On Mon, Sep 28, 2026 at 9:11=E2=80=AFPM Alexey Klimov <alexey.klimov@lin=
aro.org> wrote:
>> >
>> > The Exynos850 SoC incorporates an APM co-processor. Communication with=
 this
>> > hardware block is done using the ACPM protocol, which handles IPC mess=
ages
>> > for clocks, power, thermal management and PMIC control. In this
>> > architecture, the ACPM firmware running on the APM acts as the central
>> > supervisor or arbiter for shared system resources, handling requests f=
rom
>> > clients or agents such as an OSPM. In this design, the OSPM is one of
>> > several clients or agents communicating with APM.
>> >
>> > Dedicated compatible string is required for the Exynos850 because
>> > its firmware utilizes a different initialisation data base offset
>> > (0x7000) compared to the existing GS101 implementation (0xa000).
>> >
>> > Additionally, the ACPM firmware implementation on Exynos850 does not c=
over
>> > all clock management operations (such as clock rate reads over ACPM IP=
C).
>> > To allow the OSPM to resolve rates for these ACPM clock IDs or sometim=
es
>> > called domains, add 'clocks' and 'clock-names' properties to reference=
 the
>> > underlying physical clocks.
>> >
>> > Add the "samsung,exynos850-acpm-ipc" compatible string, binding define=
s for
>> > Exynos850 ACPM clock IDs, clock property constraints, and disallow GS1=
01-
>> > specific PMIC child nodes for Exynos850.
>> >
>> > Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
>> > ---
>>
>> Reviewed-by: Sam Protsenko <semen.protsenko@linaro.org>
>>
> By the way, we discussed earlier the reason for ACPM clocks:
>
>     "PMIC might be controlled by different masters (cores), e.g. when
> Linux is asleep and doesn't control PMIC via CPU, audio co-processor
> can still be up playing audio, thus it needs to control PMIC via ACPM,
> which in turn means some clocks have to be controlled over ACPM, so
> that power supervisor (APM) can decide how to handle/arbiter those
> requests from different IP-cores."
>
> FWIW, I think it may be valuable to have this explanation added either
> in the bindings doc or in the commit message. Otherwise one might
> question why this whole ACPM thing is needed at all, as we already can
> control those clocks via the regular clock driver. It's just a
> thought, and can be done in a separate patch later.

Thanks. Yes, totally agree that it is worth mentioning.
I'll update it then.

Best regards,
Alexey
