Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797934242;
	b=YKEJMVxnXhHpqTN88aQU/67kF6t9DOPFOa9N/AiGvysGriyldV2MzoN3zI6ILUFQYi61
	 95SLl+WV/crkRkGqOBslmYkYWtUEpb4C4B1wjaQUuJWaA3XMg4KyzA0eV4YVfBG7VXGsc
	 2OUmS1C2nE6FjivBrDo3RvGdHEIF2OkVo5lWGvFTdW73Qr2QFwGc+bbBeUFS9vmbxDjsR
	 0TSucghJtLCo10fo1Ma9kfvJWBG8hyxq+5UBcoDdbhXlD/ER5WMXIPfXEgj4oUQPXVGNf
	 CJUX4UAIdKKDsWgy4Yvm3Ezh3Z45s6pPpXJ8RNYCvTxhbIjwlgH2aKP7al2J+IaUT1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934242;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=QENUM3emtufQ9KffQyL1v6Qy9m/3KbonFFBEX75AFL0=;
	b=paTVO8CWBPTlR6+gtGCbPWdnfIDi/3oKcHpA0NCJA6UrOReCSN8PTbBo0fYoc+i6R6Tc
	 zoY4VGY226gLv1l3J8UNDk/0MJgGHW+K92QL/ldP03WyGyTmeFQbO7h3AeqbQ4gxDhXzh
	 FNRsoxjOebPRnLZCKWMpYXKkifrekiCfnkkQDQxoIBgW30JIB48POriR/bY9zY4dCcw1v
	 kHOlOUVIeAiQUsocmZ+8u4KUa5CaCokdHEQg5LG/xYc9KhQutwg6m17c0zteoCwgfrSPn
	 Bq9+PS3yYIPwEx/HWPjs1i9pe4+QXpv345+BkQcgEzV5ddhDadNHFenjInvaT7/BppA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=nmryALm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6700606A333;
	Tue, 22 Dec 2026 10:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6700606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=nmryALm2
ARC-Seal: i=1; a=rsa-sha256; t=1797934223; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FhQ5pQvp2PocaVzLnTIY6YpNmKLreybrfGKUu2uy/VvjJCRWotr64tqtN++XmPTKGsGmeCPradnso0nS0SdVX+Cf7+Vbub/q3zUEKG+pUojV7KylMqaRgAVFC+qx0m3lRUKocbtbPjvgvhEs0FyolkgmVl3nqLqUPnrs9W2MYVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797934223; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QENUM3emtufQ9KffQyL1v6Qy9m/3KbonFFBEX75AFL0=; 
	b=nb/U5BibaHto16CFJybv6NQCzUaA3xaXNOg+PkeGFthc1nGgKs8+WZ3sbGTmZzVAK+WSy4njbPdeHqBw84E+jm9EJBAZFo6+LggyEVb6gPfvunir0B8IBVMvrqdeiJp4De3ZfNYdkey6e0TxqF7ZBDmazM/KZ0ZxGRGHtH4KErk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=nmryALm2210ZiQHpN16rwCICunYsRLyJu8EFBMOXfSjvf3LoR/Rivi8xX79N366z+hegVG+Fcvm3x0YHjijm1DoGQQfLC3BNmNoN/JkNPcecY9EMm1CI9VBd2PQvQgh6Kl3YpPSdnXtRxG9Woe/MXV7q1cpA4uLK48Nvzbc6VzCewgEssbKymohrhV/LTp81DEjoWlzNyGvrmHArCfb8p5cDHQR9/yphvR9lD+9Wk6A7gdbrFdTxR3vDIajwbsXMqJGP/Yw0+4eAmg2+LD7bKv5Sxzy9j4oawYMnDCPpP/3CWYuE7yizd+Nzaiuf2lwVn+BYRIrjpHAeVLeN5OIedg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=QENUM3emtufQ9KffQyL1v6Qy9m/3KbonFFBEX75AFL0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797934222428374.67444762519176;
	Tue, 22 Dec 2026 02:10:22 -0800 (PST)
Message-ID: <d99da626389b3363f978430fff13ac62a3802d8a.camel@icenowy.me>
Subject: Re: [PATCH 03/12] dt-bindings: mailbox: th1520: add definitions for
 channel ACK poll flags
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
Date: Tue, 22 Dec 2026 18:10:17 +0800
In-Reply-To: <20261222-sloppy-satisfied-mussel-a17717@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
	 <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
	 <20261222-sloppy-satisfied-mussel-a17717@quoll>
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
> On Mon, Dec 14, 2026 at 02:31:15PM +0800, Icenowy Zheng wrote:
> > Add definitions for the channel ACK polling behavior for both sides.
> >=20
> > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > ---
> >  include/dt-bindings/mailbox/thead,th1520-mbox.h | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
>=20
> That's not a separate patch. Where did you add cells=3D2? This is the sam=
e
> change.

Okay, I will merge them in the next revision.

Thanks,
Icenowy

>=20
> Best regards,
> Krzysztof
