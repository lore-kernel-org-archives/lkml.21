Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225480;
	b=crTfU3wHhVPsuVEkpp2tb0AMXughhzmhDh5cLlkOGcfq+LbYIQ9Iw8QlIi00SYdzGbFg
	 6dhkfvSUU5pf6stD9vrcMu40oHPWCUEUdBpXL3K3Wqq4AdiazipOoqmQEf5udimyRlRPa
	 zp63o/xwu8quPsFWmNfXYk58GboRfgxWOhr3fSapuC1s1OAg2zJ6XQJXgqNhcldbylLhS
	 QoKsC299w6KxjWHOxLDF554HqnXVhwjRx+COtAC2Ap0dsjCIgSNkEkD88lV3EfqMprXQn
	 WtAfiSG3bvNyiM0QGcOigSklkUGdN2GuDrvsIJqjoHG1qZkfPvEi2jjiNe3lnsAJ4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=;
	b=oxyJEsrPC0S819IF2AhWhFDgYOy9u+K4gjMJ89pqKgucydr9DTm99eAwCC+VQTLyBtzp
	 KcCkfJ5p2aYW1VitbcPRGTs6ikafxrOkJJE9NPCmJWinwpnGDiSSOoGcmswGEC6Sp/8BA
	 4e9V7B/CYi3yFlr79mfdPh6T8jWYzVH1Wrci/zzsgyzyKF9RPg3K0s0aXXBi1BgvuAbi5
	 M53Z/PWeUs6NfSp4VIS9VAcquJoIaA3ZrZgCTEuCZgiBTqB4RUUkZ7NQNVI28J6WAMJL3
	 t1o3KgTtSKsr82oczQrvznzpZ47dc8iJuUCFVGKrDyZyNCp9Ig1nU9V7y6VIf/9PqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlaqC5NA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQs7fjDO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FC6606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlaqC5NA;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQs7fjDO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3ewBI049777
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:17:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=; b=DlaqC5NA6ULNhTkT
	DBWr5gm6s14lLV3IjWcZev0WyUqN3SqK3P14V/BraWXihs8e0+FKFBERmp5WI4cN
	bmRqphQKutO+SVBXluJXEayKnoNYaHv7Hg2tPK/fh9fT75aArbIfOAInymcsSWzK
	wfS6mvGwnJv9/AQmM6aGUpI7tS6Yxe7STDFYfMGnTn+h1C2FbWrlnznaj1+nlce4
	eXde1+DdcWKNUH69mUlMR4ef6Wb1Kxw5+XK/FBf7TNXP0TOpGudnhe+xDkjuxdiO
	HTVbIigjxbHacN7ie3A7YbMagd+hegKppovUVChNsLbJgE7fCTytMky/ROTvAa5T
	eD5p2Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj34eg6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:17:59 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso1235759a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225479; x=1797830279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=;
        b=YQs7fjDOKEed7rjVXk7zhjnTIuxfo/BN1haokfEnCEdTMawsbyw+QtGwjvBxuXWiCV
         Wrgpq8bhwlLFYKjGc1OozrMI3HhMqGNjgDJUWnlwGpH75ZqOp6yOriB6LkCXZALE3TLD
         EW+2JM4APS6OFDwDovndeFqJb7864kvEinyuCEDO3aeTyILvCwlY6vIiHzaIEReKDKvW
         bQXA22NVc1dw5r91C3w60kcfW3XpItYxWSrVP+7M2MTeUPo7sGttBs1W4lVZQFkqbdiS
         +5pw/J3WZ7U927FbELXTiw5L2EVdwSQBU1y3GwbQ+yzWq0tNiMZMfY/F9BgyFPphJS0W
         dmhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225479; x=1797830279;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=;
        b=I9UYsBoFYCPv0WcmQdABMtWyPifFWHIfqONYFB2lv7Ni2fyEcNEUm+/ksGy7Ry7QFS
         Jkr5pw/6utC1w8NjJKGbALM+wrrMw4IA44F+g+lA9u7jI5L+UdCj8VXmMAC6Wy7H/2TX
         XllC3aOq0Yv8WDoHbsqTitaXHwjMe3sD5jU7+6+zfAj+5kvD0yfyKN53EBIBJ2VdPCPz
         ME2RC9vCw8lbUbvnJ8l1mAng+yh+En55avRJTa/CD97FztUTs/abZx55QpuxWPSYVpPO
         hahFXObPN5vtMmwACvGA0oQD16UUxbalKsVH2jvpOnlwh6dGD1uamL1xvVG23dZ6iNid
         MtAA==
X-Forwarded-Encrypted: i=1; AL+hErHPapFV235KpXKX+Md4yAvERbFE89WIlu0B1mZ1qFUP5+czlh59olsTeZF8//N0t28YhoFdvJl+v6RPVAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/G2Ct0TTbZQCjjMrwhCY2lWRh66mJXG0/ikBXjdW5Hu+ghsLs
	cY54IdCVxza0thEvv7ApkkyjM3WuSWR37aAWRK9n5ne/6Zkq16dDVhBRNjdFuIGlfzkzHg5d5My
	El5hsrkG1ze9l46/bJ2qp8ZNBb5VEcDw5Q7D9xkQs5Z5+089Gv0zRlc3u8RzBSfuciLE=
X-Gm-Gg: AZFdTZecnNyRr6eX6pUmHYVRAQvL84OiUucpzrMSmNVwubYqb5VjE4PNxuzZOQDgC5n
	but/tPZTzfWvkg27WtYgIx7/LSi3roBIWyE+qZHycJdyWHNHsCZf4MG1hicoDZRq+ZzAKVvE2Qo
	mqCQ0n0n6H3wUyzpE/NjxnGxMfDsBlef3JFItrYbW4CoBEfncEnYNLAqZAea5Z6mNsn9vQtmzDr
	BQRyIetf2Ubh4UJ6ad7VKSBYU7xZxM3XD9X0UWux+DqLI+7X/B9TffOWJy42VwHlUsYFOy5MD5l
	dogKnctOv+H4jEHoYOfXzV2yA+spD7K42kOF0GeaLbFX+2fmEAvPX4ujLMmK2DxCGIxq3xk8f9T
	GGBavddnKunBrNh2ZlVdgsU2q/r+Y3JwHZc/uz1MrWdjXYpsj8vUotvuQE6Eqgvf9WBQLvC7mdQ
	RdPLY=
X-Received: by 2002:a17:903:37cc:b0:2f0:48d4:f2e0 with SMTP id d9443c01a7336-2f49a93b6femr37896065ad.40.1797225478784;
        Sun, 13 Dec 2026 21:17:58 -0800 (PST)
X-Received: by 2002:a17:903:37cc:b0:2f0:48d4:f2e0 with SMTP id d9443c01a7336-2f49a93b6femr37895855ad.40.1797225478313;
        Sun, 13 Dec 2026 21:17:58 -0800 (PST)
Received: from [192.168.0.115] ([49.207.208.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm30904785ad.5.2026.12.13.21.17.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:17:58 -0800 (PST)
Message-ID: <42fa7ddd-8e5c-4669-8747-02c596d2e4df@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:47:53 +0530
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
Subject: Re: [PATCH 0/2] arm64: Add Qualcomm Oryon-104 to BBML3 allowlist
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
        Mark Rutland <mark.rutland@arm.com>
Cc: kernel-team@android.com, Gavin Shan <gshan@redhat.com>,
        Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
 <179717882111.1323724.13345929717068403775.b4-ty@kernel.org>
Content-Language: en-US
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
In-Reply-To: <179717882111.1323724.13345929717068403775.b4-ty@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bWaw4tR9t0mkmZ6QpiT6aBAzzPTKjtIP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX0vTyWPmJ69Dg
 Uv2SxRRFn7K/NGArz+tmaitsLUdd/w5FKlb7aKLL49tMppecJOmyjwJGQxBNMPfTQlvSvVi5wam
 JTzXDqPuhxXYrJJmuvI9nD9BUpjw6MhcjSdzetvUQpmERtFT8HjzaSrBClAQhLl4PpXkYhxqlTQ
 OJksJRV1mQtihCgKTNHjqGQexSLz2cnR8QZzUmxaHbxyHlKSnbQYvf8MVt7BlCVqevk8399LjW+
 s/Ff3tzVivN4l/cKv+LPc7FI2Kc/RKMWTEPQRJC5xt+OxulOEM0P4OTxGAtbq4O91a9PD2eshob
 03qMd+DLSZ86bevETo4tJ9jYCKa22K42vOM1p2zAN9xJUeDfOi5JnMznp6sfmL3wS12nBCW0o/f
 lHDMY3JdXJiLDlxXZosRwSs1ZCKalCL8Mnkr9MaXwFxZZ+A/rMRvXrdxqpx7nDavAt4cP94xYDP
 tsJZVD+lFjlM1akURGg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f7c07 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=PGTNQdCSINhP00+Y77g0jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=TSx57482dFlDNRLwo1EA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfXw+29MeBbpUYH
 HklJPmy4JKs669wB42tT39FyuQDdJkIDoXB1LXxKY34sF+/ldOeieGa1Hv78cl/nxhhxPr55VXK
 z3lRq+QgxyKZe2bjHZQDrc+ckwpg5WE=
X-Proofpoint-ORIG-GUID: bWaw4tR9t0mkmZ6QpiT6aBAzzPTKjtIP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140020



On 14/12/2026 01:45, Will Deacon wrote:
> On Wed, 09 Dec 2026 15:30:52 +0530, Nirjhar Roy wrote:
>> Qualcomm Oryon-104 implements BBML3 feature. However, Oryon-104 does not
>> advertise this support through ID_AA64MMFR2_EL1.
>>
>> This series adds the necessary MIDR definitions for Oryon-104 and adds it
>> to the BBML3 allowlist used in the C1000 data center SoC.
>>
>> Nirjhar Roy (2):
>>    arm64: cputype: Add Qualcomm Oryon-104 definitions
>>    arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
>>
>> [...]
> 
> Applied to arm64 (for-next/cpufeature), thanks!

Thank you.
--NR
> 
> [1/2] arm64: cputype: Add Qualcomm Oryon-104 definitions
>        https://git.kernel.org/arm64/c/6f3e066b9058
> [2/2] arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
>        https://git.kernel.org/arm64/c/55e408b64cb4
> 
> Cheers,

