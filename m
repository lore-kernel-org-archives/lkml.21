Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306076;
	b=AR1a4671DZD6JX6ChhqFe6uEYcYGrPZBgWJ8fr2Fxj2KGx1HAj1R8Qi3r3tvlbaSUBWo
	 kRkq0d2M2C0GRmxoqik6zp9FUjAfM81cW2DbXxHmpy+8CBDzfUXVSW2yC8/NWh06G/emt
	 aYVv8MjTXpOY3+934UG6GbfApWnov71t5PQhzenCQhXGxKb173YpitneqcPQTzMY8YJYy
	 KpWOREB5d8ZjnFBzU2dbneFaHURt3/QFmXGG1838n2/IFPbZWf4Q3aiu8VtxlWYKwGpRE
	 3ckLEvOzR9xfPfot1lUtQI226/bUDwvl4oW60sU5YH1R+mX6p1j8yfANDSLlRHm3wGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
	b=XcChDKoh/RW++WupDcxcidrhlEmW/6IvwZf689kPnQ/y51IRe1exFfOTRGu0/iEnYnjE
	 Z0tEgO6/rwQShjz019OFBHOiCscX/srliZf1NjRHoNHGGv4Q9ga3BFUvrgfhe1Dr5YSxr
	 BZkrhh4dbZTvJBEE2F56S8UKxsuF5q7+TCdjCjIR7aAuAwXfQQqgHarR9gehvUOwLXrLK
	 PDQdHBclEwqn8SxSVcDKaDL05at1ArLlLE+MttFJW1LGiqOUmTcyqrX7HzeoLsMdG8WZf
	 IeMGqvKUoqufUAOqXqrKGvhXPV/6WPc1MC8zD0pPh7HsTMs6UASAk9sl/8/yfBiMEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VX3XEPKG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+quktXQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457A1606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VX3XEPKG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+quktXQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmQF32354619
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=; b=VX3XEPKGywi+lCbc
	Gd8aw/JToB0c7tRWZ+cvd/tbG9oVN7y5AXg4mMowwn9CrCTdTh250Qnhirz3GB04
	ZlgXH7PE3wJl894Fi/JoE+UDK7XTxBAOQYSaOHhraAh85h31097TUL5CL+WYYhJF
	DqZAa1shj7sRdx5YlJSXjIK1KHvlvBYwXlCyoeLJY8OI8WFuBLnNA/2cQhGaV7Ul
	mEiuori4Nd5IlMiQx6xKBUQxad4cIOzXdRjbS9fOEoOHJDW0A3TV2pnpH+Z4A0Zl
	JLLtSZQiDMlllIqZjH/a6U0Q3NgdzA+csBKkxvj641e4B61RWBjslxaRRBTVfb7Z
	p0harw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29rbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:54:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a39a014daso53144785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306073; x=1796910873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
        b=Z+quktXQiyn2Obo19/NLWUcRs8CXjIh6O2usgX6puuCbBUghPFyssS6kLoQauzrbEn
         SsHjQaFXED7Jm+yeUqX73dPlap+HXUX5J7FCBEbqZ64ZZCRDWkbLMGl5o8GhiUhaNjyK
         amLjyPm7w5MlXnM9cS2FflwEgj28ykDHgmmA9Wp97melnOasoN2qiHoWdcJ+u/urNsXc
         zGLT+cZ/veuPG9GLh+blk/ep3Q+HndlPFWS2XwBGQCDkd3J40EaQhK9RsG+qnYxGj2Ei
         qutqqpda/U88W1q4UgwUZHP+DolfOQNd+ZTmhZfux8Yzp9AxAfqg+qHLK8d6fqEard8y
         F1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306073; x=1796910873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
        b=UkVhsi1zKkbjfiYAf6veOC7ABxmIL1UEpMtPy3BNTSgZk5+T+74Sf+HD7P45yezPPk
         e0YFiPkgKG4+kCYLKPXyK2CvbsvbIz2jB7ubLNP2PY8yHeuULLCmzfE0NWGDAi7fwN4S
         pe45k59TaBRctMgEkuvCwOLj1+lB9Ej1+rmhycj6B+jt2irSuQNuTnI0gkIvlj0ANlEt
         c4P7i86dJEaCgdPv5tdqDPs6L0lYMVCv6J/Aem87Zlz931/S9zgMRoU4yfdELxMYNv6j
         1q9INIeEy/Bxd80tqhOogQcH7mJO5HYSI29Pdvex27FJ687iLSOUJBXEuSHVZK4L33DJ
         vatQ==
X-Forwarded-Encrypted: i=1; AL+hErG0/y4wUBDZDvhH4oN2YbctxBmuOjETAnrjhedGY2JO+xRIo72MAUaalap8vKeWPMCMZ2wg6rOHetVeOSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3XdNTnNwHd1dzbsj/+9ziLQb7SWri/Po6vo9aYFX7YLEZAdyZ
	ZuVeKwbk5mDHmZq4lmO2zYDMERFE3+Vizrzx8wpia93p9+JeYg24U01zOZsdiMugib14btX5uK2
	uNfpZBnOjCZ0lax5s0WGVF58pgPJ9Ux5Hm1qU7xTRPHElOqrI8a1k/mj+XQIaQexEAuE=
X-Gm-Gg: AZFdTZc9f5Q+w0g+MbWVuiMx2RUN7CzqYcFj+PQCE8w0+no7cu2V6HAjJIJquJx8KGb
	K1YCqN8tVebbwfk38aInsRBzSrTudmuyVlBUMsnsPgQ/yrqOEMY09uou2rCRbdqu2Pl445zm8Qj
	WmAKb8Xr6w0Kn8QLqnxnU1LQufggjHSMJMzJb9fBh2MWX2Ku2mfBtpyIz/IZH0wNLY2b5GcRcjy
	itxKpdeQZ1YYffGBOWFUfeg7yDc5h1i5JEgioouv6sm1i2UNd6Yz64BKKFZZslMzUCiWBQvbGWL
	uVWqWJsz8WZEZm0OiwGQ8x/C28rAhgmP9HZs2bKnwam3KvQEd6ayAWmO70mjQCWt7Iktnwq/WBP
	0068AWV0Ay7jnJt4G4K6CGNbYpG1XW54zsyfjjWaXAsbN7hcEC8F0scsu/pNCedIKRrVMSA==
X-Received: by 2002:a05:620a:7118:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a74816b00mr352628185a.6.1796306073385;
        Thu, 03 Dec 2026 05:54:33 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a74816b00mr352623185a.6.1796306072759;
        Thu, 03 Dec 2026 05:54:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b01e242sm1417940766b.82.2026.12.03.05.54.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:54:32 -0800 (PST)
Message-ID: <f0cf878c-1b58-4a6e-a819-7a33aa8e9859@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:54:30 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX5vcOrshrcIOU
 0P9Ocji5TUdUoFGslmfvkHaWo1ZbtC9bInNJEXhSdCIbgVEcjG5XsUs7DgL/eWF0dwFyggQzz14
 goba0yhS3/qHlTStWcG4AXZIKfv6svL/SIK/skUfEg99TL5H7L6SD6Fhk++gOdjkNoRc9IW3/NW
 nmq71d08+laBtVHXkCZBtj5Ylv6XjXSe2hwFB6ZjejRcWwoSdoHh8PSDc1ZkSqrbMv/HPYUtjz+
 /AVBto1NgbAgnaj5jxNBGQfd/XXiSAh9Lyw5VQykkzOcH69MGsRn9lY5hBGIsnt9+WApU/Jowql
 BQDu+7ai+YP+ot8qUSQM6Y9uoUyK2ITXWTAJJPxuVivlclWOY8V9mrJGYNbO5Pdl3scWzTiyOc9
 1nc4atkIgPfJJpvnSOuswXDDDjrMmOhm3fPZj9BFIUb0x3UUjrV7ht0i2AIpWEgUemL/H9XFE7a
 USo08ecoz5yhgp7WPMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+5uEXftAq1AI
 JRWOchfXyyeNCr3+G/PVP2tVhL2YQW1KIfzW2USIV0CTv2/hpJOTlO9rdoPWjWrKE1pc3lFJkAl
 qiuvpAVqRIntyYVG+mLg3XWRN8tZUN8=
X-Proofpoint-ORIG-GUID: 3P7C6bNnc3Lwo9stIXNTU_22VsmrBKfE
X-Proofpoint-GUID: 3P7C6bNnc3Lwo9stIXNTU_22VsmrBKfE
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11749a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7d6TC2lB0yxs8zXa9TYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/13/26 10:01 AM, Kuldeep Singh wrote:
> ICE run on default 19.2Mhz(minimum) on Shikra whereas MMC controller can
> run at higher frequency(example 384Mhz) too. With no clock scaling in
> ICE, it will continue to run at lower frequency and thus degrading
> overall MMC storage read/write performance.
> 
> Add opp-table for ice sdhc node to support higher frequencies and
> eventually enhancing the performance.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
