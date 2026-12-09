Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807440;
	b=o78/va3kSEcqxaJTzRgGtWs0fyze6QzqeDErxpw5Ht5Zwcx4Gj5kiSpOYWq4MnIO1qlY
	 OtYRw09jZFa6EDyVotv7sWAMlqPpFHhi2NZzZStwsllwzXTp+TXbUu08CXcwHMDa/aQBi
	 j9KUtTc4b9gcLnMTJDBh3ePqBWU5fCcOT7Z57Onv49npBOo5t85Imi5RQmnYOxN9qIoVO
	 VCjvv35L3eoBujQ83fkJ9dTa7Jrc0CWucbIYtzmT00VjctZK759Vr8AlDPntNOrhHf+SZ
	 s850zhCjEMWUMzeL4cLWGTziMnS/5ondaWNawqPMKNBFIiv1JeRXmP35KELfYnjxtBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
	b=TObKITsOc379+HjEoPYzSTTMImA/HavXym/wS9G1g0WXgS3eOpn8e+3tmUTxPEoGAlwo
	 Zwyu3j4R883whfNH4ZhfWTckkO9izFojRfuTlibqbZGStrnyL9toPrifDl3CSYQFLXn5e
	 cNOuIGP2yuZu8RqF5oDL6Iz9Avo3ROo9syNlf2Af8ynmbKmKgEEc+In5Gbe0JBgeOV5qM
	 FFsA99bOZsK2APZfDsod1L5Ye/LcHfMA1hW68eVGcXQvl1gMPJzrzHtIJiwpuJ2UxuTow
	 04uBIQynMzNTEz2kU7QNogJe+3iZPvyvIUCU2Ke8C60//lk9B6d2TsmJkYQAw8kwMyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CF5606A684
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CF5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a8Q11842166
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:10:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=; b=Xp2Bt4k9jpHnrKMC
	BfevGEU4q27xZ0ZPVS+FtRwR4QMIxL9YzgCN5FugfaCyiV9HRfNZ7kXSQ3HP5yrL
	jlJBzKenl7sxojWzV3hZ6YJD3r4vGm+nv260w004JB8/lcN3a5B2YVHjEyEtjT+O
	Rug89HLy1ZVMkxkCGWmQ1cb+eFUvLvm10PXRP0jesa48CqouMKoGO2bLd229ysDC
	VxEF+hRB0IbykWOCzu6OYab/T0snJtySvvC47x74H/B265DSagT8xJbpW0XwJwP1
	xOBRuTF1LiDHlFEt2Ei0867GLb16FtGShE6/vKpUY6gWAcxLAMIQ3iYP77G/hBeG
	K8Wp2g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtche0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:10:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1396411cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807438; x=1797412238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=C4FrDTf2/xgb8dd9tyc1NGJeE2O0lXzxEpVPI1KBfTLK0qXFQpiS4Jm5xBJfc9yi1S
         14rJ3//jdmlvxs77v0Kb/RB+29lUNAEWglo6ZLNWt4EYXAWdgH6JbMM5F3FOh27EZFK+
         uJxSKmVoSFSN8LWwjJ1HxIUNUTUnWdlaglnHRUohThfYYtK8RJ8hHX+KXAGTa+sLPay+
         REjaLwJM2pd/etuuL6lsjGpMK+tHhMFJerYY5LBJfFf9nWQ9w8FuvFx2l5uFIdOWRHfP
         PIPVGF2VbH6Gr9DF691UxDUuqblpHPYCkVSMPE8qzntJjIcemnowKDw2YJtGxhXFUgbT
         Kypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807438; x=1797412238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=bzRVgr4/NKfjBpWELqx4ih3HaJDEr6PMrWuHHeHPjBh0uCOZwWbLJUPr/sclHqEyR8
         dorYEFMarhtDkGjOTXGaU3/G0/oEgafzVxFyFjPaO79J1CRFjB3Ra1ltlFSMwzthTJwc
         KGHRBi53/fEcsMl95hcaVis+qOo6MNkrkeR5ul4c16tivM/KD05whhyskC8LcrNGrkJc
         0UyiGE3kHC2zWyBUQw5dUJoeh2/Xk1QxmEOhvZ6tq6efMlK3ZaH0hYyTrDQ6e4k5Qbul
         xbY1DvnSaAfjHqzP8HtBkGCHn/rXx5T1L7lrTM2MxyzUujDpSQQPmssHPdO5EKSTyRdv
         sd7g==
X-Forwarded-Encrypted: i=1; AL+hErHWXu/D2neOxwAWEl/AGGZw/3Xxv1lqUCIuiuUpMLu5E4z5V7KyFRfx7z/ymYPowAeaC6MMyEu0Kre/Tnc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RP25lCBSZ92RI/u61hA6StPC1J8GCppQONdUZobnqodyFsm9s
	XDPw8QCbzD65e3MYp0+xQgus62VkiGrkA7z0y71jMzBPjrE5V967HPoM4GkPTjsRLkUCc3BO3b7
	+FWsuUXaHMdqN2Uzpui5jSncMywBRu6SzT9qU/CuxoEqSJqqt4qQNneZ5BesZ5z8PdDU=
X-Gm-Gg: AZFdTZeRXVI26U5V22/xR0DegEojEobbmO0zNpi8RzXiPsg5VXpeOU5IBn/03GN66F9
	I0T+9u7IKM3o+QvN93Og0he6OiFW6kZWQuBYhxwes2zw8528seGeEreYu/iK+ISU39M+IH4ELI+
	IckxL33JzhFS+Aw0ZnNcNg3SE+lbpkoPTrlmT69GVR/piDLZs8HvtnAbVlYqIxeuq84z5tHEC/o
	Uynr3FCx24M+uDVokj85PvWTMZGrlvI8Q10o8x5xpQrzz602yapWh/um121d66boREHs+YDug9n
	VBAeprf+0SGtbZKzUfeSbV2/ueWBUzUfzbAlyCFa7NXfgYGZRSzMvDwjAMXG87FnvMMy6oW/HxH
	nlPbRb6htiwAnW+I/L5+mPQ9EnvZ4nWfhrTLGDX+rcIJ5rqnVis/H1pHZ6Se98z3qCzpM3w==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7380151cf.3.1796807438121;
        Wed, 09 Dec 2026 01:10:38 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7379861cf.3.1796807437621;
        Wed, 09 Dec 2026 01:10:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70d5sm60717566b.23.2026.12.09.01.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:10:36 -0800 (PST)
Message-ID: <dae1e4b3-4e07-4b9e-b718-b5220212e6ca@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:33 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: fabricioakio@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka1@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>
References: <20261125-sdm660-adsp-proxy-rail-v1-0-b91784c69623@gmail.com>
 <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0AVEw9xfjvkSYGjc7WOBvHx0VIPg3ST_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX8mqK04YDHCjI
 EFd2tapuhvodQS3ZYRtBgwRKc3MADU6WNyEQsqcZE/y/T1GBUu5TPlGkumpbCrUFflWoa5GdBBv
 1sRnmFXNRbFsubCO4eI6F78jQ8qjAo0=
X-Proofpoint-GUID: 0AVEw9xfjvkSYGjc7WOBvHx0VIPg3ST_
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b191b0f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JrArOcoNHQKtsS5ItqMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX+/vKkPrnVQuD
 zOmHIXdBiO8Y7Hfr4cJtflty8dphawYOnkBSmXedG3Uf6EiBfVQAI+/bC6emb9EQkUMI19dMZ8D
 CFVPQwf9LGVWR74FUr5tSHwKjvBS+SPuDNvRgHNh6Zf8SlzonKaCixm8Y5fgcFqapF77bU6hPsz
 YU7AzP5EQ67Vam4PeRCVyCHgjMCFNo1yEM8mILukf5VYY+UFfjd6uCyLAB49qYYumJvc1ycvb4O
 wsjx88NB2LCzm9V/Rw57PJfWu1I9mLtd1NCLdE7SvNw9UlFZTsYI16CVciprXgHO/QrePqZ/QD7
 Rq4VWdUxnJP/iiAGMbRFWiujmibytuOMGLjPgeVLl17CGbrztAkOHpgrXbnmV5gacF2NY4nOniL
 arIhAotmTZxQXnpo+ebX9R4/pPFi5dRDbpdNV/7u/+CX9iLSxnyg7jrMuCgTWI2Vq8104HonGof
 u7oiFIPJHQp1/B08+aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090033

On 11/26/26 3:20 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The SDM660 ADSP uses adsp_resource_init, which names no proxy power
> domain, so the driver votes no rail for the DSP while it boots. On an
> SDM630 phone the first start after boot succeeds without one; after a
> stop, every later start times out waiting for the DSP.
> 
> Use msm8996_adsp_resource, which differs only in voting the "cx" power
> domain until the DSP signals handover.
> 
> Fixes: a0a77028c85a ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
