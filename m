Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624008;
	b=vJxZ1qHllByfmxyd2CfieMDv3sIcEduqd0EuTiCrRxJAdYTKbAlQwegdmS4T93mPgbhS
	 9BOCTWf2LVUVxDU+b4NW3ibKZbqMABP14ta36+HXsX7g0AQPBug052/NxdKjcmhj2OUNK
	 3m4zBT6v1wZ+MTiWMoxp9q+YFBh0SmknAMONSb+xDytHst27Ug9j60yOYZmmnLfVZQp0m
	 UzqdDQbZD/OqpI1rMpt09r9F82k9fteM1UvmEgsZfj04T+Uqw338vW1UbT3dsfhYJZGsO
	 EbxFI/FBzau6Uwd6kRZpIT3+sV17RTWDrbirPGMPdoeOGrJnCvj6h56KXHWsI4JO3jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
	b=n/TGl4Jebhh5wxU5XwWwm5Nt7xUYxCebBLB+acdCr6nTEe407LzvsWsmooLd0U/RSCq8
	 lMJyNH7sdtwzQ6gOW/T2XDbxq+CmaIsYob39ocpW64MMV+EcIdKJTqmmmDmIYL5qhZi9d
	 0E+da8/W3+e/01aUV0FysL63PMf3mF9QV52q7/tIgRHImglfYBEsOopgnr94julZD+Src
	 0/ys7OF1k6rUjsugu3W6rsJinAuTk4sJf7fPjieYxwFFhRIT8oZcLj/fczzpW9vmDY7wT
	 aWi2AQaNQO+lk91c/QMoniGsXUrpTYsYIrzIASO7vcy4xLgAjSXVAUJ/CzUlGFnoaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdTaEqVy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSpcsLAv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BED606A6A6
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BED606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdTaEqVy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSpcsLAv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6Zq32973855
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kmaPvtm7YJ7twi37dQJCTyXU
	5UA3S2kXsWffcr6EHCQ=; b=LdTaEqVy7QKcY79uKIDtQxBMyXgpGX0rP/UwFGz9
	cKAZF+2U4WVlmurX+x+haQOaPlCEjleFYKjnnNDU07xpZH52LrwwuEQLgp1DCykM
	/22Kv7vMT83cfhrPLLgsjAgo0uwzZio1ph3LFAv1MMUbL4QNdRGA51jMUPBqktXZ
	lWTBPQmsHhVdTah7RyWuwyaF6GjdkarpBKLSWY47MuPw2UgZjomLwDpJRuFUG6A9
	F4bYsIElfrI4JMx3gZjDkrgDXWOn/PnlNAbodp+bqREDAJLCeNK8MM/YyDtCUWGS
	KLOFL2AfuiMBYRH6nFK5y6UvPcOQ1cyeHHA68sWWyOD87A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrv61-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:46 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso5608189b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798624006; x=1799228806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
        b=MSpcsLAvJ/SX0x1eYbEhvCLXAksB5/o0gLjfdNnk2gKRm7DCSs6phguu5lkiOz1Fyn
         EOnbohPqCp+al6w7CXzUqBfGYg+QyfZMYEPVMztFugj+a4FtbyAhptgR+j8NsHHds35r
         GG5q4cFvL8Uf994g3kW8bAFX4YeRphjaG/qCxkJMghJDovJB9mHno15c0APP2LwhWZzn
         ILgYdHxJ/bRm1aIXaPtFrDQDSS25RXfNZ670sVahYjYWVWkGTONprQwNWinkczJQB6j8
         3uo/Tpsf6PZYHmHLiVKnj+O2NkOiSEFDtlSfHPY5bc20Z3xG5WLDfqPUfy/qXyjWfI/1
         kgiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624006; x=1799228806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
        b=fX4XTHMxetva0v3guJmKjg96EJtiIzx64jlZheW7w0X1z7sVzd5uWUm5ZjtEu2rqHz
         Bt45ezi+/Sqka1a9/MsGNr7bjNQpoTDO8ROZo8KUUoEYqmfkTls3/zx8qOBISigncnoy
         MfsIQpU8/BO6Cjpc2YlJ5MNSNDfA5gUNBVrgM7jlHfXrI1+LbWXC4lt/p7W/DJRr4pZ7
         co4RwyFzZMyuKIvBC1o9+ku14rpUEZLpz3llrRrA+nv/FvfN8ie5sBkjDAgulk+1HeTM
         WlGtbqHVA32hngspWAYwPtK+I+Z+NqqXK/4ClxPysWHIG0xaNTyuzGb5JzjrSYXv5vtB
         k4pg==
X-Forwarded-Encrypted: i=1; AL+hErHfmd4EcoyBg6jIg3aY+oMiNLkkNyMJpXmVtCw5cgePzgJhE7B2DlOVCDWfL6dBbh3PE0DW+A2et/HCU78=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWkLifyv4C9FbzsRQZ4HgcLK+m1V6wtBDV1vNOL/931cMDN4I4
	ZGciaxqSnsZRgVxXkOrwI8j/GVkFbmPcSfiGI2BuPMwU3o88t08ggk250YPcQNVOZTA0oBRU13I
	7tIOYc0tvKlEwt2idUt909hMyVfGEflLBB93fcSKDGruKIJGxQAnSbsRrJVffI1xXzrw=
X-Gm-Gg: AZFdTZddU6icQzuESyFz2RoQdLEDuVbtg9BdDJRvplLRWYdXiM43ofPChC4FTOS9/py
	BSGgLZyEeC0wIQZoOCym4Ax5hIFi94OrqOohKTwp++PRx/95Wlp01V/qIa4m/cWRaygNTb4Lh4+
	xQKLikoUA6lJJV7FaSp4QjQoLulMoktiSnJW9gZgV8UXASptcsw4xm/Rgh7fdClon2x84FOTDpu
	j0Q1qjsTQgaYCkU4u8i9nnYiokeYUkL4AQnTS3jBAbTISdKOqS3IorWgSoEyHdm3k7170Z2lD1d
	Tv+U4XXLEuX4AeGDFjV1qxim/06Q5kYeWu29pNY2FAXlXOhZMS4D+tGs+dJ8fY6dQG1PdhhTTPI
	krMMSAWAk0a1oju+gRLnDq9r/KdSped0P2c1cbEcXj4GX2ekXgevlV0DBxQboSBVtopWdIdkpOa
	NSsWsxpZi6
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr20725202b3a.34.1798624006260;
        Wed, 30 Dec 2026 01:46:46 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr20725184b3a.34.1798624005776;
        Wed, 30 Dec 2026 01:46:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm24209834b3a.30.2026.12.30.01.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:46:45 -0800 (PST)
Date: Wed, 30 Dec 2026 15:16:39 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
Message-ID: <azTS//a9THjFBUEO@hu-raryan-hyd.qualcomm.com>
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <8ddb1fcb-5d16-4a58-8279-a8f574021626@oss.qualcomm.com>
 <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
 <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX1lXBL18bNz2z
 jTkmhr6wfblZRJS+P+ywjkKh0LtXryU8CZtzs8uEWVx9EyQGC9cmLrBQLsh52ThMmBPr+vz3q6y
 pjVfhzGqK6xlAaf1hEOWx8TupXEwe9A=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34d306 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8xc0dK1XP5pXNCGLba4A:9 a=CjuIK1q_8ugA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: sFL6nf9lsIFqM1MaWiBgWSer2lqvqTR_
X-Proofpoint-ORIG-GUID: sFL6nf9lsIFqM1MaWiBgWSer2lqvqTR_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfXwXD6vuSGUse1
 S127erDtB3Rns5Yg3Xni73U2352hhcvZuvd92+py8H4wP4Vjd1Q5kxWsm1par+8eIpkYBzuB7VH
 kHnPJ4zpPtfaJYUZiisT/W0MY2VQmKcI7/00cD1tRjMo9ELs5OvjmMsLAk8BV8SlNqKcJMPrXD8
 KCNaJRK8+SL4jWUhTyP+NilLwmwqMlmMQFvEZ9wFCIxdVJxQ4Q7zF7sHuZTK3IpX+7tm+hNoZSR
 8DBUy5ODvERHbKPv9XEYoUvCvDpAuR6MNuZpHZhn/Y44ZYlJ3VPs6ZUSgV9ccm6xJzcFs7xaycM
 9JqHVfK6uvInE4kczzPafUbdRhQzzBYR+iRJHrpvNyv+FdrRLMwRipp4n8jWz5i16Cqh1U04N6e
 U26ehSg568zRyHGQ9VAHEHlpDPa2AGxyd+9EqyxGRhYCyLSIZZKkINAf3a+VdlxnHhXENcNOu3J
 OR0AMPDKCfmXArGipcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300036

On Fri, Dec 18, 2026 at 02:11:10PM +0100, Konrad Dybcio wrote:
> On 11/6/26 10:13 AM, Raj Aryan wrote:
> > On Mon, Nov 02, 2026 at 02:06:27PM +0100, Konrad Dybcio wrote:
> >> On 10/29/26 2:47 PM, Raj Aryan wrote:
> >>> Add ADC channels for msm, quiet and xo thermistors along with
> >>> their ADC thermal bridge nodes and thermal zones for PMIC
> >>> thermal mitigation.
> >>>
> >>> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> >>> ---
> >>> Changes in v2:
> >>> - Moved XO channel into pmic DTSI file. 
> >>
> >> You only moved the channel, not the associated nodes, please
> >> complete that.
> >>
> >> Konrad
> > 
> > This change is specific to agatti QRB2210-RBI board, if we move the
> > associated nodes in pmic DTSI file, then it might get included by 
> > other board files which might not be exposing them.
> 
> But that's the point, the XO channel will always be there, no?
> 
> Konrad

You're right that the XO_THERM channel is always present on PM4125
hardware. However, on other targets using PM4125, the XO thermal zone
may be served through adc_tm directly , in that case, the
generic-adc-thermal bridge would not be needed, so we should not add
this in DT unconditionally I think.

Thanks & Regards
Raj Aryan
