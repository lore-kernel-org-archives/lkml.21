Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504432;
	b=s6aGIUqGlgdr2lHBD2/renwuU5Re/FDWJzfUmJeFFxKFp07rzxlcxIL5en8TF1ZmVqK0
	 JLIWt/3PjfRiJr9A++1ykukdSU/UQab6fqI6BxNKWEwhIU8nADOYgojdQ5oMmaU8y7D82
	 ysl176XXq3Ci3juKp5EUf9JmLXNMWUZACsOMPgITnRSwFEjW1325RMbWzBQK7x3qlE5w5
	 D048xeiwLN9fj8FYnCCG2ra7cTKF51DCZJvS4bDNktF+MiqJBNb59fMW8hgEtHse2RgtZ
	 xy3anB13pkVjCToBh4RGvIiHB/kWyEQfzyIeMN8tQJzj/ambxE8NLAK/D137t0kbghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
	b=uQbN14qWIrUgtF2lVOOu8wrXEk0wqbzi1/ZaZci7czgUGLvpQwsFAtVEgea6lUGZkBt1
	 xoP+pnybjrX2FR8rh7BAyHKEyaVqbTcSAGakki4Qu1oSOKF8MQOqEWMqj0kxacJY3g4Ir
	 4/LtrKVOjFxewsbeSgs5UI3EF90I0259tBzxJ/tbKo48sk36+KaTjTlQykSolbvJF04yA
	 BWFNtyQ4v2oBWQhW7Ww6wqtfcc8OQ/oivzHalz8PXhfZ8WHckruELgrbuMvNgkk0JqMQ6
	 3NYa7XNybPRbTd3YMZA3CyBIryQR4qeduWQibKe3+8Ls7Yc34bRzjXp7Tb3Pfm5Kk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IxMGPkrk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M766VXK6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929E0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IxMGPkrk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M766VXK6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bvaD2395347
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=; b=IxMGPkrke9xWA1MB
	b89MZeMzugDuyj0QK4ApQdF7TsoBeswRor1hy3aPsyB5xW2KsyKStXVeAjDLppC9
	nAu0aP5N1EqXqCBGwjEeXRYiTsRfnPGoWF27wssfjerDtIlM5ONeY5cIRwSJEbFk
	+oOHV35MZNoxKdCrHBXoeXqaievD+B39rZrAWXfAKZBFuaiRWhdeF/e3zxT1l1h+
	mFcuv1BwJMNS3eapACv5VHp9xGxNP5kcvwSasGLs7DHpzRjYrVgJN22RyPMdtSx5
	EEu4NcwZ7n/6kfWh3y/pZ/yToNfGdJmY17UBr5RYbaGbznsrZBy/oE8iQeWYNMWZ
	KwGIqg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkvse-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1755651cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504430; x=1798109230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
        b=M766VXK6bvYVvjCuNs7k6FOXAAG34+p73lmHoZp9BiFfF5n0SuDJcaJ++pAQWEkJml
         1xfTWyVDjOFmKgC+pLLKUCX1YxVMEiF2qgDNrRIAB3vM/JB3PS7M3UvE4BkTIdigoLQs
         mkPHkoDkDTfWxW/y32BwxSpBzDUelRMjwxRYDGNs6VlkZFv+J9wWH/vhZdru43XgCblC
         JyR8wdKqOc/cEMArDVJo7D8cYcN7sMWobe9TeGUw04/Flh4plDFfQEJwnwB0U/+Qm+FE
         5K6S4RflpzAgp8WfCxDw9CnyNzTDPKorA9hdoVtoF4I4V5cXsDZcgt+wl9t7mALK/kYS
         +hfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504430; x=1798109230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
        b=ROt3AuVEPliQxtgY7gIzSj0UmFkllC0tmLhNwGygbNIepbTVQojdSdP2NJtvrPqc6M
         4mE1XGRB1wWyWdhCRdsEZOa8593l152+Y+pks3jjNXFlB//wHHwfe7wICRKySkPMqsdo
         XPyHqbk8x9yevdxSnFj3c1Gdg0aKdZ2A6hamCKtnY2s1KxV5CBz/YsaOsgHH99wXFa0w
         Jeo+s67seeH943paeFzTD1jmDMkBkWwN5B2DOH2x/wL0TCavykUmGyn8L9S4vjMeifmF
         UULGF48xvJIfXSr3GU1PhIw3LlzkVT298aY+LMJIiHFszC8vsxrRiuYqB4v8bGyN0Ab8
         doXQ==
X-Forwarded-Encrypted: i=1; AL+hErGCrE86U7vJl2SkQ8xV5goxrPDI4oq9EJX6xi/zzsz1AueJHz1ap6V9hJb9OmcVnGn61SHEaikhz7qmR28=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdX5pYQ/jcoL3Ger48EDAbXjyLrHCPbCNOEwahXgDbaZNzGM/n
	7Q6NU1IJ21b9hM77pJbDs8vkKntJb8fDAEPfm+6O0JY9oGC4QAf4Ehozu3PjnCQuzMuVdLtegnO
	MXhiT+5Jtf/IHlZB8O3qSvy4zPtZDS61qAFPkSHzNizmDSHssfXoy9VOl9gpuDEKQ9JY=
X-Gm-Gg: AZFdTZfyAFlM2GXQW4k+fYufM+F7pQEXKdRHUqVhasvn2UJ090yXs8WjzDACpsvhF8t
	MQMzT6FRAPTa6gm9y2AeTUimfwgMsGqtKkdE6ez3NLx5v6FbqT/nkZY9tzKWdYxCOqgshxipcVk
	tTJgh4EeWQgmUvNmi2VoSOolYb2R1JpRd8abrfZ2cghV8YlWp5Qg7WtAszMgEIgokSy1n5VaVW5
	pQOfmvc/SO2Ma0QaMd6D/+neVGRIHXf4TZtV1Vpw9+SjvxgOxmIbCHkTxy+j0wktiRsM7XeMlAH
	UUHEOkK7xaq1lUcy7k/bJ6cn5JoPc+0WQitXloto6pKsMeloXnFlRbKHXKy9tpG+AeQX9ivHHOA
	byXjHwJufnrKMujA+9KJlYAmin2okucOVhyI5h9zEYbk+/oDfQclFwrx9bdfmoGCruuxu/ZRFbk
	bIAgbpQA==
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr5224661cf.4.1797504429968;
        Thu, 17 Dec 2026 02:47:09 -0800 (PST)
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr5224411cf.4.1797504429512;
        Thu, 17 Dec 2026 02:47:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm159885166b.74.2026.12.17.02.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:47:08 -0800 (PST)
Message-ID: <e8ea0995-cb77-4094-ae2d-56771e779cdb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:47:06 +0100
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ycvQKJZjSanxK9jOLqk6odjg5e864sb5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXwEhLnL/vFx2h
 Xeq/+TXTbBQl8cEzCBBWm+qKGrBmvuBB03wKwzjC9B5mFtowBFB5EOQXWkFehHvswSde9o7xQ3Q
 vFCOaLH9PAy5/tc5JtSAecXBIXIvXfs=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23bdae cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxJNUAWTgioET
 WSGrykyNIU7LHXWbTOrb/xgAWYMsoFof1mLPOB4IsdeVMJpKW3QcSAe/rbfQW6hBJ098njcwVMX
 Jyk13dYOsMm92yyQadqPXtsBv64UFhrjPLqZQttNcbkz2KvBxwXpz6vVyYdTJOUT/8uGU81Gef6
 OvNtXczCRWl1co1b3JX8IvYlehd6VuHINXE04j5AQhaK9v5hGsMIGdt1Da/bEgXtTTsY108tbAL
 ftH8Bew5Q8yCo1KogYlZmOyH2WT/OaImnr+Nzqk6I714h+KuVGuYzj8Ccf2wkxQdamDKYFz+mPm
 8xPhELsxtCZ364BCvl88dzPZdPssycfhL2zOl3WqSQTHzV3l92xmgyEtbJ4Xw9bd0S3e9xkucpl
 w8L5/A6Nx9nA0eQtS4UfqX42bQkhwvxXQST+kQSOzdPM58fZcrCMhKMN0qFZskUx6LWRyk7SIZN
 wPirV4y1srC+9ZXWrqQ==
X-Proofpoint-ORIG-GUID: ycvQKJZjSanxK9jOLqk6odjg5e864sb5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]


> +		camss: isp@acb7000 {
> +			compatible = "qcom,x1e80100-camss";
> +
> +			reg = <0 0x0acb7000 0 0x2000>,

All other nodes use '0x0' for the zeroes, please follow that

Konrad
