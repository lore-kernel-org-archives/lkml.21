Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186664;
	b=a8GnZvQvxpEHFGDmHecNUHGk6Wg4vLBGq2lwZ5tnU4hihjaUWBugjSLOVKrmwaSng3T4
	 Lm2sb6K1RUwz9zTtzqy0yRIdalQCJtmHggWKkrgrJAtfQTdE/tUiuMVc/ymuzK3Wrfgju
	 r+9IrPuaDXyXq03Hs6iT02Qr3tZJIlu6d3KtzEGcJ6uMi0H2id7ZqOm11SrLg6EIRcm0t
	 CsWKgABrboSdZ0lprVa84ftIbflP0i3m/HK8inp/9rCQG1urHVQxP7ymx8PQ3jcZ+kMiR
	 hQ4iSURK5LLPnXKDGsjVwQ1uz07crcgGdbEL7Inlg69JTIj0EEfQmwZpYnU6gkrVZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186664;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cquonmVpOYDJLG/iCzPINP2po0R+FH4HNGYsHPdf5Co=;
	b=bvjjpsJRTHOpaP/zC1n3Hy+giCXIiE/yoMVAyKZ+6DrOBFVmHzNiR+OLz82DzJfPbZo7
	 diqn4x8WQcL9rwQVkBPtFZ80cKXzJK4uR8RLKg9kMpC5SOVX4Fhep/+6RSNVS+0Guqlze
	 5W2HBM3tqwXKBuZVu/2oAdNLIamVuI7khkXw5mGJOBigcG44kLeiQmEwfbkvdrwYNzgl0
	 FPm4r/XkpQMZAIMUgifWqnL+vUBe2FGzGwc/NGVnMqQITbzOIVIMn8zb1uA58XBZk9lVp
	 Pb6ez4Us6AKWdNzgY7e0Nv/uDYA/wjr8CEYssiGQyUuF8xja66cLnWSIuSRQg0cmwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEki1SIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518FA606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEki1SIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100F61F0092F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186664;
	bh=cquonmVpOYDJLG/iCzPINP2po0R+FH4HNGYsHPdf5Co=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=fEki1SIGPu1JHRJ1a4fkWJi7CohMh1hNsW4LNCJ9o/UNBxOT4eNvodJTkEUuPWEgB
	 10HV34tkrNblHlHJaE3+YhoNm44IiepzONNKXOOI7IUjIwm8XIB6gjaVE05eg42B2A
	 A+YaUuy/PVo8OTGF3YXAq72xkDhJ3pNltQsq9pVhwXQE5zCwxVyR4a/bQXXVPcxpNp
	 pYdRio/bqrs3nF6yCb6VehOSgHmeIz5dOpg9kSH4OCeJ3m1UfGfnBIAQtlJB+ofoCQ
	 339lOrMCLNbgG2O1p/Cif+Zrs4hDQ5pdjW2UOzBb9PecVZqKxjSzCU3kbhPLJFtOtU
	 VPLhg0mZy6x+g==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3acd523a802so106238991fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:44:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFN3iIAkh2T7Cvu+LP+8y08e48IeSb41pmx2rmcF1Qn31XpO3SKY9RKfWcEdpGCUDSJ+vWB1fOyVS5X3is=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gQ9aOAqcJnk0vLY7fl4IYntQClsHHG11EYsFHCa8Hfa7ReNeH
	yOvSWJnQi84Y1NekSx7HL6R5Rwye99MAGoDcZZJyrFZRvzHMoc0iDG7qkXxDRuvrvbE0Cyn8d65
	Tk2hBBYS+lCkFjj6892qyXbTu/l/5+vQ=
X-Received: by 2002:a2e:a815:0:b0:3ac:e25f:3082 with SMTP id
 38308e7fff4ca-3ae7fa41d39mr105745171fa.23.1796186662448; Tue, 01 Dec 2026
 20:44:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129172027.2410-2-roberhu001@163.com> <quIurHd-R0WRtNR-ot2NWA@gmail.com>
 <7dafb1d5.14a.1a22ed84848.Coremail.roberhu001@163.com>
In-Reply-To: <7dafb1d5.14a.1a22ed84848.Coremail.roberhu001@163.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 2 Dec 2026 13:44:10 +0900
X-Gmail-Original-Message-ID: <CAGb2v65eGtnhNz8ssgJa4=QvyyU9P75uquKiP6dCrXiqX2n0dg@mail.gmail.com>
X-Gm-Features: Aa3M54qWdWBxqvX_GDi4ufPoBHc9QfSPLSE-mGl7-1EeUFyUfKHwKx9nBM7Sf28
Message-ID: <CAGb2v65eGtnhNz8ssgJa4=QvyyU9P75uquKiP6dCrXiqX2n0dg@mail.gmail.com>
Subject: Re: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
To: Rober Hu <roberhu001@163.com>
Cc: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:44=E2=80=AFAM Rober Hu <roberhu001@163.com> wrote:
>
> Hi Jernej,
>
> Thank you for taking the time to review this series.
>
> The MR-DHV3 V1.0 is a commercial embedded board manufactured and used in =
China (with "MR-DHV3_V1.0" printed on the PCB silkscreen).
> Because it is an OEM/B2B board distributed domestically in China rather t=
han sold on international English retail websites, it does not show up on G=
oogle search.
>
> For hardware verification, here are the exact onboard component markings =
from the physical PCB:
> - PCB Silkscreen: MR-DHV3_V1.0
> - SoC (U1): Allwinner V3s (R4054BB 2741) with 24MHz main crystal (Y1) and=
 32.768kHz RTC crystal (X1)
> - SPI NAND Flash (U6): Winbond 25N01GVZEIG (W25N01GV, 1Gbit / 128MB SPI N=
AND connected to SPI0)
> - Serial Console (J12): 3-pin header labeled RX0 / TX0 / GND (UART0)

Please include this information in the commit message.

ChenYu

> Since the mailing list rejects large image attachments, I did not attach =
the PCB photo directly, but I have a high-resolution close-up photo of the =
board showing
> U1 (Allwinner V3s), U6 (Winbond 25N01GVZEIG), and the "MR-DHV3_V1.0" silk=
screen. If needed, I can upload the photo to a public URL / linux-sunxi wik=
i, or
> send it to your email directly off-list, and add these hardware details i=
nto the v2 commit message.
>
> Best regards,
> Zunyi Hu
>
>
> At 2026-12-01 02:38:04, "Jernej =C5=A0krabec" <jernej.skrabec@gmail.com> =
wrote:
> >Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =
=C4=8Das je Zunyi Hu napisal(a):
> >> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> >> compatible string.
> >
> >Before going into review, where can I find any info regarding this
> >board? Google doesn't find anything.
> >
> >Best regards,
> >Jernej
> >
> >>
> >> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> >> ---
> >>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
> >>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
> >>  2 files changed, 7 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Docume=
ntation/devicetree/bindings/arm/sunxi.yaml
> >> index 28437c47ac01..f91c7f6159f0 100644
> >> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> >> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> >> @@ -579,6 +579,11 @@ properties:
> >>            - const: allwinner,mk808c
> >>            - const: allwinner,sun7i-a20
> >>
> >> +      - description: MR-DHV3 V1.0
> >> +        items:
> >> +          - const: ailian,mr-dhv3
> >> +          - const: allwinner,sun8i-v3s
> >> +
> >>        - description: MSI Primo81 Tablet
> >>          items:
> >>            - const: msi,primo81
> >> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/=
Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> index 5471a06f93f1..80315fd860b9 100644
> >> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> @@ -76,6 +76,8 @@ patternProperties:
> >>      description: Aeroflex Gaisler AB
> >>    "^aesop,.*":
> >>      description: AESOP Embedded Forum
> >> +  "^ailian,.*":
> >> +    description: AiLian
> >>    "^airoha,.*":
> >>      description: Airoha
> >>    "^al,.*":
> >>
> >
> >
> >
