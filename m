Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910820;
	b=oTAt15BHe4yTtTJraiaovZ2eTSvnbgPCEDI9r390FubozwsTLD+4CCbBnPmq9iM0DxKV
	 3csEnRI0oHfugt88sv6m1YSUgYkLn0SnsHX3XlpA4WAd5CXR8ykit4h1j1wF1sKzbtWDq
	 bhYm6gCSpT8mzxZF7hsQrHfG6heU7C581twv8x1A7Wc9oeQMgUvFrv9LFNckiaVcI1maO
	 3Ane44R29txCiqhV9se9HB3pdCRLU7fEVn2F7vojMJSh2cpu+4l7uWTHWHRio12L2CBhy
	 XZlN+r/WCrm8nDYijKG4gAtjOQXt2vZh1ds9cRi4Z40MOjZ0oH8mV1B8Tb9WjMMKO+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
	b=YqTkZVxiJwWck+NuUp/Tr0wgSO5Jj+5pGcbFQww2U+e17mOvVcPvQWsQ6UyWnBXRNel6
	 wV9mySLa3PhAr0jPTWH1fer/qWmf6kr2mG9mddMiS6Bo43iNKbV7gAZamQPFaYL2xynws
	 m2o/+8kHU3BlyuqvdEt+cNQF07uIOJ87abUjoq+lcGuGFyaYBXn2jDGIdmgCwrxX7PC+F
	 UFdFTBpLbgO2OblqUlVML5ul0ZRMaRIYXtWvAnHhCAtWoYpnzEMS2clLgaYG0Bzcdn+Xg
	 QPFxPYILesEp+tuxQ9BcirJ9BOyRH/oVD1zlMqaLGjdDSMrtITo2x9olSmdEHiOwsbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PKpgqt/7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD16606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKpgqt/7
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1449959a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:53:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796910819; cv=none;
        d=google.com; s=arc-20260327;
        b=nmwmr3UF/4xzJVuyTJfzh+899n/eCF1qT2/0vLXfC2FW+Pv9Nmbqv3dno9RbHd6MGe
         dOBXnxkGQhbOWRXxUhJ9RcwgHsMXSUz/l69E/mf+hChE074GwlhWq/f/Imp68HyrTOa7
         6a07bTcIUQK5cFpw3D6notITa87kIFUZWMbqR5er+9acf4B8GwRbh4DWN7fh4VBuNtnE
         rtirt24tKAUFwncu6Egc9Z+lfr2nxTTW30PzuldOsqi7xqESdtTuB3XshL0Y8h40jvYq
         bPKAsoMCmxsOwNRJNYIx46YafXGbNKo637OL3wZaZ7Saq0QYaBAcY2mfYMRchJwXo8Zz
         NIOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        fh=I0DCW92Zz/Bw8+Igt8inWHUaf9BlxzLy81lgWADblT8=;
        b=gD298X2jgN4mVJt/9ri2oZohivaV0G4GXZCPtUJAS80iVcAbNP61AeJ1QDSv2+QVQc
         2X6rYjrR2Uc40dmVdNtcDdrKeTFR5nwz9Yr+ejTpuVnqZjaCTQtffAGaP0Df22UOU7wR
         nVybsoXB8a0lJu/B6H1Jsk4s/cslxnjV2YgmeepnllBVkv82dNR8qcFNyv+33XS6cZ2B
         AqiJPkv5i6GoHlm2ZZWQRPG9NhsZZjarHaKjwRGzsl0aPVr/r0zcsAKTKGnSZIIKCFl7
         RpHhxHHx72zXXogzq/68Sznb4GnSUK0GV1vbXBXI82qg0usI5Zx4bj7h5MtUQlBZND89
         afiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910819; x=1797515619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=PKpgqt/7CUVjOok8isHYYImFBqaq7lQwPgpjb+vNGaTdLw2pnQgrRi7li8PPvRZHI5
         r89A29V1gkq1qt9LYSbm11+w22eFAdqV/lveUSgl7iRo35Fi08zPTtGp4yR1Ci3wtyma
         73BXEVQex58myzj7OHLWlO0mCryc2u8peFBADElDq8G3dUGo/MgXsvK7GF2BcjusLHnu
         2wUejVCaN4zwIKg7IkKY1k9X+xKhXTeZmvYC5MPn7EB3GSzbZZYi2RulPuEkOQbgLQqL
         NTjXxCUlmFu8KqbvvCcZf4tiUZxexOEzueQAEoyAZQo7UUCp+m/eHk0FZhB6DSgcmszc
         WgtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910819; x=1797515619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=xEJ1IyqrwzueHmEh3YrzlC8CcxnDqM+aQebFi3utQJefQuXyWr9h977lJB4rfzmRBa
         xI5Y3adO8kSK2BBTIgCmeBULSgHQHpyKe6qnAgLLQkOQgWgjEctXD4QreuZP1Qqm5RgF
         zZ2cSyFJxU96cuodyWu6oWKmMh04kFTn2IA7GlVzBO2yRDkLkjjybBtWQRCJGxCLNxQW
         dZnzG1P9pM8ndCMkoccuvw8CXhfbxv8uDejHC0gOsh81uL9XReFBbbXXBEMEjImsZ+tx
         y9u2okiVCouq4OTHmmrSc4fUDLIu1ehnZw89/yxhaIKhiCV5COpKQr0P47CF2lK5IZtd
         I+tA==
X-Forwarded-Encrypted: i=1; AL+hErFRAM0MudOZBfb7QtJ5ICKVSflbcVleZwDBaK4ZEeUdtX0zdmLqEV1rzWSX78pN4JYLsBOZyoNPCz0I8ZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpXtcr9LBAlK/ePcAgR9Q3pJwwwqqKi5yQytVPcS58gzd9V4UR
	55yRU0xkqYOXuyrTh8ZnRuB0TLFnmE9YqFWXHlfqO5l7Y2OBd8TGjHHSHpNwi4IYQIVQtlWBP4H
	lzAfcfbfxIoRmbNkK0yy3yGM2GyWEgn0u6as=
X-Gm-Gg: AZFdTZfqba1Jau7/70r8UsfEEC9d2wPZZxEv6GqZUH7PpZt9SS4rwXfAdggorWm0trC
	X2hwpUyvca2iGKjVQ2qCoPv5R7ky9MzoHMJms8CdNLswELiXScOvJ2UXbCp3nFfM8d8n1JT1zTI
	Pp73JHLCxRZ4AyTJdwHCfw25Y85tXINjs7XLHX+jXaDWGc/YgZ1gGRmHy7sf54keRamFoWyCzk/
	9L5tlMvJECCoXHcINhEBPGzbK5Jb6zhf9iOWPDm6YJJZ5v0XyJBwlG3GbcbwFgA7QAbd9c0jJ9T
	2SbPOV8XoCHqBMVj/FC5LzYKASWAqqLK1L+bHdHbaQ9Y6oS8M1iIpTyTcAKXmHrn1LDiXhZU90y
	9v/YJv+4uY9zEakIfpnQ50KOLEAaYJ5ps12Nh
X-Received: by 2002:a17:90b:51c2:b0:3b3:fd13:6846 with SMTP id
 98e67ed59e1d1-3b86f3cca6dmr6573921a91.11.1796910819305; Thu, 10 Dec 2026
 05:53:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
 <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com> <20261210-active-lush-mussel-ddc2be@quoll>
 <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
In-Reply-To: <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 15:53:27 +0200
X-Gm-Features: Aa3M54o9-GIe9aPT-OCePhEkBwAeSA3lFWqymS2oW_Ds5kojWV5-7DJvQHT9gmc
Message-ID: <CAARotkeZCa31kd0JAp2sYXLk2Vd9y1h6i6fLEjrCWArWab4+Bg@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof, David,

You are right, I did not verify these pins. I took the pin names from
the list David posted in the v3 thread. I have no datasheet or
schematics for this chip, so I can't show that AVDD, DVDD and the
others are supply inputs.

pvdd-supply is duplicated because I based v4 on net-next and did not
notice that v3 had already been applied to the NFC tree.

PVDD is the only supply I could test on the Galaxy M52 5G, and v3
already covers it. Please ignore v4, I won't send a v5.

David, thanks for picking up v3.

Best regards,
Asdlerto

On Thu, Dec 10, 2026 at 1:12=E2=80=AFPM David Heidelberg <david@ixit.cz> wr=
ote:
>
> On 10/12/2026 08:57, Krzysztof Kozlowski wrote:
> > On Thu, Dec 10, 2026 at 12:32:17AM +0200, Asdlerto Korry wrote:
> >> The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
> >> TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
> >> PVDD supply is switched by a SoC GPIO, so it has to be powered before
> >> the chip is enabled. Document all of the supplies, so that boards can
> >> describe them and the regulators can be handed to the driver instead
> >> of being kept always on.
> >>
> >> Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
> >> ---
> >>   .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++=
++++++++++
> >>   1 file changed, 25 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5=
.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> index 12baee457..280509dbd 100644
> >> --- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> +++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> @@ -34,6 +34,30 @@ properties:
> >>       description:
> >>         Output GPIO pin used to enter firmware mode and sleep/wakeup c=
ontrol
> >>
> >> +  avdd-supply:
> >> +    description:
> >> +      Power supply of the AVDD pin
> >
> > That's marked as output, so how does it work as input power supply?
> >
> >> +
> >> +  dvdd-supply:
> >> +    description:
> >> +      Power supply of the DVDD pin
> >
> > Confusing, how did you actually verify that this is power supply?
> >
> >> +
> >> +  pllvdd-supply:
> >> +    description:
> >> +      Power supply of the PLLVDD pin
> >> +
> >> +  pvdd-supply:
> >> +    description:
> >> +      Power supply of the PVDD pin
> >
> > It's already there, why are you duplicating it?
>
> not his fault, I just pulled v3 shortly before the v4 was sent :)
>
> David
>
> [...]
