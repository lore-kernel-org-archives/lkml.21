Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032348;
	b=eOajWgpWSliUz3tVzsykb8ZqwqJp/LWe4DDkwnIAggjJr7fwiTsO0Jm4rplHck1RN4B6
	 vppl7jBbzATS2qO4SoUNNs/7+kBWmL25731knYPsUGlZDyGqfhsefamJW4khvZJBmK1pg
	 VuqGUlEmMalEq9nk6BerswlcjMLBiBalwvNd4dytgWalh+JN7avHUHpkLfqVzhGb1uH4Q
	 s9dRthbGYMHfwVrEb1J4YSnblIY508xpxCc7F2tHcGvv3zvkoxhB+BNit2QuG3c3JtKp5
	 DHyjUwcUyu2hWBnAoDARZaNI+90LlGTXJRsP9p/VMiYhJj8r8ccPiNZl9po76UHLsag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
	b=2swmYbPMLlGe1ViyJRu/BaAW220JdDZk52Kh3iWaNc2x88vjXOYDnVvBxCU8pG8Gqrl6
	 nT4KNBA5Vv/rPLL53FquId23ratgPfbhUBaU7JVq59pmGat1IuTrdUcFNowWUJv26NPZv
	 3vqM65JpQ+nBpuN1dzQ1suKFKjuQLmh+I/Ogyyd5PT+6JtTuDVQzvAo/rmgdQTb8Wmpgq
	 AtBxdjXZUWohgClnaVnv0Mev63c13M7V0jah2MxaQ4G4HZmRixygT0o41kVM5SDO5rPY8
	 SozLBwtCYSiIr1iVXaDmMAFkBmcjSxd9Hg/9Cl3sWFGl1MMCXFfEfezyttbysVXQc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ig9/qqD4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C553E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C553E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ig9/qqD4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VBSH367338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=; b=STRgnqsi0MwS+WvE
	A2Cy+yhKIQ8rB62F8ZwHgub58tfL85Im8WMHRJ03+m+23DMfULLA/4U2VsexF0M7
	3MxVQSbGm91IAzaqVtZM7+bfXf/0cknlrfCxWx63ctDbEwMRas2gsGeBcxdUBV8A
	xUqoGnWLfD5DHK3sE8zrjR5a/bGxcMk+lT2/ZXhkcWmIIb1KNhh0/Oh1XGDUq65S
	mJ/0j6aU5BRmOKEkA/V8t8Omeon22MX2d7bJ17/y7vmHmJZKoFSQa3a6Ch28UyOI
	E7LVWSKJWK5WyRSdWR/1nCV5TTO1q3zjco8Ve1fQdd/s+1O9yjy4KeJbd6hMUSyX
	e71D8A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sg6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:52:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22400621cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032346; x=1796637146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=Ig9/qqD4dZ9fFdDJTLnlQOFDIKY95hHIn42TKBkkRYh+rm1G+QQZGcaWovA95rSy23
         VTN5mjwUTQMZ0mHHrDag/0cWB7JgGzRIVe+O00HPE7KV0KtjDsUiBZ9zrCjmgIdhC96v
         IsO5h4bWI3IQROA/8dq0C2P0uEzsdfVxBAVGEZ+63gd3UgTPlAWLLkJfAWVHmymwu9td
         agH4nofzUz4tiFzJqSuJZBt+1cP2MSkjrMdcpq52kgYFCCh5kIR6e6CmDsCcT3tNl8l/
         sXdMAwfiY07FadaOjvyQjwngX6d63AXxxxgzvklYcg/a3nmuKCZL1V2Tw0qrtxQBj/9g
         JBdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032346; x=1796637146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=HmneJjc0A3e7WzU4VSQFznFtbY/0LUivNXkN82g4cI1YjiePytQDnxaJ+W3tst6moc
         O5p93ixTEkhA0V9fo6Sk4mLRPWASVlvAQXwtTA6xPuBoez9ZEJXGXAacXXlJM8ryr0qi
         dK6iJ/dTeIQAISyr7f6+AtyL3hDZOqWdcmQOyItK9vgGnf1jP5gW6f/PZtMUKPX2lqKV
         LZv1XD6pFInl2vYMgHWjLxg0H4SBVgNaand0VOR54Kh6TyzLy2R4ue7ThuCaVvKVdGR/
         r+16EbVcASuH6wBtoe3/aDfQa59JneKBuW+LOCUzUu106ku9jBm8iaEUNec9zIg6/7dJ
         alag==
X-Forwarded-Encrypted: i=1; AL+hErHv2FNuax5IZEANOfiWiGtuRMESPwxfX3uTQ5jPK4Ub06v83d/O+Bq6bNxTADMeTSO6G85Onw8Eq0qukEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pmvrLe1q11ZZUYks4fTSaEhNpCZ33KM4NzXPdoIMIP7Jl8b0K
	1kJh5unYpU4x9CbmNya5K03QJC7gkbtR9AwZwBFQMyiZVsdR4IdZv7Q9ShvnPnGF1lSbpkr6uY6
	BvJ+LpWa8rZWkX4SDYV75jAb+z7pMVTx+N5o8JGI8MUIIoJh5GBwSMVgbR+hrsF9Dpk0=
X-Gm-Gg: AZFdTZcVYApnG8larDEFe1Q5w1GMIX4sIMJeJHDVEtZHhIRgiEuPIebzETRumhlFkRe
	ncomhzOEm6V1aiMBILF+11b9dIcsuoDaX474CZtkfnH+HfgcwPN1pwVg6E45Q+X9ps0Pd98GI+0
	9usPNm+mezFoBZDCV5+JlrFOqTaTM1Cy6QdZi+P4WIxeTnMwzUo4nGwcAvlr7QmVHY+6lZGYHcE
	T/2TCMBOhtXhiyNUdrHndJjsuEbnIhrE8w4XY+n35MMOX8wNVN8sHWaJuwQNR8779LFQZQO6lc1
	zCHPvVtOlvRPkuaZvCJDUXW8FOUASxYIGTcv16c0iGD9NVRNVdSi290j+9sUEyrXnHfS2WQshfC
	UamclknFMF7CjtX/yPobBsq++nSald5aCPlBbwX1EpA96zld0lbDP3UEU6X9rQ6SZDg03tVA=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508731cf.2.1796032346183;
        Mon, 30 Nov 2026 01:52:26 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508341cf.2.1796032345775;
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1130736666b.53.2026.11.30.01.52.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Message-ID: <31d3d138-f9f8-4289-aeea-e36adf2c2572@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:52:22 +0100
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
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client
 match table
To: venkat.yadlapati@yahoo.com, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d475a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=ErhbRJfSu3SVNpJovMIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: XBttRA2Phuk4LLrpZTc0Yn5GpD84v5G7
X-Proofpoint-GUID: XBttRA2Phuk4LLrpZTc0Yn5GpD84v5G7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8jvYrpzNnWbj
 SDFPfhVaXDdtG44+BtzbuIVN1/e3XBiRJRtYEP6lWj7GpIumQxoruH/END0HClrv9TtOypMueDi
 ra0WB80HPUbHYR5bygqWYplLh0r66mwfCqZvvMIfrTjjHkHe75bTjPnMgEZ0wiiiLRgOYb/t5ZW
 kVHfUBjOr/rjcb5whjvEOxayy7WWAH57FIpMMuCZ12X3PRpihtwpknraNOM7EpY2G2ef2lrK8xI
 iBe3aPV2dvGvw+tSfH/JdMjCjuWGLxQoMZT51sp44ku+KpIrnXktT2kvayyf+v7efjU7t6fAkZL
 IPwybmMJwKg/WRzR6vODOQk3fWDpKnsJY2N7BC/9Ie+LMxOzIlzvP2FNV+Apq74rzqy7E/NRHC4
 DGD2GbUVoi2ZiaxbJtfzL6wt5nam1kNG5Dl+3ID9BHBmE08w9MO7Alcx0JwWmZEEgAC3TXQWoUI
 WghWM5SrQ59rGlQLc2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXxczS5jIw/8J/
 0nE3hriNMKzH5jFGT8vBunLR0ly8qWBYQIkikwXvOlWw35DXk+xS706C7Wut2uiSKkboUhtOtb+
 OfIT/+QdB9/+riIVN8eyAhfwIXzghqM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/22/26 8:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
