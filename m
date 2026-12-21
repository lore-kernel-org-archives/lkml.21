Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851737;
	b=Mrv5RZEpB/keuodGtbKcnPQhpxk+FHYyERivU+bYvTz4XheaDaI84Z1lRJNmIS4984vM
	 M13Nw4B7cX1N8e8Jh44+y3MM8SdL3jSg6C74Ivlor7mtq/Wjga2odgsR0aK1JfgMQycb3
	 fW5BPoz0v/oQTJBoG6VkilQD6w6pTsfM5YSAaUduQbbaUVgbpTa9/y8tSFMs4J7Bdgzfa
	 Zwn9zFQPqEy/1lVULg1uMqadJ3TUE13Mmzi/Md4Zvef6zMJSNeyXdfU/4Lwtk2R0somlc
	 qeR1KfL2MUeizZex9tXlZk8ZF5nH9dmuzfBqEGPclmgWFTtOyZVKy1OkTzYkjaqMezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
	b=Q0m/lGCXD+Y/Cg4wLVr1sLLVG0owHDcM7IS0TKE2euFMbuw5U4TbpcONn2CEDG18z4UZ
	 GMun4F2rcZ6mItGq63r3K+i46ECx0lKMWC2MeQohhmIVTYDsA9SgR7Zta1gk4EYrqapbo
	 gb3jwaDPkIx9dNbTsAexqicou+F0cEJHot5tfz1KfTnhNS/rKDrqyEWuO2qv9ClWTAr9x
	 tLTxGU5P0EKQQHtNh7EqXwBEfwXrh4r7iJeSKHOhMkfBUKs7Sde2YV2ibUBkLXPXl0gVW
	 HPH92JTk9voAhQTNWk26P7KrZxXzQjcU70sLfPCirwBKlSSQHufzjxu9jFDl0qr12eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AYnL15nm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a++Hkod3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E552606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E552606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AYnL15nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a++Hkod3
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nk531657384
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=; b=AYnL15nmTCq+KeNK
	4aIGqnwcf2heTm9FZ4Y9PV2oITHzSo3bWA/lRKUQxQyHQ01VehL96afWgbjXhzpe
	ouUwYfI09E8sAadJAclFKT7n25sjjb2EHLsKW5NzM7cL051ntUlvk7MFcAhKGARa
	AOShHCdUX+tMtgrv5XBYmivUSLpSFOZckOOFB/jY5aiYeR2geP4vuZIj9/o0dmCk
	nHiCEXn9SJxRcYPuPEWNw1PKtcXlhshGzwRuqSfonyYbLNwDqGj0m5sEbfzcKgwU
	fH3TsowHH3TGzYGBd33wyUSordxToBMdcgNzujEusI5HII249TxlBX8gejzyTq+i
	5hDTlQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgehm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:15:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56075ab7cdbso4348321cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851735; x=1798456535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
        b=a++Hkod3eUX5bNlQ44zIz+mbL61ffXs0b9tupHug8oDL7m898CMDFOl14mfhBJdlwb
         In0r+Ck8SvcakcCH5E/HnR3BIGfVXPlWa1EOt/gGOjSePOjMBMezEdjDV5PfDM/ngOTy
         StnVBOtK4UYV8+9INZlSRBoyhdSqOUjqJwaPBEDMUA9isVLeoyElIpgCBLNgUqLGkuID
         fsuc/ftASIhdjjcPT1zO/SjIVgamg78a73oo9DmOhpua4Jb7gJnogy7w0coTdG1quw8e
         0ACfgfhVczqVeOod9lgwZ1X2DuZs3JfH95oKR4U/+5u3XRwSWcz2aNl1KmWNV/m1mAnU
         uejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851735; x=1798456535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6k/b1v0lP8rQvNsHZXXvZC2UW4lTX0rsWUfHeYfSS3w=;
        b=flJeVVzf4twYwcIC6yxZVlskLRWZyz61BhnQBTnpJP+X9G/68T0+3OC8r4AD7JCPZJ
         eiKPUMY2oB6OaXMYqBiZfiHZMUZpnVdF131QHoYZvAc5K5K8eCnT9/OIgH4uETrDT6Il
         WhW/yZnuUcYtsD1kZaai7b33M+mbYFAgX/SfJD4KIB98uVdJYxqYDRn94SJmsX0Fvi55
         7I7fiF+kwFmsSc6F6tjsvm9gs+yYCJmts0RgOaPSPXZKHdqfAtTJnsecz6zQcGU4OmKN
         BAy1SFcrWi02o4uaJdZUS4M3G+PUG1NDtzsX2WiLT6ilToxqTFutdBuBi3BzYPVG6wXK
         tzzQ==
X-Forwarded-Encrypted: i=1; AL+hErHxoNqXtpTw9rRd84tCy5N2TkB1jk4J4gpdh/tcdH5MVgMngaH/NdlJ7wSQ2HjO95e0UNY8cnNgKuTSR4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnetIwjO8lSCy0OGfCVgxPv3daKufgmDEhULfpzQ/0cUBBGrOc
	WoVoPGoMv4y5y0DJnbwL71oHNoTWjBWv1I4W0XwWLW0NjgwVTd//oKaWWogCfLISESQ8DcgABof
	ydC64LLq63s/eGGJLB44ZBCU4cCzMMCtTiQEdIF89/cVDRYuPiJTQyx9Byob8fn2zVjVzPfEFcF
	s=
X-Gm-Gg: AZFdTZfksDaqVlVIfbGT6hxiA4yHZGFpNRl/M2Q3/WA/n4anwViIBDxVX2yfg1SLrLJ
	Kom8JuUssn3D+CveGNSDYvgdwuJKdDVs9tsICJpLlHPgcVh8igo8X5N2YhX3/61Hy93SBnR6BXK
	3fhbmDlxk8z5HZrdLzaYtolvXIHs5Y3FEKcwdJyi7KUQLM/ISoanp00mnfoX8ziNvxOcZbtfPsL
	vcy79UMaalLBo8LkAmy5ioamSD036TxJAb6SLHcdjv6aHhNcG8h8Mkn7oYXDHu4BA1ct+nzHhr5
	wmtnbYllt4pvujmgs23JBd1WtMLzfzDPFghbPTVJDlJHbXIK1t4/j+l7ydJi/2hWNuupriqZRWZ
	b0D9m2LLuJ0fuN9BlV8w2ppHqBJkXw5yTLK8yTTNbIp2XroQA4G3oqNM1htJHp0e1VNWkLz6vcn
	1yYmDUSg==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr127221721cf.0.1797851735332;
        Mon, 21 Dec 2026 03:15:35 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr127221121cf.0.1797851734710;
        Mon, 21 Dec 2026 03:15:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm164616066b.81.2026.12.21.03.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:15:33 -0800 (PST)
Message-ID: <59a1e74b-9bc1-4b85-8018-05044fce847c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: lemans-gearvm: Drop duplicated
 reserved-memory nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sashiko AI review <sashiko-bot@kernel.org>
References: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b290a57 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bq7s6sOGaah1R2P-7FkA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: cQXyBCecwhaJ2s9gSDxYQcjHrzRCjGtr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX+RwZNHzTMbdg
 TfCZWBO1Hqrw6l0S9/EIwB4ZluPpLMSLVJvb777JkVsdp4QNlN2+t58T3s7Jx90KS/zZwMNr0j+
 idvNf58DluEXwGk5JV6aikXYGOGlXLzyza0t9ka+BEffzHtVwbFRcmXq3KzeMfDbbSOQwCXrodT
 MFV++QfVKW5kitjVNS0d05jYS8s76PC3veNxvROFeA19qtnjQ679McS8HvE/adMctM89JLXqcxl
 Z0xeETyggCfmj3SxLWEtHKCMc+k6eJ8eMZPgLz13y3WsMpeQ7iciAfsgBKkAdGYF1PxZkp5ecFa
 aW+6uuw+nqnLeqJV/sREkmyj6xFVCmwyZSUVIIzmO6ApBtCNfoIQz/8oa+EHjOL0o1wOUt7+5CK
 jwjNhmh9AmH2YWEtB1B5DkUCaiHVy3FdKuFgna887RoJkzT/lOpAW72q4RN3in7jfY2JjM7RwRT
 hNMZUtYyp2jF7R7N+Eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/t4cC7u7UjUu
 PkffYbkQzf0Jji1EEHXI79nrq9t4pGr9sup+Inr13T4A+Ki5V/FDLQxBQOjp/81MibnuTGqaBz1
 7O1kRezl6Fz8S5e5TJmPm3GhHCDRelM=
X-Proofpoint-GUID: cQXyBCecwhaJ2s9gSDxYQcjHrzRCjGtr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On 12/21/26 9:29 AM, Shawn Guo wrote:
> lemans-gearvm.dtsi includes lemans.dtsi and extends &reserved_memory by
> label, but redefines nine child nodes with exactly the same definitions.
> Drop the duplications.
> 
> No change to the resulting DTB.
> 
> Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-191976@kernel.org
> Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com
> Fixes: c1ef028799fc ("arm64: dts: qcom: Add device tree for Lemans GearVM variant")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
