Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333122;
	b=UFrxVbhV6hlhcRnvBhFOLNZI4wr42wv7bMM679+vRVhsMNWmI3Bs0R60vGJrTlEuOlpF
	 6SBLXpih3U+vUsWTN3ByKGCnkeyQLpe5pTDNEF9Gc/y1vWtgLj9NYsa6C1a+wbHuEsPnQ
	 60909rc752nC/T+/zztx8iiyzNGk4eTXoJ7fEARKGFhBGgjLwrwkNhlwFjVaffVzc0kk5
	 Z1giuW4kzHwgWzrSTDcgX3CjBrmtS6F2TgPoOgAKxii3gLLZ/j14Akp7OHJfxac1Yr5FF
	 6Yekr424ASh3QtJN1e2aHSaiiwJYk68xzYQGPTj8NN5CE7Gnkg0jWoG7gY8fmpfW1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
	b=jn+bpxu88O3829OsGoMgE0u0keuV8ZBMTCQY94PpWquzSAIkLmgW1kuDEQjOBbAKrEj+
	 aoaUodymc9LXfx9xAEStMn1JF2Xke7NflwnJARxJ9LROLQ14VAkBGY/iTp363p7Le/+lc
	 0TG0W08s/D0AC90e56Fu+RlxqJCBlbq+sN7vfYYJUMUWMZzI2tPstk2TqmDBMubAgY33N
	 REcNc1XpPKe4aEztEcOXaWTlXhCm0t1uu6EWBFJjpJee7gi6SYHswOBjVVrPlss8rktme
	 d14rrMjUrqUSU6PF5Mg2P3TM0iIXSrmyhfqdo44WequJQzktQ8Fke1NyJGTjYvHHZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120DA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAdLGX4029563
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=; b=pwyWdwvSLBxO+imX
	3LextkUd18Sm5NswVXkTPGP1+eg6XwVJUp76Yyi+XlxzYlco/5n6ltlaVrKiIlcV
	nlDDsWfZwVsSPyAdFGw4W/ofSslORJEr+mhAYmJVQtD9Rgk63bkLWLQoPYz427y3
	Mnx00AcIGV37cY4tO5W2Hu+ylM4KuMPKcr/shsd9+kg6+eYTetbVfw2TNB5ixJAJ
	UMuM98RjoehHEPpm1Q4hDFj1icPe9m2QCpKo2agAi27YfCrwhAYxbMGqIdY586rO
	mojrxU4fjInumluPDI1MddrH9xmKK2CVRqj7dnB1g5nfS9l1EFz84zD0cFiLUiO3
	7k/unA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09evr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso667042a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333121; x=1797937921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=epq95FEL/HXcql9ReMkIqMk4pOg4wOBjt7BeKany0feSftHegV/RXVodFHfpAv69Sk
         kzJZ7SBDD4tnbKC9nqHebmPmYCuhHSkJ0H8qmFw0P6C1tRHpGswEG23ZwUzV0vRmxgQ4
         2tf+0LBWgf5wTAN+UvWsojL06sGZRgWXQ6jGSU8Ye4jI1OIfEg2lGAfHp5+oDanNT9PC
         gG9CQwrSmbYcgoqPX+aaJu+6eCxn8uovSaf2uKsdJoBANMlzJidT2vGxxuy81uNyvIcz
         Nqu/g3dwxyYcvtBUDoDWojM44VznXMWq2UGxqjV9zdv4M7PclwX1PQSJJ+IhR3FpV9kC
         vvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333121; x=1797937921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=ZZuQebgjpktH0y7Cug1CQU7FF4HES12ISVbsepVVcYrnztUnvn1i9M3ZwMAV7jwdPe
         gRbtRwHCXMRSP38qwh6+W8yhJ+Fkyg/uM2XgvY/BNkqfqMp53/+g7kUvftDvfMTIKkzt
         ZCzdk2juQYUfVrfwRFCWUzX9NdsBy2G7Z9gagfqomghk7fjUpg2nFwpACU3OjLi/kUPm
         X4DZsel76vFItdY/sepakrQV9nOTy/GqxB24JYhhv6onxOKJBugjJJoD/jw0V6MbhGl8
         hKdsY1CJRnB1hvKzylHMJELPUVOF0du0RknAfqXtcJ1fCfnHTG+1UqZw4vZpzWOSCuOV
         N3kg==
X-Forwarded-Encrypted: i=1; AL+hErFRTg9gVHL2TS2MHIn4B962jnanBoB3WveTfZ9Hdbd77gkqpqM9OHHA8HNcrMJdUQGbYf+qmyNIY882yKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKLqWwiCwaj1e6IkbARDateNrVSjbZaDPfdn7p44JsdAUIjKne
	qOpgam5BsXxwJhmSFcchU4qf852gRCYtfdX/2bcto/zS+TX7ZhmyGPSBy4HzW7y7N/1RyQPoMZN
	AZALEQSgWHvkXGxtgE02Iwvg6ZmqJojKFr7Ag7YpSg2EgB1fVNBWvH5SPOFf9tNwhBHk=
X-Gm-Gg: AZFdTZcMo82kRzR7gDJydYzwQxcts4T4uTOy37BoCtvVPABvIAYj5ntQdYjKcScu7vO
	/n2cScP6wmPK9WYt4rNMO/IQyJlMsjc3zfMdToRx7morl6UxmX/lYEg49OnFyuA5aRngBhSlb2u
	JfsomDoiHBjRpR9NBFHVewswKOsss8M8ryrVrwoVmdd5Yr0H98Xc6XYwo6HdZA0lwaweVhmfesa
	FeKb2mbKkyhw3Aq/ZhqiQVBUlFXupt8KaJjUkG6rqgCb04v5+kjISdxQR7+SLXjaz7cC+aPPzo1
	xjigRmBv1AbYrXpcEbQ4PsNr/7tPXiijLvcgU5FQLtuZBuVlbXfE2L2LF3li2MqnaW0ouiwp8+W
	G6YA2vdva13UjCMSjsjzKUijftDUC+GrokvmilhUhzBZD8ppoDnm4kDCBiso1nHGcL1y5XabElA
	==
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851187a91.46.1797333120650;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851161a91.46.1797333120169;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
Received: from [10.219.2.244] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm3490719a91.8.2026.12.15.03.11.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:59 -0800 (PST)
Message-ID: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:41:53 +0530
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX4HBsXOLJ1hZU
 ZiAiJAZYTjYrZ/Cfa0molTJaZejBL+iyygzbErYzcofANCD+JYYZuNP4ye3y4I9P0xXlcIaGkLY
 XJaNFtzunnjnq8YvgvMuotm/KOcL3Ja62SO0iQNcpfdQXa2jrmLGCXjc3c7OeS7KpkRgz8/6e3s
 7z6oEDOnbq7NtU7hKkzY5ggYnbuPgHnmIN2ecGu7IdfMLMY4xdxP9KEoU07PXE05nRPRlh5ldKW
 aKvnh7oAOTo8yzDtTw9RHlQ+PZ4KouC7PP4bbPpGoDtTgYY2VWECHmToLhxdCidrWBoCsbngMY2
 FhLSraacM67uNOp7EVM9Nj+gMNUVnyi0htJXjBfxXglh2re/n1UMEYqBlcjElvMbiIxXWOlOpuf
 X4l6+ycR96AA4pXEMZw7wTIzC+W9Bj1tMEcIfl30xf0/MK+SvXulNhS2AsX0cGsi62fuH7lRQlN
 63jIUb2E6L0Wi1KyxcQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b212081 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=k-VbekUVBQB-toTUry4A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX8IPPOzU8rdWw
 mJgmpx1lOCXvc6tdRBy2sdCG6QpHFFGl+c5e9Ygs+Mf66pIIsEKnu9x+Z4kH1Gzzr08PsHydCqf
 pQQCqIzu6l4Td+03Zsg4ESLkK7yZmwY=
X-Proofpoint-ORIG-GUID: YYEyLgL6EFK4R2hLd_2G4aBUkF5ZtuVP
X-Proofpoint-GUID: YYEyLgL6EFK4R2hLd_2G4aBUkF5ZtuVP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044



On 12/3/2026 5:57 PM, Konrad Dybcio wrote:

Hi Konrad,

> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> property-n
> property-names
> 
> in this order, file-wide, please

sure will fix order as mentioned above, across the file

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> I am not reviewing this further.

codec@33F0000 will be changed to codec@33f0000
[reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
lpass_tlmm node will also be fixed to referencially redefine rather then 
overwrite

Thanks
Karthik S
