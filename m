Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829069;
	b=Dc4OPCWkV0+F4lB+uK3BxsV0onwvNgK4OkM0V/7iYkupCmyUNUxOyrtix6cdtBTM/lay
	 9GIHXRP6v8NVwpKL8OWP5pdSx1TUazaepx1jgedhAeOoq8ZZZb+NpJ2+arT+KSMdQ5huB
	 nEkwYkhMYUIEYH6db+/vgPNRWEj3C31g0pDXSrc9JK9kKf6b16GpAfTk077MStmw4DgbM
	 jluQzxSEqUDDmENTpwzlE86p4dZB2QbkqkJ0uwV1SeSQZCOsT+/uNx8xsClKXFRIWq9hB
	 p7F4F4HY6DXe7hhMDVp9lww4hlUfNSgdDqlS+9Rb9a/yK3lhbO7s7dThsdHmNcKEl5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
	b=am6b0itZ9hkyf8omLcUFFXrnr0zYF5j51gL3GyrE2MSGC9BPW1Fml3QhuyS80Y3hXk7f
	 uqQr5DUQJcKbAN6jFS2heTnDhY98b5K/7g0vHer/W4lYgJ8SvLHoUbDK2Fmx8YGi9j2Gn
	 /rTBKS45hZ6jLjcRjBTJGh707H1Fn3PxzbyU7jUyb/nc35BqvI0CKtaYXfjoyEEB2o7KN
	 k3mOvOzqB2BB8uTtF90guoEh6L4L/ljptyBXvMzkOeP3UCqJpoKZ6CdKsSsB0Aysh/mve
	 TAtHd0pGttfdbMor4Eb7TVzTM8iUO1uTG7SOKU4M6Zla97XdIhQFBrV/g6GTUpSReIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F+p/YHdG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2363D606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2363D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+p/YHdG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4avqL3131940
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=; b=F+p/YHdGuiZFyas8
	w4HgpLmJLjJYH8utAS8fUjQ1qTrTNHQLkRYACBx9rKN2g8pkxRqjCmvaQo4xnsNH
	aWD4zdkrI3E3+bUcss5tnH5BzPim9gPna5NeF2hTwjrMCRvHj4uxCJ8uK6kizOhY
	SaM4aWjAMIeGASlgZptJ8BdgtNUxq9JXQwrrzNrPY9cnlq6lXT4gMrFDMI9V/hrt
	zZ4VXrIKN8EOS+BHzsId2iMbQtxkywO4ejdnu+oaS6NCpadMQ/PQn9UM0wOkiI5n
	36sr2k2INpDYoJL/uJsr+focLe7IAfyQrZSehGeO58YUmRe2d6smtIRnF7eNF5Oc
	x5po4A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymr62-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so3330511a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797829067; x=1798433867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=GcOZ+VWL4b/xieFd/ekZFC99r2HB500ILNnNWHy8E5VcxHk4aGVVgUa7CngHTC34ut
         bXZoZg9lZPT1gS1tDyuFhEGB6JemxaKgW7IQQnFhKoRwDD51i7WjezdG0VpL89XMv9c+
         Vb1hLdM9+hpEbhTZkDkUdTLoJdtRv+UttBjx+acw4LlgfNCxUpL49E1kd8IYy5zxcnEF
         CT5C3M5/nVMVEMwS3IE6AL3CLVfPdYIxmzdARG6QgGiZCDtfKfCr/JtcVKCW+js0X0oS
         E+/9+tU0EYLT7CWF87hUrfFHtXjpAeSRYgk047hPY4ZoZEZGfit7EYEEABYzu2RKo1BF
         aUzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829067; x=1798433867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=UVJXELIPv2+k5j2bhM4xvTdic/ISsJe+kTsL4KNgTwnhu12o8ZfA9VFkZNChXcSfEG
         s4+Nx+I01SCZz4tF8fkGRxPCf0u41SFu3aRojc3IgyaSFs/Veyii4dkMXqqZMfU/1Pja
         qiRi3V7S44OEON6BEhTSzRMn3X/NrwgwCIuVDb5QlrPsuQZ5pCL1+AYM9PK66KRscxYO
         fpjwYy/KHQTdCZW7uQ12nNlfK1dzZlL4pRzvZq4x0xx6zx6E2FxtE4QzmuZdq5LzYyK4
         1ksnp4t85V0FrT188rC5y8inQXNwyNJSeXNuEAgcD8ZCniqYBU8XaKAFHVJfbMMYuXaj
         qtzQ==
X-Forwarded-Encrypted: i=1; AL+hErHdLNc/+9LYisdnvW504Ij7/+bU6GuoKY85YTQ3jpm8ljICWsJ9JWYVG24slqgslix9ds7/mLGNfF8aCGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4KsKJwm7RG07SSL0OYWEX01chXM90UCyJ6cTg+p2jf4arhNym
	v1F8idQn/AS3Wt5cmTiSylzJTyYMsc0QEBhqk6d2YqDumHMzz1ecQsTwa7ysO8FVeiO6LqH32QA
	wA3y0gDSYaAac3qBYA/8EPZgxxsw9xTT/GQW1crY+azwyeHk1zywuYN7AJvNOHug0OyE=
X-Gm-Gg: AZFdTZeX28jbhN4nuSStNbW8Fhi8ls9Cbmf1mtqlR1wIjr7amVqq94CcSeELZMyt2sw
	qVhw6i96IA0eXa/lN/awMftpx0jtwU589wpIKXqQ7s8HS/YYK4LZFSie+A3WwuAQelp35bExfhT
	7KOR3kJ/mxQAKL2Zpo3tMXZH02D2XEYOC4dNojCfJv4Yr5AujIy9fY6Ib13MD7VmPWDM69cFZri
	z8VqrhWBJzJ99wovqlIxhaiXa7v+MfbV/I36VRXTwTjLzwKfHkE5m09RkS+mAn62AQUXAyRA79l
	laGpJnG02HaIlHODNhzM0nN/zKnJDaRC4edszcKWU6w44eCbspErRhOhXMdzbYDLNn62H+iqu86
	U+OcJoJIFWMWT2r8xanxSytYeWn6bzfNqaM0l44WIq0rWZiQ8umosUAKuqttZaUQRQhHQdVdrNR
	+kdHBWUn8CQ0J0040cCf4VIFJqFeDe0OmJ7SKTBkA/1WqyIENv
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919569a91.32.1797829066837;
        Sun, 20 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919518a91.32.1797829064831;
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm9371820a91.1.2026.12.20.20.57.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Message-ID: <182f2186-36e9-4718-8f52-5f8528298f32@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:57:39 +0800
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
Subject: Re: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King
 <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261219142621.37f6c251@kernel.org>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261219142621.37f6c251@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX00vxVRb2h9+h
 X28Kh7WFd/+AS9+OMwq36QyIQf0PD51cEY1GgU1Wz45nGvKDZreb+eZ7yAZRd7uV0k4hBWBavDK
 l5DkvrIQSQUFE3B2HGMlIbDUHeXduxI=
X-Proofpoint-GUID: GerMal-chDxQ0rPxAAPi1Yx0qxYGgrbm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX7cXP6uev9Wnn
 eC1H/SNWlPX1Wn4ghLk7HXzeFC86PasFQG+oHlsmCxp2pWBNG9ij3rdeHotUqRelMGbDqwM9oGV
 Hnj6KIygdU5ixZG7D51rgRkM/98oPacz5aZDKFswVAoN02E/R3xIWjcLtw71zRacVCRaDzmZPyi
 tTdqROmIRs6GAoj1CiiPWEp2AUzcdeHL2k/J7PPsbOr2ZURHF4A3bv/kFMK6EVCpMcaF04kzies
 vHckTLZjNBQq6Pf3EEqG76U4lR1s9GZeIv+8D/rGUJ1t1I2PhE24vuixmiWnzq9m1sBNS+xN8l1
 oqdrUOTnqmMIVR2oNATvtARNepKyOHccqlQoQ12s86gShFEgcsx1a9Q6HfNlYtqCbGWYmq7EPXn
 Gxys6YePSBA1MtM8OsKJXzIj0Ott9cBSu5//HbXywQDjOgKVToTqKbm8I3cgtG9LRSSDu7I25EI
 naEri+1Mx22+dJlgKuQ==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28b1cc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Z36gonn0r07qtq3M3AkA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: GerMal-chDxQ0rPxAAPi1Yx0qxYGgrbm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210013



On 12/20/2026 6:26 AM, Jakub Kicinski wrote:
> On Tue, 15 Dec 2026 02:15:07 -0800 Luo Jie wrote:
>> The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
>> reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
>> register window. Each 16-bit register occupies one 32-bit word, and
>> bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
>> MMD31 and two debug ports) while bits [17:2] carry the register
>> address.
>>
>> This series adds a small MDIO bus driver that translates Clause 45
>> MMD/register accesses into offsets within that window, so the PHY can
>> be described as a normal child of a standard MDIO bus. The PHY address
>> is not part of the window, so the bus serves a single Clause 45 PHY at
>> address 0.
>>
>> The controller takes the AHB clock and AHB reset for register access,
>> plus the system clock and system reset, which must be enabled and
>> deasserted before the window can be accessed.
> 
> Please repost this after the merge window. We seems to be missing some
> acks, and it's late to add drivers / kconfigs in this release anyway

Understood, I will repost the series as v3 once net-next reopens.
Thanks.
