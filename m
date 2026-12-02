Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210449;
	b=aY+6RL0Aj8JwKdmdKA16CLufTpLHhU+dfAk4GftVvApbzO/madjCHb0xZVP8Iarsu8fG
	 B9UwAbjM7CvRCrjAPx1xlypoUIRe89TH4knDUvulnL9snApquYFbU2cVaDs+CbZsX389Q
	 yIwVy0Ydc07rnLSmXF8XH+/wDosbRMkKJD0w351VANV5z2ueNhomxCSxbuWlnp12QguQe
	 GLQhXdkmTHvnd5JoHrt/jcdVkhve9u0Gq996588yOHRxK+XMlzb6LAkS1Q5NALdE+zQ7B
	 RclkjvTEL9BtcZ+CwbcMydhRj6pkOV4go5JU/izeoSHAlQttg++czCzl5nMmHmiCM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
	b=OMwilCnaNREmEtKJfDeUATf+qFTDm358rz1KIy6bFenYw0ghL/ESFp0NbYVYkuP6m19K
	 82LAcEAXmQ0bRUjjjaOmiagY2cRDr+ONlt9hbbACxSOmJXMNV05lg+w6KYweHS0FVk/AJ
	 LIjU5NOsAm/sAXLpl/crKTG7KXxnFYQSZxgU640CxRAnyZ5/aXko2KPfVHXqLbhaGtAQ8
	 76kCepCzb76eOszFQZlsQNbv/3ZMrA9lB5mIy9egSnfv4dxOynT6FnRs0caW/rLTsRmSI
	 OObOTWk9fvPzjfuxFBRsTRT36uXNSvDuSM9jjCr7pcHh7iNSLqlKV4yL1VaEWvp2l3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F65606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGi63829945
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=; b=NWs5mKmgH6xlgZCt
	XJ6LWF57kEgl5E/cQXW8d0yPwm1XQ6I8MCOUtiyw1RjbblWVwSmbFmuE3nTIvQKK
	+wW+H0vfzYZRrVu9dMJXnKPS3pWwzj6RwFc7C3Un82yIvzFOiXRnCslp2jx83mgu
	M1cXFabrUYxRe0APNKfEoP8INbzrBH61r7MByqL+y0ZKqsEF3sLnu6fSpSYXQfZ0
	Vhrj/IY2xKhbPv+cz6fa8X2Z1Fba1CzQMH/WY84P5CBlo9hlr5yKxj1UrcDqg3cR
	7aY9K3YQjfwgTgni3D/rFLw0J9+XZa9qiyc7TD+cxkrhToOJA0LzlFbChXlSZ/Tu
	J+yGrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k8s7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:20:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949d87937d8so74875885a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210447; x=1796815247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=NSfD2CHOKV5xJo7t99Pkjzk2z71G6Ns9AhQhZ/IBWx5y1dSym4VZ0kBHpm1hLqUtyY
         YDBIrv3xJVW9458TpnoTocP8SKzUAd+6RLfuNQsaGv5dsJcRrkElUX+YWL0dF6Rvd1Ih
         5JoqR8WMw+gHtKrS+k21b3zY442QlocU2hfrvL/GW995IFE1M+4Gvg8RcnwR5tz1PqnU
         qem0Vsv/3n6UqwU5t50lGj2OHjw1pU0mhKeA6N0ygFsJVw1ZOlGavh6DtaHEQlxYLFVh
         7IJUggsfeo6sniMslGf69Tuyo+AvYtreTAUzqgyn8pJBj/Fa6DgwbyXSd5ExSFbWxDvu
         rC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210447; x=1796815247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=fc4mMBMyj8xcUDn19R88xxKBBsR27q+op9rwv++BymsDdb1xBwpu6BRSDKmYBVV3XO
         HFNSaOCFo7Nqs+4sdwnXx5JnokTA4ZhU/ZeCFVcKP2M4RIBDjq1u0nQFGK9Uq5cdY5zK
         YVqmM2vlyj6A7EH1BO1j7LgEMXv9lXq4pTkg6zFerDaOTb/m32J7bSYMeeRdnBOJ/cOy
         zc/RoA1jMgscIe2bWFm1admFI4GBS9Ow2ba1nh1LqTX2XvSBn1DxvMP0iCf9TukdrpWZ
         o/o5O2KleZcu5SpbswRO3OeT7+7lp4/NY9x30BA3olbj8xn1AjMK/BIFF82iZVO82CrQ
         lZSA==
X-Forwarded-Encrypted: i=1; AL+hErFARB7KB35qGglqgbKnVGBXR4lBAj8N6yr6cijjqxFCrjOA32eKD/H+9lxt2RHw1h3FlhVWcKaNFrkPWSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wBwKdaoGmhjMKpSx4WEbDDCQl2jOOYq9Ce1lxbFcEBOH33ncA
	dsKU9IjqwUYUz7uI1T4J8gBuuL+Y7BFfPREmmyR37F3S5UrYO2+E+VNFzz1tsK9Gin78griWpL1
	elxOAGh1/vGuTMkJezJocTORTjOVAZ/KBMBgTJUZQBSvLjtMBtgM0LNoTLCDKb/dkDU4=
X-Gm-Gg: AZFdTZds9+dwHgsHBxMK/9c3xFvnBM/bUHrkyHD8Vc1pWMci1Kbh9PhGJctKcvNkkl6
	V35HPu73yaPa1WeO/kInr00qVSOWdN1+r2cnpLqQLULhnVKi0MhNc7kbCaUN4hnyRv7vnph3VBB
	qoFkkPD5thZ3e+Mq+p8+2VH9XDaWB5xLPi9UEh2ZmkIuK2T1+Qfi7/YQpYhtAlN018a0Kulwkt7
	F6E25TcwurPoToujP1ljt0H1bMvndh1ro0djf79ntzo3lGN/oX5F5wnvBl9oOxbjYOq61t1tMw2
	MMddsZOoAitqFE8mSatjIy8YqSIGGP8e+vpW3GeDkQRsMMW1Qx0QIYIxaF6eFgywCRNLQOFkPnc
	RKN55pFGZIEVtxD5GIb4Z7Yv57zB6ZZ7z8XSZBh6LtmW3TcRLcdOlQUf0xYi0q5VI8O5lYA==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297702585a.4.1796210446957;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297694785a.4.1796210446279;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm16270024a12.1.2026.12.02.03.20.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:20:45 -0800 (PST)
Message-ID: <ace21a2a-df5a-4158-b962-9f39fab8aa4f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:20:41 +0100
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
Subject: Re: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Ziqi Chen <ziqi.chen@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
 <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: swVM-g12scMufWdRnzYgClcJmJsKNg4z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX5v92pJiYLb/i
 7jjlvLEWAbPPBh7tZIN8d58mgNQSUYqLJdezYkvfaqkpq8/ozfpbMP9UHfZaoq4+RC7utozlmqu
 yxqgqERwnn3nXPQlWlkIOcucQ6shzG8=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fff0f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=XYNQBLmXZCThkMBn6D8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: swVM-g12scMufWdRnzYgClcJmJsKNg4z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX31ETO+LTM8Sl
 IbvxZK/k/43uaKEJbt5R9WBbByEzgUNgyFc28YsyCzsbkq2+kR0ry3ywII8DMutQ6D4ILYSjtCL
 uPlFhzyGllE0OgtrgreqAeT8YnNKaUNobiUYyloubHNzxKo4F5RwM4GC2udzy5qDxUegh8+Yq3F
 Dc+So3jr+VYh919F84llgUXMQ6qkhwnbAMDEUQQgPaKw57GdcKWKPrD7qUtG6MWVyE3WAcqb5rB
 AueTiGYBenPLid61Dtc2LYR9sc4O3DRSqoQb7h5WfJuPgEwS9HkzNWvG/XHXrZ7CrC8d1mrpKmn
 OUDt4MiilS++CXR4g0X4GT7abn4tfNAOmM3Va0v+UcTrYYpqek2+ecS1Cl7Oz9IlYLQteoAdiF3
 Pcjrqz7/b0io0NleafK/UZNaJyP3MkcPABcY4IVyEhou4ArPCFR4BPaKbeArc2T+8pHr9BeiWAs
 wVBfQpEQiXIXGvgTlAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020044

On 12/2/26 9:14 AM, Giri Prasad Goriparthi wrote:
> The UFS clock frequency and gear speed do not necessarily have a strict
> one-to-one correspondence on all platforms. Introduce a device tree
> based configuration interface that allows specifying the HS gear
> speed for each supported operating frequency via the "opp-level"
> property in the OPP table. When this property is not configured, the
> driver falls back to the default frequency-to-gear mapping table.
> 
> Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
> Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---
>  drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cc6380ebb145 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  	bool found = false;
>  
>  	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> -	if (IS_ERR(opp)) {
> +	if (IS_ERR_OR_NULL(opp)) {
>  		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
>  		return 0;
>  	}
> @@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  
>  static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
>  {
> -	u32 gear = UFS_HS_DONT_CHANGE;
>  	unsigned long unipro_freq;
> +	struct dev_pm_opp *opp;
> +	u32 gear = UFS_HS_DONT_CHANGE;

nite: spurious reshuffling

Konrad
