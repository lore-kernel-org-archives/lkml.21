Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504453;
	b=2dRnxPXDMUrA0WEX/uH9JL/PJ+p5kEl38aY++GZcudxxAWBMWZBwiHBr9IBisMUaD1Zl
	 Vo3gmzzSkF/GLRKVFWPlm5gNF6+Sexjbi+umPyRmrYRNX7KMaYClAQ0igKgR2k3VKOyKg
	 7wxZHms07J4/BJtCz/GhWUHZE7913z515+rMGpdofCfNMX7qhfYdrPLjJyIOfVZdqr61t
	 IvlokOAW06NjXDkNAYVFji67LtKxJyn6IrhKJTGuZR5ZoOjIFOu/jLdvyo+QUdStRH1DE
	 atpyJSpntTur93LFmlWQWyqOxb5Q0a8tedhTzVddtDMmJA4uDx2BRmbrgkyuE57PWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
	b=WcHR33Y03Eo+gz2vJud7KoOOQqSc5kLH8hwKNClxRQSLxGqSoiLi2Ymy5nWe6E58tgJv
	 5IxJFX8+drqnPSrFG6En+Gf8ZeSaNFdXDRbrqJ5Rf3bPvQVH0QHefzPu6usfU4oRbu+gt
	 d4iFq/hbvT418cVKYsARryBH+uUP9gtrC/kP1t8jRr9djKMJ/9yNqSjZmWOP3KVBvXVT6
	 0WG7b2gZfr05vgCidroPsOh3F+5SacF51goeuf7dgasdi4ITRi+KN8WM3FbgdNmtTHtDl
	 yW8PQuYPVYuxdR1/eWd9XYm4x2Kne4Zf8AJ80zAhhbh6+/56GlLeo/rqHfaFNR3NrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm2FBL84;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huO3kRim;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74357606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74357606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm2FBL84;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huO3kRim
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAH1mf238100
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=; b=cm2FBL84K3362gDZ
	vxJCFimlYGb3TmHPsxa/K/ooH5ONVmBTClACPL2vIY3b1Q1JnG0Ueidt4zIHiec8
	GSIwRaRYwu1MGvyw8iXmhP3W5CDlv9GE+eQZ225Il6DEKb08SF+ykWuYS2coiySn
	39KisaKjY4E4NBALkVwoSZCmp1FUczQ05coFDtgftdzc95bPEgLl9LuAgezzHJCB
	xk4jmedM2AFteqS2sSlALKglK9w5e0hyeMwzvHOGj5TPfX5kEmYiGvrI0FAR7zi1
	XxKNnGWpoAPhfhuYQLG22VHqeYr38vu2MZh0y+3BIVNGXSeJQGM7oW7Ke59EQfFn
	Zu9hRg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr39j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495e11a684so6896385a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504451; x=1798109251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
        b=huO3kRimjSNRekWOm8aC+N/jyr/Dfs5tAzfWCtwbFB9t/mt5kqDWW9aVsyVQV+We4b
         D5L7gvL5d2txzo88IPbybv1JpkgglvpQOHrlcD99sS7PIg5lWoJXunEFUuP79CVK1L2x
         hD1aGZS/GRHigygtYeL2f9B9Y5ZcQpjRPG7FD3UfWn5fMFlFTQiWznkW7SBpI9ElN/km
         +IOaeDPgIgnd7k4/j6tTcn/24TTZfK9g1pkFAOuqIZDBFW+f4zvIiOoc/mzybSM8pbgu
         ytRey6n5YLwE3DbImVp1ip1X6K3RTwrVwrhVNsOu7ikZITckq5AeBSaYSuyMgWP3+oeQ
         H9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504451; x=1798109251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
        b=Vd8S1GFkbJ89Bkh/REVorn8pp0mR3rlXarCGZqQlV16LbIFuGZHrThp2kcmy6hCuHZ
         4gXSWu8KSWyva0TXdv2CSjpmjDX8dsfHoqVf8xTjqgR+wu0zpDt7Yufa7AUkcHvzUocM
         So9I5I3bmUEyvcfWSOBt6TGhjs70m3b7Y0k9xIIKpDZSIlkpOYB1flIiwMNmA0fZ9AGP
         GfrfKxj4Hmj43OzkgJe7AtLY9+YoCVLjm1nMfCF4SYxdJ98oUxsNvvwBVSP9aYkfR28w
         o3ewvhKPYNgE2cQ96jHJef5x66+oOdU0bXxtJ3nPFn0j3KzlVYUinWXfHmlgjuQNhO6w
         lc/Q==
X-Forwarded-Encrypted: i=1; AL+hErFa92RkPdhXMu7uhIJ5qoqCAUmS8wWvTSRxbA0xQzOk7vl6zv+4jmzDZBKLOpZ46j44/4i8PgjVPbeVKCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4DZg+3N81sWnSwQQRf6T2T8GhD6/+yVOVXUYvqH1v34/kn67y
	WQiq16qzaB3HWLlvF6e9LSE5iu5lf/PNc+EFFyoCHsf6Tn8VYmCYvcn+Va+X+9Fxr/n8+tFc48W
	uKqP1juy5vJ2DBYJVScMeOZq03+M6nyzkCyEFjZ009ci8M9zW63TW16HzpcJhbIMGCLk=
X-Gm-Gg: AZFdTZdziNUfC0yUYWGb1/EWA08pTWc9Y/mkPG1P2o8HXIWgco+i/E/ZrPBEsOwUSvM
	fyrjSgLrN5k9ewTAzcDH5rRGT8pRyu8Lcra5TL2/l5rUDRN/5D1aSN2aA3gS1VnTcl2c/rwBAPu
	pwlsqd06voI060FALhI3PSsAbYFoGBIzxLA/7sNfeYXA2AOBlS2TjYOtmedY90XOh+/dmmv36NC
	z5FDvP9UMx3K3XRZdZ/l/MnnzFNR60F8oUI4fAqAFMC0BunhwV9p/r2CLpNWOGVPXUyB118elUa
	zAqmdo2mA/mSqAXaKRSvZLUSM1VWjESJYRac3CtvsodbJ6cBIHKyYABm95d/rK//pvw+jnCviTC
	lzLlHPUVbq+0zQmfHrVGyoxe5IBLzc+hM4igpHUO8IIvSYSJ5v25b4BPqZZtkzBdHXxW0v1ofbj
	qHcjyu4A==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr288900385a.4.1797504450727;
        Thu, 17 Dec 2026 02:47:30 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr288897385a.4.1797504450186;
        Thu, 17 Dec 2026 02:47:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm1722657e87.83.2026.12.17.02.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:47:29 -0800 (PST)
Message-ID: <5aeedff7-5ce7-4d47-b00d-712e398c1f8d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:47:25 +0100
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
Subject: Re: [PATCH v4 08/10] arm64: dts: qcom: purwa-iot-som: Add pm8010
 camera PMIC regulators
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXzEeMecdMfyRS
 djA5rmO8E/vhkxED7LjEu+va0mjgbb1e8l+BUEUyoymcaiVy7g+8zYk5xG0sUEiyrPHioqrlxI5
 Ygkfb5YV266YuQOJCMkm7rtBoy1ocVk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/ydD04PcKzrT
 s8aQtrA/AcXTyTyO8VREczhKVu2UGtSlMHv5CiIzFabL1iV2ZANosZSvjX+v5Uy42x9ZVWA/0f9
 Zgx9WWrcfRvjyWo06npByhtQfRlZfE6wa209ra1G3X1MOxVE7b/P1WWTGgQHl0WrM6SSSjSqlWu
 NVmEp3qSu4pRWOz+q2v6BJtMThLpN9zEy+J29kT3h7SCQVkJSykPaqgtFzxTC/n9aZ3YazQgqKh
 X0OW4lujXZjZCsLOFjJkVLR/9NYiQ34lnXI/MSMDBZVGn4/O2YsxHKQP73OdvjH3Hxgim1EsRO3
 q07Jk/WBW3pzKJEm8yrCvQ2LU6b+3d4t+AepI8wf3lTvEQ83F9X9kTPQOvw7G1+jcIbo6Q4GW2e
 EBU+0j1itYE4ZBLZkW0h1aPldM4swrS24wPt27PQR8XTiNYoy+yqeXpy9ISoSpS4qHG4uQX55e+
 AUIJAJwdF4APjr35Wjg==
X-Proofpoint-GUID: VbnmSY3eH92y4ZhI5BXBca6f-bQ1yHYl
X-Proofpoint-ORIG-GUID: VbnmSY3eH92y4ZhI5BXBca6f-bQ1yHYl
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23bdc3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=q0w6nr8lbvhb3H5qoIUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add the PM8010 PMIC providing the following voltage rails:
> 
> - vreg_l1m_1p1 @ 1v1 camera core (DVDD)
> - vreg_l2m_1p15 @ 1v15 camera core (DVDD)
> - vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
> - vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
> - vreg_l5m_3p0 @ 3v0 camera VCM
> - vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
> - vreg_l7m_2p9 @ 2v9 camera analog (AVDD)
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
