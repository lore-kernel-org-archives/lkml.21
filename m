Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628919;
	b=Y8Wcitoldsx5lWYjvQj9OYfEmsJgNvTr5lLmNkcPFlOdivZMAfo/ZQ2/1g02B0ypLZRl
	 IZfZXe96+4hdhA04SSDCuxAurMMX+YnKbFBBJkF7TkHiLwBqp/KHIyXzROAGiXW+2k1Rx
	 Vk5MM2Y7egPRgSfLOKhBvblS/Ew54ZkHzwgnvXrQYwft6iJh3fll2oni/6ep4zNjIV0XG
	 EHPjK4TfjbNa8/8VK8Vl3yO9Z6GMUYRNekh9AbJwuB2fRbs8AnxQ9poR/uZYqtrrHaTHn
	 GG2QPWjaiN8AeQo5qMvnYVNJ6Blk1nnu/i4rt/djiTdNGlmV+MoRBP06VPgjRgQfOlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628919;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=+btJ5JQQj7p8SeN/mjMbtZeyn7XEdm9HTRo4Gp/lEtM=;
	b=C147S0FUVvTUx8nShu5FnuzSkRwuURpSDtcQdTevSqZkgqEWTOplBhUQ71fE6BdDbSRp
	 fbDEyJW9YfYCfIFEb/FPAqxry3FTOpiWg7kw2AJQDbCY3aZWub+VGX9vWU6xDWVgicHkf
	 MPY7o5pTsK23rENzOyZUmCprs0kfaOhIEeVkICmeB1KAtwkWQd2Jn7GVK7PuVV1ZOOr/c
	 UDBF5Xz5FeikNV1RCWMnSkkjwjG3t5oNtx6CgyGJmVN6UdZFrHv82ZgSac0Z8XOkepxFE
	 kURHG5pqI3vX6VSnb+n3PPlpSgrYy1qGF3yO5+driH9yMhrBjTrHd3BUXDT9Budu9OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b="KFOWfB/k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB98606A31D;
	Mon,  7 Dec 2026 07:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=KFOWfB/k
ARC-Seal: i=1; a=rsa-sha256; t=1796628902; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CEJirSvbCnxCs05onUWCjO9oqwu2c6ehuZ0d+s8EBIObR0PPJ4FwiMhK61ZVMpiwVh1AMYt20vf7L05KKqDsPQvVl97rpv35lc+tFkhk+HmLI3PB4IHNL1mSw/E/lJG4EkGIUHrOHE9UqqUPWMPzdWiu8ySpqNTC9mCyDICSxFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796628902; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+btJ5JQQj7p8SeN/mjMbtZeyn7XEdm9HTRo4Gp/lEtM=; 
	b=FBa0BKe5MtvD2i0gX1zbKRwZS3AYgt9CHTTgvL/UxPzDfBQI6fSYAg3errJmjs9JSdMNonPAl9OttNm6dEBgHN9B3OTpn0l/QAUpyO6NTdR/xgI86u925fLCJ1uslnOysj3HowvlrBdMjTdiiFJaNhYbCgbYDLD1sDV8za69+J0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=KFOWfB/kwlFrabtotM80grK8IL+CXX0OPL/HyADlYBw2ajNmLCEr0WXh9BKqs4CSSpFk38iDLW4fILHjDNSKiACC/z5b4N7ii29hmmZnZHehjUIla7kpZzlFLdGwA8z/M2tgrU+NHjwZkcEv9K0siPTgsbX2ozgEMrZyor55a/jeaNXPeu2/3ujBY3fQOqkoSpwkg+CgAVKFo4orhtFdSzeLqgBtt4TG3d6F8CHT649ISrh5RL8I0n3vTisAzljdUalTcLZ6JLtoaoDEnyKVeBKkXmtAMlRVkzCQFuPpQ/u+7DfxNw+IK2X0tbfUcD55Go1HI/fjhmai5099uGB/jQ==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=+btJ5JQQj7p8SeN/mjMbtZeyn7XEdm9HTRo4Gp/lEtM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796628900485406.09649160232584;
	Sun, 6 Dec 2026 23:35:00 -0800 (PST)
Message-ID: <428932fcc58d2e1af22aa8c80666ed266b69bd7d.camel@icenowy.me>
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
Date: Mon, 07 Dec 2026 15:34:54 +0800
In-Reply-To: <ed1bdbc3-0b28-4df5-b907-5bd90d3421ff@kernel.org>
References: 
	<20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
	 <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
	 <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
	 <0d23a9f9a0cedbfce9f774c6db5517df3a83cdf8.camel@icenowy.me>
	 <ed1bdbc3-0b28-4df5-b907-5bd90d3421ff@kernel.org>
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

=E5=9C=A8 2026-12-07=E4=B8=80=E7=9A=84 08:28 +0100=EF=BC=8CKrzysztof Kozlow=
ski=E5=86=99=E9=81=93=EF=BC=9A
> On 07/12/2026 08:26, Icenowy Zheng wrote:
> > =E5=9C=A8 2026-12-07=E4=B8=80=E7=9A=84 08:24 +0100=EF=BC=8CKrzysztof Ko=
zlowski=E5=86=99=E9=81=93=EF=BC=9A
> > > On 07/12/2026 08:21, Icenowy Zheng wrote:
> > > > =E5=9C=A8 2026-12-07=E4=B8=80=E7=9A=84 07:04 +0100=EF=BC=8CKrzyszto=
f Kozlowski=E5=86=99=E9=81=93=EF=BC=9A
> > > > > On 2026-12-04 17:32 +0800, Icenowy Zheng wrote:
> > > > > > The TH1520 mailbox has a weird design: for the Nth mailbox, the=
 overall
> > > > > > interrupt control registers is in the Nth 4K page, and the othe=
r 4K
> > > > > > pages are 3 individual channels, so mailboxes with different ID=
 behave
> > > > > > differently.
> > > > > >=20
> > > > > > As the user manual assigned names for all individual mailboxes,=
 add
> > > > > > compatible strings for the previously unsupported mailbox with =
their
> > > > > > name at the end of the compatible string. The currently support=
ed first
> > > > > > mailbox, called C910T, has its compatible string kept unchanged=
 for
> > > > > > compatibility.
> > > > > >=20
> > > > > > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > > > > > ---
> > > > > >  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.ya=
ml | 6 +++++-
> > > > > >  1 file changed, 5 insertions(+), 1 deletion(-)
> > > > > >=20
> > > > > > diff --git a/Documentation/devicetree/bindings/mailbox/thead,th=
1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbo=
x.yaml
> > > > > > index 0971fb97896ef..2d548abe8fd6f 100644
> > > > > > --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mb=
ox.yaml
> > > > > > +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mb=
ox.yaml
> > > > > > @@ -17,7 +17,11 @@ maintainers:
> > > > > > =20
> > > > > >  properties:
> > > > > >    compatible:
> > > > > > -    const: thead,th1520-mbox
> > > > > > +    enum:
> > > > > > +      - thead,th1520-mbox # C910T
> > > > > > +      - thead,th1520-mbox-e902
> > > > > > +      - thead,th1520-mbox-c906
> > > > > > +      - thead,th1520-mbox-c910r
> > > > >=20
> > > > > Missing users, so this patch is redundant/pointless. See also
> > > > > requirements mentioned in submitting patches in DT.
> > > >=20
> > > > BTW I see nothing requiring a mainlined user when submitting DT bin=
dings,
> > > > at least in Documentation/devicetree/bindings/submitting-patches.rs=
t .
> > >=20
> > > Hm? There is exact paragraph - point 8.
> >=20
> > Well, "thead,th1520-mbox" is matched by drivers/mailbox/mailbox-th1520.=
c .
> >=20
> > I'm documenting other mailboxes that is practically incompatible with t=
his
> > one in this patch.
> th1520-mbox does not matter here, because it is different device. To
> make it easier for you: split it to separate binding file...

However, the 4 mailboxes are 4 instances of the same IP with slightly
different parameters that makes them incompatible (the placement of the
overall interrupt control block); the registers in individual blocks are
still compatible and all other properties are the same.

The vendor uses a `icu_cpu_id` property to indicate which mailbox is to be
used, these compatible strings are just corresponding to a `icu_cpu_id` of
0 (the original thead,th1520-mbox), 1, 2 and 3.

Thanks,
Icenowy

>=20
>=20
> Best regards,
> Krzysztof
