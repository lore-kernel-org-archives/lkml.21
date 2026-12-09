Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849324;
	b=dPZspXHzhjxtGqHfmxfKjBFzJ9ROhcagjeBuq5VbVhZxXmcZhhl40YsNRB529jgu33sR
	 Mi0QC8LX4XituZa3UsPG2r3CXx+afHGP9wn95yHxwaSniIVUM1LZNK8BGFRqSu6ec3S7b
	 6lHuKtgtmludW+S/y8/AM4njGalgKWEkK4dFEFyYZkdOBdjPaAzC2ktgTO7pKoPfxppnd
	 xStIO7ncauopEXcgbr3XOIaHIKvjZNJom+rlxg9UJn/tQn/QHqTkjrl+OC56b6cR9GlpB
	 lRBmRd7woISj9CubS65mL2dUoMz4ncVJjI6c89osskGC9StO1w91oJpoiDj5slfM3pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
	b=HsJeNYQcKqvbdDz4JRpY60PzeiLZXKe+hzCtnddt0dRgFSnGoXdG8e1vjn3kDnAPQ+fZ
	 D+pqbaTIbFyuIFOxyng3gGylwQMN3Tsqc7Z+LIitA0OV01Tjj8aHPcNTcEm3fb7ya7Ryu
	 osHODdK7NOYI7FI3Rw6c1BXOeMOczdbMXBAs1JEgeZGU1kBNiG/37V0NTXp1BRep7XSTn
	 X+cmUclJ+OT/yn24pTXUp4IOmrJGARz/pWdjHMBGuLy8xuXHY9kG/GZDV410gXSt5itAP
	 eGGi1kuhL0fTgycD9ICK0j33WGGlihLcpb49ZyzSFkvR+gfYOGAjjv/zBLtHjyVE/1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBvM9cBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C318606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C318606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBvM9cBg
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c505a0acbc1so16168166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849322; cv=none;
        d=google.com; s=arc-20260327;
        b=k29UviLZJ8fc0l7DBNGUc+XxLLSMeBzIN8SntlZo3YrOA7D5dPQHIKq6uBZHbUCv/D
         ynvErQx/6R7H6r4HBK7/zmv58z69n6xtMp/9nEfTSKiHri1XQnIrWmio4/N4QJFgr2H5
         H1UrDikl2CWVOx6v2FAm6yk9qGkCLk3mYFGRiK5E3DbFvX4ScfpXp2+HzLUg3MH7p130
         jGHDHKk3dBkSpOurc/NBNzGTWHvwzKd2nZRcX972Xvtpxg1vwlmhSJDGoPLUH6BIt+g/
         zAjWT2YfYZowjDK1hJ9B1z/dkOxmDacK6NHFaMbLPOj8XUClLdtGp7/KYiFzKIVymtst
         p3Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        fh=n6YbheCkqnNgRVdSY+w9cu2E7NHEULJGUPgocbzpe70=;
        b=RMIiEyoAjY+mcQhE/XgksILSVDtWyP+mSmVT+JEK9hmSbCpsO9NhxBwkXEZDJNrUkO
         b5DEGj43p+XdAqBkY5sC7rHZdWo10+CzdQJdI5RXt1aEY5lgdSpntqDvB5idt7qKZX+m
         s0fePulFtOxtTdV7Bjrs9EFRfuLqgItJa3Y/08KtkqTT6kfyst9W4tVeGMnf1MDs9x9J
         H2+JI6kQmRXjx3DiXrEAf6z9OjfLATYsWp87LailjlKDCX0XFxd6qSxX7jqUiC4yF3g/
         GwFiBQIhFG4YW7UJjAqY1hbbHPYy9X9uY5t8zRJlIcUxZm/0z5kFb7lmQX47R8FnMr1x
         bADg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849322; x=1797454122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        b=BBvM9cBguhJUlpQXoLBJyJ6xK6i/HGs6eUfVsNmkiB98jVlF/3KFcecWfA+WF+wiv0
         uBnlpjeQZYL7vTA3Qo2R9++WmgeNL3Ikc8gj5TmryI1Wusbq+cWPrD7XElDHU3GgARMa
         kS2zBNeVpp7+iI7QktO2Gxmv++s7GyjQOIuDv88/RO2rk5VfTLbO4DVUzQshFXIqL+bv
         /SErKxuAjuEmmo3pqCppTFYaZkQRSwIvOf/QHpqSCS6ZEA5ZgTpBm/Sq7OukTXhw1f47
         /zxIuduRm83tW8njUdT5uJPqw5uk5BNQqtNmH6gV7uhQnFpQ+xtVsNY51lfTBcYBvpFj
         TtqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849322; x=1797454122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        b=1QT5RYUSDK7RXCST7nGUc/IpRNxjME4IejO4gvKjAIwHLzQxaCjQPCGF7tTffZL9kI
         tH8jMUyDQLHWpmLyLT/tYsB6eg8BRB8UIrPRpemsszXHh2duecxDDZyEZwFYLULXQLTj
         1l3Ah4epH1BX9KfezVNDiJBgMCmCqmL7k9fCnEE42GVcYsOJwlj7HEE90FC31llEb528
         ysDBZVDky2kUOsEZy2MZenNn/imbug58ck4rO6YyDiG9X7eqT6bIUe4w3nJaOHPBOFcT
         yhUZDgIJd5+EOPKxYW1IpYx229/EzIpZUN1k1TL2M2/rmWlckEZy4wNzOOZ0PAfcXMP+
         591w==
X-Forwarded-Encrypted: i=1; AL+hErE5n/+XyEeCsmPd3iApavQtSVwttEIs6aeDp96aAYEXTAMBp4wzy4S8C5NdeqftvsK0es2DLePyTxsuNiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9h/NkCQ0RD8cnOwJebVVrQs+m+aUOIcp+Po1wmIUBNk/FiRHIH
	QwJTetsf8fhNDE6QEC0wJaxWW9RcdnNOlmSaRsJSeW7GgznKuqpbH20YcD5iLzFy9r971otaVTh
	FpDNLkEOzQcMDktADWBB6mwNU3gG6nwk=
X-Gm-Gg: AZFdTZcqXcvdWLh5rATWFka48ose4AjJHRRnNFYRcb7HvPcNAB9y2jkLOxEy6UZXDpI
	xAonsLf+arGceUrBRh5vvZO96FkbW579qmVtJn1bOTRF1uQ4k2LRa8Td0jH4Fl6RkOauVPD1Sgl
	GVhjZmMvE+OVXMfXCS0laoW7Lvws4u+yOPw2heeD03QVsDqgcICzWLUW5s+zjP2JAi6Eickic0R
	iA/Ong2bfICYAypHM0HbzwDNi0Pw5DQXIYRnsIwkTxv1QQoXt/AnHmLO6uU5T2Jntx+OhWZhz9G
	wKimLQOYqNm55kPiJHpSYt8dl0bbdjakrNg0Uhzj9hTS+e3ro3PMw2CWU9ZbToi0STp3CoB2hxm
	dmnQAbSb7JdUR8DmeF7H6vTy5/j2aGh1SRIfWqs9/JPowUosLiyeS0dgRBeptKAq8YBA8cwM=
X-Received: by 2002:a17:906:fa97:b0:c51:8bf:9f22 with SMTP id
 a640c23a62f3a-c559ed4e598mr186187666b.2.1796849322175; Wed, 09 Dec 2026
 12:48:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-ti-tvp514x-v1-1-151cc74f67bd@gmail.com> <179449196091.359704.1222472038664247368.robh@kernel.org>
In-Reply-To: <179449196091.359704.1222472038664247368.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:18:23 +0530
X-Gm-Features: Aa3M54r8850i4SqA_LHY5-1Rkd9booCu0V0Ws2_KyF6iSQxlxtMc6YpTA-07bgY
Message-ID: <CAOWyW_7J246Oa2HEhRs8b0cNsOGSyo0U=n4y3hFF9GAzhUqmKQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: media: i2c: ti,tvp514x: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-media@vger.kernel.org, Vaibhav Hiremath <hvaibhav@ti.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

HI,

On Thu, Nov 12, 2026 at 7:29=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Mon, 09 Nov 2026 01:10:06 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments TVP514x video decoder from text to DT schema.
> > The legacy text binding marked the port endpoint as required, but
> > in-tree DTS files omit it. Make the endpoint optional.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> >  .../devicetree/bindings/media/i2c/ti,tvp514x.txt   | 44 -------------
> >  .../devicetree/bindings/media/i2c/ti,tvp514x.yaml  | 72 ++++++++++++++=
++++++++
> >  2 files changed, 72 insertions(+), 44 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

Thanks,
bhargav
>
