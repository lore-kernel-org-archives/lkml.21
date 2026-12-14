Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251838;
	b=p88U7C+h4ToblIIT/nWh5EGq5HzXvtlfwxNeyh7ypoJUiMXjP1AJ5YSH9hExm4UcemMd
	 D06XPObgsvh5t77vcjkvkUGKe5kzqNfF/UNcFs4AN0FIo80lhSXS0KMn8cl//wawx39a4
	 d8Oq5HQQY3zNdT0wl4eZmpXFBQDl9NQCui9zqvYvwNBQ/Wg0eSwvucp/CHZ3R38NoHWen
	 cF8Z+GcKCcivYkKpaqc7ANB9TjO6fCnyGeo/LlZPfhJKIsZHQv8DaFBuvHlOrnuYiLIN7
	 uLqUGqJv67bnHL9ZYHqR3SXDFSBr6z8aISrgmU8H9+Cerhvqz0m6DOMLJVaLvwstzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
	b=z9tD0VWUgc9XcXNlYFoatYHQrdis91VDrz9tGUlEFzVAWaj/9xRm9hRdYcMw3Q2IPGHk
	 qFLJdG9ORR+4KRKamXSazVulZ5toiQgQ6Yca5tvvEOC8a49C7RB/ykMuycqelVXVniOQK
	 1rsQ/oMTMFiykuLSwtObr7qX54e+3a0xzq/s41A+YA61fRbcdpmOj+0PwoF1FOCs3sXTR
	 /ZKkzKfWtfHkIIjzI1QgPgmJ7efIL0NPCb16sGDYb/7nYMrJwkUmiiPMeDNYiuvBHocKO
	 m2HAwPeFcDCToP3u3usRmidotsrzT1IuC8ar7zxVarZ42dSogsIlf4FQTQ4HNSclCqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+nkILe5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtrW2yr0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4350F606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4350F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+nkILe5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtrW2yr0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXlK3345372
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5s4kcH9OftyTGDQdarolxaCh
	cVbMbp85zV3ORCViu88=; b=R+nkILe5mr9Xlh6iLoQ3F6//mh8Xd5BOSrOxpKyl
	F6DZ560r2JR/JPM0fKrr3JF0GDR73e+XRBAU7Z8AI6vQWT1TegABm80yqTmB1Ww0
	c6kCQ8GrDOjrUNALSuIe8ie1cSfEM4dwime3sUVUWCWZvjj+qxiISs4jUkCeiSJm
	M1rFSOrEB1RgGEkljXxGgDDmogrVUMXINeyohyUcjDEAkDVBPoS3tZorco9b70Cv
	dwmpSRydb9VZkORVzQUzQo3oa3plwaH58c8dqzvXXYmdZqHvn/N5jsXiOGAAPFwY
	IHGAJF4ghIYiU+PlvqBRgwmHnijJJod4HTl0mU9TsAnLOw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krbcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d27e34c97dso458866137.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251836; x=1797856636; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
        b=WtrW2yr0LWQHOrOjAiJHMlY03QlwNbPH17I/bXsNpryxtD7Gx+hVWR0ZG+FE3cKLzB
         59esMMhqWku6ub1Nr1T1o4bnMznxdvduKi4uoQqCUemi9jlau/b9GqzogY65uTR73/PN
         t55NTwECjQGYNMOkULHIrjtd08SmpAPW8dByrcVXKSXl0ZGDcTNkhr+JTAWXookJWEFZ
         fpdXQ8+MJYFepcfKSzLs1vuDUf0KMnbtr9eILWlQkpZARSqNUcCEH/BVtPGYnxz9CDNc
         x4UxckYddv5jywX3L/AulJA6q74SfuGW/iXyEPunbDddq5MIf7Qh/xtE4Jo6306iPtQG
         /LCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251836; x=1797856636;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
        b=jFjYy03pLS0xqwCSYwsfrlH9HGt9EVE9ZVp6Km+14HfcIs6XEpIAcor4rjw3Gr0aht
         /XftaEh2ROtw80c8Ubdk2mAajbXXN75iWeRXjZ+YpwlwVlTyIZt+gyfEsj2EvlJdz1HI
         jQBi+GBqOd/7jUbGhMhkKTqonKm+tXxMTGmkU0amvgiqT8JoU/dq2wiWjUnE5LUSnqbE
         hMkBVFXzVgmN/f2OQUraVmwLFMyGLnoSbJAUwBKJDa1iIP8CXDkqbrqPexdqIk3fXFYZ
         aTJ4+QDDqMt1rysipo9XLemHmr4uFDsAaUxJT198uXXM2/aj3x32MRUCxzLHhL5o8NXN
         za5A==
X-Forwarded-Encrypted: i=1; AL+hErFvrS45kUDZdh8yCXqB4z0w8wmELK8wDfDoOXD7KYHv9XU+d/rCrT3fKBzdK7iPxA2XMIAxmQwBZxIFgGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbgMO9bDQ58uFqWbut/KmWlTBzLjfDVx1svcu4W5Ozp8PuSCfN
	m64Wl6iBpMy7/uR0YxSXE2WfjNUNOPnohAvDKTyxA8fpN83c0CpZmchBXy8EkazJPh0XSEBI3Q6
	k2nY3fiTKyDAjnVlOYN0rI8iEMBOITdyOa2LnXXR1fFd2bSw05WAdiHP5onlxhZiBEEY=
X-Gm-Gg: AZFdTZcEHqoVQ+sAfgVRNpiNkbXH6FYt0+BiWtgbDvY5lJybO8xhGdPZy/QySJWvPVZ
	Si5HhJIAyeDtwxgwDe9VdDwX+lXTF5mN0qORBdr29DMKD5UbJI5kb8tLzUCH8htj0iBiE9zpkKU
	xGPJ/gIsg3/r2JqzRmLJTp8NGxcouji+DHYMUybAi32LAyD7lR70WscjdurJumrP2MwwQRik+aH
	3vzfhOc1S8TTecGJPR35voiWjzeogqLA+Se0xfPjozGWqqESFjNb1I7U5wS19SAn+o2hyJTs2sg
	33hUIFuOVSQZXcWdbKvkoS4yFCYmEUlfjY8twvZa15BOvPhMPqg3Eq6Ghb1erUQ39AqIM+gdaDL
	T4lEh7loXLcoHlBPiVZMU248BYU8j9v57P5P6s5uaN2mX3Z1t0Yf4lYB6MKCRjvPPlwabfklA
X-Received: by 2002:a05:6102:689a:b0:7db:4498:3ee8 with SMTP id ada2fe7eead31-7db8df1f5ddmr2890991137.6.1797251836274;
        Mon, 14 Dec 2026 04:37:16 -0800 (PST)
X-Received: by 2002:a05:6102:689a:b0:7db:4498:3ee8 with SMTP id ada2fe7eead31-7db8df1f5ddmr2890977137.6.1797251835557;
        Mon, 14 Dec 2026 04:37:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm10209097f8f.52.2026.12.14.04.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:13 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <3b6onvw7wacjrmpkgde76nyrbrffefwdlqay7gq4b73cqs7xvi@4jovvd54h7rq>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8vZi6AUgJoyB
 2uaHLIJPbS4hv0z35HioDuenKAArlLHu3f7Fkj+wTfI9PapgIAlR2VcQfhVstPOlADtyow74B7L
 RX7sPqf1hYKicitNBxd/GVFYVaGOTBG6NjX2mjkZmaRqyE/4qI6yrN52wbrglmfMhwiqxCi/pwi
 TmN6zo3zOLhUw97nGJU8Xn1jHqgdWMwhc9nvW7GYshpQJS5Ijrk4GfeaYimkHRnl9XSt552L87a
 TUytwB5xcACj+uSm3K76UsyESmmStVmidb5pinfp3DDSEOMZA2Q5ZMwn2LlVBOd3gNlymMK3ji/
 CDu37qj4u4m07XKxx3Varv+J6Ug/t2L2h4SswUfntaV2uTSC6dEiPZf1txOhgnokjXa4QVv4LUB
 8/LR3FYO3Uf9R1C1Sq5JPed6f437gxEvQqysuuep7tIkN/ewmFrvjX15FY/RpLSyI3NlQ4XCCgw
 tf5l/lz17pPFdR2F0GQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe2fd cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 6T2fTK9COX_xF2OUpe6fdu4X-mBRLLNd
X-Proofpoint-ORIG-GUID: 6T2fTK9COX_xF2OUpe6fdu4X-mBRLLNd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7uk+BIpUobjU
 ACC6x9Vh3Ps+nx1C/yHQ7vziCAw8MSE9qGa9i3v0lBjmX6By+vToAYlYiwobactSt5UeY/nQ14X
 tq3jQgbDf/9F2a/tLXvfK2dzRqy1szU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:35, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
