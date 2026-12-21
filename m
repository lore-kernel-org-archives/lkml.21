Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857364;
	b=YKI8E2tBU/KYc6L47NhPY0RCDdDwiYZhx9FPBxL1HV/e/ceoPPEMEDjrtLXLHpJQi/rL
	 XeQmGPmZ57s43nezTkU8GIeSHqpYRwjKTxkjj27G06FL0DLo7dZWl5DNDj/E55sSwMtMA
	 chXclwuAhsy19YfPzoQK9SaVq6lBmAyzp//jvobU5pu/MhBeHqLXqAlP79dG2cyEaCAzO
	 6PP/SkZ8WzuveH0vPNcDqtqJd1lJHknHjsNDWAakUi3eTeizTyRMVYAoK25BUSE5AmpJj
	 dP3NcvymerEQLthobenhAFVZIBtV7XguWHOZcfLDDwPYIdXVzJ0xskqp2pzFboptj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=;
	b=dHsLLuZRLcZXHvw3yidLdnjZTHhEWpZEt0B1yEIStCyjmwa55/o0CyhJ5vQp9F8H7M3o
	 PkCxL6aNX/CBJ/629TbKjgn8XKLxN/RNXZEyrBJwciqdaJsj3i6VoW3wHBIredLlAJOAQ
	 jBQNWCWHZRhPV1yl3YIwlCsTHs2oXM8HHsIFSC06w/hwjY+0+ixUJWKCX+ssINwCNKci5
	 cK75gvqe+7l1+3SAeAncKUmckLskBVUR/q5wVO9EpQjCvnCWrbE8v9UctmcegI446x2Y1
	 F8QfVJ4T7cxxWcXGy0cxveeHt/epLruXhdvdtGADPXJpLwI0ks6VQq2VRtWNcw3ttew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgXXcf+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRYwvNfY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE12606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE12606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgXXcf+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRYwvNfY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVRgK096514
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=; b=nRgXXcf+1tKiKsmx
	QmEZWJr95PIRhOIsaMih65/hphbpJge0jcmy8xOYV+6UN/Wa5/IOW8otf9n2wXyW
	nahG+EOZMS92necHlXoeMmjo/G1mbRwntUsB8X0bAISDUV59gJ7M5zLBvrY+dgnW
	5DDWob5vpmxgKjO6KQeq+icx6I7d/flzx8fojRDamEG6nfSKXVUoIrTm6Ocic29j
	jOeboItKl/ViXhEvN6gyzB2M6KCRQAUpEEJ+cuh7lQU5Cpagp+8qMvQG9eOdYFyR
	K2hz6tv1iIF+ZAz9uERWRlPOVySsvNC7lnPmO9d60Tc8uKqq6QGLFBZNq1BT2vSs
	RStzNA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ah87n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-945e8a244bfso35553385a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857362; x=1798462162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=;
        b=eRYwvNfYskQCOKTA7h0vJmDVyU7glMLXu2v+3kdEWZQ+QBIMB3J41lmYGBmwlKKun5
         Hvc1by18xnntU9RQZtbgLgzxxJMMGADlGP3H8yeEf6+foqp+XBeo1YBNfVDVm+lPqNBT
         8PQH7PDO9Fk2r/MdS+2PHLLNf9CldYj9Kex2kA2o5AMOqkBlzoGneiDqwfJ2Zx8IPp/J
         Zfcii82sKtHFg8ddOvk4rvRaiqOlNpOYojXeBNiDMc5QX+27DrTAeR6ui2LQY87AcjIK
         Lxyp+pkm5bfERKZvnV/vZ8f+MQQ1PVyL5nPmFAixayOGhM4bUAJETCuct56pI0ATDV9P
         PriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857362; x=1798462162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=By/cHrnnXMms2kVe/3uaA1YfVXiE17asJFZMLuIa4zs=;
        b=CUgUKqhdVMCTIyKZuqWV9I91YHn4asBdvLV2SKvzxZsp0pOeTTTJ4AMRWgGNmlwLKi
         gz2Adx2A44faEeL1LXjByscTj7UjS6rgYe40juXfMb7+//fh6AehIJp6oIfAEMbnXiBM
         fcHsVUsKgL22OL9ImdbnxO7grJGeZhNbHLFGH5W32XZJhgvZMDS40xKF5MiJe8l92s+f
         NBaJlMu15g4nHgz80XR76u1D+aaSoNrW4usJpGRcDkVU/gtp2wmde7x1cZg6k7r9wHHU
         rHGlzI/RM1DIKeGgE+dyUO5S8lNy8j91L1sHUbGSk4jWyN7WFRSWXxP2gbbaP16NB/Ve
         2QNw==
X-Forwarded-Encrypted: i=1; AL+hErGBHJyDKcNbEbkmIIIcSlvshUGwARjhXKh+h1rKTUdTGgHp1XZzlS9mblDzTgyu6w0FkTgQazfPZedHC68=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1SXMxaeUjsItzGFlMpX4KMEO974Il645SMyq4oT0CpQtH1y0Y
	siMdnq5xq41XDAgQPGecOYtdSzUeK/qkTZJB/jaOhfNQ/puAb4zIi6pbf2wj0P1DmLDMmEg9UeG
	Y6CIfgJeBkJajE/OSoZUq8nyYpbgyM9sCmcPm2Vc1GSntaANAYYgGLOwdjo3v1fpH7Dg=
X-Gm-Gg: AZFdTZdKbX9PJ1tIIqv0/m11T0BJrqcFyf4I4av9086L34yMrE5kkgNbOKiBdp5YErk
	6xRZ+o/ay7YGGTE+1lY0LenMNLKgGxex/M7lhX0j8EDXZ7bqggHCY3v+jpbXpkPWcTXIe7k3NbS
	mg2T/6AuxkkGbaD7noGTezsHBGV8YsGUAZ1V+ZOgNS1lhNVOxSNbJ2NljqE542oBptyzLasiXE+
	E7D4r5Hb1i1glAQRTgtj4/j6MKZnvBN0byba7XDXyaNlBavWg9tat1IKD89woP/03cFtKWDZXYj
	SsEXSODBq+GfO3SeKjb18QPD/5a1i5qoYnyYoMk8p2Y66Xm7fYoAymFOsHQXHqbnRUMOOJEqg+n
	3ph4+RgjXB8NnFnkx+HiRpIC42BCUSxe9A7ObI8ko3DzGdn5iMY7w0kiy7/c/HNKzeq0VILllFW
	trXOUDQw==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1157623685a.1.1797857362003;
        Mon, 21 Dec 2026 04:49:22 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1157619085a.1.1797857361506;
        Mon, 21 Dec 2026 04:49:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443570sm1915430a12.17.2026.12.21.04.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:20 -0800 (PST)
Message-ID: <2a1a78b8-f19a-44ac-a177-cb6cdfed72d3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:18 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable the GPU
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-3-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-3-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzpo3K2+z5uzx
 0mHtPK+iu0yOOjn2P5hzO9Lv0RBjw5QnkKiMOli9tBDUe4mLjUI+SkZFOSTjwk28Dfy2u41dNdx
 su93vS1PE60G33FQqWbTSYXFhBeGoB4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6PU8MzeGZhgh
 /6AU8Xe7w7CVFSiX5ITJzdT9PTJc7Ka6WhNVYNoLpJUR4y/oPqOgYTmNMFEG3ZaRkfDxp5Emgpg
 ZdyTnSpkrImNzP0KJ+0bz15MNf2UzNH8/AaUWh/pPqe4WnVC65G1FEvzjDqQ+kGfvHZznP+8WiG
 RfIbFgaQ1JwlTfnj9H1ptB6Z03N8wCH2g+xwe/1IkELJRK+1aa0FmwK4ZPS6TD2G1bbaW85naql
 YGJrYbWb+HmTWcRFcYa5FUm0Vkr/BDUK7/qi0/qK2MtN0iVjxgsHxDH9UU7ODLV6S4DuEzNwMnf
 dszamSPPPwuiWE1K5iKI1qkLLMmHaNZKyFlWaRuOyARj761fUNwWJTOPzJ1JCLSEgDCEO0C0ti0
 zjXCQPPB2tZ6xgvtm2WNu6olHL2q3Cf0zoMNZIFhOYrpKxEjT0l8J5NAoFzx6WuTyT6Bl0Zwm1J
 A0w5Jy23r3mi6Ye5bvQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292052 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=NuW2bZFbFqrI3P6hfQUA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: _bFRiPTfu2eNmy-k53kFF8J4RobcNw57
X-Proofpoint-ORIG-GUID: _bFRiPTfu2eNmy-k53kFF8J4RobcNw57
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the Adreno 740 and point its zap shader at the image shipped
> with the Xperia 1 V. Use the Sony/yodo firmware directory already used
> by the DSPs on this board.
> 
> OpenAI Codex helped port the DTS changes and draft this message.
> 
> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
