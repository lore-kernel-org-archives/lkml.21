Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083269;
	b=4TtuwVbRr58fNrs9iLjz/G7Ua1ucW9ZlL3EQFAQoyqPFyLlYKLOIXLBA/RWygeoD5Soq
	 /Y2RrO8tx3tZqcMyX2cia98ZvU4kpst9oE/UVmbSuj4DQ4zo9cn93zsWI6MhTaqk0x0D+
	 puzoHDC1jiamjpgI3r/tbW67F7NvBF1MNO5en80wuvU/26g7GZDycZlgINrE5u3W+PXoC
	 IAUbFuJ38pJY7g2UC55bKR0E0PAim8NfVyHBDM1irm7Ffzqw9dRLDtPNAvadxDQt+kG0Y
	 T5oOygJ5MsM1uAOhIAGfv5zZ1+rJcNIz8jJt9/6xHM9rlj3sS61RqzfETcAdEYIigTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
	b=GbijJprPlKaEcogp6PBmqlQW94gtFRXyFH0P8Q5QFHQ1OrgBEGYpp/e8+fyVMD7w/P7b
	 9vROakfO5JX2OMXlmNWcC2uRx8u7JjlKYKql7cveJL31zzGbRPYcnsP0TxPz98adaudMv
	 a6wU/rc2I0r7ZnlSOEsDwD7ISnxfabwhSynAVFuFgQ8eeT7kMs802HJtZI4shi2zm4jbJ
	 xu+tLU98OPUPdiRe8CPLo3weHPwEKp7F53+tgiILh2Ccl0VAU1siBJ3NwxAEbgVovupWB
	 qu0+Pa38+dAcnckswOKlBbKqbwAWx8DUawJ4xhFFtHRVQVAtAIiYxd3i5QTzzYpuo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMT7e8Fk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIwu4NBc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0549E606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0549E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMT7e8Fk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIwu4NBc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQCMG4082978
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 00:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=; b=nMT7e8FkkkECESfQ
	pWFulfeoWPz5yPfNWXxp/mXAvQaoReUJdFwCqy703cksFrhvfinQezhrYHYfvPYI
	RS+IiQM/1KmkQBP9sRXGQ080h4qRoZJ7c+baZX51170IlFQbGuY3gKMw9CDzaQGq
	ZEYVeW5ZtFiTNsWs3OH0ztR9wQQXjgXV00cSRP161cPv7cASAXDW3GC5CuUClcDz
	bsh6EbMv26wVoqRZ8yMSJ678JuwtQdCNMdfQRSIvlpEk0CeX+xgCGIFHBZlAIr9O
	c4lZKLYlD3nApANpC3i06Ug1N8pRfN/1FWMKMwqlOQOeAYCLtERzhPSue92iHN7m
	qu1n9w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udarbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:01:08 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384b6a33735so1280505eec.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083268; x=1796688068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
        b=EIwu4NBc6AHU+9WVG5h49VH6WuUOKnmNUJTsC1rvKw7x1755prIsYfZTmtFb/ZuIEh
         RMqd1GGfsr4OqELleZtRTOe05Ofw+bCBb6cRCC8XYCtKjNVut4/hkEEiXOg+hOLsjGHI
         AVI3NGS1HNMtVtTPCmqQg0Zd8Es8bpmLIWiSEFSEsHReFuaWXXlUMFhPUuWZjDxQYO3w
         6mk635hC8458AFJGW+WKSSkSxfIljqyhZ6hq/eiumj7yZLvIiCwv7572IP2zWyIhfIvJ
         3XfvrqFN9MTgU/pG0SsaHAqhdOmDAOR8Fxazhhhgp9CbMqYjeaACEokgfpmJAjk6VO75
         tu5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083268; x=1796688068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
        b=h/ikBX27N5oLImImDj8GelFwFvy+4J96t89yfxNwcAetTQt105n2FkZYw58CJ3op29
         7DdjnH3AHBI+dGy22WcGecBAOpCTA2p4UiCY3Kpv9nppIrC6oCYnGgOSGGhOLw2PhUlc
         rN1U/G8LTGOWhqEHmOL6uRjcJEcjn9mpGiifZ+o+hzWjzrb2vLFhtE0uu8Di4ntTS8q+
         qlAj1Tn1hkkkIIim0rhByLqp9T5MTwT8e+n5fx0Mqfw9JglA6cpeglZev7N+gWd+1lkg
         VJ9beutNWTaaMRBaYgmK6ShiPU3aL0fGDZCdOCmnLz56n0ZSGcWXqDaAkB9d7q62UnOs
         0okA==
X-Forwarded-Encrypted: i=1; AL+hErER+jmwi48Kzf36g0SJQhKUxZLs7PxG1G0hakepJXFPUWNdClgbW5cjl55VFeNFxyO7iufVSWmnB8S+GG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hn1d0em4aizCgHoJHh0Le9We3xFuaNTC6hQi/wTDylUdFTSiE
	EbbGnR8nnT8i5g7CxQ7/dKTy7Gv+w9K1yRV5Mj03KVyWP9cZKMbUb2cm5wL5u1Ts4ISV9tjLZ1j
	OuJ7N8N+h0aOYddV6UtXYD5+XfuyBPs5r0kEF91jKwkDksV0Sx2RqQjR1+HQCRRSv/ZM=
X-Gm-Gg: AZFdTZevzfda34llu4UsoRw6NiOBpQ80Nwc5cw8m0XRqJTjyRgTYY6sA6X4L3EeC9NY
	ewlt8Zwidk/pvGn9Ab8xSiJ+4YvxJKjhDSnNLn7+FXTcgFqFJlIGTcFo+f9BuChFCDaCgcwYBNw
	9FPu8rmDJXwPMTmORMk2eIsdQtsy72ZB4hwJrPvR1BVT+WJRbJFo2arjHWfeGvd8VnlOrsa7TIz
	GxPDDf3dFqRWCghnab4sevDJQX0s43R56vhXggs7Fs+9T7ncm3x9imQPoO6rtkIcC4KeqHNln1X
	QyxihW5qdx1f4okgepEAUa6TlGGwai97vC5zKFxCQQcbtiFX8nNt0VPJZMS8Y9A5CTPXQdQxpH6
	4izoeN8uzwassOWutUK7V39FLmP36xy3StuvW2FzvCb07XDZlQqtL3kshdzMBaLWPpGFefJSM/X
	ckEwxDVOkGuNGmDNBClOqxuryagRUvgmQNsAI=
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr42171050eec.0.1796083267442;
        Mon, 30 Nov 2026 16:01:07 -0800 (PST)
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr42170971eec.0.1796083266645;
        Mon, 30 Nov 2026 16:01:06 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm176422149eec.3.2026.11.30.16.01.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 16:01:06 -0800 (PST)
Message-ID: <6c4ca9bd-a247-4598-a46c-fcbf26aef81d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:01:04 -0800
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: mahua: add iris video codec node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com>
 <20261123-mahua_iris_enable-v2-3-b1a16b16afca@oss.qualcomm.com>
 <92f6d14f-1f81-4605-806d-57c13e30126d@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <92f6d14f-1f81-4605-806d-57c13e30126d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfXzQVqXaWgzuPF
 61Gmz/WufD5LB3vI16RtE4VfLoUxxTQUcZPM7cN7Bbt4B1g9mhb7X/lVmmoQAtU4EvmsETMEp0I
 0LcSRWcLFW03FCT7BqJ0P2Lhdl/Zi74=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0e0e44 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=M9DFRg2REVVN5eiE2aUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX5N2hEM9kEvrQ
 w5jJUwPR0bx0GU8A/wyidnDOP9VXxllgwOmrJU+EgaAiWJm/gP5Nm5s+VcU2snTKDs0RO9CclH3
 dJI1nYNHf3VRLpXiKAACR14pRd+WJxP6t3fNGeK1TANxVK8cwWj8IP1BqJej0rI9ZNROJsU7xBT
 zjqQoqTRnCK2GE/p0syZWsr15F4KRZw7SWDoBBvSCM4qXbdlH8MxQlD+OuswBd0aoumLFIlatTS
 tI+D5Tj0UjuBMEWCtBu/VqqSISFn5Yxz0NGQgs2bo8f8kn2/49nDV3w1MLMZB2K3tikqOqFLXMr
 YbT3StkTqOXl+VoshjxjkugrWFMNMHUSTD+8w/yVagH5j/8f9EY7aqqK4WePCiY87NJop3kxo1g
 IBKjqIwXPgf2gvsDESX2UgA4d64k+DxUlIxXnPB6A7A96ual9EKeR4NO8jKj9VFGeHgdqWryEaK
 3hu1z0s5LB5Fp7YFSBg==
X-Proofpoint-GUID: Qj5Ze3u3xEUfKP1FwdN4nOURKrGxDsXq
X-Proofpoint-ORIG-GUID: Qj5Ze3u3xEUfKP1FwdN4nOURKrGxDsXq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300096


On 11/27/2026 2:56 AM, Konrad Dybcio wrote:
> On 11/24/26 7:44 AM, Deepa Guthyappa Madivalara wrote:
>> Add the iris video codec device node for the mahua SoC, overrriding the
>> fields clocks, power-domains, resets and opp-table reflecting single core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
> The glymur series is not yet merged and can't be because of
> dependencies, so this patch can't be applied either
>
>>   arch/arm64/boot/dts/qcom/mahua.dtsi | 67 +++++++++++++++++++++++++++++++++++++
>>   1 file changed, 67 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
>> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..4f018193be50a9f62bd9b0b403a5a6b0a9f6b6a5 100644
>> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
>> @@ -150,6 +150,73 @@ &hsc_noc {
>>   	compatible = "qcom,mahua-hscnoc";
>>   };
>>   
>> +&iris {
>> +	compatible = "qcom,mahua-iris";
>> +	status = "okay";
> This is stray
Removed in v3.
>
>
>> +
>> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_CLK>,
>> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
>> +	clock-names = "core_iface", "core", "vcodec0_core",
>> +		      "vcodec0_iface", "core_freerun",
>> +		      "vcodec0_core_freerun";
> Please match the style in the glymur submission
>
> Konrad
Updated in v3.
>> +
>> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
>> +			<&videocc VIDEO_CC_MVS0_GDSC>,
>> +			<&rpmhpd RPMHPD_MXC>,
>> +			<&rpmhpd RPMHPD_MMCX>;
>> +	power-domain-names = "venus", "vcodec0", "mxc", "mmcx";
>> +
>> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
>> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
>> +	reset-names = "core_bus", "vcodec0_bus", "core", "vcodec0_core";
>> +
>> +	iris_opp_table: opp-table {
> You need to delete-node on the Glymur table, otherwise this shadows over
> that one
>
> Konrad
Understood, updated in v3.
