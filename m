Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972369;
	b=Q01mz9S+iW2fVUCKUSIi3qv9eCelPoxQt79HtCsH/DvtZJ9q8FEdRa9jGr5fmc2DggzV
	 vyvrxWjD2W8UqQuNjhpRqPecVf16zU4eHtiEeOcgn7MIE9gZcFKdK8jlQE2VhkBLzIHUk
	 WuMJGxmDWAuukV7WnHqBHUgBuGRNedJy5w3o84H5W9oSeHyM/0F2B0EtlLYN7JaeyOavi
	 qkXlgbT3YyUocRnjRRcOdZv4QO3tqHE0v1RbsPxcNDAU2ep7NLzZPpChmgj/Cqcj08a9Y
	 c/xww1eTLFlgckltaNGr7TgFQmok+HpvE7rA3uJ47UpLz8ee72DqIAzpUT5n6gPFk0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
	b=N0TdLMAxXrhEUAy2Lx2M78dykAXHsZBhyjyUv8MVDDkvgGELfO9eaN0cJDr2j/4GL0zF
	 FdqmSf9XzGCGEt7avLGHspRxgTIniSEpubh3gb6BL2XV58dMbCLSDAr5It3R3EvZGr/S/
	 iu034uUpFdapI/dPJhFRjptQ/YT2zw9/ETVCZO0YUF1JSZLmYL6Iu4Em5vctWbM5yLmFm
	 5qkUCBr/uKDqtwmbIYuhyKWU6Q2BSI4jIznYWwWP+CscFzd8ckZCVI4WlM+mq8V4luY4w
	 xclXD7OBsY9LZ9II4RPgqIL0d2ZyfF15AsfcQ6JqMEHCBn4CXzeJtHfp9tqc4iWRCqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D44606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZv8E3512997
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=; b=RDwfF6cwllEHPv88
	I9GyvRZRN2Bf8UZBqibO4E0uZuPaLpHWpKrvYSGX9Y+XtWWfgttB3/EGTID0iQiC
	DDiweMiapv63RhuccJhbUSTAjapxyKTM/KO/os4ZyJpm8CyJPleYBDmbTQrJc+HH
	ndoKSDk/tjt4cvjy1KikCmo55PYgbdPXtr6DSOk+0hNGyNSKDMV0mZzWCs/knuir
	JkuxEtD2dE3azJs1RQXrYaoNPOGRyd/7aZPBoFnQ7IE82VXqsKkRvvRNSV4b9kun
	gU3l/0ZvLAgeJcMvNQFTXpc7uW8QpP92VnM+cFE9f1tmuZ94+VpOzAUEeerR5RMn
	e3pC6w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr309xr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso244611385a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797972367; cv=none;
        d=google.com; s=arc-20260327;
        b=GxhIBU7lhg+34r+RMTRANZEoCKT5BOW5OBY+h3P1xD1z6wHT5cWeVWuQKLroOBmiXI
         YN+D6KcQ34cRCi3ZvSEF8L7yKpx2mw4LHlgRHz6hRzVU1zExnMB4Zhv1BhQQcg/ahw01
         48LPw31NniQChnuwpzvmVy7vV3kn3unx0BoWbZjriBdLYb2ttjlbWDKFFHX0B4Ug2o78
         a2pKsIDnoj17/34HtkjZMmhcheANAL28df5BCZ6bGY52O8I2ddVykn4re4Y99dUthkfd
         45UcHktb1zx24rRZgH9srHtrlGvcQgwKgLGrxamuY8v1Cpb5c7/jigE1tZoPs+XYBrd1
         uaUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        fh=DOuAPx2fTIL3vTDdmFz6wFL7D/Ltwoz0On+bWD0yEqs=;
        b=YE2vHybOeeUsTX5z3lD3jZOdavEW217ocnDPFuY2GtP/6bZTarmzQyor2lkImG5woe
         HqeaOvnh4WjNEJJRZHrrharJf+OZ7U5Jee1kZxGxBadkIGW30tMnuYuSCdtY3gRxkLQB
         a9TH5o+1hHES07/7tfufP1Ay8KYWtMbQECHtBl0yzMnNDgHGEueVxj9hly06k+vXXxsr
         Es3tHW964Y7jFr+Tr9bH1RRLCgqW2oAsdxS9WyfilVjxWGHLygxsAGczh1z7feJnoPJX
         03o5SmA5bjWaKpEbEKtrjJtLKLX95eCJGS83Mn9iZ9QGd+5BKV16n0+wd/U60tslIgcl
         Gfyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797972367; x=1798577167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=hWa40BpavTg69rtkfW1Z2VH0lTQj8PhQuQQw0jY34t/Ugm/fRp5nlEFfOjgwa4N3nF
         VTdBDJBWRjMDXLoEuE6T99PIwDa/OLqR/LD02ftB0nWm0atoPKsZ2Z2MiZXkEmVUInIp
         fxTccNdqNCgj/Ww6G4Z3h+LWJGADy054/lJNyiZ+9nbfA/QOdACCicJCIpXjfSB0SegC
         hH1DPfuaxZzVdYuJm1N/PpXQIy61UA3XQY13gSh8KlpsPEN7jXmLVcXB9Vtlpkw+VwW7
         l94JfubWdfHJbL7Y2fY0pH2GJYichlBR5iXpxCw5E/pB38B1oACej8W8qnjeS/ZkMt9o
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972367; x=1798577167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=zVnXFnJeJpzU+ABzwBbkRjT5QCVpzFYG1WyPOXJNRODbTGWhPlZctcDSWwj4b0ueS2
         JPBk3w4CprkUTha2mnaBY6FoyKykc7dTI63rRIP59DmJHxwaTmZx75PKeXiQunr+UR8A
         UO+neG3wceoHePI+k/uFwkG3gGwTHzwqHY71IlbC+15uVuF0q5eT0waFGLc2x2jC+Jqc
         fLveajfEErmxlTinBIOMYQfALQGBcEQlKReRLZh+U2AhzqBfClUeRudy6EHDwiWJW9t/
         m445uPFPpq39CGoExYVO4cdjtFVut+wvE//qffcYdvIB58tGTm1Syc4ihFP0273AwDbm
         7pyQ==
X-Forwarded-Encrypted: i=1; AL+hErHkRnHNVDM3e259CFlf17nAmgMItvm/fXBNwbLabMjPny0Mgj8AG+DkZf8jbmT7D8l15paRPU0a73MkNfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjdRn7TrWTLOIQxFDp9RqNtJ8vFswdMDWsRJkG0IYoNJiItipi
	izC39LS2y2zWl3epsUSY5o1rD2t5ytewwlgCUYCF3jGbtxnw8OyLJdFHgwwKNiJiTImre40vYX6
	2+Elv6Htbsuic6HWup/uWSAxR5GtgvSG2Bhku4cxnWsF5K2mwdbb+rwwBnJUn9K4QFpsgBkVoRP
	T4+JTlYmBJuIb2MtRVh3Toev8D9asEwwPspr/MXYA6mw==
X-Gm-Gg: AZFdTZdAqfVWVJRg+n9MgmJYKtadd5iHmTDWQ0ust9lksAHV9lxKCbINrjwcWlIo02t
	dtmuTgO3xOwzBNayh3soIbeW8K5OCQyefmUcxMr1zs7gTNyKJIGvpZiSPJVHoO2aFwC8gbnxfw4
	PjIGejNwC8y8gq4F1dayISC+mEbJnGjvk4azLdLPPDHNGXC8LYyzJyZ9n9KNEPDIlhQryz98yu1
	RZ8UyktHTNH7rS53BDD4JZUbrgWj8PDFdelfTdhYI/0EWVCLZiNLjeaT3QnOSlOqFk6TD1R9emJ
	s5AxKT4NDD1p5h1xdY5YB5xHYdFGDFe5MCtuIgg=
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id af79cd13be357-9562b83dcaemr617201685a.38.1797972367353;
        Tue, 22 Dec 2026 12:46:07 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id
 af79cd13be357-9562b83dcaemr617195285a.38.1797972366805; Tue, 22 Dec 2026
 12:46:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4> <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
In-Reply-To: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:45:55 +0100
X-Gm-Features: Aa3M54ocHuAmFrWThBkc875eA1MVjbChwRfYTM1yRw28C4R2gQTo01pvSJ7IcIg
Message-ID: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table properties
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "Bryan O'Donoghue" <bod@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sMrX5gWqKSkP-46ePE7M72oRKSykZ2gS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX9nzN3yQ3TGnp
 uIFpgXdIzTND/2MKLjzCcnU+9KP3Va/WNTqMsPonQKEe94IqzVLs5GRUe+Kd++RX7olQahYTYZF
 kp95H4o7QuQG044pFAkoR9p/PzwztDc=
X-Proofpoint-GUID: sMrX5gWqKSkP-46ePE7M72oRKSykZ2gS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX3DTi1OU8G/1t
 wy4mCJOPuGHHJRXMFYT2vAS7wv+ynPvL3PvYt42oeH1GzcQrFf6wJMDrURo4njeyiEuVFfzh9TJ
 jUfgJ4Zx8C7krtE4bgXOeb7GdhOQml9jFOf2Goxc7rZy4Kp30I1HUdaGQy5iVtcJt2Nv4bxV1s8
 3aUp6xm76xLSEtpfSTD6LmOt1wP3nGbGZvXnBHEqPTb4ZNSjWAr5nuOuFiAOEW/i5AxL1t1L+iO
 r1RxawVGLVdqFSWHodFrNGe+ZMU1hwO4b+rf0N3/9A3E7kgiTQKR0BC+aC/q5QmWuSmNegPUG+N
 d/EvWcMMKfGtP3+BsxexUQdNv1IfYtxce6r1Pq9CrmHF+0zxwSkW8Fh8yVDP4MmqSmnLe8C5A2Q
 Lbe60Y3E+6mGr95eC8zEeg2LY+xhiY7mrRO8pKsMs0xCQI//QKVHWX4ZTP2LkVms40FkBVfvieX
 wwvZBgzkoT7TPCqi5Ww==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2ae190 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=OuZLqq7tAAAA:8 a=ukP0vH8hnOSFVnnFPhwA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220066

On Tue, Dec 22, 2026 at 5:47=E2=80=AFPM Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi Krzysztof,
>
> Thanks for review.
>
> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> >> CCI support for opp tables were added in this commit:
> >> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock ra=
te")
> >>
> >
> > Hm, so how was it even tested if DTS could not have any opp-table
> > reference?
>
> I can't speak for that commit. I tested it here with the OPP table
> from patch 8, on GM 5 Plus (shamrock).

To provide some background, although this was not the primary
objective, the mentioned patch does indeed introduce support for
DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
wrapper to set the clock rate, making it DTS OPP-table ready. However,
dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
defined in the DTS. In that case, the available OPP rates are
determined directly by the clock's capabilities. This is the
configuration against which the patch has been tested so far. No
DTS-defined OPP table has yet been used for this purpose.

So it's important to double-check that the CCI bus frequencies and
voltages are correctly correlated/applied (e.g. by inspecting debugfs)
in regards to the DTS-defined OPP table.

Regards,
Loic

>
> >
> >> But wasn't documented.
> >
> > It is one sentence.
> >
> >> Document it so we can use operating-points
> >> on cci.
> >
> > Explain why do we want it briefly. We do not accept new bindings just
> > because someone sneaked in via driver subsystem without review.
>
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
>
> I will improve the commit messages in v2.
>
> Best Regards,
> Muzaffer Kadir
>
