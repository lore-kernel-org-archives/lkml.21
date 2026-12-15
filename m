Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295484;
	b=2GDUNsfwFWc/PHoReaMwBllOlPGj1osJoUcjDVxFfFeZUC0489YfAs6HQlkkOutOXCMy
	 aK+M/W2ZefzgYfxM0/Ia5ZcuYnyfezy+8E06q2rUYyljbyjGdeMrsJjYnOK8arR4V0hIz
	 8CLY2VRNGGTfivbC54Iqqf6DbVZPPOUM7k6wZ89HYkMSz1eD25uE+/ppPpD4srSE7tUYd
	 8eovP4gNQHcy3woMIsPufVBxjqssW0fXkfH/GjrZzck36RKSC6IqmqgttcHkm5cc5gX9S
	 RIsk2FKFXe3SqHIr8yYkKUMqrmFkX/iVaNMFLMLVO1RFE3k25hKl1EX2dSlhZpr+szQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
	b=3HJZtRpAPGSmoq9tWMjU/h/jK2lSjI+FHel6fUm7vkxcW38b8d7BTJl47Z0FNgwYKaKM
	 6VqgIThkhtBxwsqqRIvjUhUtsDVTThdLg+yxm+X7g3YcgktcizN+7m+dH73RpVuR3dSzM
	 HLFLZiqSZsxnaCZla4Nml/h6PglcF9PdTYvxE+aNrmeiv9f10Nm6TRL/vZJlAYCNX358H
	 ll45TQRN7hkztCrh+UVe7bWCuI8imcfbxNsMSpJ9+CItYv1rnZw97MGRcvYLgsvjGQ8xD
	 me1V6t/fxN8RVeiJ5N2fRMbP1GR/tvVK21nooKciv5Zb/zM/VWe1Zy3B6Qu+hVGb5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtcOXaHs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmpTscz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7D6606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7D6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtcOXaHs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmpTscz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6JH91623412
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=; b=ZtcOXaHs7fg6Rhn1
	w7Lqe7gyynNmHp7NMCww64csg8QQmoDcpAlnx7pdHvoWWlpjodsFaytNvnmMFXV5
	t/nCL9JHaR4lvUdqu1fluLohjqqmAYFfL+Uc5H9JucEr1kkfbGbD5YYOGYWP6qG4
	b3nDNxHhUsEmL+sFsz+iyg5IF1HL3MMCY3GnEQiU9OLZk16M3CI0+VJDLm+8myBb
	CYbUXNflkRcy69gypNPAIfh71Gf+i6C4ZBKiqWJXhNcoId4V2secQ5wFf06/2hxa
	cPFc9p/a0Fgp0CJfc5qzAqJuh4ea/tReDjSnLnlO7Gb+1aXXXfs3axfGaC9NvhxH
	1/4DEg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2km7b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:44:42 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso450943eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797295482; x=1797900282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
        b=TFmpTsczFjYzaLLiYGqlmfn4BWMBRUghEUhGhwOvWil69jKTXop8nwnxcpAlovn3rN
         sRILPpUcx7dYxAAoYTOPyCOOwKajaUBBMyYmRa8Qi2IjesnDcaBiQkh4eeI9h6kgXM9k
         BYnbyhO8LMh+idXmygTGsqjbsZvgGnjR57v+/Du43OADp7pGBrigp++ntJw6FidCtLU1
         HB0X6yI5RFVRYbHCmjbeUUhcO6FHQLuCXhiqVDFra6cTfWs4OGJUR7PKY0LIpeXNgAN2
         3GfstaH98xyjDS4xGyQ4TWks4X8m7Ll0Fz4ryqZsTUZuTlbCvTssZdYDx+F5TnDT3doT
         yXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295482; x=1797900282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
        b=lVWB5x1AnT75s58iMgVzyhZ6Jx7zGxEEGCFwcRlFkQZ2sZ4OYdMilZoPr22FRaQdim
         ct9HYneWZ4NKrnnSnyF/Jql6iWecukVG4q1rMjF5jFUd/g1iyPAdtco8QumXPNsABUF+
         tn8FKECGIFRf7N5F3dBCIR0e2rMgBONGt9X2t/vrwOOGQ6pQJOg7AMwvMXjg79tRQtvl
         mL9xE+TjbBjp0x650QyARRJmOkemG77+e/2T00oLwnIOshMLVeXFNg0STtq8jCt6riC2
         cJWPttzFFl/XXmuYlr2YD0LbnU+odWNWm7OschEYR4pdVDuwULg5GuaWT6J4/AO/wAuq
         fnBA==
X-Forwarded-Encrypted: i=1; AL+hErEbhXLcnUiavZYLIOdo+ZcYJisRMB1EGdwd3NvBHbvBTqxfpvMO7nCf+KFZvQzoekm9/JxXkLwHFPWlHOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLV1XCcL/Kf0QfkZIe85H3gPECMt9tZVY0OzrMGNUIYW8LNjio
	w860GS1o6kxuoV/t05GoRFc637hUswYAnUfaiZAWMv3tvTOw/WkQH7+oHlARL7rJqWxO10N6t6X
	qIhGaj+sW/gzPWsanyV2cRMjElOA6nLzp7eO+EefNDQBmZt1VANq6x2yv+cY/6YfTtRk=
X-Gm-Gg: AZFdTZey4YUunzwJ72MEyCKbbAGiHvBOPWT/kaZnLDPm8U7rAHKncBn+qp13pd42GHV
	JI/rpM+eiLtSb9AcYArrFSGHk50sDE6vp0NXaA05DmV3qUimIDZJsGTq1TrGuV/y033gg+lT5ew
	CMBE4C+3fynflDAmyXyZwKNrc7raVcvJXTY+K5Asowk6HbB80nQBlhn6SFWDnEo+QxJdTo14FeL
	kSOZbEfjBcjRFWF1WlcCBU7mhDebZ9bJoz4rYNoQ3XXufvg+e/xxbiB9C96Uuk5ViKOBadvjVRY
	IVychKc7Vu7Gx82o2RStktRoQvei+oCSAP4R0G62HxNcfATXkUP40nXJC64jurG4OTTIPKk6zDx
	b0LiphyRiAOpJTuT7FWqfVbgK3ZeVrLpnUIbHEiZyd4L4EY/TTlPn5mP+TYCgITCd+342MBCEo2
	0anDsX8X+Szn8If93RsDiZ/OwOsAKv
X-Received: by 2002:a05:7300:3b03:b0:377:678:2309 with SMTP id 5a478bee46e88-389fc93c6cemr10710124eec.15.1797295482203;
        Mon, 14 Dec 2026 16:44:42 -0800 (PST)
X-Received: by 2002:a05:7300:3b03:b0:377:678:2309 with SMTP id 5a478bee46e88-389fc93c6cemr10710079eec.15.1797295481608;
        Mon, 14 Dec 2026 16:44:41 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm583341eec.14.2026.12.14.16.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:44:41 -0800 (PST)
Message-ID: <7acb9535-c0df-4ee7-aad3-5385c4edf5d2@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:40 -0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Robert IJtsma <robertijtsma@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
 <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
 <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b208d7a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=lNc2FUPIy4GYjGkubN0A:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: dJvmfMQgPzD2ahVx4ch9jdU9dk6ell-E
X-Proofpoint-GUID: dJvmfMQgPzD2ahVx4ch9jdU9dk6ell-E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfXwV1Om5QJz5vb
 FJctsN/hMB4gwUUbE7GneY5aZlpp0U1xe0TXELTL/PbKdWh3yP8Y6ewCefQPMdLeXcWysGbRBtO
 3cFCheDt5WeaP+9+dlfciz2Q9nAWvoa1e78tG+Fs12ouRcVre7k+Sv/MfYb4lIFspSH4ia7Iee9
 7VeMsZH/8+JLptc55uG0ALDytouRPr/laOEk0TysXvjJOR4RhMiUVeYWzUh3IUIf2PJb1fe2yvJ
 HTRrWtA2wTXSDqG1UMLG8L2JAKkFxlsnnqbWV8G5/ZRZ183SJlbbHgUR9gzHwvf0p7afUla4iCu
 AB7ZGnVMpvGCcdBXjl/qBVJlQGyvqAEtKzkDxqBtuhDpleTxTg+y2kK3JtENIZqIGbZb4rB7m8Y
 E4IFOrbK27szX2LkDxBZQAN3SBNFiyZwV9ilPNnpbunnknYyZr35YbzSlbamg4w/1H/ORzRGaco
 HK9+vNPUJbNW0eh8yKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfX5oYDJpK3I5Vr
 BFd+Q/JblDFHk7YyIPTztdAL8Sg+3CGQTQB3uTfRldiz3oc174EnH5dXWeuCw3HGBX9yjcYm68Y
 vwt5MvZpQtUl+t9iseSBQ6brk90QRjY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150001

Hi Robert,

On 12/14/2026 1:35 PM, Robert IJtsma wrote:
> On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
>>> +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
>> Does CCI require CAMNOC AXI clock on this target for any specific reason?
>>> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
>>> +				 <&camcc CAM_CC_CCI_0_CLK>;
> 
> Hi Vijay,
> 
> Unlike downstream (where a separate cam-cpas driver manages
> TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
> i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
> clocks during standalone I2C transfers (such as sensor probe while
> qcom-camss is unbound or runtime-suspended). I followed the existing
> 3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
> sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
> camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.
> 
> That said, I noticed newer entries (sm8750, kaanapali, glymur) only
> take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
> Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
> standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
> let me know and I will gladly test dropping it on Surface Pro X SQ2.
Yes, CCI should never need the CAMNOC AXI clock. It is only required by 
modules whose traffic goes through CAMNOC over the AXI bus. CCI register 
access is over AHB, for which it requires the CPAS AHB clock, while the 
core itself runs on the CCI clock. All communication between CCI and the 
sensor happens over I2C (GPIOs). So, just the CPAS AHB and CCI clocks 
should be sufficient. Of course, TITAN_TOP_GDSC is also required but I 
am not aware of any dependency on CAMNOC_AXI for power collapse.

I think it is safe to remove the CAMNOC AXI clock, but if the patch has 
already been applied and is consistent with other targets of that 
generation, you can probably leave it as is.
> 
> Thanks,
> Robert

Thanks,
Vijay.
