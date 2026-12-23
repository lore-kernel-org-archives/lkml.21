Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993347;
	b=cwlzCw5JSV4SkHKiTTvkQLqO/05z/OFGlQd7GwNVqJo7EOv8DP2+a7fN2opg+mEKYQ3H
	 /F3GpAHwqes6jU4nlWGep42hGPJKy4DyGlBz8/QrCEp0fJzajIHSR6swjnQ+GiUQQMuvF
	 c/g/StalpzLA7lhEPbvr2AO4YPZYAKyqubcw/qh5s8lMiOTE3CtkJCcstWr64bk3gSB26
	 quWa/xDW+E5HE7maJvCPGccEMLhhCUD6I3OzCdrruQuhjWo31gnF5AuE51XV7W9Etz8cb
	 +/ig0ohtvudK1B/6DTuKw93dQ2pikPxR1AmZJ6ERCk75Vu++08MKvkaO6IiBahOMl/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993347;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ZohoMailClient;
	bh=JCKeIxm4aUDG3GfPZa50DOiqP1BnBrgL0bsaHjVj/lI=;
	b=I6ccxAetWpkF3KeJQ98jzTuJVnTQbwzDdggbMs+V42qdmNJkPk9yprm5clmMRs8YB+qv
	 kmnxXEoVQvX7QdMRcqCZKu9BJEN+LeR3yJ3EARJ1RQSQa8I81+A/cCGLe1UD0FRMyHC8Q
	 Y+GZdlxoLm/56h1K0IrXnLe5A1zNlEVovUiy5p2DR4hdxxzR9wI0kBTLs+pt68ah/e72S
	 Rn/uH3Tu1bQkHX1mfn2DyvZ1KAfTU8f941kgWM2vAysHphtwKyc4R4r//8mYE2YvxGX4a
	 aYW0w5l+qSwyNnrj9aUKhfNIsgvVhTin+QXI/7qpIbVXR4NXVQKCJB9KOsgMvYAmpiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pigmoral.tech;
	spf=pass smtp.mailfrom=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=Q4ubbC8T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FA0606A333;
	Wed, 23 Dec 2026 02:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FA0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=Q4ubbC8T
ARC-Seal: i=1; a=rsa-sha256; t=1797993192; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nDpjNT/q6mMpD9xYYxRrznZqbxxH4SwwvMyJxD4RClHOfydUA74x66Tj/ZTA2QyWcjQobGEMK6GCFP6TgUqCTyR73cOUGMe2yRKetzZLtJwHgaO79tM/Wvgfv5dkrwpop4qjp+De+dn6AQ4GPDe+sbXzqY7pr0Nwh3a1VWHTpFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797993192; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JCKeIxm4aUDG3GfPZa50DOiqP1BnBrgL0bsaHjVj/lI=; 
	b=YGUq1L6HJJGUQH0IWcnqrjCOfA3ot6Nj97NJAhFBkNJ9+RZb1KAJZ3KsxMPsmZAAUBYKH9kxzw8ZuW3f9WrlTtUXUroyibMDrwv8GVcWwGVareBI+2XH9zNhC5XLUMp7d+sxooCXzTDkgeup74LHsd85x2URgQyxHNMDEiyBWyE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=Q4ubbC8T5ukiYRy04flXV3YfLO3DUXPyh3CG8QsKE/UfbL70vgXyIVO3KdZEtqusAp7HvdpcNKLRN5AYDht6/tk1GRyFv7/okeQRKCeD2gKMYh6MDbgZ+/26/6fYjiWqwZqLZuosg9O3oqT5CiMw4DhZm256h3dR8+An3lh3j60=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=JCKeIxm4aUDG3GfPZa50DOiqP1BnBrgL0bsaHjVj/lI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797993191721190.48500355777583;
	Tue, 22 Dec 2026 18:33:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 10:33:03 +0800
Message-Id: <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>, "Guodong Xu"
 <guodong.xu@oss.qualcomm.com>, "Yixun Lan" <dlan@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Troy
 Mitchell" <troy.mitchell@linux.spacemit.com>, "Alexandre Ghiti"
 <alex@ghiti.fr>, "Anup Patel" <anup@brainfault.org>, "Inochi Amaoto"
 <inochiama@gmail.com>, <devicetree@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, "Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Han Gao" <rabenda.cn@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261222100347.4022361-1-rabenda.cn@gmail.com>
 <20261222100907.4023978-1-rabenda.cn@gmail.com>
In-Reply-To: <20261222100907.4023978-1-rabenda.cn@gmail.com>
X-ZohoMailClient: External

Hi Han,

On Tue Dec 22, 2026 at 6:09 PM CST, Han Gao wrote:
> On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
>
>> Hi, Junhui
>>=20
>> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tec=
h> wrote:
>>=20
>> > Hi Han,
>> >=20
>> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
>> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualco=
mm.com> wrote:
>> > >
>> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC,=
 and
>> > >> the ACLINT SSWI or MSWI [1].
>> > >>=20
>> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi=
.
>> > >> Today that is the IMSIC, and with the SSWI driver built in
>> > >> (CONFIG_ACLINT_SSWI=3Dy) the SSWI probe fails on each boot:
>> > >>=20
>> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providin=
g IPIs using interrupt 1
>> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
>> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-contr=
oller@f181c000 ((____ptrval____)), parent (____ptrval____)
>> > >>=20
>> > >> With the two nodes swapped the IMSIC fails to initialize instead, a=
nd
>> > >> the devices behind it get no interrupt.
>> > >>=20
>> > >> The IMSIC is the IPI device of the ratified AIA specification; the
>> > >> ACLINT SSWI specification was never ratified [2].
>> > >>=20
>> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
>> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and=
 the
>> > >> MSWI enabled OpenSBI reports [4]:
>> > >>=20
>> > >>   Platform IPI Device         : aia-imsic
>> > >>=20
>> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the =
IPI
>> > >> device in both modes. The MTIMER node is not changed.
>> > >
>> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT =
fixup by
>> > > marking it as reserved?
>> >=20
>> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, =
users
>> > may provide a separate FDT for the kernel rather than reuse the one pa=
ssed
>> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FD=
T.
>>=20
>> When this DT is passed to OpenSBI, what action should OpenSBI take?
>> Should it simply ignore the "reserved" ?

Yes, the current OpenSBI code simply skips it. OpenSBI only probes a
node if status is missing or set to "okay" or "ok". And I checked the
code, there is currently no fixup logic for ACLINT IPI devices.

>
> My point is that OpenSBI should be the one to decide this, as whether it =
is
> accessible to S-mode can only be determined by OpenSBI at runtime.

On K3, the IPI functionality provided by MSWI and SSWI is duplicated by
the IMSIC. And as Guodong mentioned [1], when IMSICs are present, AIA
uses the IMSIC for IPIs and makes the traditional software interrupt
mechanism optional for compatibility. So I personally think it is okay
to simply mark MSWI and SSWI as reserved.

[1] https://lore.kernel.org/linux-riscv/dae3d6cf369264b2aff9defe3089cb0b.gu=
odong.xu@oss.qualcomm.com/

Best regards,
Junhui Liu

>
>>=20
>> Thanks,
>> Han
>>=20
>> >=20
>> > Best regards,
>> > Junhui Liu
>> >=20
>> > >
>> > >>=20
>> > >> Suggested-by: Yixun Lan <dlan@kernel.org>
>> > >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e1=
4@pigmoral.tech [1]
>> > >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZ=
Qbc5sLpwwFOXd5cg@mail.gmail.com [2]
>> > >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.d=
e [3]
>> > >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral=
.tech [4]
>> > >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
>> > >> ---
>> > >> Anup gave the same advice on Inochi's RFC for a priority among the =
IPI
>> > >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
>> > >>=20
>> > >> The MSWI part is not tested on my boards: they run the vendor firmw=
are,
>> > >> which has its own device tree. It relies on Junhui's test [4].
>> > >>=20
>> > >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5y=
DqLpLMdFFq2-KA@mail.gmail.com
>> > >> ---
>> > >> Changes in v2:
>> > >> - Drop the RFC tag.
>> > >> - Use status =3D "reserved" and add a comment (Yixun).
>> > >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
>> > >> - Commit message: updated to state that the node order decides whic=
h
>> > >>   device provides the IPIs. In v1 I mentioned an access fault with
>> > >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware a=
nd
>> > >>   is gone since v4.0.7 (Junhui).
>> > >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable=
-v1-1-a852d915128f@oss.qualcomm.com
>> > >> ---
>> > >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>> > >>  1 file changed, 4 insertions(+)
>> > >>=20
>> > >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot=
/dts/spacemit/k3.dtsi
>> > >> index e89d2cc5ca8cc..93e10c15a6cba 100644
>> > >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
>> > >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
>> > >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>> > >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>> > >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>> > >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
>> > >> +			/* Not used: the M-mode IMSIC provides the IPIs */
>> > >> +			status =3D "reserved";
>> > >>  		};
>> > >> =20
>> > >>  		aclint_mtimer: timer@f1814000 {
>> > >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>> > >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>> > >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>> > >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
>> > >> +			/* Not used: the IMSIC provides the IPIs */
>> > >> +			status =3D "reserved";
>> > >>  		};
>> > >>  	};
>> > >>  };
>> > >>=20
>> > >> ---
>> > >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
>> > >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
>> > >>=20
>> > >> Best regards,
>> > >> -- =20
>> > >> Guodong Xu <guodong.xu@oss.qualcomm.com>
>> > >>=20
>> > >>=20
>> > >> _______________________________________________
>> > >> linux-riscv mailing list
>> > >> linux-riscv@lists.infradead.org
>> > >> http://lists.infradead.org/mailman/listinfo/linux-riscv
>> > >>=20
>> > >
>> > > Sent using hkml (https://github.com/sjp38/hackermail)
>> >=20
>> >=20
>> > _______________________________________________
>> > linux-riscv mailing list
>> > linux-riscv@lists.infradead.org
>> > http://lists.infradead.org/mailman/listinfo/linux-riscv
>> >=20
>>=20
>> Sent using hkml (https://github.com/sjp38/hackermail)
>>=20
>
> Sent using hkml (https://github.com/sjp38/hackermail)

