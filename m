Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305381;
	b=La2ezBxFFNVCU2InE6P2t4zNy68UZPX3d0LHFQ9JbAwOkdZZM4XFoNqK5EcQm6g/kDgJ
	 NrD/dQjbY+RuoMGzSUVXjZYz05nA7uYvEc5+SHbO9g1SSCamHJWz9typCWa4flFWH/hmi
	 AI94MGj2x1BGUF+N8VBPl1wK+E6eprm6T/CWur/J/0z1DkB8Vp9qvy+8EbYBsbINe73Ua
	 Bqx2Vsge+he4dgcMyla2av2ruwEGYKKp22TGLxjSffA2O+GyfCdldyWYi7/gDoKjeA2a2
	 gtcHwj7kt1fHBekas3eAJBFKp7e8gB97IXM9MhUvXd4VwXal+0sKb39gCBk+/Vw9Adg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
	b=WvCAlD3oKW1ANjW9nEQbvrFh9/ziq5BG/b7DXwkQsVfQZUERxCXKL3/r7XkqZZZbWw+8
	 CyyAs0twOEywKFLRJ7SjJw+Gp87Tfnvg1RRfFkhKpVdh+dVzhUU7a6P/Wmwpzziih4xtz
	 uVu9XGt+6He/BtdrHxkfrEYxciCIFJjYP6ipQQamoQH3BGrvkJTjPGMfGZVGAwhOKDudD
	 Z20yFrsRtpuDuIkq3O77hkiAC8zQS25hq6C0y8x937AF7eK+uq4Uu5x0w6yoRjDQGNzQj
	 Mf/2FCBvf4btJl8BdJmRGc6bGMe/N7K1O7uQrI04R9M4mSIJK7GKYKEEDhYFNGnFhHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqzAghfv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITGSIQ79;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3187606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3187606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqzAghfv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITGSIQ79
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGe8l1494688
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=; b=TqzAghfvNjJOVADr
	/CECP7ReiIetzhN18Mwa0Gtf2OBH8oMFHQTqvmEIsQu8cP6VaqCCD8Q8Ws0x4YUv
	QbXersA0yMMSD5YFgSRlSRxb5VMC8l/UofpwxOHe6kA8RojYQQhbmKlXs0qvX0eb
	WHaxS+1R7YRO4nEi4wyUgBeWbIBDPMrgqlqlS2qx3cwbeq2axbwHM9AmKIhTAtAe
	JglIXEM2mHdhrKSDKMKo/h54oWDbtPpfLzwrG3QNCxmdBxD4yakDhGpKfmVUATaN
	36pE8dY0a1dFChI6I3mczORyshCWTIDTFg5+xEijC4//ThN9acNbYib0b0j5jEiQ
	rUruKA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdts1n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:42:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3960dca5so138073085a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305379; x=1796910179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
        b=ITGSIQ79bbFJJngSyQHbsbmrT3KcVvAPXelzMSbbqTzRz5jILDSiX3BZftYj79cA2n
         fkpK4uy1a4gQCZABGoMcnGDxxyoerPCLWZqyw6xD76IMNh5A3t0QYhz7NSe98uBOVO5+
         B/B4I97SlbfO18nFlMuyVjN9rAYWeDcyBQDEdC9SonnEy3c44v5Q+0BvhYw/Kzs2+JUh
         r4c0P36g684o+E+SvQr8bpucDY1BAUrxINddFKi+MoVtxHwavi6OTDHSk6jdm/1AAwcf
         Y9sSARZAHDhw/l9UKAWXoykr0r2PqW03RShyT9wlO0a0PlyllMdjqf3RRgCjxtkyas3X
         mGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305379; x=1796910179;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SpzgnLroyvM5948aqKxAlpsc7XmubmEAh66fT/JG6M=;
        b=xaubzaAOA0+fbj34Xi4hpypuvnXiVHa+oR+1Kz5oL6tIBbgjVAwixhZfOM1pnRbFsv
         lhI/hrBOUX/kMhJFpWrqDdImdTsHmR3hi37KC+qK/VU0v9tCzx5MG3UKt3HQkqnnopSH
         8iu7FnOYr+PTcnl1RdARi50ynbAVw9U07SCfyVj3NLaV4DeyTYVkbcyQGm2oCaulP3Vg
         q2mZnxg0SqhB8tcLYPqgU1SB03wv5IVpwCs8mHUKA6ABfoBVO+4umXUIOqs5LiWbVTTG
         BJSEOOfnYMtzlR8NkyfRsxY3ipA93sHt3KqQmVVwDua+Olzn34YnNmTqq9cBN4gVcRCe
         dVYA==
X-Forwarded-Encrypted: i=1; AL+hErHHzyAedGCbCZw8AnrkIcJGt0cX+hCWlO/U3GWX+uy2kMEF0/4u7z6bEXe7LtSEjZNT+qbazsb95P+Xxgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q2a4WHnXfA1qV0JQ/X1kEvkILN0aMZFcA15r/oJpQcqxvoDS5
	l8WGasrDna65FZkLlp+2I7/pZ2WBen2okOpyz0YM0gfvRc5sYlO2JuxlS3Aj8j5cBGJCDclo7yF
	cabT3uXm6J41K8gp2n8oRUBm2VOjB9aFSlGJhCtwJlZgZzXPxaX9pk0J7hRPo12c1Izw=
X-Gm-Gg: AZFdTZf58CoJp4csecJhUKMnOF8ZORaIfNXTm1p0BE4JE3bTWdZn5JU2ulPCq4wMHUK
	yVaakgdLdxFp8UdYStYM97HxZRg8GJvG18dxoYpMK8EGRpPfPGqKOmTOYmRj2fkZg9G1R6ubrQA
	HdAPrKbTXzeCX70KehXr81My9FLeUoXAPRexA0b10Rn++IJyNFYmQySHVLR62htyLjv/Rp8rVby
	sC+fk2BTenVV0RWyfr+DgkhvqKrJSo7lKz9WCIKvuB4nHnqILAZbi12FcSU/7xgeGbRRYGYc1x5
	Y275jI+MLW2aqCZeC1Lc/1d/KM6TOVTEapY1+uXPzrSNXt0Ny3vmcqMbSJNiGrYdgn/X96K6Pvj
	56KZZe2uQCFFJQlAJv9rimEhRKZVVA33NL+EZBnJPC6McipU1k8Wfb2mKxZVOFv7VWU3aqQ==
X-Received: by 2002:a05:620a:2e2:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a741bec8cmr269611785a.0.1796305378606;
        Thu, 03 Dec 2026 05:42:58 -0800 (PST)
X-Received: by 2002:a05:620a:2e2:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a741bec8cmr269606685a.0.1796305378087;
        Thu, 03 Dec 2026 05:42:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm18003777a12.29.2026.12.03.05.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:42:57 -0800 (PST)
Message-ID: <e04bcedf-a41e-49b3-b529-0fd2cd3c02c3@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:42:54 +0100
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: Add sdm660 cdsp resource descriptor
To: Nickolay Goppen <setotau@mainlining.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org>
 <20261114-qcom-sdm660-rproc-pmdomain-v1-2-980f956e5154@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-2-980f956e5154@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: p_zN9E8SX9qFbtMSWuDDs_IESKu6YeYP
X-Proofpoint-GUID: p_zN9E8SX9qFbtMSWuDDs_IESKu6YeYP
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b1171e3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=ObfWOrbxz4qQoeE2vsQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/WI0e569xfxL
 2UEneUzUbHemIFv9THpOGOVh+pBICEVKHh7dLb4GMW/bUW7aZJhUag4GfxvlGKZF2v/7hGaf2nC
 QvWfQHC51PyMTnV2rJeU09CVt9DTdCc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX5ykJR1p7Q+5l
 gVffTWKK8FbhgrRBAFeOSlzmgEt0MG9vpSLxvgkraQhy0jcCf8EiNKb6iZDEEU1ell72dwyD1xk
 SP+hE31FL0ArH/2k7jIbcwLNiBT9FfB5JQGXrTmWD1iZSrsSEh8MIIoJL2pKwG5ZLsdXCP+7cRm
 c3ZRw+C3gHQuUsZtAdob6DeSCLFX23FiV1KxQM145GzvIEqXoAe/qPddYvLXTFss8Lxlq4kH318
 rRCTONBadxee7jHNNT9Yz+qoOIWe/99bfeLbeVBCq5LsdKhl7EeNnARRjmr0CMJPHvjCyVe7ETp
 9cDivTgRekQOdnCoy1k/rSwPCqxdIvkUL/LBbktVziuXC/Ij8A3Th4PikCVW8/wzyGhYh77Ob1E
 v0J3ZKlhF3QOFMjvp7fMXnc+yXtvzFg1BYbVwos2xztYsuCiqr3bI6GZYf4l9RhhAnxKZj//2W1
 nqQpz5Q9UTnpwmLgsxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/14/26 8:23 PM, Nickolay Goppen wrote:
> Add an sdm660-specific cdsp resource descriptor to support cx power
> domain for sdm660 cdsp
> 
> Fixes: 950c74fd6cd80ae6773aa3bf4cb4321b83f194d2 ("remoteproc: qcom: pas: Add support for SDM660 CDSP")
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
