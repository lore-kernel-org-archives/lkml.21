Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386831;
	b=Ayy+WF0GtPBYSKGwf63Xv3QmRWc6hqYm3itatQg6QrsN9fTywT1E+M2cOvxRxDyfnQj/
	 bVEZUIWFhWd8TrDqAlz7jqbrzXASMcf5HlH+RlVX02ywETI3C0t2vgrrKmi0THLUqOmiO
	 jp/54ZWqLHvpXIcbLS7pExqRu1mwWYTBwptcAAFclUgc65kuF55q0mv2yesA/59JXYoKR
	 PcZHXF/vpY2dgLxgLxcWtEwpbQCKa6O3W+AqFwP6FjRDvqspcj5fgzgcm/Cgbup+vgCpT
	 OP6993Mf/TMueCiqkmhdYA9w4iMXPI3Fqb3R9CeUDX+i+Z7EKWjKRP4e56Fr11TVWeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386831;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=WYZOLoMs5qM+8BMnriahxHkf6yWc4L15otlRcAaOpLE=;
	b=V8ks9iEsgvy3+dO1UZXr6FMwMUAh+oxVhRxBWhkBUgPcivY8rONNVSVcsqR+D726qTYQ
	 4F91WGPdQXrtNSVZ8yntEsjmEqWqDBeJMW5L2BPg/9W19dAH2PkoRumOIv7++gR6JunR7
	 NuyOEiKj2Aaeo84R5XkZGHBeksghPMwTtGw6xSJzCBMA7Q67PMCzJdgc/AHXwOBsp17UI
	 vOLfpXs6FuSN+4rCEuwmYPzrQ27uh0FkovaUrsHlI1p+e89qEyyAYab0Epx+TxOVtaqhu
	 MzD/EGTxSlXWVwrAcjVm/E9MXodb7D0RWIDTXNYNRpnT17EU23A3T8pMKuWF3nf/WeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=G7w2OoBk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0E4606A337;
	Fri,  4 Dec 2026 12:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0E4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=G7w2OoBk
ARC-Seal: i=1; a=rsa-sha256; t=1796386808; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UEVF5HGcrmCfjtyWgjtL3dt12IrX9FURoEkNK6fE5ISTqlLf90aEu1aCxMPBb7upiUbu3GNhGGta0iFW2lf4kxhVI6pCoqHYOO6EFh5+aJoGjyYqq0VfUfHw1YWykS3zIghT7GmXbIQztIL0vXlOyrpBgmQ4tXoRGZv3hFGcuT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796386808; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WYZOLoMs5qM+8BMnriahxHkf6yWc4L15otlRcAaOpLE=; 
	b=n5rR+qNlOjoH1vMaQZQ9Qahx2DJWCC9fm90zXyMm0duf60RGmcWnY7+pq7cuyt+O6jAbtqV2iHZtjVuw43KGGDpBm+bCJ5YCI0C4z2wRO3bVn+FJgt5wWCWI3KqegOvKezHBDsQD1+pk4L4aPp7KM+Rt7wcWpkzmiQPXpkQLyVQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=G7w2OoBkCG6iOzYQ13YEzFWjb4ddv57hjpdIIkKDaQyJPgr29Sht44Gmyhz65B3BeWd6KOF4ItgIHJNQha2MR65sP9ZPuJn9UQe+SGASZgLJp2CPFjgGptgNSUrvrnHDmgSkFS3hGvZSQfHo8Fjr3VDpH74mcIECuGNUWAkLWQ0+WQF0ljVHjS22JDPTTcGv214rSys/FaIFBwq8zlzGZ0pjNLOYaU/Syj72LN1bAvgl72bHfIo4bqqBaIS/gmR9PTlXe3dIBW7QwlF+SkLtO6C7/1gX0Q6V1xek5ijZPcv3hOreWPCEpHx83ZArRFFonHc9cnajG69p/M2tUQQNxg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=WYZOLoMs5qM+8BMnriahxHkf6yWc4L15otlRcAaOpLE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796386805259996.112613074846;
	Fri, 4 Dec 2026 04:20:05 -0800 (PST)
Message-ID: <d9c0291e65d4d058314b638e3fbfac26115ee909.camel@icenowy.me>
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
From: Icenowy Zheng <uwu@icenowy.me>
To: Kanak Shilledar <kanak.shilledar@axis.com>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei
	 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
Date: Fri, 04 Dec 2026 20:19:57 +0800
In-Reply-To: <179638554165.2008714.5002067533963413739.b4-review@b4>
References: 
	<20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179638554165.2008714.5002067533963413739.b4-review@b4>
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

=E5=9C=A8 2026-12-04=E4=BA=94=E7=9A=84 12:59 +0100=EF=BC=8CKanak Shilledar=
=E5=86=99=E9=81=93=EF=BC=9A
> Hi,
> Thanks for the patch!
>=20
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
>=20
> I think it will be a good idea to provide a link to the user manual if
> it is publicly accessible.

Well it's available at [1].

Should I add this to the commit message in the next revision?

Thanks,
Icenowy

[1]
https://git.beagleboard.org/beaglev-ahead/beaglev-ahead/-/raw/main/docs/TH1=
520%20System%20User%20Manual.pdf

>=20
> Thanks and Regards,
> Kanak Shilledar
