Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459792;
	b=qra6VZAmBFt5aGQHn3pWAqR1JBLYVhATQFtMLLyG/9LUKM67g5KIE7atzMWO3EaOeKoV
	 NZOjDbntt2DDrJwR0QqbHNx+P+FNOJGCCTNrjGBYKh7qvc1kix8CaqZ+W5VeAyScPx62B
	 7EyNT6C6BWGV2uKu0Y9A8/o02iyqGAE1ZOmt1IPyRrndgiTYZQ5XV/tbtjeck2sSyozlg
	 9sAVQJynMsLdd3XNLa4+5QQW0TXVu4czEHQhZ/Og3gzlaAuEQtX58Ekt8H6C0MzTIOhmy
	 nxIb+xQsjTujQ1OTwaQhD7wC8CCzJX0cVqsu0lZGlxldFZczx1kvxLQQ95UxhqvGFEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
	b=gxoQguU2FrUOnscKESeFuM8W8uFJ1l33229iLoP1tCzqvfvo8kx8RaFLyB+CB2UE90GM
	 dbJOpy55bb1rNr2Qrhz0iYtVSkNOyQFgRRoS8qWgquFtwhzyJH3bq32bK+TLUgkfe+EeK
	 faA/0erEa1s4BnJ7L4IlRmpYqvK5aG7pzqP5VHRRioHRhHYsikRpPXVHcHTb2+ylb3gju
	 l9x8qiBJW4BFLxktYzziINtdINfu93o4PZ5BnThsjEFXlJiepbGTcQDtvvIzXoQ8uhavx
	 BvbYRJ6V/eMYwhCKc46CwAIqxUwrGDbvZVmDvqx1PIAn116NjUJxy/NtIp0SXx23XxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBRPbmCH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d4sqG3m8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D943B606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D943B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBRPbmCH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d4sqG3m8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpbci3148156
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:09:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=; b=nBRPbmCHVHL+z64M
	TsFTFAc0QbDGimFf6Ik7MMLNvpqQQhjhzN5nYIjeTYPWmbVagRMN6hfn3Q456YsB
	b3VH2a+sct7Z5CCJDRv2naiNjF0OmrhWNJCjeSC8Fier8o86zWaMIhNh6tVDE2Eu
	deL1rP5aaw0iwhSK/KqxNjSD3Ved/EYS97ub8kUazz1jYM2GewjHND+9n9oacd/O
	rjcQsKGQdPLXBuprwQptcmCV1vgUs2YQWs/7hrqsy+K7Ea4Qkhi7mpAhZhjwLO3W
	Nn/tFHPPaBo0Cx2nD8kfZyrryEB/r3qlPPxs9QP82Y3feyo7yRQDkVO+ApIC4ogF
	FHts4Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0w3f9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:09:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso2734026a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798459789; x=1799064589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
        b=d4sqG3m8xpDrTc0Z9IXqRIkDK8jsFKU1SltfVfyYCc41X7YF2GLqNSLMSh26Cf2WwZ
         zT9jM7jzbQ2j8mn3SKhGNG5g/jV2bjRlYYPs8x7GGfBE0E3+Yj7mUj5Zo5dDdK3DqeXU
         pnMVxIxoAkY06+qj91rryuPAwuR+LZMuJAV63aBx20COO2YNJxoO37MVWX0TeG9Ogxsc
         yiAU3vF8frX1nKXv41VFOKnmWkg3yzG1zjXmevRndpheXvoRnXI8fJuKsgGDXzdTBT1m
         lDV7C2IrTkk/MoDrdqcTwDqkabsbWu7XKZT5TV0AVyc9HvtACdfvCarMD0//81wqYqup
         Sj3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459789; x=1799064589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
        b=bx02Xh4WvjDq/K3LdrHTRLVTV59x9R27/B9lDJGE5um/Q8U7oFg47m1alUlQLa4KkS
         pDknBgdZINfBv0lPO3weZ6ysTfuLVKUsd9nDXFkgArgUn3KgOrgAhC3YobH2FQ3YWshs
         Vq8B7GT+OsRwQcZ9F21F3S73GJNRo2Kp9wwHZ0YiSVR6FRgH1BZApcUPWknwLF7gdYn0
         hHmEfvUhhZ5ggrg5oq2kRWOiFuw0QevHKrxArU/rQsi6MMCM3GCGXzfkob+CRG0KL+Ld
         DSjxOvK9fJhvBz4AeDULILxlMlBRW9Ls/Qa76P3du4QyCXXUOtAi7FRKbfs+hAbddKfa
         Z8MA==
X-Forwarded-Encrypted: i=1; AL+hErHDiRMz0V4jhDQhDHn6H0M+TUwgy4tfaL2NsBgmhvKTy6Py1W4VWWlgRbuTgHMtS4bybMfM1ffXkVHd91s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZJ6GwpQBgGu5a8zG1xv2I+TzLJ4sBBzPyVG3aIawXhjW6N7dC
	RfctFESkZpn/GxqECCcfCkQyvqxMLYEOx5SoKj3QDQx4ASB/vRzaUKB6vJt6mDA6RZuIQbnBJl9
	Nf5k9Q9DGlxoJ/SkyygilmWRLVi2mDFjdg2N1GxyVwc903CuPg3KKRTNRG1+fN+xmXCs=
X-Gm-Gg: AZFdTZfPl3j4FGYYJ0IVn33EjVC1c/tFwktOw9f+GxOhZdLF4nWanyOnrxCKF4C6U0b
	nt2eoRH6uiNfJn8JU9d8ID53Cgmcyn5LRsnBu+SrZ0AXXfcithcALSXIp4K/mizCqbtLn2ThlTH
	AE+zvemwGUqa07Nl1gsBIQ2ojtqIyhGEiReLr/2ehFrHYqpy30ymy4VyFzbb+JrZrEyRlIeR45q
	QjqV1W0gxK168MEKws0gVcDwoelVjzFONc6PTvuRJxTlz9ldd6EBfo/6jv0AEJ27pjYIavM7llz
	7EJ2gSBYsKL6etvGT1AflydNLBMWBh0YAnN2aLshVob3qr0UUxnYjK1yuQbml1rUjpltLYgsoDo
	s8CBHW20UbsJEfXTx1y0Z2Gd7wLrBvmh3FhPEdci/lBita3wLb+k1HFeIp0VHKcunCIei88vC5j
	uX4Z1yB2NMKJAz3pbG30hARVVp/lmpH7QVCtHKQW56+rR1yat0MrgG+Y2GvOHFw+vj9fctEaBz
X-Received: by 2002:a17:90a:51e3:b0:3bb:f75e:80af with SMTP id 98e67ed59e1d1-3bbf75e82a5mr8009343a91.52.1798459789113;
        Mon, 28 Dec 2026 04:09:49 -0800 (PST)
X-Received: by 2002:a17:90a:51e3:b0:3bb:f75e:80af with SMTP id 98e67ed59e1d1-3bbf75e82a5mr8009321a91.52.1798459788606;
        Mon, 28 Dec 2026 04:09:48 -0800 (PST)
Received: from [10.50.9.225] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm46880998a91.16.2026.12.28.04.09.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:09:48 -0800 (PST)
Message-ID: <c7e7a6c7-69b3-4e2f-b39c-df5e091acf04@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 17:39:42 +0530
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
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL
 granule issue
To: Konrad Dybcio <konradybcio@gmail.com>, robin.clark@oss.qualcomm.com,
        will@kernel.org, robin.murphy@arm.com
Cc: joro@8bytes.org, kees+treewide@kernel.org, gregkh@linuxfoundation.org,
        dakr@kernel.org, panchuang@vivo.com, prakash.gupta@oss.qualcomm.com,
        akaieurus@gmail.com, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
 <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Content-Language: en-US
From: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
In-Reply-To: <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b32518d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=YoVGwBRP-YAlf7rai8gA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NyBTYWx0ZWRfX+KaaByRqHYkB
 BfJPRFs953Da3jUDRYqbh8YW9RNa0ZEklP/REDr19nECbGrZ96lTlfF8GWEJGGwNIta4orao7Ma
 2ZlJKHvfrjxO5yNs21Sl9+4JiogcdMw7ArL3I1hi6YSMC9Q9XtsDJ/W7Z2T+ac11P1FmS/3PVOk
 z3kfYduxcIJ2yNt7HTC136QJf3meJ7j5oTORltiS7ADoeT1QNfF8Kbe45YvoOLcEgnjmg6kmAJ1
 Y9rfbaPI3DruShQTAa5iTekO1/vPzLaTJaeom5Ub+fp2JPlkkaxcOaEGoFcnE1H+nYw+f1cdJyL
 fPj72+QYzCeInz4JdQO4aJ6ksJOmD9qONT9onOL1HzwGp1n7xwswgTqOIsfjnxJ++YjawTFFidM
 L2prc7VX5s85bUptApj1kK1GITfZ9kUMpnRKcpp7LSe8AmTTFJOpTo+NsqvE5h7xE+l3WukbAnX
 wkZvyep+UypqYTh12gw==
X-Proofpoint-GUID: GcEUJGwTSL57smveZDdMoz_oKycWp9qY
X-Proofpoint-ORIG-GUID: GcEUJGwTSL57smveZDdMoz_oKycWp9qY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NyBTYWx0ZWRfXzHjYtJbZoPF9
 vLkGdLwTOWJK6iygoQ5zv59+LP/qcPm3mcgTuUX2ILXHhT2TjAB9DMkqWa8dAbPj8hwb/iHJHDB
 XiHR3WpqMIAHZ/rHIoDtGTD8Jneu6lY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280047



On 18/12/2026 17:25, Konrad Dybcio wrote:
> On 11/9/26 11:22 PM, Sibi Sankar wrote:
>> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>
>> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
>> base-page-size entry at the base IOVA is invalidated, leaving stale
>> TLB entries for the rest of the range.
> 
> [...]
> 
>> +static const char * const qcom_smmu_500_tlbival_errata[] = {
>> +	"qcom,eliza-smmu-500",
>> +	"qcom,glymur-smmu-500",
>> +	"qcom,hawi-smmu-500",
>> +	"qcom,ipq9650-smmu-500",
>> +	"qcom,kaanapali-smmu-500",
>> +	"qcom,maili-smmu-500",
>> +	"qcom,milos-smmu-500",
>> +	"qcom,nord-smmu-500",
>> +	"qcom,sdx75-smmu-500",
>> +	"qcom,shikra-smmu-500",
>> +	"qcom,sm8550-smmu-500",
>> +	"qcom,sm8650-smmu-500",
>> +	"qcom,sm8750-smmu-500",
>> +	"qcom,x1e80100-smmu-500",
>> +	NULL,
>> +};
> 
> It's not inconceivable that this list is mightily incomplete and
> finding out whether a device is affected is difficult, or at least
> very non-obvious..
> 
> Is there a chance we should simply apply this workaround to all
> qcom platforms?

Hey Konrad,

We certainly don't want this to apply to all qcom platforms. This patch
tries to cover all SoCs affected by this errata but It would be missing
SoCs that are yet to be announced and a few IPQ SoCs which I couldn't
identify.

-Sibi


> 
> Konrad

