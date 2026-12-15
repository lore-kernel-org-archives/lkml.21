Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321030;
	b=UmkmoFRgRJ9aoIJEFze7KManT3pnm7VhIPjoLep66wfepeqVkfiD+0IgbT1y+IgWAeTl
	 BWtb2MGskfQ4UC0qsEInqokSCKqXR+EybUg9VT0t6k/GHIW3qmlTSHeKUY7zgNUG7FRMd
	 4umPBMZ7gI8Hy169mqyG9tpj6eKZWov4TaFkP9jDrVovRY0aN77+44H7zQ6aGlae0obZO
	 gU8wmhjn+APLU9PPkTShI2k94P/aBxGtlJ0ed1mlWgkOu80ZkCFTIvjVHUhTuZepv0Z10
	 Akq2Ti6jKHtQE1BAqIuvSh4F8vVbQYaagUmart9rly7a7c05rNeNgncomEoGIcmyFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321030;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
	b=rpC5jz7pDCzj+Z8bJBiPABl2ZU4po7BDtuJoIEn72/EggeGV2a/yDOCaYuVTUnYMI77b
	 y/ZJX7B77BwA6F/MKl2Zqe09qV2CNn0XDf8sf52Z+fWlCLSwtnduM3Ebiqq0xCnsy5Pg6
	 z4CHBC92lfP8SULz+7O5LwZ7/VL2vANTo6gwaoRQR5oYTYojWPDtGBges+gHRss9e4lub
	 HA/pBlPqe6L+JGJ/KFyy+VpEYV+69OnbWTHWvKdKTPDY1XfEI2fFwg9zHoPmDlIGqeaVO
	 RGehagXQR8BnfGaBMxLxmWC9lsgnoRVsG0Jc1UHP7UJtifXNKT9Pgb9JllQ63vOziKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c1LA40JR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVuynZmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAC1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AAC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c1LA40JR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVuynZmE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G4gd2170136
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=; b=c1LA40JRv6p1HYvU
	UcsUf3gK8kbcfMz7rtRGzjd5tsQI2vtTLf7KyNJYcwOX5U2XMYyM4vr9BvxeI0x5
	ci7tTDMqBIA6cpEEBPfADjGy59Y4K0qMrg3MWUarVcURLBNtGXZ5v/empb6XnKgz
	H353mtYjGCNZnqEkCj7C6MGl6mq1ZBL+mqUPekFqjTElLC8XOH3bv7MunQ57iQ9q
	fsyY3wICiFgls8qtgFlnctiNQ0TeDr/woK0yTB3o/uRaxr2w1YePmIEzmEB00jQ6
	NyFRobNarAE8FvHKIPjcO/F/m2/1IZz3g/ToYPtswyEcqZBW4I8k9vkJ/8WJ86eq
	wFf5rg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9338-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:29 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so342349a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321029; x=1797925829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
        b=iVuynZmEd9lTe/rEWnPdoLB/ey/tsEaIqARKd0Q4lsC7/ULSRcq+NiHfvVkJf5LsK9
         n6MQkI5dmBmYNNkAqklifZKOiaul4oe83O0Sv5nFdGxtxukkPbLxvqk2qHKWkygQJtxe
         ATzFEheQnp3yLYyBUhK56/bACInDgLWvAIpwJM7tgLLdcutcOgJcq+VjaETisYR8NKlM
         oRbS1a+7YlNYbhOI0Ohav1Ch8J3sMBc6NZyeYI0ya2SrHz6zAAMEvUIKYwMmO10C5jvd
         33AXJ4/1TBIxGLOtTMKR5B7mDmy6W/+G/wT3Tl3d45CY2P7bI4HPQ+BrJ9KMJx17dWSY
         +v7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321029; x=1797925829;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
        b=CZ/9B0Sri3Mw874kkjFgFlYHlX1OO0LtpwViAye5WV7pHv4PrtZTQ3fYuB1I9w0EY9
         K9d0R4a/srFiC+u+2X54ULwSgGKR+md+hrem8lQ2lprY2Eqia9JGw9lbxEYkLP0cK/Iv
         74Iws6e6jEMbwSJ/6vmx0hvuU0uzk4ZZjchZaOIIIMgbWoigB/WMzsNVAbupz9jHoTCO
         wcdq7BpR7a9EdVupoC6KNr/s6USCn8rYQxt4fXSMbTDe1Lt6Ksv8jF0QykNxPJJ40obR
         ZRa1gvieRmXhgHuNCYmYxQqrIHijdW1Ct9jHiCZQN6zaIF2cQ9rv7scfmg12q8S8UqUM
         QJSg==
X-Forwarded-Encrypted: i=1; AL+hErE65hEA5plvEL9LzHzRbsuugBpGeXjjRS9fZeWOpsV1wrWKnaUBL/ZsEc2FWmQNi9XMO3MREqjqwfctJU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxA188hCCHL91LsXXYpDO/9cOkoSsg0pqgU/a4/qBHTtq3QJxP
	1QLiw4PE95Kj3NZeAIHnGtX5GvWFi3qtOrtVcgyMyonM9VNWRoGsiFWrD6xJF4HtElDwCY+kxgW
	SxFPZF6bqnzApDf4Yep0PzQ+uSez0ZXlzcd3ak1wQqyEQkh+Plmqjerr1uvRNaIjm/80=
X-Gm-Gg: AZFdTZdsjF6qnzR9hY5YGslI07lph1E0au67ATslvekE9QXqs/ynxQ6dVO1wcLTPqn8
	/B1/MLuO6oW8cDf7EVwUqgXvdTZERWcJY75FUkEn27hxtvaDw57rGa42bfSgvCLuv8Ar1ck6FqB
	87iTbNx9TEgyfaPdUzAhuCq2w12NesixgnAgIAL9a1/fGxQ1U3VD361fTblPfppO+Q4X7a4ZwoA
	Q/M6IbHyvguhAU4qSCYxFlzIiR9g744nytr4eOAWoYtQjoZrnH2f4JrK7rEXIM5GBMfJIb8uzny
	NDEIOezWyust8HUOEX+ZBk9XQOkBcOdAu+el0y0H0oIQ4jCMzrhOKGK5dPtUgF4qryIG6Dv5BT/
	pCLliWLwMKtRANnwAWFuCFB0MP8ulHS66XgbAtf79aWF3ueWcTt7LIJm60pVWkCwJ63rMo3PVba
	aLrvJbws4dkVLF
X-Received: by 2002:a17:90a:d00c:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b8ea02ca79mr6580756a91.39.1797321029055;
        Mon, 14 Dec 2026 23:50:29 -0800 (PST)
X-Received: by 2002:a17:90a:d00c:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b8ea02ca79mr6580738a91.39.1797321028523;
        Mon, 14 Dec 2026 23:50:28 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93074d5e0sm1743849a91.2.2026.12.14.23.50.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:28 -0800 (PST)
Message-ID: <176dabd5-271f-414b-93be-df534305101d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:24 +0530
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
Subject: Re: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXzWD5FV5Rbvx+
 mtraWqoplTGSRmKOVN0KxXc6Bt4J58ohBMOsSjFePH8E6xHK9KHMY05LHRcVlX8WYDfE1eIW9Vv
 +IbVX++aYzu5hTXW2vtRH12a1ys1q5I=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20f145 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: AN9LXuzxmiKgfvJiD1cutTll8ZGTFCsL
X-Proofpoint-GUID: AN9LXuzxmiKgfvJiD1cutTll8ZGTFCsL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5r6KVTt3xIP7
 YAPvRcCkWMdUjdtd/RCdZ18o8naNG3PAEy61FmkrLlFWKVHdziTDdcSmroVGffmN19/CHi3Q0GA
 AAGwX6cg3U0przi8WIrFCexO7V9SNvmb8gA7iWv7ymPtOFTSFxZUaTHP0B8Fp46RVzpRruapjFA
 lOetWt2YGlrM3B7Xn/bkSJxfbELrW/SEUsyA2zIeOzxAENNYqjM1Zi2sxCekm8VNHYiB3mXCaP6
 HRJwOYCjOrUD5g8ttD5/ClP5aQFIIb/VLpDVtSz7Ifby39nYroaPVZaK1FFNjrORakQn7jKn2t1
 8mUU5TqhCQ0gEz9cZ+xKpodXujS1N1cctFBuyAsg5igotzRch12wFLK83fYIxH1n8Ea/Th8tBQV
 p3uJYmb2nFfZXIxB5mJpJ5LtYQOyjGDui5DX16lhoP9cPHE+rYarnOLDe2A1330IEnISP1diAs9
 2WSmwRjf0NQicyb1MxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
