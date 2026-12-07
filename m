Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628110;
	b=5l2LGldgA9rmZeMlQjaL1kXMCOFJXmkoh5YL8hKmRDxpIc1JA/CedYUhlt2Zrvg3c7PQ
	 mBuPYSe1+pCf6OZXL2AO5dHs4EkB7XC59PzZRgUXJKgNlozXkQOSZrjXm5blUHqmKTOes
	 fN0XUVqfo8tVfQLwI6Ob6sTKUq4PObimuvE2OKtgviMcer+S751bCR5P4Sr05JWCWHwbs
	 uIpD6JmoM828kcVphoRNwhB/rtaX9vesATQGt+h8mqBqwy7iNYST12gk2usos6wg6DE2N
	 Rw5p3ieCh5uvNwEK5imgHG2fj3mrZCeB9djEth1yCL6B1kDqvuHmRXaE9+II9goHvtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628110;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=z0AaOYDUpTmwGGZeoKvkhyPy3HXLHizpK2eI/XzxNgM=;
	b=oxQsaN52dBjVPRYH2vdKkE+2OYL1bHuJ9zcffkVB3lVb4+bDrIZ6qP986x7/Tm5iJzsz
	 TcVb3jLn9m1WB3yXPkADWyGXHwyKtDdrDjpiXZSOAuFzQdEIuxxzhIaztvPRthHRS2iM3
	 rWYlfCT9AhqPcpRmzL8q/C/ZHIx8ge/Bkq7arOWKiP4NbZcAq5sJstL4G7CINVV81dENS
	 xhgRSsP2p47oUFRV//CW6+aMvdEMMrMPbT+YkC2N+cAuV+3wvN/WejP8xS6lYUb6DyBSM
	 I/7SX4iuM5Dn1oPyvO4+igXUED/ra61i4bHUez/agBVcpe5W9agLvKlEJRz4HHgInsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=ZofEJJdV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F15606A31D;
	Mon,  7 Dec 2026 07:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=ZofEJJdV
ARC-Seal: i=1; a=rsa-sha256; t=1796628093; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hYacZw/WFd9sDwC/sS+NRgstbju6/6m2SqsUGVj1tMFpNzIWCj8Wlpbjzffuau0lTYsMoTzH2MJFGbApVVdjQME7asu8NmQX7u6KgKWybpLMwIKwxPZVIr5Px3Xo7J1b71mHpHZsKUaHO6U9QEt9dHzVRhRxkNwsDEfctxLSeWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796628093; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z0AaOYDUpTmwGGZeoKvkhyPy3HXLHizpK2eI/XzxNgM=; 
	b=XnHGcnY4vALjuo5/VB28NN5jbroO/s+LVXuKofN1ejmCJ2jF2fB9NEaaoyU5T/GFqWXuXJIAz2J1RZYxuodoqAzp7vCseYl+ulaA2o4UceU3lnVer5WGbcYpaHWv5pU8WYchnq9mVToEE/KlzyMq8SvZSYB42HJU3oFiEe+b9fA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=ZofEJJdVM/o2oNhnY8zRhM4z7Wz9DeBCAZn6yZTNzfCszu8Kll+0JNeP6Z5wHPEQM3jg97BvHxEZX1EqoYXQiT1TeQIhZJhyn/FfBDVdM0JGP3ahjJcUKQr6d/0aqpm2h4R0noeFsY/eeDODv3BoWIOvJOsWG0ZoJBqkFB7HaV3yf5Ki6PqvXrKS6Bre1QZdLJBASW4Q46GokpxYWQQSkZVAnbhsSewRay2zrYaBgqpSYZ1n/eVtjKGaH4WA/COMJmtvUwEUc3i4PJF0dvHY9hU4fhNPZcmcm/TyD/FeIAsb+f+26eXvT7jt+bFFrUlYRTM8MPdugznX4lGMkFeVBg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=z0AaOYDUpTmwGGZeoKvkhyPy3HXLHizpK2eI/XzxNgM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796628067880127.09996196947338;
	Sun, 6 Dec 2026 23:21:07 -0800 (PST)
Message-ID: <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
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
Date: Mon, 07 Dec 2026 15:21:02 +0800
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

BTW I see nothing requiring a mainlined user when submitting DT bindings,
at least in Documentation/devicetree/bindings/submitting-patches.rst .

Thanks,
Icenowy

>=20
> Best regards,
> Krzysztof
