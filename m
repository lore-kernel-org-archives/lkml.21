Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628412;
	b=D+kxh8jYQ1w00dudOvbU6VbZ765BKLH+jfM2XGYfktmInOhBcoCZuITd0FlrBl518Owu
	 8VtIsVhbSooc87EOTPXx0UZ6caZo35OqezdlmryL+r/iPAYxgE1MAOoMy/UShBwWRVOCS
	 OAQWXOk0NCKcK7+QHXUA1o8dIiJrm5JbEDy+QRotUopKgeEyNNhT81ru02TL67WQALC8x
	 LmbhnBazyaGmM9rfK6n3ZT/0v8/J3v8lvYw9sAvB4vK4b+hPWXFrs9Z2kcziJ0CjMZvm0
	 w2y7LHd7lvjpXe2reL7FaLKO90rmVIVSsPcjuD6hQY5cwfxfMJf9H4ibi+ro7dTmkJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628412;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=1BKVkiXVGpxc4hqAOOSxEDJt8jw+MIf1fzPQq0Fwbec=;
	b=cC4rnXW8crOs/qH5HJSOKJTIoBk5IjuOsDSUpLu+FTpDv1lEv4Y+p356TodhUT2x0ITU
	 hU85qh2YpZcPP0UmOQVB/6AlFaI+SPGOcUejFW+wjWRblNsZVlxs3Rz6JZ8z99VIcJgXv
	 0rnBw3GY7xj8BR7YMRlbnOYeHP4u073YnjGBa6iSyQhdfVtzOWdkGCx25pCh2hKIhSKEX
	 qxdGklBFiX0+01Ebw0JkrOJBeL80ThfL0JzCnCFmTfMxb1/gpYbaasqhg6Pt4lzKOneKy
	 rGPjH9nALEH3NdqpGFVY7jx7b+sU/HfohibJW5IZIya7D0hNo/u+0mqsO4DSz+gO9wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=JWqpX2Kj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEA5606A31D;
	Mon,  7 Dec 2026 07:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DEA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=JWqpX2Kj
ARC-Seal: i=1; a=rsa-sha256; t=1796628396; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=c7E7qHDjO/WqsRstn29r+3aj36una0HlIaBZga8HNAsd0ndu/47Tv8sGY1iH4iQiN+UA4MYz9rnP+udWWdgcCVcBdcrU7/HCj3qPmtOrU/39CZIbRTD+Lr5v/K5zZcBZChJNJWUHiaoA5kAEy9kVkhSd1QEMLxrFgA3Oj9PtjMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796628396; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1BKVkiXVGpxc4hqAOOSxEDJt8jw+MIf1fzPQq0Fwbec=; 
	b=FVOUxyIi7c1mPYMfC/gqBS0t1ly8SEeTx1oaF0o8mBAC0Ph3Dqf1pyj9TLKj27cYb77E+Pr1g1yTQJZnf+9RkkGsB+STJSxoofLn52zlzEFOxVphuN1h4QFRQIZFnU9o8YZhMUuCRLSUHX6K9s/xgN5V7aCw3RW0pDVJyOdm36M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=JWqpX2Kj9TXXCndLKp2Eb0iV6nnYyQili2BvOlgArMJXr9fntIDm0hWyCNNJ0sMF5XTnIpmBZQz2H/CcZBbU/vgMWkSzmV4//pXXsVlkojamPaPu1hchnNnUXrNqW3seu7iwuyaYXjeTYCIE2WOAT1taN24x6TJ2dDWTvwzf9q+OFg7NynaEqp7D6riZF/tvRFCjyWeKnDcin2WEfuYjUQDLNPiU1PiJYZQWm9kmya4731lc5hkW6SeeZTssiQ2O+Vxq3XBZ2KTjxvkclFrxvEOgsHMnkLlL4Y58S8VlK72mSgS3/NPSb5VF/mEgJemD605GIceOUyxTL9NEOaUG5g==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=1BKVkiXVGpxc4hqAOOSxEDJt8jw+MIf1fzPQq0Fwbec=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796628392913467.41235263305657;
	Sun, 6 Dec 2026 23:26:32 -0800 (PST)
Message-ID: <0d23a9f9a0cedbfce9f774c6db5517df3a83cdf8.camel@icenowy.me>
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
Date: Mon, 07 Dec 2026 15:26:28 +0800
In-Reply-To: <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
References: 
	<20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
	 <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
	 <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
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

=E5=9C=A8 2026-12-07=E4=B8=80=E7=9A=84 08:24 +0100=EF=BC=8CKrzysztof Kozlow=
ski=E5=86=99=E9=81=93=EF=BC=9A
> On 07/12/2026 08:21, Icenowy Zheng wrote:
> > =E5=9C=A8 2026-12-07=E4=B8=80=E7=9A=84 07:04 +0100=EF=BC=8CKrzysztof Ko=
zlowski=E5=86=99=E9=81=93=EF=BC=9A
> > > On 2026-12-04 17:32 +0800, Icenowy Zheng wrote:
> > > > The TH1520 mailbox has a weird design: for the Nth mailbox, the ove=
rall
> > > > interrupt control registers is in the Nth 4K page, and the other 4K
> > > > pages are 3 individual channels, so mailboxes with different ID beh=
ave
> > > > differently.
> > > >=20
> > > > As the user manual assigned names for all individual mailboxes, add
> > > > compatible strings for the previously unsupported mailbox with thei=
r
> > > > name at the end of the compatible string. The currently supported f=
irst
> > > > mailbox, called C910T, has its compatible string kept unchanged for
> > > > compatibility.
> > > >=20
> > > > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > > > ---
> > > >  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml |=
 6 +++++-
> > > >  1 file changed, 5 insertions(+), 1 deletion(-)
> > > >=20
> > > > diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520=
-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.ya=
ml
> > > > index 0971fb97896ef..2d548abe8fd6f 100644
> > > > --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.y=
aml
> > > > +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.y=
aml
> > > > @@ -17,7 +17,11 @@ maintainers:
> > > > =20
> > > >  properties:
> > > >    compatible:
> > > > -    const: thead,th1520-mbox
> > > > +    enum:
> > > > +      - thead,th1520-mbox # C910T
> > > > +      - thead,th1520-mbox-e902
> > > > +      - thead,th1520-mbox-c906
> > > > +      - thead,th1520-mbox-c910r
> > >=20
> > > Missing users, so this patch is redundant/pointless. See also
> > > requirements mentioned in submitting patches in DT.
> >=20
> > BTW I see nothing requiring a mainlined user when submitting DT binding=
s,
> > at least in Documentation/devicetree/bindings/submitting-patches.rst .
>=20
> Hm? There is exact paragraph - point 8.

Well, "thead,th1520-mbox" is matched by drivers/mailbox/mailbox-th1520.c .

I'm documenting other mailboxes that is practically incompatible with this
one in this patch.

Thanks,
Icenowy

>=20
> Best regards,
> Krzysztof
