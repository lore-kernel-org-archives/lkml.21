Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563586;
	b=yw6BhMsDBX2H6EGukfORim9DsjgKuq/pmZTfzYcQTcXLJidrEX+6HDLr2D/N20IReZf4
	 kUydipQqtJXIS7yOFj/wsID7rQ0lUnF8XteBgvfqRdnObAa6xKyIPMqaYqvEXyxrv5c3N
	 c4pjWjlh7lGQdyzNgVRbZKXvZ5GkGABAovTW3DpVsRSZV0e6Q4FPmzX+mOQwm+p3turQH
	 s/KEIwejxPb4xV5aJdLEiFFv3ZUOaabYIStWqmPOzfFyU1W676EbnmgKQv7Y5MK3fCQvF
	 1E+420tCeZNm5VtAp1vlg8Wjqsu96zDP8Kh9K2egIUiMpc0UsXKBLMRqYGpAUuAmRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
	b=hx+nRsGk7N3PQS1OBn1jAnagl9Rf8TwlYkd7DQ/Po5ij5SqkplP0kLNP3NCoxUhFZSQ0
	 gSb+tPre60v6XIjsvkNXLDNXIC6CHkdh7o4q4BGwotBMQvINFt5dlIaZ/LUtQ5A+VQgx2
	 4+0GQhrkGsKVk2zSydV6gARzNaZmNDIonqMIc8CVuvxQ1QJhQgq6gjatrps8/mVhU+HN8
	 e49srrzqlkLYXq1ARnptev1G6t1ZZDODLuypYoLVT1a4EoKjpKw9RTR2Tj2M//8PTPjHJ
	 1F48XfEtj+BAEubNf+pPLBdVLY0G0q87WE6VQFLFzBk2OvjtQnNTuSFUbCtL7o83zYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC3A606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNuA7c981824
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0dRs0di3tCfETKBIb2J6cFUo
	aWB3QRhcYHtdL7z+sGs=; b=hZlzRiGtKb0RermkZu50v6kmXXFCkkEA1ZCzxyAl
	phEKXXkCAerBrZxI49bxi6DbZh+yg568O9f3AgmifA7IJgA7SUI4mX+hVYKR8m3A
	BNrfEea1eOWxsMbfwRXrhipxjoZieaf2DFZGhfIUHpa+Vxa7LMjk1AsGbmV5IF4a
	L5S3Cj84h7xT/SBOPackDcWYA2esqpj8rYwH6OPYLlG+zt3sSNB0CLWnVJ3YtwHu
	FuRfhMgUUqXvZvDSmaczlGUljAZ9wfd7WJflGsV3A2b1nqexLVBVFQAjg7uIsD3A
	jkb242unP+GU2i27NmjB3xPZRxEPadM/RLE/cmGrTJNk1Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9hjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:13:04 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e2003705so6671036d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563584; x=1798168384; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=S3muaglyLOjezTuDYMDQeL2hxbBFPr+b2qpKtkvT2YuZyYCwrYRCJ92grOzV/pFbIE
         XzjKhVaiCgIibAUlu7LiYMqrqS2XRxiewvgpKEZ50oXcFpaPIeeWbXNZ3/JL0PkPuO0Y
         luqFbwHO62EOPuli6cK7AZQYLdfQoPC36jBbABeSiTEfcx1Al7+6BH1CWvsmc3p/Adqc
         uevnVOnzatU56Wn+/Le3fbJlXuhqARdQZUNWJEvv7XDP04JjPKS/RR9ce1Jg3bK8LhIF
         e73HbkOVuZWs4z1wzoBoLW/ate141OrMCii9HkZGea2Qaw5vdc1fclK3Y6zcPCQiNEto
         lV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563584; x=1798168384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=UvpXglPTaDPo5//zJuaBs5UWgJ7PP5/4AdeFFRKF3pCMK92ZS2GNEWxQzkvMiQ+Mhm
         2TlFXukJK9U6UEsPNRlVKflz86v2n0r46VUZN570SS6TplqoIMkya/xtDjcl2St5ar7P
         ky4lbar0KjlIpu8/44NyseOFvtZblfKieM+Hpr/uM5UQtUj8rgX0QVAAfjlNAeWjr3rV
         BBIGEIKsgu1xDRgDptWaFql1W8g08c5BzUKPxyRCCdPjJRMtQWVomdbr7ITzL2WtqZgV
         CrrVWGtiKYKZ/bBBFhmkNylzDN1LGwRZJWbBpPovvf0C2k5D71uovssD2SdOxq3sJ5tk
         vwZg==
X-Forwarded-Encrypted: i=1; AL+hErHJlOoSAZ9j5heyVWH8X+TH+jx3SomgRnGioCmS6rggufqc2NYkl4G+8eWLqUTojidIlhV8JuWmX9ti7Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN8D+55oNDz4Rx5H9x1OwG+zE4LmBe99TMD5AW7Okf3hw3TihR
	YtvLDkLt9naC2PdAe6A33bqgFupXCaC+zna5Uf1PK3fnqFoa4p+DvcszQfXsA+6uojaY+3sE4C+
	BCpmwjf0O3dJnvIGVsQNI5PNXVkCVZixj011nli16myWzOa/x93RfX2PyYV1iyfmZqNM=
X-Gm-Gg: AZFdTZclbZg70+o625eb++wcYNBXeOQ0ewXb6oaqSBhEPzRF0m+WPCcA2TWhp7SC67T
	7hQ05LR5SPcsrmQzRAKZVTx2O/ZbAGSr3l8JT4FA7ci82JbdZglbu60i9LtOKyDO9TRIhrcraTo
	EBd1QKxJhzW+0PORO+J45tSt9PnlDb5m+0B9h96005VjVmsfmR9DsodPYzEUIbDHvFj6WSQaQk9
	eSZLegXybKT6aeNPoSdwHdTAE0ys88Su8EVkRA3C2/1SHKZDsycC/AHC7G1Ky/okX9iWdZNlkuH
	nlJO9GjRNgc+OGlHcymX6rED4UZ6JWjUs/05ry6ya2oE/fjO0G11+mm5TgRoycMJtOsAYLKwI1H
	h8idvj8GG/W8wYXeAAmgI5KlfkVlaMFBTUJy4awG5u8EmOiuBe2ypMVF4N6Ft2/sRdm0bute3R+
	Hse4H41b/Q3WgS9Hr9sjNeJtpIx5JOIGQXcGBVxV1tQ6k2OgBXAyGEWUlsyghlsunQSJ62LSU+
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106816d6.26.1797563584087;
        Thu, 17 Dec 2026 19:13:04 -0800 (PST)
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106276d6.26.1797563583495;
        Thu, 17 Dec 2026 19:13:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1418643e87.71.2026.12.17.19.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:13:01 -0800 (PST)
Date: Fri, 18 Dec 2026 05:12:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <w6aipi2y6uyyzkzv6dpzcqxkzypzren6kjn6vnsrfwiniah6pj@zmleuauhcgjx>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
 <aySi-B5VE4TuSU1M@umbar.lan>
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
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24a4c0 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=WaJMy8BZJBJIDuFmuO0A:9
 a=CjuIK1q_8ugA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfXwPCac3KAREZy
 us1FP4w8duedrT1m4vlDmnXzKlPBRfMg/xjWrIb8VRYpnyY6Fq+Q4K1VvdOZVOxvwd1jvkx16L7
 bbno7uUQTfUse+XYDcHj7CWKqHepYAs=
X-Proofpoint-GUID: Ctv_qO1y4L20jPmiXz1raa5NOQ4w96wc
X-Proofpoint-ORIG-GUID: Ctv_qO1y4L20jPmiXz1raa5NOQ4w96wc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX2mj+sJBslNfG
 ZwesHhfVPhOHymGZndH5+GWNunQLuB1YsUz8yZfQQHijZlPV03wmdrqi03i8w8RDpeaoU0kmrki
 gdeBn7gKLaYvRFrmX3I65hWq9hKOOFoouSrx6wp6ECxNT0IrWWacseE51hnb6IH5ihOyctycfY6
 CNtOYpME6fnGKJWRQ4KgdbaAAQHLaUtAKmqEZnM2w/FEXJaexUgTDqJwLB/6Zd1Jz9KbTT2eIho
 gRBOssvMWuugPxykFXY6ZF28gG5/ZfzoBdgUpPyXxIZxVfAMW3qfHk1ACcaO6CVdlsXZe01ne8C
 8SexqyebcNZVnv203mxOvYPLRIY5w905IMbOsVtQ5fAVk/LKjW5BejZkJejbgJSv+2/lRjQ2/vt
 diBSiStPfEUQnhZ2W0AhEOEp6remLkP76CrOTgHpv6PwqVBmKyIXv3V6bwcXT2njI2k9CVX8O6o
 XBFOMOl1e5JYiOIld6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180012

On Fri, Dec 18, 2026 at 05:05:33AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > > The short-circuit handler is meant to restart the module up to ten
> > > > times within a second and keep the outputs off after that. However the
> > > > window start is moved to the time of every fault, so the handler only
> > > > looks at the gap since the previous fault: occasional faults coming
> > > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > > and eventually turn the outputs off for good. On top of that the limit
> > > > is checked with a '>' before the counter is incremented, allowing
> > > > eleven restarts.
> > > > 
> > > > Start the window at the first fault only and stop at ten restarts.
> > > 
> > > This looks like a random fix that's mixed in with this series for some
> > > reason, is there a dependency I'm missing?
> > 
> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.
> 
> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

... Or not

-- 
With best wishes
Dmitry
