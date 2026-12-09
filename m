Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827803;
	b=UVvSXB0kKxY+LqdG4fZpkII0MySoTZd4L/5UWHPm/H2pLN70LXHmPtUeUi+xSIq7TeDb
	 ct4bPFX2UwwWkYtkmVjEj/G67AYfB49enhW+KaIMZ9ozA2U8g7PdYqItTHZfNnL6ITOdf
	 Z4MiCMW2hYl41hrO2EEF9OvoEnHvGJ4Th+gZ/HVVCHM4UtL/HO/Y322lMCYsNJ1PytGdm
	 5Xm2jPdJMiRWcf8VfBTXiWmfzFF+CAbUfBI+Nn+jnDhDReTtVpiAHBjnshw4sEQa63sqN
	 fns/pBE9dRVhsRS5By145iqS3ePdTqlEARKyft3PMFlXsc/89YtuQQj3mdkIaR+nIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
	b=Ly0DXaINoxTq94aAjTve8WrV1IuSr82Jd6su4OY1XoX+VhXqv+0QLAxXlpckmi4OyEPL
	 5vFqmQY7CRW13x8j0JhI77Y0HB4j6CL5ajatkJrwvu1TyQxZmIWhV+oVDS96M6cWL2014
	 VY+3uta0UTBgFk8PQOf+7YwpL+DBkHHu2FpfjTgX/zJGWUgk7uJ9YnZU6Pkp/8m3DM4FN
	 lQm4dYaHTHhISfJnt+67/PdmOizCW7/e6nX3/yzYAw9RewamrznVDYZp1Md5Wvg3Gv7tC
	 SkQP8yU+NQy0oL+FATRQ/qwNpPdPvy8uiiAtixbHKaIvQz0b4GX6Et++9s5UZBNzEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCi8LPBh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B9B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCi8LPBh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkbe2234391
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:50:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=; b=FWKX1P1LJ+pLA8il
	p/ZQQWNkxonHTVWOGd3vdOWIDKaudFMWcsiu8utFOvdFeLndTb/qgLvp2asuiKfi
	Rn4p8s3djjh7Tm4nk2KwVp1N9vabwJFFO3wVJ2sI4RskV9bwwM57eRJ9flA9GYY6
	0/Y2IpaCcDaQkiBWzyE0hgJ2rJohEsxx4jUUXGJtTba2gBoDr54f6mhXs4bLpfaY
	c/mn/zLleVDRo4QeAFMmi5OrMKrru1Yzva98DKrnvCSKtWsSrpUU0NS0p/F4XTiK
	j4c5OAgdW27BbyCP+4O/YXMT2WXYXrJhbj5EtT2ivrVxkW1Kea6t3c1sLw+ITU54
	kK+rVw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjusy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:50:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso25556385a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827801; x=1797432601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=NCi8LPBhQJ+YjPgJ2AU+e2UaRtqsdp8Wwj3kPy+TIZJhOCxHBULMOZZyPZmXpKpyIl
         L96tzfLCrvDkXWdhSuN8GQEl2eieUCW9XZ0uAPffV+IDOonx/3iMR4+cNtfb4/yX/vUL
         CzTPO/rGh2S5+xhaW2L45GRmGPc/pmPfnUlfCcL3mWnp4uGEZspeoWTxwZvbKh4g0gH6
         RzU1/iX9bxhwsKS1b6ZeUic9DYF+1Z57A13hlSVro+QoWjEDjpLFx3IahIHxguoklvJ6
         vLKfZxXc1by8p1iDIyv7oGHXRv18gSKfKh9D3F7wwtL2U514/Dcz5jvEZ1RwGfFkJJJL
         ivPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827801; x=1797432601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=u21ZBd4L11xTVCGHbgxNATF2ie6two6HGHbKw+6+8sr42g/Mw2KmHqFr3nG4vhsX1a
         392LrA6+KoowJ5veUsQwhMKaipKuBsofybABQ6wfLs1MbUgrH/Nyj0ntrO8QrwHklK5G
         PI6ncAU+y/lNXFKuW661L5hgXcNciJb/4UNLrWGLe/RPdOGXCd1GONnFhR0DoYCEDtXe
         j56piIHmkuak0iGaSY4ZnRLBh3Wns+ZxDy1jXXdcNGSwN1mBHWNqGEObLrqH340mcBDZ
         NgA9XMtus2RNk2+y1MR/7TB0EIRIDdaLCZnPg9s9Ux2+oMMV6MDcd/niMguYeE+sE5AR
         zMjQ==
X-Forwarded-Encrypted: i=1; AL+hErGaEf6gjDSzmSQs6/cziILS8WB4gGb72e5oU5+9ZrqhedWB/Vquf3tFVaPJK4cPhyQv2V9FzGJpB63si1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ho1YLvpQXXVNBMyGp6tnLfK8xFrYT+tlpsQsr13vF7sZLyG2I
	YuXhxnRjJe8yk5KW3coXCp7m38zXNseBUBlSB4ikxr5H3q2kdWlHn4wS+1twHOQ/8X+byOXvTeM
	feWLYmR8As0I6Hq+hVeLEf4u2mL4zbJg+g+iGiU+NmaBiegLHrv1qMQdgZ6A9+xMBBB8=
X-Gm-Gg: AZFdTZe/UNpldpi8Ex48a28yMMyKu4e7p3OnUiqPgJjBoWNRDIckc9o0ZpiABihxJdu
	2zPBYkJCnxfEur8miN9bOlzh/FzJo4UvRSdPQy7HnCYLYYsifQCXgDGT551WNQsnwxPHjAxXLen
	7Ui0zs/g4/gwmtlJVkObEtOjxhqUeObcA1Sw1YqnqCWh2WloXo0lgERzooUOffynfLewJpVu2Zp
	ckxSbSksBllkd2yPbuuKWmgSef0wLdzUs5ZHeTkC5b8syeC2DvKBDZbkNvMs54330o7LVfCBMKD
	3GRFAIleGLp6vMA6DFru+tPVuaxyfgxoOjqYMUZToU7wPL9XSgoOLUt9mw7s7hWTwNLpVUD+oDO
	WBQP7cL7/TxtQoNJ/pOU/mp6pLzErCPsNInxVImz673kcx81G3VU8MT5qco5Cw109BDREPQ==
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225383785a.3.1796827801545;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225378585a.3.1796827801017;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.49.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:59 -0800 (PST)
Message-ID: <8b5b86ee-eb13-40fe-8520-e2451945ef13@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:57 +0100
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
Subject: Re: [PATCH RESEND v6 3/3] arm64: dts: qcom: oneplus-kebab: new device
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l9CBeuxOHTvagm_1kW_itL9gCtMf-i7E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX35huNMTWL/zL
 foQ0t367Xay27sm4wiWX7M+dTrsNVaiCPP5dD3LVU/qQNV8Y34vaf8N9NNoftsqVB5Y/jmNwjZu
 0YYyP+raaKmG4GKFc3Csdc/SHhsUU7M=
X-Proofpoint-GUID: l9CBeuxOHTvagm_1kW_itL9gCtMf-i7E
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196a9a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=OQN141zOAAAA:20 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8
 a=EUspDBNiAAAA:8 a=0q0syt3hQrrWoPH5w1IA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXxYxq+LInVnJl
 wSF0c9ROwAFkHPwj8JZuqMzRU+zAGDbku7OAmgENB6D5Hk9t0/BBaxRulLu+Uv1I7g0OB3vS51h
 UPp1JVCMZykLauJn8zZ9rJlr6GK0A4w/bMGdu0FnL38eXCxhfjGX2KAslyoBNSnrofSkYQXwNPN
 7Z6QLilG2zr9+ZArVYfJXkB+dTQgwKNs/zJ4H/kf3zCXJczNFbImT0KKxXkv+PUdxJgZuLlBMXT
 fMLWSruG4xNRfgmxRjfkhtl84lYEZXP8mO5rHsPMJyVigBW2ToBiyk9cgIbXEzBbGzuwQu4nEER
 1TZ5670KMVYMjMIj+xGM4wCRHTZlRer7mSyQ3vtnyKwXeHHY+lw91pQdomL199IvC/pq5ylpvbp
 s9Ylj1A1bp8W3t0H4YeOh/qugiKxLXwW28mNNXkUqIWwFGFbT+J4BP/9o1sV8ukC5VL93kVolbF
 NG+23GsmaOAlEhPEJyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> Add initial device-tree for the OnePlus 8T. Downstream reference is [1].
> 
> [1] https://github.com/LineageOS/android_kernel_oneplus_sm8250/blob/lineage-23.2/arch/arm64/boot/dts/vendor/oplus/kona-kebab-overlay.dts
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
