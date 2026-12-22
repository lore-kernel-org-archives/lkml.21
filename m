Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929545;
	b=QYcJ3hovCRSMAP/rJWbIELybnxcx7pSX6mwbUwO6vVv1THkVUGp1wEz/WELYNx0yAF/L
	 JE8PkD6kpKU1kq6uLLIz1do5wzHQfAcNgOTKECHheMcsSW0TYpdFWAQ9VxnPM2j1pHFx6
	 S04yoZ9GMYDAud/etNxGPBvtvuc0jYl+TeNYQmvmo2R4ANw21LT+FpQK/tHh5IUdUc9O5
	 V0BmdUDnw/p8bYCKwdanOPG0Mhw5U2fghYPv0YAth4stEFBk7Zv/f5+9+yl95YxUOodsW
	 qkHHA3Lz+QBMN9mU/IMI3HdslhsHsFW2R+wM2eFfxoyRTosmx4bOVr/sDhtecRcpgrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929545;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-ZohoMailClient;
	bh=x+yvyhT8eIrZ7RwsqZ7ll7ZCLZsY8Q9MvAAnIFPp6p4=;
	b=K7oP3FzSgNT3H5+6OngMQxe6PzhYAytG7dIUJTiJlUPjFAOjU0XGjDUUOJXE8IFqePvX
	 9RPFLMiB0X1BLFftWK91caYIiKAqLwPIhJsBDNJkXWOEXrmEsubD03+O3PGnuX+kB+gIp
	 qGgG4zmBhBqIhVidcGpjmd1HxQDvHu1nt7m2i3QNRvFOJLwqZzjRpooPWMSwu44ADPdu2
	 yjHYzbT9JGmAFJntUOoOFXSz8kTwpwa8tymP5bPoCWzFsKbHtvqTDNcFhLsAhatb4BVt6
	 uzc4JMoTgd8sIf68mZjiP2ABoz/G7dbk2xXDGTRH0yqcuMgv6qhjBM7CKSp71FT6JJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pigmoral.tech;
	spf=pass smtp.mailfrom=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=YL6s9Wdv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3A4606A333;
	Tue, 22 Dec 2026 08:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=YL6s9Wdv
ARC-Seal: i=1; a=rsa-sha256; t=1797929515; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZyCpotvC7Ld2F408dj2Yhqu/ViAa+pP+8AV98DKxrb7BmuGYBzUrE0e9OtPmA+uQ2CVkRVKaXT62Z4B3TO1z1cR7es+rCIR1DQM2g1VJK5Lk/UXPrRSZ6ihZLUYby+xKwSKtyX4f+AXe/y/kRoA4X2peWIEfjivclR8K4QKzah4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797929515; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=x+yvyhT8eIrZ7RwsqZ7ll7ZCLZsY8Q9MvAAnIFPp6p4=; 
	b=GNxMz/CbiYsM8K6K0MvQeb68U3jvJ7d6qpqJZrTAnptjw77ZzMYnVlJZ0XAl4MG5ouzuANSXnInfqk4tjhgAe7nbZGVrBxbnFRm5trl7+p7BFPVIeOkOXcjKcEtg+cCZOvjb7UpVZW7dab9ga/43ecDNuBQ0QCtoIXrhWEXEVv4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=YL6s9WdvOLYV2dyVZQIDvPOVvKNQpTgrOH21m0Aj0cxFsosCZ50SVxrgx9TauJrdvMnOMwq6L56VfcBJhYSzQADoCfkd4kmtSWnu/5MVuK9atab87NaUaw0jxN6UWsGA0UAgU5BhwGxnfonHabvCaGNVc7JrXcGfDmVwZTSCtBs=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=x+yvyhT8eIrZ7RwsqZ7ll7ZCLZsY8Q9MvAAnIFPp6p4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797929513838370.46363781947775;
	Tue, 22 Dec 2026 00:51:53 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:51:46 +0800
Message-Id: <DNR4TGXE1NZ7.WR72U65FO9I4@pigmoral.tech>
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Han Gao" <rabenda.cn@gmail.com>, "Guodong Xu"
 <guodong.xu@oss.qualcomm.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Junhui Liu" <junhui.liu@pigmoral.tech>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley"
 <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, "Alexandre Ghiti" <alex@ghiti.fr>,
 "Anup Patel" <anup@brainfault.org>, "Inochi Amaoto" <inochiama@gmail.com>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "Guodong Xu"
 <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
X-Mailer: aerc 0.22.0
References: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com> <20261221150835.1678794-1-rabenda.cn@gmail.com>
In-Reply-To: <20261221150835.1678794-1-rabenda.cn@gmail.com>
X-ZohoMailClient: External

Hi Han,

On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.co=
m> wrote:
>
>> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
>> the ACLINT SSWI or MSWI [1].
>>=20
>> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
>> Today that is the IMSIC, and with the SSWI driver built in
>> (CONFIG_ACLINT_SSWI=3Dy) the SSWI probe fails on each boot:
>>=20
>> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPI=
s using interrupt 1
>> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
>> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller=
@f181c000 ((____ptrval____)), parent (____ptrval____)
>>=20
>> With the two nodes swapped the IMSIC fails to initialize instead, and
>> the devices behind it get no interrupt.
>>=20
>> The IMSIC is the IPI device of the ratified AIA specification; the
>> ACLINT SSWI specification was never ratified [2].
>>=20
>> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
>> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
>> MSWI enabled OpenSBI reports [4]:
>>=20
>>   Platform IPI Device         : aia-imsic
>>=20
>> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
>> device in both modes. The MTIMER node is not changed.
>
> Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup=
 by
> marking it as reserved?

I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
may provide a separate FDT for the kernel rather than reuse the one passed
by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.

Best regards,
Junhui Liu

>
>>=20
>> Suggested-by: Yixun Lan <dlan@kernel.org>
>> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pig=
moral.tech [1]
>> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5s=
LpwwFOXd5cg@mail.gmail.com [2]
>> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
>> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech=
 [4]
>> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
>> ---
>> Anup gave the same advice on Inochi's RFC for a priority among the IPI
>> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
>>=20
>> The MSWI part is not tested on my boards: they run the vendor firmware,
>> which has its own device tree. It relies on Junhui's test [4].
>>=20
>> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpL=
MdFFq2-KA@mail.gmail.com
>> ---
>> Changes in v2:
>> - Drop the RFC tag.
>> - Use status =3D "reserved" and add a comment (Yixun).
>> - Mark aclint_mswi as reserved too (Yixun, Junhui).
>> - Commit message: updated to state that the node order decides which
>>   device provides the IPIs. In v1 I mentioned an access fault with
>>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>>   is gone since v4.0.7 (Junhui).
>> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1=
-a852d915128f@oss.qualcomm.com
>> ---
>>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>>  1 file changed, 4 insertions(+)
>>=20
>> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/=
spacemit/k3.dtsi
>> index e89d2cc5ca8cc..93e10c15a6cba 100644
>> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
>> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
>> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
>> +			/* Not used: the M-mode IMSIC provides the IPIs */
>> +			status =3D "reserved";
>>  		};
>> =20
>>  		aclint_mtimer: timer@f1814000 {
>> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
>> +			/* Not used: the IMSIC provides the IPIs */
>> +			status =3D "reserved";
>>  		};
>>  	};
>>  };
>>=20
>> ---
>> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
>> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
>>=20
>> Best regards,
>> -- =20
>> Guodong Xu <guodong.xu@oss.qualcomm.com>
>>=20
>>=20
>> _______________________________________________
>> linux-riscv mailing list
>> linux-riscv@lists.infradead.org
>> http://lists.infradead.org/mailman/listinfo/linux-riscv
>>=20
>
> Sent using hkml (https://github.com/sjp38/hackermail)

