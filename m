Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928470;
	b=LIzUlg5fi5F2uv836AEnBmoJbe1Ub/rjvB2m5O+nYXZjNu/fkCsWz/B+8qf27AWLfPs6
	 XqsijEbqDi2zJjlrnh9h4rkzLcZs7zfd7eRwkT5owlZD99wYPKvZwzJJr4NQqGSM2dYzr
	 g/CKS9ssRsb/Uw5WJqzarGkLJ34/tJfukKyVojgFcHKVbj6XVR6B7ertfG0YjKnStvA8o
	 HHHqSg+pcz4SbWNW+shCjJu2JVbpoURB3y+gRHj5gMxPGTVuKAs7A8+CXrC30fhH2Uw7m
	 wefpi7DwtYTYQdtNE+vt5MhQ0LDlDbi3yO3rPvYCVfs89yBy5RCgBYZxxiw2R6yIf3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928470;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ZohoMailClient;
	bh=lGIbXbJe1pg4xm3QtAGGVbuAp9I2vCd4fB6QPxxoGd8=;
	b=0lYoOrVGSGRNU2IItpY1sQMiZMIZ9HD/c15TtcFa7+hrVx8u0YJJOcH5VoJLeTSxabDI
	 EI0ijD6miD76jYTaOUV4MH3O8QFgm+W8w5+v1f0HopZwBJa1cvJErhAWd2NwPibJVV3vC
	 kvEECK7Ni8Rjf2JCxHsYwPRDckGnApctQ12FNmz0F0PjMrKdzS4oxs8LTOUvRCJrH4btC
	 POgxGuBOfs2sjPNinLAsDLIvtqST8RkRREAlvM6PJw0/TYWRMs8aDdNNT9O4gfb3u1w+/
	 bNHpFhaAmpPgW+jEUAABHeYCH5VSEqduQkKt/472+pTAdbsQxl2Var9WSfJPAisVung==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pigmoral.tech;
	spf=pass smtp.mailfrom=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=i2pE3gvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37101606A333;
	Tue, 22 Dec 2026 08:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37101606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=i2pE3gvj
ARC-Seal: i=1; a=rsa-sha256; t=1797928436; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=gipsuux21T8BYcx9gjp6KiWI6TGywp9Ta/SNheU1QK9tqv2S5Ioas5d0DCjob13D3tK0CtQDVIQHbARo9tFM6YWrqh+VURt1YD8d6EfbHOuJpesVk8ZtFrGLa2sP1jIyA/mXGIuYBCMENyALF1GpEz6GVNK3aiRrCvc3G1OpWIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797928436; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lGIbXbJe1pg4xm3QtAGGVbuAp9I2vCd4fB6QPxxoGd8=; 
	b=i5aoNoi/cY2RLDGjSH1j3hNew0INsYJ15LXExEkeayaE55P+RAsCPOUH4OZOULsccQD3hugbuL47LPAx5JvoeGxCimLA5R2Sv9db2YkxCiABXgbOlo1Q+RRQinq6PoK5+Q3PDC01/g/MmiXcH/E8QZD4eid5MZbIQJwKa0teo+I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=i2pE3gvjjcx11U23AdGGdKg6wLK02OJYhQu8TWCkv+h+VKbk9nv9+GQMPfnBdw293GE074gVQ9mnL+qsIQgo302qiO0MFr7iFCwF5Qc4l/DLEPP3eY+4VrPyQVPFv/qKrJUImFGC50SNT4/xquOiODO0/zSCTAcFdAepIdcZTKk=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=lGIbXbJe1pg4xm3QtAGGVbuAp9I2vCd4fB6QPxxoGd8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797928434375893.4120337769833;
	Tue, 22 Dec 2026 00:33:54 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:33:46 +0800
Message-Id: <DNR4FOVSINRC.29R7J004SAWKG@pigmoral.tech>
Cc: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "Alexandre Ghiti"
 <alex@ghiti.fr>, "Anup Patel" <anup@brainfault.org>, "Inochi Amaoto"
 <inochiama@gmail.com>, <devicetree@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, "Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Guodong Xu" <guodong.xu@oss.qualcomm.com>, "Yixun Lan"
 <dlan@kernel.org>, "Junhui Liu" <junhui.liu@pigmoral.tech>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>
X-Mailer: aerc 0.22.0
References: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
In-Reply-To: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
X-ZohoMailClient: External

Hi Guodong,

On Sun Dec 20, 2026 at 8:22 PM CST, Guodong Xu wrote:
> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> the ACLINT SSWI or MSWI [1].
>
> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> Today that is the IMSIC, and with the SSWI driver built in
> (CONFIG_ACLINT_SSWI=3Dy) the SSWI probe fails on each boot:
>
> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs=
 using interrupt 1
> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@=
f181c000 ((____ptrval____)), parent (____ptrval____)
>
> With the two nodes swapped the IMSIC fails to initialize instead, and
> the devices behind it get no interrupt.
>
> The IMSIC is the IPI device of the ratified AIA specification; the
> ACLINT SSWI specification was never ratified [2].
>
> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> MSWI enabled OpenSBI reports [4]:
>
>   Platform IPI Device         : aia-imsic
>
> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> device in both modes. The MTIMER node is not changed.
>
> Suggested-by: Yixun Lan <dlan@kernel.org>
> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigm=
oral.tech [1]
> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sL=
pwwFOXd5cg@mail.gmail.com [2]
> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech =
[4]
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Tested on the SpacemiT K3 Pico-ITX with mainline U-Boot and OpenSBI.

OpenSBI uses the M-mode IMSIC as its IPI device:

  Platform IPI Device         : aia-imsic

Without irqchip.riscv_imsic_noipi on the kernel command line, Linux
uses the S-mode IMSIC for IPIs:

  [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs=
 using interrupt 1

With irqchip.riscv_imsic_noipi, Linux sends IPIs through OpenSBI,
which uses the M-mode IMSIC:

  [    0.000000] riscv: providing IPIs using SBI IPI extension

Tested-by: Junhui Liu <junhui.liu@pigmoral.tech>
Reviewed-by: Junhui Liu <junhui.liu@pigmoral.tech>

> ---
> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
>
> The MSWI part is not tested on my boards: they run the vendor firmware,
> which has its own device tree. It relies on Junhui's test [4].
>
> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLM=
dFFq2-KA@mail.gmail.com
> ---
> Changes in v2:
> - Drop the RFC tag.
> - Use status =3D "reserved" and add a comment (Yixun).
> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> - Commit message: updated to state that the node order decides which
>   device provides the IPIs. In v1 I mentioned an access fault with
>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>   is gone since v4.0.7 (Junhui).
> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-=
a852d915128f@oss.qualcomm.com
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index e89d2cc5ca8cc..93e10c15a6cba 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> +			/* Not used: the M-mode IMSIC provides the IPIs */
> +			status =3D "reserved";
>  		};
> =20
>  		aclint_mtimer: timer@f1814000 {
> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> +			/* Not used: the IMSIC provides the IPIs */
> +			status =3D "reserved";
>  		};
>  	};
>  };
>
> ---
> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
>
> Best regards,
> -- =20
> Guodong Xu <guodong.xu@oss.qualcomm.com>

--=20
Best regards,
Junhui Liu

