Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650713;
	b=YH7OXsvcbo1QyVxffD5zN9YsmUu3rUJBYs0tHdh156zWRBs3WhfKKNtOBQhXLU5kVual
	 Tfxd2rY/cW5hSFrwxvsqMSANXIc8cYEXH9MeNn0OVum97UcyUg5e6ZFtTwZbdXwiS6IUT
	 F2mXA5iZhEp8LOix6sCbQpouASG+MmDBYR1V298or5pKrqj/xUJ3/MjIU3rtqNyOwcD5w
	 fZ/5dxdSkEALDxWUtQ8+mrs+G8FZACs6mNWit2XpfTyFzaAAWBo1PJLng5Z+bcoemtKAo
	 4nztPUh35zk06cibTHcJPvGc3eHfGmvQEEES6x4jdp4Efi03dPOU2AZNJKroJttdGmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
	b=3TFHU2mJutyjcrIkQjMwIMsaKEid1k07FP8dmg4h4oMn08wdrquIXxz4d9wxab0UoelG
	 sOwVN4FRtm+LMwjbO1ZBpkRIKLJJbb4tM/ZopbymQqFMmtjYavJbtnWNpBTB9KCMXwTwC
	 vV+XKVjrrWvr5+IWt2icP9UXkQYUZijUfRNvZja+UtQeZ/kGqMPQ8YnoPIkNAd8VGqx6N
	 gZ7KG8WHOvL9ZLGGDaBL3gsgXfGZHLPWk89JFrKaj6Aa7uTtJWWm+ZEyolViCyofayXGd
	 tI7mBDMnRdMnTg68sTLg+UXI2XT6hUAXIFArubZWqHeqWolqPVM0ri3sOSARj1g02zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19742606A6AE
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19742606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sr0dCbIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=he0epKpT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxdwK1751395
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=; b=Sr0dCbInDOn9NBS2
	VL7wxghg6nr37T5vTYPwocTuSxzFsyRhF1Mu0WmaHMK53gGC/m15iNUpgcfVj6vN
	hCgEQeuuRpkTMXLUd/C2o/r7UqXn7HGn6klRmLOpIxPbQcq+4zQP+9tHpfUQnbtP
	l+aZsI2nzpEYO0xCpJyDQiM8kWrU0IZKGfQ4Q0tBp/oinAsEtrUgZa4BDhlDB0zi
	yVEYwuopLwLouIXxjsf2Bl3AvuadFe9msP14r4OYjnwAL0D0PXV9dAEcN0+69p9w
	0AL7IlB8OwqFS2ArtaEsF7DrT21BAcCAzp4EREZptVIDTzUAzqJt49HAU/CPoFNf
	Ha5bDQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vr493-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:38:32 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd642509so88549446d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650711; cv=none;
        d=google.com; s=arc-20260327;
        b=d5G/U+jldOWnzPFfAIKog0RbiObURHvSodK71sJpEoojb83LOZwx8rW3h3lBkk+Qwe
         +vmnwHlM9oOUFqFcSiIOy7z1Nu6wsPPHz1zciJbuQZQ2WxWcZsgpdjP7CtG0On3QMGNR
         x7/1AYSuUhU/879vfH4VywnzkaCicS8IOVIoHg/pZ5vfEIf9jF9I5hRbBoHDbR7inSHG
         9t7yd/ttGPa1IK3jwNziJ95/ONwgZNCiPpTaFk8wAE32UkBlCVhSl+2efpFOTdK94dyJ
         UqZPx8nISJAzUm2Tm2t1inq4lsUIi644y9Xsdp5krf1x9hNNL/fIDoyEntSR1O1Smvi3
         SBCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        fh=wd1HxBFt38Yztn+Z8UUkKrTdkyqNe05K1/WrQVX0CTg=;
        b=fY7hdnePYK45YkfGyPEkopg5MSKr0wh3sct0hoAY9hjhgRYPmxd2OTMsGVvkxI3sJZ
         EBUUash1otB6OsBO1+rfBuL8KRRBEKupBUgt986iCPlAgtcYCYyVxkR0gqaLUml+ezuZ
         L7Lv3PD5kHLSSJJqoaBqWGLjv9AOof2lr2ynuPA4HmM6gk+w+z+L+RJU5rfzTsIt1Ty1
         9vrOqkjHxj7HG4DrL1l91g0HQKGdqVaeKPHZhe6YuQJ0xRlNh2P7RHiL4aIHL2ZhGAQa
         bzBx4rvT1W30dr4E4JcxdmVt6AURj/hxEMNuyT4bNvaRbnwVRi71w0lcfPFIJ1ezcsRw
         qvOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650711; x=1797255511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=he0epKpTl257Faj3Fjny8T5+/zx2vAGavSqpPddtKrCjiCsp8uMvDBGKShCUPDUWQp
         M4V5OVbIYOpxueU8r5UV8xdBkzDZJpcI+Epij0zaRoI+/fbdkhftC7L5FT5E+H0Au6bY
         G7DpSnbalGF1sEs5hr+JafEYx3Rwz+638qEnhB2Z+I98+hCqsGMclwKOuf03Osv20Bgr
         +GZXOoAzHNi3uxP/Y8yY6EKKAHoI9Ka2997kSTmAduAp5RKAExtUAfyTTZI+O5OSU23+
         dg+Ia/Tz1vJVrjTfTcd9ktn4OJ6ECHFGWrxXoyxtdlmNEDeDh91SKlsB29zj3H6tPlUg
         gXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650711; x=1797255511;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZR1zLP9qPkN7IwRUonj6K6QKYDpOf7QCWT2tnjK9mo=;
        b=PGWJCOe3yeMsXB910uZZqJK/EhgflVoZKWr+CGWp8KdSv66H8DhKm/b/numdCb/0uw
         8pDHyTHuDrTBkH6JSLPCz3QLkn8NDYqg4AajtlDtnAAibC1iqoN0Yl6RWymaov3NPnaH
         ALJQS9yQtUa39DIrLY/GzQqdzq5dJk/Ebpa9PCP/5/3GgkwApge5ptwj/jxkL41B/yG4
         FhkwTzI1Bhvn8eW9qgvf854UFK4e3Jsm5CDz227bBUX5lKMIW4jn3zQ7nBdwKD+Vd9dl
         3MiMHUteHIJ2+IFGlL1nsh6heshHap/TSTZxES6eSXb8eXdKytbFX5hemf8Y3jfhSjb4
         Oc6Q==
X-Forwarded-Encrypted: i=1; AL+hErF+dq9cJHQixNdkPxWrihnPFZUwHIgw3z6Sn2pD5Wb2NCNSbmV3j1iM8ZGsSFb+xj6Y4VsBViG2jTuNZcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O42hj8FAaAvcrsMgDBn6T56MVN9cOZS/w8Izgf2zvuysH1/Ja
	fwiracd6YrWhyRFfMl812asYPLlSAh2w+7wNH6jTuyM65CkjjXGOtmNzIvuFJB+qo+mQI85a/+J
	OBGJSfiEg4rr6EAiaS7XbuLBsmZaAqcjPyS2WUnPPWhxVbmI2oxGT4sSkyKwi+o0ldVqVcwgGm3
	+cKO5CWnSy75S2jqP1caQlN9XRSvwESQXGbyxW5RQ6iA==
X-Gm-Gg: AZFdTZdjnO6Rw0+CL90fR/R5w9v1Z6CE3xOHx3etaz4fFtmPUU2jF0bh0luaeT9VjxO
	f5Gw7tHmrBr2xdzKTO7kxfnf7w1N7L7sc1VyjP+ISW2baqa6gUL/gPlKeOPoHcWJ723q2KqMfJy
	sKZ8Rvo71t+eM/ycQ2rMmtXcrDNZqopZ8q/MF/75inJVyP9+gVW7NjKVA1YD1XZuAZxG7gEp4qB
	e14X0AtzgWrms+r6QQFYUqgnBgJK6W8Vrnv5SPPwQ4cwvszmWynOoVTIk+MP6Bog4DU9ZZzMN/n
	WqNdBrQnRTsW8rr/LWmRfjPxiBGj
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id af79cd13be357-94a826b6f25mr1538681085a.4.1796650711182;
        Mon, 07 Dec 2026 05:38:31 -0800 (PST)
X-Received: by 2002:a05:620a:462c:b0:93f:5519:5e87 with SMTP id
 af79cd13be357-94a826b6f25mr1538675285a.4.1796650710372; Mon, 07 Dec 2026
 05:38:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com> <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:14:22 +0100
X-Gm-Features: Aa3M54qrOR_accVIeeVABygC93AGtsOH815XdWXWlkTZiLrYl3xv2pQNww1Npvk
Message-ID: <CAFEp6-3mJ3ROKdg+oTzu3sdhdH4MGJqTDs2kJUufV7sQgVXcZA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16b6d8 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=zOaafFyWSaVUKtswz9wA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX41jKWR7B8GM5
 mV0ON1yH+F8PCmo46DzvowhOVGCaVekGVUl1dOeBRpjY4e+89dZirHfQc2EGXxu3q2VUbWAGWUJ
 VHEuobQ35gCUC9OwaqedYW4ZeSR9qCzwvxv345/ih6+tpM0lXPWs9wMSl+HsAFzg42RTmybAgKl
 uKcFydgI+VelsizgKHYtrZQOL6e35Yt6FR6TFXBOcIPCKRbACHtPuX5bils8WrfqOEBRAqqq4dO
 0Akg4LufJPp1UC0Qq0Q/rSUF6HEQJ6XWd/HXfUrWL+rFJ+sK8HZ80s4oCX7d2Cjj5uCFrJb+Iy8
 b0n4wJeFZZgBRsHLA2xc2aHFf0DYxkJYK0OSOwwh02Gh8SEzh3GybByHrefNk3NNzqrBv2z0Ifu
 yyrdzt+VbVaJxO/tPPQ+J7WKdgNr6TbzLFIMqLjYcob95APaKzkLrEbor9jWINjQIeAUGOIMlKX
 BBjfPpjM7/fSArQjGcw==
X-Proofpoint-GUID: FnwqNbzENBVXk8QmDewAZmHymc0tmxDJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXyAPeZjLJZVWM
 ZFt8uzpqLUmALlrBQEEcQDkQ6iyUSJ1gBfTzX1SeOI/vER/2NIKSZ49TlZMa3NDV51sA84mDRr9
 mOnGpogDJfw4OdXTWTgXcIQOzhYvHtY=
X-Proofpoint-ORIG-GUID: FnwqNbzENBVXk8QmDewAZmHymc0tmxDJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070044

On Mon, Dec 7, 2026 at 2:18=E2=80=AFPM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..56011c3429d6 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>                         #interrupt-cells =3D <2>;
>                         gpio-ranges =3D <&tlmm 0 0 191>;
>                         wakeup-parent =3D <&pdc>;
> +
> +                       cci0_0_default: cci0-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci0_0_sleep: cci0-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci0_1_default: cci0-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci0_1_sleep: cci0-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_0_default: cci1-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci1_0_sleep: cci1-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_1_default: cci1-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-disable;
> +                       };
> +
> +                       cci1_1_sleep: cci1-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
>                 };
>
>                 remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac4a000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4a000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci0_0_default &cci0_1_default>;
> +                       pinctrl-1 =3D <&cci0_0_sleep &cci0_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac4b000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4b000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci1_0_default &cci1_1_default>;
> +                       pinctrl-1 =3D <&cci1_0_sleep &cci1_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ad00000 {
>                         compatible =3D "qcom,sc8180x-camcc";
>                         reg =3D <0 0x0ad00000 0 0x20000>;
>
> --
> 2.56.1
>
>
