Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588560;
	b=YvwDJmEWzcupWJ0z+JovpAjrduIn4NhizWQ8TQRUvtsVpNcIhE1AOJ3vB05cyaMg/kTP
	 HkyhLVSWc0cR9lupE653jGhhoiCcNT+iyPDjpLKOAvFQi+zi6PHyL6QuNK5Ld8j9gxrzJ
	 43cb7ZDvM0uQy/z3xokOZGiuVo7+pyCQHUUfde3ZcSoza/fAklhgYz7sG1EYlsZaO1No4
	 cP7BeBigGUd2XFOdUOkFrXZX/8rtKfKhc8MeBt7qFWN8aQYPtO9W9k8y37IVPYrt2ZN1m
	 tgDMQNbA/ygQEacPLAri/vO/vrUHiMI40pT8SFXwl6vEmd9xEMz4Mqf+iMlWrEyDnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
	b=KTWCXwl1aDek3AQ9GZNYIptZo3UvfxdEsQKwOXapqrkvUBvdVFiz5SKl3mJIjWdisy0P
	 Qsu9pVSkPX8EZiavQSqSlhHMb90gqoR6LrzTnEbGC0abrNKD0lWjNC0k2QMypDqtfz/ES
	 X/4iyqqYXI18+yLdKZwXi5ZWyb0nl1cqy/16XQDw4QWC6kj1fzzhGJxNh3xAD1pFd7dKg
	 bp0uBy0xVMvCJfMWUyjCyMX0GEzbbnVs04+bvpzymq0YvQmZ3Df/pnIa4+0eV86kVE1fv
	 obCuu+rhG1cOVjl0SNzQoW5mucQTQ6zv69FT0wF4R5Zh/pXYrVzEmIREZRzdSm9sABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F7MVPs/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C00606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C00606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7MVPs/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvv11844573
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=; b=F7MVPs/yJ0P72E1p
	R+IAp4+hvL4wnM6W147wbOza59iTw9ajAU1eCAZ377A/dJwGdrjtZa5N9X0VFyt6
	jM4i5xSeXaC31BdB1+tuZhNaJpL0P3IuToYYJk1hBEylafPmngrIfjyW1U46bh9n
	RKUoNclMox6hUyoQnbNSHaPLsYLcmD6FGIlefKlGQq+D8syyriyPfnXRPZZm5fsc
	aN4zwAgjFSJd3g2N8jToEZNMVwUN7nOAsTO9OEgd+VvgIuT6gcIaCXbzYnh2L5Jd
	4XAXb+gbDhxV0wlaEgtTDsIdpRtbma2mCVExjVX0sqx9bsuoePZPqPtTQJSCxV4G
	XPOq9g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1602917a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588558; x=1798193358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=i7JfNXA2hU2RhxBaIg3mt9hRDk63twAn8+Z6E2sLAQf00RfMs+iylfAbOU+99hFZoq
         dzP33AoE+fuHTAgbzKwau/Nlac5mSdNQG59BuWTa3eplCK2/LfCXQKxJ6M/pdJrE1zZN
         FxIOfCg46UDlmnw3wiKIXM074j2GiMldPOQ82ramHc8JIMP8FDZEtG+QROuE3yEKTyi9
         UhQR/AklV1W2mlmtFNehp7yq+GLUCl4HvB1lebYqv04a9/VnCFBywbEPwOqtSgDq2NWR
         uQcKH+6LJ0cIxcSEoPuMBIzguEbeNOW66xb9qfNuphppojz/PCEPmZ0nWp7ODaxDM+lT
         wN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588558; x=1798193358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=KhZpTxF+PHJHYMYtEVjNtwSkdcYSpe26g6ndY2rNz1VrUUiHXPKnhyz5F6NQU1mDmB
         oVsw4CJyA6HPYo1k3cfmgUh/5Npq84iD9QIaXcOgpaKeU/HFkqh7tX8Xck7EXRAKT2qR
         sRDp11hDpQnnnVR6lj4mqn15HLRpxA5iD4wlaApGzqAPpvBTzmEHPjgV9FJpXBCwgCH9
         KgbP7xuatossmWOLqOYaPK8wYLE4YPgzgTFU73stIRWNy30+pIiPNAbPNYvAIT9MSj/0
         IFtCIRtkWK1MMAKCc01+7CF7hI6lRfRECS48xepSgmKt1vRVQt3NHg9IeZB+D+CVLfEW
         TZ6g==
X-Forwarded-Encrypted: i=1; AL+hErHoRxVnTAWRSmVaXnWUoAoM3yTnPdzApRC6Xw8bMUC+Q9u5mIoy+gDpVgyJ91xqtGDq5ho0Y1VnhTLR2JY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV26pFgU9lzZWSJ1Rm9tRyfo5ptAxMQuN6ksg3Z+7587sd9V3D
	91G6BRRt8xOaKbEEcd2WZbWg4cdmTwfzgTGojanmfP7DWVgwupnaPBilGJSI+RUbb8PmVXzhyP6
	fT3YcMRN4jA1KoqPjbqG4hYRTYutDfbXr3JGzlRZ8HhvDgqddnCpCgUM4p4YcUinXE/U=
X-Gm-Gg: AZFdTZditR7G6GGYXngKRalEtDSTdjO4IRN/tGNv8eof24N0Jy3IFaBGJDZt1j1r2qR
	NuB7PMmF/AotXCosxp/wNav99EonfjGInd3wH3rj6gN1RfXS23Gp8Al1hfNaLSdvk1msY57g87/
	NM94dL7gwHMaKtWQFpy0OvahmeH0EQ73SQeKT1tkYqfA2qA+PWAMgrvuXiAuIDf/LkiDvg83Oas
	57hlThwuyeVuVSOwtH8Xzs3z8VtPYsQw4Y8MlDN1HsLkYkBb0RdhSdu6VFbqxgyUvxs0pnH+Yq2
	vSa9njKbxxJgvIgdyVG0+fbAD3veExflfKbQcst8614XzGhjxmmV57uHUV3CkuC3vMf22W7pS4L
	vE4r4Wh6cdVgTGvTarnIqRtwxQu9VcFphw9XCTY5ci3OE34THBjYZUH6DU3PYrUt3BEG25Rn7Sr
	DltogY6ixEz/U=
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205091a91.54.1797588557732;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205062a91.54.1797588557190;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm21353378a91.8.2026.12.18.02.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:09:16 -0800 (PST)
Message-ID: <0ca1466b-825f-4895-9303-8ee28796e2a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:39:06 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xoJNJZcTzkJFkuqOwCLZYnkmA8ljAyj6
X-Proofpoint-ORIG-GUID: xoJNJZcTzkJFkuqOwCLZYnkmA8ljAyj6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7tX0o0hfcLPl
 gaFmLWJMdo28OJBFP2oWy0vhLbLswmAaP5GxQ3oYmN3C386R+KSWbcYRkpp1ZEFAKREfbnnVxhH
 7C92CsSCtO+caERKiSFDGhrU9TcLPw5wiExi2o3dc9HG0stv444fLzD6fm/LB5DbmTGJ0YzeZOB
 5P2Z4Mk2fN7smxmAyJjnpI6MxiwCNJekdEdT1vq6EnzXEoWmXAs9l3J7Ra9ffnnDWc4zPIHXfUv
 vIeCFfnLyn3O2rZjQAzfdinGjXy24egTPFNLUtxPQPd2MBu/feqVppcQf7+u9QM3RUd9yNZSZkX
 3XWash4hk5lOun+6L5nXEa1uF3UqLZ0vMB56OFal99UA1Nzx5hB5PgVfByqUQcaYvesKpSy2VXm
 kQYizT5WgBDmhXEvd0m0P+Vw+MxSzgVhDosvl3tKXE/iN9CYt9ZGkZXKVa/xJSYus+Foblt/ZxM
 zk7xcCp62cYFFWfqZgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5ajKXc53EIVE
 3G3PYv0tA04krkcsDiXxpRBcNy/5ad+VXtYd+kOxA07qLxl3YJEygJaPbGMvEZAFz7LXXWkmV41
 W2lSw3j497O62rIemvEQNEfgSDmCulo=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25064e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DwYImlasanY5Y06nIlsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/16/2026 2:34 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:27PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>
>> Hawi GXCLKCTL has an additional GX Malu power domain at a different
>> register offset from the Kaanapali controller. Select the Hawi-specific
>> descriptor for its compatible and register both of its power domains so
>> consumers can control GX and GX Malu independently.
>>
>> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> 
> Missing feature is not a fix, since this did not have to be complete
> since beginning.
> 
> Drop or explain what is the bug being fixed.
> 
> Also, I see no reasons based on this patch why compatibility with
> Kaanapali is being dropped.
> 
> Combined with previous commit which also is marked as fixes and other
> patches recently, I have impression you push things to stable which are
> not fixes. Don't.
> 
> Or please explain EXACTLY user visible impact of this bug.
> 
My bad, I will remove the fixes and keep it as a feature.

-- 
Thanks,
Taniya Das

