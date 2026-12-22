Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797934184;
	b=JFl5Btsvnb858b47fpJdc8CIEV71wDjZ6N9AoCuhzVO4CTLo5W77jIhdJ6naiHecraw4
	 L4wKR8pFDnVm08GllZ6G4eD4kGYfwcbn2QvowDg0T8So/zmrDJTs7n93ZwHAH4jTcWuF0
	 DiL5in312uXdggzP0pahjk4HKX0LEbouXTt53I709qlxVTnYr+hOl11bRH/5W17iu4rmY
	 jXo1eAqJBkYj0y9FHA8becc/HUrDFVU/g4MRWAYwpudpQ9Is1+LFE2sGA6phw+NctbV0N
	 x6i08qhVy7FUBAa4zjEnY83idItrFDanGT7avCBadlUUiitDZog8UvNGJK7Q5bbR8OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934184;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=LdhY4ty/kTNBt9lsAuhpV0w/Pp9ulmmsj9sFSJ+Y2tY=;
	b=b+8ONIU1Nso1kVPAJ/yZNdnez8RLI3LviGRtM0wW+e2UQBjmfKWVmQmoQAlNIzDMJqQq
	 HMFAqD1KhHSmcjNqDk2rJ8qqKyoacyDH50pBuHjcYtxi4Dmlqow+dPB4WmsvA/jZjLzPj
	 EYtyEF6/m+06ioRYzA8QbP61ExQiKdIY1ix1cEHmhNFSiCaNqQ/PYcmF4eKOlEZSmFWkh
	 SBaJOytBwdYVl/9AuXI5KwxBK9GI/Db6U0y7o441HYfdbTS3+oxeblUI0L5yICq/KTGZP
	 1jpsU9AjY2fH494680IBv5Rfo7lrKl96Z55T92qVhst/N8FzrlmirRMHUp2iZAOlHdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=dGNYmecs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2746D606A334;
	Tue, 22 Dec 2026 10:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2746D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=dGNYmecs
ARC-Seal: i=1; a=rsa-sha256; t=1797934163; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TsUhmlY7ZTT3WkXdXysu3iNKjtBeuRWTPAOnq4Z3/nzm9rpHAF08M8B4t4ZKKSi+yA5IE3Gb1sHJxv99jJYOOE57zfVCI7kl2ero84ZLLKuLEGu1NM/sO16oW0LmzTrt2madZpJ80pSDLYQpCFA+KwcWo63nRrGjPSBROCQ1BVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797934163; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LdhY4ty/kTNBt9lsAuhpV0w/Pp9ulmmsj9sFSJ+Y2tY=; 
	b=SiNS/lL0N9z55MjW6H6MTLJJrCQ9Oq24Q8VktsLH6JicSI6i66SFgC1hVgglrgboxSUl83afMOlvdAGgrDZqlmUSHe9ZFvQT4+8dgIL9on5E1y6tgKjXCqOOmxNL4xnu6PzIWq8hFQkG0UUaShAEp54glFOBAPuXCLWihPgH2f4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=dGNYmecs6YozKYBbFaxN/jD4izOfiZt4cvOrOH6lZVLZZkehvxTOMkxhBLHZrXHEa4lp3c5CL13qiuMGJnlzp1YKcKGe4wO6HkrMZ+bevjXK9v51HTg6usXIFWJjNc6hCbeFu10wtTE4kYo6XMFZGEyxiWKnBleUEEOBk4Fun9eMSgSdxHieUUoInOZmaQAznzsE8q4Qw0SQcKd4dPsq/zoYz4eoIpSi+IhE40qLR8phlpgD5i20OAm4tq/RIqHlrek8SqpfzgL9zdWaTqDbNNDGHmtckrjvvukGHU/fqyDCMqaUdJLWsi3y0duIn2PmfGWKzdAN2LX8BelKyhI+/Q==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=LdhY4ty/kTNBt9lsAuhpV0w/Pp9ulmmsj9sFSJ+Y2tY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797934161598639.2692575048668;
	Tue, 22 Dec 2026 02:09:21 -0800 (PST)
Message-ID: <04cc85c0823856a8c5c5b3f1f770f0bacc5f43ad.camel@icenowy.me>
Subject: Re: [PATCH 01/12] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei	
 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>,  Alexandre Ghiti	 <alex@ghiti.fr>, Han Gao
 <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Date: Tue, 22 Dec 2026 18:09:16 +0800
In-Reply-To: <20261222-vague-black-urchin-de6250@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
	 <20261214-mailbox-th1520-add-a210-v1-1-248d1d2eb083@iscas.ac.cn>
	 <20261222-vague-black-urchin-de6250@quoll>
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

=E5=9C=A8 2026-12-22=E4=BA=8C=E7=9A=84 11:05 +0100=EF=BC=8CKrzysztof Kozlow=
ski=E5=86=99=E9=81=93=EF=BC=9A
> On Mon, Dec 14, 2026 at 02:31:13PM +0800, Icenowy Zheng wrote:
> > The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> > interrupt control registers is in the Nth 4K page, and the other 4K
> > pages are 3 individual channels, so mailboxes with different ID behave
> > differently. Figure 10-1 of the user manual[1] is explaining this
> > design.
> >=20
> > As the user manual assigned names for all individual mailboxes, add
> > compatible strings for the previously unsupported mailbox with their
> > name at the end of the compatible string. The currently supported first
> > mailbox, called C910T, has its compatible string kept unchanged for
> > compatibility.
> >=20
> > Link: https://git.beagleboard.org/beaglev-ahead/beaglev-ahead/-/raw/mai=
n/docs/TH1520%20System%20User%20Manual.pdf [1]
> > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > ---
>=20
> So that is a v2. Always version your patches.

Considering this is only one patch, I don't think it qualifies to raise the
whole patchset to v2, considering most of it is new.

>=20
>=20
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
> My previous comments stand - I see no users of it, unless I missed some
> code in this patchset (I skimmed briefly). Which patch is the user?

Well I'm okay to just drop it, however I think other projects are only
accepting DT usages if the kernel DT binding accepted them, and we do have
DT bindings that target purely out-of-tree usages (e.g.
net/wireless/esp,esp8089.yaml ), so lack of mainlined usage seems to be not
enough a reason to drop compatible strings.

Thanks,
Icenowy

>=20
>=20
> Best regards,
> Krzysztof
