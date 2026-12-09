Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832845;
	b=WQSLB5V6anBp4amdENO+qzvDML1nXoqTFtCDwUzbtW/mL+uRB5ugjUzKNcAZ1Bkga17Q
	 EOF81l7FEPWtioneM1n5eb6v2ne4siDySI6gxCaBGR1an7f/YYOtRCUN65u5aEOXNW35s
	 WNZ5C+DKTzZulJAQCkSUKN1q8gKV+Q/lJhNJBuOy1NckQfN8wDgfNPsNks73fiMfqz+Pj
	 azhuPtUrt/OqE0TVr1rE1DacEUXbeZM0cCL1Tn5BGPwARODjHmiCjs2bDoqyl2cgVm2Ru
	 KPY1BarQizKVdUvvoOYRFMJc3Tj4LbP2UznkYLRAVcgVqALaBWSqmtSZMcSLV3SSjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=;
	b=Fb6NBXXyQkeu+1G6loWLgzG4GiWNCaaqr3P6LUl+xwM8uj9FUmEO5c9dXTH4QAXbiiax
	 u/JbN08moT4bEkE2CWk7VL6SgwaVyBY9uymDJP54O1yr0dPxmltlbCSkEmY5vRlbSbgXc
	 ui0lL53CZD7K2I3vIe+c1mbswqxQjA3gtQtCSQ+1p9fSDMA1Mx1NEbRqJs+U02kfi5LrD
	 /KUh/KnJJGlv9IbmVUTrI3UKCl+eDbR9RLqrC1k/WLDNhvYjPAK9z/B5towjCYpmnyXGy
	 SOCoYLWSiDRsjziKP7IIKMRDPNpcGUdxOWlhbNC2dlMNfGywDehekX8WxmT7SzxO8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgUBZoXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kudmdy5p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F537606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F537606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgUBZoXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kudmdy5p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee2Iu1658702
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 16:14:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=; b=VgUBZoXLI7TRr+QD
	GSb1ubS6Kxg7ljsDSy97/TnNH4A9XOyzW7Ug+rr83XQLdVgqBXMTHg3vvkXZqKPF
	6WUOgCS5eLP1LoKxNF0DUiqmDLYNJRyskjQfSyNZKDe5Vekfz5ya3JV/Eh1YvjKr
	4xDuujSpZOI+fzmUDIpb2LfgfE2jmKETz8Lh1JnwjfLuxyL+FHA+dyVgdbmsKGTh
	6V1SrvVkuvYDjXrKT5QPJGDTsyJyi8nTmtYZmUpmdn4Q7BgOy07t4Fp2wSjHQO+8
	GFAMZL4RvdKi3EuYGJhaGmXfD9IWjNEJgAETNK8DXcjs1tooTbShr6wsZVEDLisI
	S+4VDw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8hjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:14:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9460411fce4so17063085a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832843; x=1797437643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=;
        b=Kudmdy5ptFMUx6DmKhBn4VeoVaLNX9iaogrslpIHV5w7j4859bQ7U66F/Y3QCmUy4v
         Goll9u9hCImVi5tDMgLJu6ZhAgC98riQBF4AKyO5P/u/fMReZxnSeHqi+GWbF3TOthUE
         2yqRqpK0PKk0pp0SJ1HEa65nIXCwelDFazYEJPy/F954WjRFH9zx5JIhuN7AqBNVQ1SH
         f0TWdObcFKR9SVOjaCLkvLyQzv4sAWxezGA6UK2UFzY9GwYDvlN1OJaaeVPQ4Yms52MX
         7SSgwPGVUmJd9WEWztM4bNdOu2ge+KB1qS81hnKl6ovmS7gcVkb3lRrc1DamQgmg4hNT
         pi+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832843; x=1797437643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=;
        b=uGg2bB3iW3WxoDvMXkYzBVyH7F4CKEC157xYM5/7tmFRam5IdLol//pelruTr/ZQHF
         ltofNzW+PKMjOrOo3HT9UQfQ7tn0ctiIFHPxVA4arLSrDcBspxuqLbgb5GteTc9psvJn
         FACoAQYav3//+cGcRSLssDhf0ZsCd1NIOqCQ1aUUc2Q2JGRKiwmQLHjj5xSH+2KWAx19
         U/PNOC1yBmqX5OLcR7+M5vNGTtAoaIpEe6JRSPhgNGqBPo32CWGMn9YKjyBjqGbUUmUT
         Ftq1i7623i/o98p65AC+osHzoKt3QWEI1DSg8nt34tgLkOJRtT12M7Cd2kv5bmZla8SZ
         1XLQ==
X-Forwarded-Encrypted: i=1; AL+hErFui8P7mokeuxyUX9YL8u7UAHtBQchtgOQO1YvUv+QmT0teNlXmSGrkvZcVHWBr3NmcXho/HV5CLfoSqnI=@vger.kernel.org
X-Gm-Message-State: APuU4Z//7IsFKHJG6ZH6kNRNN5SEc9Fii4sDOzajCB54na31uSiVZpPk
	50piEEc9rz5wziilAnmS15D2TbUts9wAOZEqXO9bKIDpMgCH1gCDjUBnQWqAyrI99x/GOWWbpO2
	w3BoiQ7JdAbJJW7BIkb/denoW5Ha3YdmoKpadtWsTwy55X0FsBys9me+ZFeYt3yAMd0k=
X-Gm-Gg: AZFdTZcDsOnkZEZy/YN/pXeBrjqRE5FprED8+t3vEovUxTrAH4PH6La8pzAdGBPbxEi
	BlSOT024wFtt9zRhBpFjMd9UDFvRIK2xqMFygyxhh9cyBJVInylz+8e8nqdpAUDUBQjyncpgDWO
	OugCOrKsHktXNrSBmqJM0+EtR7J+7qnhsTlNNIKqpndsW3XvxRA004+rfQpGsV44UAAw7VB7Jyg
	0+wWeuvy+GsFD42dE/LrVi6N4aIBAefmVbrKhC2Syxw3y6OlIepRAwMCq4rr6JqPwMxhQStURTh
	bcuoOsyaQGO33D3hOxcv38hgyve5k4KhtcyUSxKUpGCJcJdqtgrvLNhi6XW8brK/jn6riuQ2X1q
	XmbobcQ7a6qD6qXkLJyTf+aTbLeDVFfaSnAduG+BioCrT36oQNEXHkXfUVheCQBQB5pmeaA==
X-Received: by 2002:a05:620a:a7c9:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94ac9473482mr274103585a.4.1796832842588;
        Wed, 09 Dec 2026 08:14:02 -0800 (PST)
X-Received: by 2002:a05:620a:a7c9:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94ac9473482mr274097285a.4.1796832841875;
        Wed, 09 Dec 2026 08:14:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e252c1sm893665a12.2.2026.12.09.08.13.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:14:00 -0800 (PST)
Message-ID: <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:13:58 +0100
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
Subject: Re: [PATCH 1/4] remoteproc: qcom: Fix bounds check in adsp_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-2-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-2-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX2KBaukA6k1Hc
 KTwXcEFx1re7i3VUVX1yOGrile4ib9bXS/OHBq468rNsYhFbYQUia4tgmup7ne6tuudBvEQS80B
 iua4rkNeVrB1CjsAHcKUq8JqrZE96KQ=
X-Proofpoint-ORIG-GUID: tmBMuD_0TwjX_5Y-ZJa3i2KNyej2005G
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197e4b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: tmBMuD_0TwjX_5Y-ZJa3i2KNyej2005G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXxDtAGMyuxVpg
 0Kiv4n4jM7l8AEuF5MD87RB/NXKrHmn3JKibb1tyu1oXhnxo6QTOqWzXuGT0CUc89sfsxaJY9yb
 YMiIG+6IOYhUSN8xzHYG24oWs6/Rn/oqrvnz2lWsPUcYYE6Jm8mplKHBRmPO6uNHlfKYXLmfE4N
 YHta7hIDeJ2Ka4nN0zR4EKz88F0c0aegotCoRZCfDAcDHzC2ISOhGUC3kHhmmH4Rl4kuVVuxLCt
 huUGmPHCX4NkPka9JQxGQea2n20a622j4tioFW3V/dsLE8FK0ibtwEklQ0/TrOJqc98JXthcgEr
 4D+Dg7LBadcLvznx1U6IVIxICpmTZGk0bbHFuMazQVLFQ2+UoeduAoL4T99thHAMMhiSETdN8Yi
 mV4k57roLvJXkq8SJQ48kOy5DZRC2TqhI8EyWe7qH0pvf5Zvx+cF11LVctxEr/ots5ACNosc+wE
 wY+YUIzDlhKZpcV9ESg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - adsp->mem_reloc and stored in a
> 32 bit signed int, while da and adsp->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> adsp->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < adsp->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > adsp->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: dc160e449122 ("remoteproc: qcom: Introduce Non-PAS ADSP PIL driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-2-f19b4b947bba@oss.qualcomm.com/
