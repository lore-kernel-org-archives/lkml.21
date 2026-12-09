Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849269;
	b=32dsH9LglyVl5xW4Eb7CKBBBHTJb0M0BiwThHmZkPRbo5hgxnAOVwsYpxCxTQfvtipnZ
	 b1q+v5Ue99wcP1hFvqt6WdEcFpaljhRfhdvF6TDGzpfEnfjbDMM6lU7ngYQfgp86s0Jqp
	 RJA35c9GDrCmK+4eY8mqdVyiE2fFNctN7nFfFODReFy1jbDIcfWahANobpUaOiZt52bNB
	 cDJjkffzrzLtuGrwPlmJIHYiFijcqaU/i3XjYOPWAxRsCS3vnaBfAxMeXTR7rBIA0PD8N
	 tolrp1Gx4ZqNQ7A5O44i3ZPr+mQlyTq8Phs3g5mQpkIMGVtBM2hBHbLIh6z87GGRNgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
	b=fyYPbh9SLqowKywuoKZgxQ3trGpCECImMhva6o7Jm0COsposWFjc+4d9l1og75lHcPNX
	 IJ2CrN6Mocoh5FH3HHSU7RnPAe5s2UIkW8Td58P1I2GHcfTOXboe397hipAQixpGZIwBk
	 guiXczTmD83uZMDLYHnIwKZxqBsN2sFNvVYcL4s22it34dVIEF1S/pMPgLH9XUaoGlgr6
	 prJhFTbLzPYR6vRujz08Adv+9vqx5h7OYLAvo3c53hrMkNBZZHJT2Oz/SbF8X5Hlf7Jxs
	 pZBZCGshRMYf2NqH2z+NTbYHskhoDRH/CtQsaYIhhIGlWMiDbxnJFffBaE51z8qV61g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scH3KbOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E42606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scH3KbOr
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52b17b9a08so18549666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849267; cv=none;
        d=google.com; s=arc-20260327;
        b=n1IRzA5LoulTatZzSQm83pC8+f7c68EyRujMYrGk6p7oK8ztBYKYJITPbnU3oLDjJn
         0Bzr3xR1KjiTc4FiHHLx9Kcv8zVIcZ7vOy5L9kT5EouRAXH5+3nai5S2DPWid6S1MIK8
         p+bkf9pTRTS58jhrSuZPl4OWnN/2Gog+P22dxbKq5Ff0kiBw6YpFK2xUsV9gUXM+SE4L
         qW4nM4wAWLOz4pyK/fmvhNFT26NaLRonkfMhgMolxEUDEO2NRniuG/Om91muqv7kf6UK
         HUUfKLNjpKRx0AIQdN/MuQQPICprLj3iN7UrGzQPq35Qwp5Q7flHvGnPGREtkbD6rWdz
         gD7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        fh=dFRhl9kGvroagq29O296HWxBoafy0qnTyJ1akiq3DmI=;
        b=WwG8DvxmBke26CS1/DsVf4wZ+l4IVdCWfjBWbmBGAbF+DcpNBcitZgNqNOtMZmA/2U
         J5/VFXwTwKNyd15eAnqnP4G4XND0tdT8HSwsad+m59D15ZOeXEZU5nWmMt15kO1/MPF0
         7yR7cQVMUeOTriF6cq2LwcIlcCm8vDNt7Bz23xrDNwnMurudzlX1EuxTgGaUaX7XjFTu
         bno1d8SjlUoa3iqf91dGGsl7nMep/KXEFGnhTaqFecHb418YQgcrMNh/nmR5ZnDTpnMW
         uRF76Ki7Q2WdVcdOqlxc3KN/9P5bi1piFoQiq0Tr0/b9BF39SDGv5yNg4JfmEgjOsZCi
         yG4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849267; x=1797454067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        b=scH3KbOrRb6a6pi7U75FLRTl+POvAfXoE6ioIBMmNPYomJqZcL3aTan1j65HnnuODR
         eNIuHivUF5JetFVjGyFBUxsn9hOLZoFi7ifiPuHAlvVwkODvZLrltoLI2dnHG+fFhLBz
         zHuAub6lZOXZh57veGUQ/pvcwiAylQLvkvs69ttU/g6xJUpid5Nav41VhVJQDoq6H9GN
         M04wmqQb0HLZSgJTceQN8cn8ujVBBAhyAqmer89950h3bjBOSzuKDH4ZTxy6y3KB3TFZ
         Q3Zk9Ed1vLz1zNdrtQvaAG8qLRaA/nZ7kr80Ej9MeKf9md+23ht+f0rMkhh9ylcRvmfH
         h0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849267; x=1797454067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        b=SnK2MD0HnH+jnkyb6+H9hKYF6BX6RcXtwDs4q4e3h+13/FU8r/ptswJ/WhkhCX9cpU
         7DRWFe10gdtjTrYTqa8o3IgZUbvGsWEwions3ITxQBwdVO5PJJG5RbdTcvDVFqbTh0LL
         f7Esw3DSl70Wp6YMkLaUX2cVjj/cwGjXo7KCnaN20sn2J8NPYkx8BoANvUP7oina7QyL
         J2hlbsipENYxX2pY2ZTUsRhAnvPjA0cqkQk7seRC2tOY7fo1KdyfFYbf2B5c+ne3prlm
         Y/b80SP7A1HOJoieh314CnplBjd8qfzQMxl46EqfUJc5lGcPrznU9Yy7765V8SNlqu7D
         zgSA==
X-Forwarded-Encrypted: i=1; AL+hErGeBlYOzbX2xuyIum80RCbvveTv1hDK4UEtVbNpIziCv/7cRFvjj0ruWz7K2nhnLChMZlDslpvY37n9tR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/puoRkdLw8Cg+mVuy0JoKRbrO1gg434LAMO6CtKPQYDAxuel6q
	99/dIjTjcBfZn3naPMKoawxRM/2qZ5wAwqG/Xek6Pu89rqXf965j93FTwilFIvzRDIjinUII0G6
	NSKBAj1e4di5GxmOWCYlimlGZB7CqmrI=
X-Gm-Gg: AZFdTZfLkVF+mjT+0DRTJTTinSIrQQz3+WzoSPu0H/cQDI2JCO5Fi34emmoIW9pIC5c
	hug5XHQ3knZS2oLYTQQmt46AMK2vGpWeD/npiePdATebj9M2I05RuLmZzDGndarQ6LJ9ckGskBm
	A1EiUSYv+FvIvKBNpBWix3S6cH3GDiRISNuqoOH9jADA8kTvsT5Ix6EZA6p9bukRqwJZfh0J06G
	VGERxP0yqWgzaY7mzQ4vdODmIJfNo5LbEoTJTNkOSxIqpm53IMuvQ1lfz9mRxVUfFMl4C0IUJQO
	2em0o3k1AKFzR/jvqZRJJm9SQuhlhx3DuVzVywv5VOyDCx4NVRj8hBK/CWtS7DapLpmcUQqoDKH
	70NfTQ+5DN0FHGHzN4sNfVgWFL448fkilWpw1SCxt5aKtyYMFMz7ihr3NbiMO58J0rGaJBjO7fC
	0XJVExTljq99REzpxj
X-Received: by 2002:a17:906:f856:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c5596c632f4mr270280366b.1.1796849266854; Wed, 09 Dec 2026
 12:47:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260901-ti-davinci-emac-v3-1-db41e32f3f6d@gmail.com> <178967460728.3473947.18194028941421372719.robh@kernel.org>
In-Reply-To: <178967460728.3473947.18194028941421372719.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:17:30 +0530
X-Gm-Features: Aa3M54rjfUvSHbTOevDJa1c9Ve7DFi8xiG9gtQLNMN90xh3od2QBte5ij6oaKAY
Message-ID: <CAOWyW_49Sp3=BAr1o4-4b_RckPqvzs5w49ULsoRRFXduSzMucw@mail.gmail.com>
Subject: Re: [PATCH v3] dt-bindings: net: ti,davinci-emac: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: simona.toaca@nxp.com, devicetree@vger.kernel.org, daniel.baluta@gmail.com, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Tony Lindgren <tony@atomide.com>, linux-kernel@vger.kernel.org, m-chawdhry@ti.com, 
	Eric Dumazet <edumazet@google.com>, netdev@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, goledhruva@gmail.com, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

On Fri, Sep 18, 2026 at 1:20=E2=80=AFAM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Tue, 01 Sep 2026 05:45:50 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments DaVinci EMAC binding from text to DT schema.
> >
> > Changes from the original binding:
> > - Add clocks, clock-names, syscon, power-domains, and ti,hwmods
> >   properties that are used in existing DTS files but were undocumented.
> > - Disallow syscon and clock-names for ti,davinci-dm6467-emac since they
> >   are not applicable to that SoC.
> > - Allow 1-2 reg entries for DM816.
> > - Make clocks a required property as driver probe fails without it.
> > - Mark ti,hwmods as deprecated.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> > Changes in v3:
> > - Rebase to latest mainline rc.
> > - Allow 2 regs for DM816x only.
> > - Link to v2: https://lore.kernel.org/r/20260818-ti-davinci-emac-v2-1-8=
05736d99e65@gmail.com
> >
> > Changes in v2:
> > - Remove original text binding that was left in v1
> > - Link to v1: https://lore.kernel.org/r/20260817-ti-davinci-emac-v1-1-0=
22678d966e9@gmail.com
> > ---
> >  .../devicetree/bindings/net/davinci_emac.txt       |  44 -------
> >  .../devicetree/bindings/net/ti,davinci-emac.yaml   | 127 +++++++++++++=
++++++++
> >  2 files changed, 127 insertions(+), 44 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
