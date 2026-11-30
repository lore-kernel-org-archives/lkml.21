Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018761;
	b=MSOEtxbytAnvouis3/qkBl8OpOFbN16NmaMKSuEo9Eqpg0A2jSySp9I4edVBylC1RkGh
	 icVB6N3xObtNCINkj46WuGJLoJV3rp/4xQXEILgAyux/hGY+JTOb2NBwaZj5cbVRm9nRs
	 +C5tOUVmKC4u4SfTHWTktDqWIhPc3qiSsiBLOP2a+tMEPDXCA7AEaeEpXsfd2pJSLaNDZ
	 /D+3TVIp144qkhVc5e6OFya5TWRIZgUGNFLYDD/NzETNyExCUXo18+jI/azvYVYTNxiWJ
	 gx1iNOD/c3/Bku55oRH7cjc7ZQ8rFAvKrmEgk7SUaufqQtSp5dpP3n5EiI76lrcUBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018761;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:References:
	 In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=4jc3OoHz+CsVhamvKDzSd63as3I/Jyo0/N9sKzpFQAU=;
	b=HL3e5NJ9s27Aiy5+CJiSUvv+YKMRary+zNfkgHdacPPDQa6S8uGOD1roghI/Ixp5hWy0
	 NTHsWqqvDFj3+m+fdjJUwcTdOOQRQxdWhi8qcQXkeUu/7Zqze3IKi55DRhJvNzB+y/hSI
	 U61xGJDVzM2vntjp57OthCbuiFwwU4A/w3dqQS5GJ/0b9Qrqn2Aob15jjTPtlODuYIhNQ
	 zWnM86cSu+B6rXTpxOkfq77eCNUiVmdHExmitgXB7sB8iQhDh68305uvHQfcHuimV5NGB
	 RRiOYoPvM+O7MYDrly4qX9uZmpcYnsPf6QxTxmDj+1XYMkquK7JFp1RjHwKnp97Cpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=H0uZiOBM;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7F5606A31C;
	Mon, 30 Nov 2026 06:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7F5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=H0uZiOBM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796018706;
	bh=4jc3OoHz+CsVhamvKDzSd63as3I/Jyo0/N9sKzpFQAU=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=H0uZiOBMBagoUZdlSIcH0Gl1a6t+PoggJjpIe2eUb0tVb3pn4d+9sAOGPuQUNx6rl
	 TSAAJMOZj9/R8nG9b6DaZw3CDu4w8pZAof5POojV8EC915K2bc/bBI//E7tzAEcGhm
	 ZLennjadyXh/OSpbw53Zyu+KWSDklx3uXDrLGJIw=
X-QQ-mid: zesmtpsz3t1796018700t82e2fa66
X-QQ-Originating-IP: VztNI4h4M2AHkhRgITbvUH1i/t4cn2vNHJkxIw84iIA=
Received: from = ( [183.48.246.22])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 14:04:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12721602448604901668
EX-QQ-RecipientCnt: 18
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 06:04:56 +0000
Message-Id: <DN8BHR16OEU4.3TLDZCMWW7W6O@linux.spacemit.com>
Subject: Re: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and
 temperature trim cells
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Jiayu Du" <duge1256@gmail.com>, <srini@kernel.org>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <dlan@kernel.org>, <troy.mitchell@linux.spacemit.com>, <me@ziyao.cc>,
 <aurelien@aurel32.net>, <pjw@kernel.org>, <palmer@dabbelt.com>,
 <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <p.zabel@pengutronix.de>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0-reader-ipc4
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-4-duge1256@gmail.com>
In-Reply-To: <20261129144250.3212056-4-duge1256@gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OCeVnjjBDJK9KeIs08EZHWG5K1nwmsxKeM8+h/pzyy5vw2zq0H3Evr3w
	+1Zpbll3PMXnVbznPCZyXIg40bl8SXaxuA8AFTqepjcVFPWsxgTapMCJ+beGo9R7fMvTE59
	x6XGeJYylwOiuuF6wEsOovNx/NvRnycplddMrt+sOydCmrYfNVCa88x7W9QExQpTLCMRz2H
	7v5l+txcbXh+py8H3RS6Iol7WSRlQZBeDW7y7mgks6Q7G1IUykGsqTa9j0PgRaBffvGqdV6
	T7YiDGEqqNIVx3M2njbOFo9FSv0A+RRUV32L4Agd0s0advSEq6haQ4L1QQTX3FvnSlkB8wd
	yMme7csM7Jv+1PIjBtfAT6fLHNto15rZHXnbCdTJTrRvqzjcH2UxndqS9Bn1R41ABXPpHzK
	+hSa+BJL19OTVPO7Tfv2LCzz+zgpvLMF7wdm9VDqQkHB1InqreX/MqeRZGa4g+GTajgou3y
	33HlQxGEy8zyu6PS1jCIf1dH32kFb3eDuPK9J5hSXEybxIwcearQXhBE5HZQUUqcCFhY0KW
	+xtEQt2nfCV3aIlYiI1X6YG0KI9hd0cvQKOO452OhppPELGVlvoYnbtu+UuZKydTTsIuwcj
	iSPsdi9TbHnSak8NQO59KpbtI2tFlbIAdxZbKisLorfJO/6NPUMrK6xpuzZJrqFt/0SE20g
	/8AaF/TsmsJc0JqHn5U6AeMooaQOPAVHapShjr2JB3hBQES8Har4nFJWkN5xABVKsen/xZ2
	6RJy0GtzLedxqNx2eX/8+ZsTBZt2Yoxyh6VZ70yv/TW7T9+tLZ/z36ph2BNeVuNNotvyb+S
	tNRQkC5igjKwv2XoM6HRyjzgz4zVafMKCREVsh521ByZ5v9yoTzyYULFr11e3Ucn7bwfRRR
	XqXklGYI31Tc7aqvG5KrTYyo2Fnc16AVkWh0CGhKAKoLhChyxdY2pjSxvO+ePz2pkHaw52E
	LHISnSOFMsobxSL+sCOiM6cj9DsNPqLMEOgG1dlHQFNPU8rlyuTw+4jETJ8QlyYlA6KjfRi
	rCZNrS6k0JQlymXeGvXCyvTY6jmz4btyUHkmu0aMZeysWGwOnGy+iqpnpYGIE7wTnsEs4Hj
	OELRQ205YOTXEbpFxdGCp0p7z5B1yTipCmCO2LN97lTNwrWvUycQTMl0C+xhDBDVA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

--39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> Add the K3 eFuse controller and NVMEM cells for the temperature
> calibration data in bank 0 and bank 7.
>
> Signed-off-by: Jiayu Du <duge1256@gmail.com>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index e89d2cc5ca8c..af1a758788ff 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1439,6 +1439,29 @@ saplic: interrupt-controller@e0804000 {
> =20
>  		/* sec_i2c3: 0xf0614000, not available from Linux */
> =20
> +		efuse: efuse@f0702800 {
> +			compatible =3D "spacemit,k3-efuse";
> +			reg =3D <0x0 0xf0702800 0x0 0x400>;
> +			clocks =3D <&syscon_apmu CLK_APMU_AES_WTM>;
> +			resets =3D <&syscon_apmu RESET_APMU_AES_WTM>;
> +
> +			nvmem-layout {
> +				compatible =3D "fixed-layout";
> +				#address-cells =3D <1>;
> +				#size-cells =3D <1>;
> +
> +				soc_rtemp_trim1: temperature-trim@1c {
> +					reg =3D <0x1c 0x1>;
> +					bits =3D <0 8>;
> +				};
> +
> +				soc_rtemp_trim: temperature-trim@ea {
> +					reg =3D <0xea 0x2>;
> +					bits =3D <4 8>;
> +				};
> +			};
> +		};
LGTM. Thanks.

Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>


--=20
Troy Mitchell


--39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw0SCCEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+HswEA16XQOqb1IloD
/i3SI+8REz4pURncIeBWFjoKwiXkE7MA/2H4oS5ifvc/D2qIiFcgPQ2fCd+Sd8OR
/WLVISk7CMIA
=aPAQ
-----END PGP SIGNATURE-----

--39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b--
