Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796612667;
	b=v6fRd9aQuFqD2PzJ+w4x96sfAup7aoJCwKoX1eHWcgyxIIPguu8GT2zhtKs6RdSK13Qk
	 MGu3Xf3jy8LfeOmKnZ3xpnf3NcTPlDFgxHcgHMdGgSgANaEbJf8ETxVVM1B0XhJxeYVCy
	 cgZe11r2m1vp4NvdVAp+prUROETsId8Bls5385nGEK7pH8Z13JOx4+AJ0b+vGkezUfEDE
	 lIEhblsbW2OGhuWwyGQHnieuFcLxDPbgzQEd53wGLCFTaRge/us4K1inNkoeP64cqHI95
	 p2wJ+EwzVrXeK12dfwr/I91n5evn3yAjkfo5npXoQk0dr6qEvNgYf0xX5Bl4j97WY1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
	b=cJiXfHzHzo+GmW4xTlgpVrht0DqJ46D4nqQHzGctqC6HyJJwockviF/2tHC5OeFDHxTj
	 1sBzW1OD8DcOmWZgucfLugR2oZ1z9631lmHweb9oleBF5Su29CLRxsIxUwbPTuLcddiRu
	 epDFow1ofNNw5I5KNjV+rSIx1kD45+0ww4P6vJZPv6kHJ1Z+aFCF93DH4LhzR3rguwnOk
	 71+9K82XQAsXGQuv7XVwlfB9UOss4Ixf979TzNmIjveD4uDISkfA23wP3dOiHKOyx13qC
	 kx7ET0J/iRD0wjM8fVg+6AWuov3cibBOVsRg7RNkXCKpnouqeeZDS0kmutTaJJya7wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJBeQkFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VW0cRQUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3A8606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F3A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJBeQkFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VW0cRQUa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706vQw1665034
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 03:04:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=; b=OJBeQkFTfB3nqbim
	qY2rTBEcbRjBUVjg5eUK85pUCLq1yde39tK6j0fSl2EvHmw5wzXfIJfrPnyQoSQd
	WK9f1/Wl6cY02EFthI/NNRO+Y/8nKMTYhaCFVs9VQACj9xlJ/rph+iPBpFT372jS
	8tAnzVjyKZCpxOp037xMvvgXUdHlvBNeO71IzcDQzgLZGkJJmKbWMBi7ZesZ7iMF
	uuZg0DNivJWDnf8F5IuJHd26bkZpQoEl8VvVWC5x9q8CDgWUNN/+/4HVNxAgvFNM
	5/G0iNSrLOClaIs03kuDy2cIfvSdjgRiBVih2cPEqMfPm7b9dmhUVDT9sZnwkr1h
	VMmMsg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtn8v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:04:19 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67d98b79858so4709036d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796612659; cv=none;
        d=google.com; s=arc-20260327;
        b=jTyd/ZU/fM2y3zuP6Rq9FQtdCxokHidKeDtSGdBwoQAyh282Ec7DdO3HVnDT5cpMm7
         arferaza9QCKr5ZbhmIshsUgvA5X2WbSC4yQOM3i9aFhlcgbkcTBRhMRASMGGgComY/w
         EzUY0bM1ZCQAguOOTmwuROETO+Klg5WD6XMjvnrJhJlCyPczCy//Bn/Q3QkpuiFsy+ef
         1z7yNP8Ho7FTPtfqt8WO3aJ76f/MorN9HUNcUT9gSLnf6kI6GvH43UjVwj0Qm7ETC08G
         +DRKoDMyw3z+ObnG4OVInObEaI0dT43M+0S6XUiNz9rnO9kbs4bueGEe5TZIgHu2PQkx
         uOKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
        fh=DoiQ7zXAC3w7i/3a49UfCS9VXjOeofPWqC3wDiIkb4U=;
        b=pYS0uFiFdx+qO/37gkVhcqKXL3Pj0wTcpGUI2dA0EdkijNacQpKZW+r1u8uMC6+kQG
         o4ilKxPk4JqAKZYZ+wabzhQj0LhcKFV6TUFUH8T7qqiixpjn8v03i0np3L1ysbp0xuU1
         ShrVLbaAzx3MDlfN8BZpe/XF9UavMBJ6i1jU6OJ73OYIvyNSYthRhwRCW4L9v4CwPujf
         01xCKs5p6j/fuddQJ9jhpC/j6YdK7zU7LfNpRql6N+a248p1Kiiln1JP4DcfLvKCk0i2
         X85iTBTs2LDqUeG+boRFaFmZOx+a7jTfM8lt7RggczFJ1buERxWwNxjAfi837uDTK4yv
         gq/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612659; x=1797217459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
        b=VW0cRQUaJRlPJ095ynxY5w1R4T5MvLW8m3A7RQN6sIx9Q0h5G8EDLojz+v++EtUmPF
         eK4PoW/tvwrShwG5N2U3QB1n3hFrviLhdsIqE4OCeuVQuJjqJhdmTxDRtYFnkzP4KUQF
         YW8NshN4Ijs/YoPmAR2vOkPR3sZfXOhVPiKEEyr2oSy8n+JsoLDhupreJlW61q9RHwkk
         +JCtBw9UV6NZMjmNtCgwAPUjE/le4Mf/KpVt7s/cF/2M6f28zIcOsGo5JHaXp3lq7QXW
         idwpb5EH9XtpO0zH43fFJjOVNhJOVhw+c5egFBZrkMuobtOpwDE5p1TqdnlhHVstrMYr
         Q4IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612659; x=1797217459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cK+Fm5Ac1bOflVTChKeDbj8OkSlvJt37+yLV43idSdo=;
        b=SgVCKN1ElnKN2bruJLuoRBv655lvmfXfO3ISYXvhUSIASYHCtY+jpcvXh2XBh6ZsSl
         omlX3Bkn18S8dg78rsOuL6t5ZUYwPtQCnf88foon+eWww4JQCyD0Es/yT7kDBSaHzUJM
         kLJAXYVaFtPiZz5K1n2qE1Rk/vSdGebrF3T3FlP1XaKZV29ofLRp26c25bgSTqrHlc+p
         VXefKvpUzsDKzhVT3EYA65naJITGzlzpCPxmgmH4JDPOYDjtGlOuepRywXoW2wZMZ2PI
         iF6dJ6L3lR609cmln02Rrd+nPSsduOoQcVmGr8B9tKC22uCcGJqT4yLJPSGumCARdE4P
         zZwA==
X-Forwarded-Encrypted: i=1; AL+hErHsD9LlYQ4UcIyyOj3dFo87Uf6cBAhh7ziatD9eTGkfxS9shuoHN4OmTBO4SXzlvtByy7ciHa+lghX4S/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtRHiFZpmltm8WGm7uupuG84FeXsSH/hOTRqMOXCBXPlDigvpt
	8Cr7mGIKYXUX0pY1dKrjtiLu+JSmGra0ZpZ6Qw1E5ScO4JXmWamDVq90/ajnePcafTxfkqZHakP
	PaFo3We583M61Piznvz6yO67YR16PybGmeB4ihIeYnLGPh3QLXGnl8JnTnPiu+Gv03qPR60ifcO
	t3TNWbVYrTdslaxX1lRNNeuTCK2UdlGxKUTXAGG8IlFw==
X-Gm-Gg: AZFdTZfJ4sg4HLMnVQe1KM/7AmhZKhVu6FSm4BEkYKVkQ7nAmuXEvk5OAq8WZ1IKzQX
	fTQBxKv6sqz/hYC4TaKCtlNAjPmcBgH5I60NYMz4D7CwpQHX1J010ivQx/WRI3JOzqYesUPrlSJ
	sY7t7GNpvycMGT+Sq2Ubx2zf1XdvngXSBkHOXHsorQYJn8I8rpvXS6Dnt/0g==
X-Received: by 2002:a05:690e:168d:b0:67d:bd3b:3b63 with SMTP id 956f58d0204a3-67f6ec69ddcmr5379685d50.30.1796612659101;
        Sun, 06 Dec 2026 19:04:19 -0800 (PST)
X-Received: by 2002:a05:690e:168d:b0:67d:bd3b:3b63 with SMTP id
 956f58d0204a3-67f6ec69ddcmr5379672d50.30.1796612658666; Sun, 06 Dec 2026
 19:04:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
 <455ce07b-e640-4b2b-a4ae-8701801d1148@kernel.org>
In-Reply-To: <455ce07b-e640-4b2b-a4ae-8701801d1148@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:04:06 +0800
X-Gm-Features: Aa3M54pNmhDWJ1d2LrXxT3O6250neePMF6uq9NHvZ7k6jR1X_PjNGu8lndKM4JE
Message-ID: <CAPTcHHRcKVb3AiZ7t26S97LdqmRxVWm2g=C=UVmECCbEF-=kqA@mail.gmail.com>
Subject: Re: [PATCH v5 4/5] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX/vewTMYvRq97
 1UWIh+pzlsPG3YFE4Sb2w4wDgiZKTyTTzWcHSi62EDElKB81I/Ln9AMnX3TqnkANzxXG00LBYv0
 5NCixc3IpopiGj57j/3/VsWUGZjdnxAPcQF3VGUUEuZpgbuvQAuXWY8+XTtQLx1NKH5dLV3YY21
 3zxT+T5Iw3z/uWYYm5XvC98CwW7J1Xz3txG0hEefxTqNLxQpneXDSCwRQTpb7JSMbrAasbqD6TR
 Pgvkapyl7Mq7Tippl2q3uQrmFjfv/BC87rlbdI1sbQ+GGS5EZW0qhqr4M09d8ekSNdpjxUR9QZL
 Yl91XBpXzaW+6qKqNeLvc3DtZwiZYMKSbcAB0yfrKUEcWQTuGich+I0RWSa+mnIyiHaZeJBia0I
 3mBtSYPBUG25yMx0Wlf48CyM5pyLUzSDp7tH1oMWOPj7SbnbGV2rw9qcWJm7xPa9r7CmeY3Kf5a
 evc6w9WhlLRg5UgGndA==
X-Proofpoint-GUID: 7sB-ovIJTaJ7uOkIwMPvcSFNa1r-UxOk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX5r1HglCZtGtn
 hKrCGlQDKrEHLVCPUkR3oeKkLFR1mDuFmgzUrzFhMIiOaT9lilblOTtldBUkoTzs2U3HqEspn94
 noXB3AwrQ+JUKDjoUaotX5EX6tuxPCk=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b162233 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=Rujftm9LrHweBS1kcrIA:9
 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: 7sB-ovIJTaJ7uOkIwMPvcSFNa1r-UxOk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070006

On Sat, Dec 5, 2026 at 11:19=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 04/12/2026 07:22, Hongmei Xu wrote:
> > Enable the Qualcomm eFuse Ethernet MAC address NVMEM layout driver for
> > arm64 builds.
> >
>
> Why?
>
>
> Best regards,
> Krzysztof

this commit messge is misleading, will change it properly. The aim is
to enable the newly added NVMEM_LAYOUT_QCOM_ETH_MAC driver.

Best Regards,
Hongmei Xu
