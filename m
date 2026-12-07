Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796624506;
	b=VxirWzyZDoS6occcUqUQRZXkdqzRUeNlG1/J0WOVKtjKu8TuJs/yALc8SnV9mTT/nHMU
	 +FkVSI01AWGr0JGaN3YZ0LCCIi/VpBfPwMgUTCa+v3UtjAhw/gVrIF7mSf740AMVxvudR
	 s8tlHtObbk9h4kJEPzjh7qWdFrPHinLgFEXXSK8QIJAl+2848YxnD+rKDrK10NCujrgmb
	 rm6Le6CZE2g4dNW5qpzj/WGiYWfSHWWJISkfv39JFOzJter+1N9pTbcJ7fsqYYKy38l1o
	 BQrhhJcZgFCLrR9h9jMdkNEAlSu5+sholtb4S+fp8+y7HgP48FzbE864sNC+YgRpezg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624506;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=k+Oye30djm6Xllwo6RUQeQcbhMnCz5uEzKqDc1kIkHQ=;
	b=C2DMT+4FAnUeQfZLW3byYRmDWS9inHBvugGm4BmhtxrCKOMP8lEy4GjRbSbt264EjhyL
	 NJDEq5qvoAFLKQaqmO/tYcDZV3it6n7rSzGR5I7f8ZCqtLkBhQXyfOapKxkRLgeijq7kQ
	 Iaq9iLy4JnZTYlGZI6h7ILOxT34sjv74fU+4Ro6bM75lR29BqmV43gwl8YufHX30f++jv
	 U76PyQcCOlZgkn5UoMTSNVVbngvPGeT2hbcnXEyMfVeDzrWtiMoiXQ82BQhdo9QTS4X+W
	 fALMDbwPChiwf/XRudifBdKFbRKBBPLz5/dJG7WnGPjoRcXOxbbbBdwkAHzYD6xz0Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=acjifo4w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4792606A31D;
	Mon,  7 Dec 2026 06:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4792606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=acjifo4w
ARC-Seal: i=1; a=rsa-sha256; t=1796624488; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RNk5lzva/OJK4QAOM1wt4pHfb9KoID6uvWQn7lXxz8c8/BdH2ixBphmaILVFXD+aK0u2qFl1kpfQmDtQVkgCu9jx0P+aURG5aZN6X0gHkeePQ5E5/6hgauZ8uDaSpbW4vCjkUZdV98IsJHy6250ms0GFoEcEp+1zrN0p16Sd2T4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796624488; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=k+Oye30djm6Xllwo6RUQeQcbhMnCz5uEzKqDc1kIkHQ=; 
	b=IWpj7NPiPGEeoNPLfTTua6JcvObovbvJ5o85AE7GJfCb1j+CdPdix1nIOdgmHakeTyDB+x5Tm4cNmMj2B9IaN6gPu3hLOaVHiSr3PmMm7d3Wu5z2AKkJepDiYj1KBnlPTf1+bCxRH5ow2EAuGh63/q5WVk4lymrPRiTstnx+Y28=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=acjifo4wDtqs2edkvx5GnjtpI7E3KQrbIPbubesp+co6tRLnK1f/l1HJ59mchb7EpAIwA4OdUYPO4ujUWFO+8kCqQSX27N0bbOioyWncE2BosYUxJ5vyfju4phi7FCk4mvlwvFLx7ZoS7W63/ySA8wMs3hDdB5fwB7S7bnomBVfS9P2wKFhzZvpUxVkWjSGw4fWXktQf2n1LRKMtMoWK6DJVzEYXFGedzRYRhfkdK3SVc57EIlhdW5rCjkxMzMvwDfVTInuOAqEB7VUc/U5EJggr0JET9fk0b2KD+vXeLLSEQmMEWor7+OVgcs8bHNYgRn+6reK0ix0oNGu6AyVDUg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=k+Oye30djm6Xllwo6RUQeQcbhMnCz5uEzKqDc1kIkHQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796624485750577.689708428772;
	Sun, 6 Dec 2026 22:21:25 -0800 (PST)
Message-ID: <e07e2e38c2a91e17a1c6ea76c6b3287f84356b98.camel@icenowy.me>
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei
	 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
Date: Mon, 07 Dec 2026 14:21:20 +0800
In-Reply-To: <179662345195.586375.8520878504877754859.b4-reply@b4>
References: 
	<20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

=E5=9C=A8 2026-12-07=E4=B8=80=E7=9A=84 07:04 +0100=EF=BC=8CKrzysztof Kozlow=
ski=E5=86=99=E9=81=93=EF=BC=9A
> On 2026-12-04 17:32 +0800, Icenowy Zheng wrote:
> > The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> > interrupt control registers is in the Nth 4K page, and the other 4K
> > pages are 3 individual channels, so mailboxes with different ID behave
> > differently.
> >=20
> > As the user manual assigned names for all individual mailboxes, add
> > compatible strings for the previously unsupported mailbox with their
> > name at the end of the compatible string. The currently supported first
> > mailbox, called C910T, has its compatible string kept unchanged for
> > compatibility.
> >=20
> > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +=
++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbo=
x.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> > index 0971fb97896ef..2d548abe8fd6f 100644
> > --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> > +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> > @@ -17,7 +17,11 @@ maintainers:
> > =20
> >  properties:
> >    compatible:
> > -    const: thead,th1520-mbox
> > +    enum:
> > +      - thead,th1520-mbox # C910T
> > +      - thead,th1520-mbox-e902
> > +      - thead,th1520-mbox-c906
> > +      - thead,th1520-mbox-c910r
>=20
> Missing users, so this patch is redundant/pointless. See also
> requirements mentioned in submitting patches in DT.

Surely the E902/C906 mailboxes currently have no consumers capable of DT
activation, however OpenSBI would take the C910R mailbox for implementing
secondary core power management -- currently the downstream OpenSBI meant
to be used with mainline Linux device trees has the information of this
mailbox hardcoded, see [1].

[1]
https://github.com/revyos/opensbi/commit/1b8e883a7368676c2bafd6236dfd2dd5ed=
abe067

>=20
> Best regards,
> Krzysztof
