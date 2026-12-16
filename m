Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428753;
	b=xYgEaStMIj1HrCEEhBeuA1pmdAbUszqtJi8kxDFZDPNHuP3jOnmJOoY4lNo+AxHEgdnQ
	 uWHqy43RBWMsXVNO0WvZo/rKO1odDoRvkyW9SyjbW1WdAuucERVVeCUckedYaTelMCAZa
	 h8l51FgIVV4P+infvVqFk5IZa37smz60nVbjNmZzu0kXDdsGe4muIFeV3RYhKkIkRQ15o
	 Gwv45/1vqN1r3R6TCj8H1/Y9V7vXGHb/HQj9GkKum707us60OvmGsLQFsJV9u1CqODwh0
	 INuHoa81HH2xc5M2qknOzf2XfnGUTzQcEYA80oONN11r7qUeGA6EZNslk9MseR/XhCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
	b=ae/9BAypetG0O8guWl3sfyOYCwNeuyGTA9iO04K/i7rPIgx7bAIZCXtKnVE+OLxOKoim
	 6dmdXu6YKow8fQ9orbvaKXCk1D8wG+Aqyz30vPZP7BY4e95klPp73RKhyjgcwd0rhWgym
	 cNFFE/iXlpWqJbMZY2azCqaoNGfNswhGhzQYiIY9CeNrwrsoKkZIYwq6nUgZ4uK/dN8DZ
	 QvpC7P92YmIRd00hSznytFR7FkuUyfTo/oHNrQNR6pIew3Z9mYXVOPr9iPbWScTF6f3s8
	 4/Evf7w/t/eXSeYPEGZrs8qMeI+M8TJDmPkL7on4Q509Ltu99Q0wPeV/9+v895Usy2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFsyJiP6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqJqJgdY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC9A606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC9A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFsyJiP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqJqJgdY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGXr3909926
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:45:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=; b=SFsyJiP6tjRBPy5Z
	xzVakoVrtoj7CTOsR5/MSzrDIMaYGXH3P2CLBaoiSijYdtW7AiaJF97yHJx57sXD
	E35eZE+BzGl84TviSajvHbs1/EzjvT0kcn3QEk+KYdekP7jJkWSJjceMIB0tC+Dn
	NQ4xn8N7U532cM5JO/CO9EVof+Cbdnb/6Iat3PCz5yho4L20DjYC3qe/+cBoS4fb
	B8EOrT2Uf6G/VMUBXOYgRmc7UH/53GK4zEpeIPS02j4NVc+cdvrQT40VSroS0UPx
	KV09tAB0tuxkWyWq3Y5I2b7vFtfqZbReQ5voOcVG2DtoCnzKjMvJvimWsdqHFHPl
	3vPmXA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2yqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:45:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b434b96117so368057a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428751; x=1798033551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
        b=cqJqJgdY6vQd2ZiBJF0Xc5VPmmx4m6uKieT01tKSGdd7rnLEi5h4ruadUtQAHD7DLh
         Q8KU54D6A+BKGuS1RG+TxHazSpH3p9dyj3X8xQoRlpKtFdbazSMmZfcRoLUVzy19pyDs
         QD31UmqFF48gXG5NJ4Kskb31YuplTsoH9/32uucCOAPtvZWkIARxz20UOxt/O2laBNCz
         2zWEDve3kNLz2YVnKaoxMCMIIbDH8VA8LcsVybwo7GFkYj4LxTado1OaaNlGrfUepSwI
         Ok1PZw3YkSuK8rnvmQWoI3a2+iadzci8FVoWLa5IfWgw/deTIT22uW7cEHMvRt9Jh8Er
         o8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428751; x=1798033551;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
        b=MjBg0N6OeZe/cE0B8KbTRC8dWdY+Ntf8PYr/9K5c8iHkeB+5Y595QNTCMwT0j/3f6S
         xnuSALAYbQE9uqrPQz8c1caimzAHuyLHgIriyULbmMGE/ikVq04qBHfImdYbzUY8mTrC
         Ri9s9QmOhoRnZU+JMe2gxJz0s7t6wGz7PqW4m3c+h0X+bZp9DsqCneX6eK0yZI8FUJ8o
         BcRk/FA7krEFF1BLhBBaOQ17wiP1DTAKzOvHI1nylosU+n4AhpDoKTKK86pQ8b0i5Fq/
         m2zc0ecHBf3AM5pnjro9iHImY3XGyZS8uumf5eBiIPFljj8fZD3q1bufP7KTgw8HDJO+
         vmWA==
X-Forwarded-Encrypted: i=1; AL+hErG02wHbLH9KK6dXHG9rK0sFf069AvfREoODiYX1MaukE3HRY8tFBai4xpqXCgRhbfFNhEz8U1uKCxUEs1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF55v+dAcIwSTAQLfnGFhG9U2srKgQ/vlQkZsqxvQ/9JaMxrwN0
	eiZecvDhs2WbN8hOx3Foqvsa+vlzCUd7cn0tuSdes65e1eIXtz+dEZHN0JcqmYyzOql2nZC+HUi
	cFXvrPBwuffn+EHgv7KoBSVFW0l89A86151bZq7+aCsSM3pgiVsCpWYqb4MB4WC/8jEJcLZUcLs
	g=
X-Gm-Gg: AZFdTZd6kzGySvv7XXuHH47N36Rnw97/xc68CIK2yEZ/A4d1my22x/2BfK27l1GmjLF
	VBI9+7uDMlVA75XPsdRrElORPFNSca2mwd4GtyaCaVxUrUTVoyS6Bz8w+08UxC3cDcHg7GiXOZ0
	ete5xqSt5OKdQUt0ObZLYs3F4mtkbxbCibJ9bLy+A8iqsI5JuXdDN7uhLRkcyFIFrc6rDmy28jQ
	rId81bWjXUhFWApCBSmHPvrVuHXqpGrf1d14G2CWDn+/ygRPKp1jItRPPsJGHBVEL5dVbaABNAi
	XJxDg39Mg+guHQsJ6fRTlumADLWsTfG6l3n+TA5FqLXLjAWK8fpZg3Bvk1lcfaAffcoUByuwMzG
	+PDSElrK/a7aCMB3PYf8faaigiXErCLKYPKP/ohd76a9oNFXRJV67zAbenP67FKFqEIEbqciFrw
	qbYIjl+EaYIjoFAkEYEc3jblut9LoG20Gv4gEed1vjgo3jQ5kKGpPKQMgPk8JreKzo/jooff5US
	mE=
X-Received: by 2002:a05:6a00:9508:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f08797f068mr3474138b3a.0.1797428751061;
        Wed, 16 Dec 2026 05:45:51 -0800 (PST)
X-Received: by 2002:a05:6a00:9508:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f08797f068mr3474098b3a.0.1797428750281;
        Wed, 16 Dec 2026 05:45:50 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5503391b3a.19.2026.12.16.05.45.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:45:49 -0800 (PST)
Message-ID: <b431b9ee-0fb5-40bd-ae9f-63842d735323@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:15:45 +0530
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride
 board support
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
 <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: B7s3uKc6Jjho8y0djnTyyLmk3-Ms3lWQ
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229610 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jciliVjvmKmholW9YRsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: B7s3uKc6Jjho8y0djnTyyLmk3-Ms3lWQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXwq1VxEo2JTgP
 AMDrAFKBvTWmZd16ikT41XMarY8E/GlIX9vnJGPjjaVEDAf/AmjdyJPL1eRMJ3W3QR1NZgXNORO
 8LndlE0doa+2y32WkK+s7EM/gEIYbj0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXyiwjNbB0FVS9
 OuYDvIG2DZCxgbxsVlfe0rtPN1NSV2oj+Kb1ugxF2+7iqnhN22vUkrsoC92/6jIStDe9IV9ArYW
 3kNGvFAeF9F6MgOOX5gA9548gfzLpuQXCzvOO62suC5JFCUuNTME9AGfw98ijoSm0d1IfmVfKSj
 rkMONMwo9aK/bUNnlRnOwQX/Anqx6Tqw7/x/G+pNdmqPEIxhPNhrOtGDRL61HOA4ozLEcOhI87n
 yQBPf0sW9qgHISCUKoixA/felLOsyfjKrDokPZNhBxqndZmqqEy6CO8zs4naj0bV/2i2HgSceoa
 KCzweAY6D9I4zpmFKU+Pft+/ryMbDE+OES+AmnFAEduH47qLU4lQunju3hGKB+msTCs/phipqDD
 MLhN8LmZDLK7Zl7Yneo9E4In+LzR1JI3x/7GjD5iPmJkQoKyBe9NB+jDPo1Rx6RIMNt2A8EXb3f
 Bw19Dg3PV26XYhBke4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 4:26 PM, Pankaj Patil wrote:
> On 12/16/2026 1:19 PM, Ninad Naik wrote:
>> Add initial device tree support for the Monaco SA7255P Ride board. Enable
>> UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
>> thermal zones for PMM8654AU sensors, and SCMI protocol nodes.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/Makefile                |   1 +
>>  arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
>>  2 files changed, 224 insertions(+)
>>
> 
> [...]
> 
>> +&gpll0_board_clk {
>> +	clock-frequency = <300000000>;
>> +};
>> +
>> +&i2c15 {
>> +	clock-frequency = <400000>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&qupv3_id_0 {
>> +	status = "okay";
>> +};
>> +
>> +&qupv3_id_1 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi3 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi9 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi10 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi11 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi15 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi23 {
>> +	status = "okay";
>> +};
>> +
>> +&spi10 {
>> +	status = "okay";
>> +};
>> +
>> +&uart2 {
>> +	status = "okay";
>> +};
>> +
>> +&uart7 {
>> +	status = "okay";
>> +};
>> +
>> +&uart12 {
>> +	status = "okay";
>> +};
>> +
>> +&ufs_mem_hc {
>> +	status = "okay";
>> +};
>>
> 
> Most of these nodes don't have the status as disabled in the dtsi, this
> makes status="okay" redundant since it's "okay" by default.
> Please update the list accordingly
> 
All of them are disabled by default, the QUP wrappers, the serial
engines and the UFS controller have status = "disabled" in
monaco.dtsi, and the SCMI nodes have it in monaco-gearvm.dtsi. So each
of these overrides is needed.

If you meant a particular node, please let me know.

Thanks,
Ninad

