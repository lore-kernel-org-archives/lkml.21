Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321057;
	b=NyRHrdtV5lcAcjO8kqyq84JvqlLL/YURsg6TsoQcEQiCzLeUaQytYSl+pdbbyjnje3/2
	 e204V6ceX7KS8BwgeSVc8RsuzYLUdDW7HL/dLcht43W5jL9MD4DAIS3ouvK+5/1arixx7
	 56/rZTFsVcsyb25RFmdChyWwQIgyramZuelZQJLGHKwyZfKgGy6TfTeowOle/9+mwEAVX
	 uobDbpGJYR2pGFJ8LLkQwG820pqw9E8mDkGIcYkZsCHjzRFiG3gLUSooWmozMXii3mgw9
	 0FOJjJATC709ezeS4s5aIUv1FXBYZi8tjeVpku27ujuB13n9fAlcYQmC2OkOsnMD2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
	b=wWdjLMwrERbeIdRENxDMS/rl4HFogHPSebwTrLzOBCldLQYMjvRXlcK9SMKZvScEP0Q6
	 /MwpzHMlyMSHA1PAP5pXDt6upfYy2vPma17ETz/+AD1YEnEFiZFcQk663nqU1mLbMd/oL
	 wHaPqlHNDjPLsoN4IOqu8w0thywzyv+y1HAETK6qaakSeUJCM3RrFlNzSPdtsBOt2/tSJ
	 o7CVWgBXAsfvMQMVjU9ilarGwPIQBXpTSJ+WsF6lFwHOA66rk4EYv7Rd558GIuQCkoldV
	 EAGFiNGPsbQOBVDZoLH4KcUESfCaQQYZemrJvETL1myqbHaJbSnLfQYipI91PoTAYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rg4zDYkB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahnsuhPw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7940E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7940E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rg4zDYkB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahnsuhPw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5YApJ4029820
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=; b=Rg4zDYkBoN4dHoGk
	oDzncyR5MYQXscGzl69UVGplkmP2UfDeOGvXGQ0TgdYHGf09qx+x74RpcmbrN4Q4
	9WsSmo+lwj49dai0wPPZcbVaEvC7geg+Hg3aOITiC84C62pyKDsPZDpYagW0TKaS
	8JgotTE4nRVjGSaD05FTLMIRj1KIFb0QYemNjzfhc8objKxlJxmZSZhxfMckAm5p
	boYH9EyU9dPacTV2G6h6Jc//zXdibGitg+D8Y+3GgcGoUQYEdXnZqN8c/d0JRGCS
	I1xFIpnzSHViDpc5rkhOBJ6xF2244QNqpKTqwYDQKNxVKoa9ekERjC3l9sJqKsO6
	XCEinw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08fwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e386028a0bso578437b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321056; x=1797925856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
        b=ahnsuhPwdkLopoP0Bx8sZJUcMxgbeB8Ls4IIaV6PAzkXM7nV1CyBgJIzTU8HrDaabx
         TMaCUIj9UaSHJYgu87Ze8LbA0xYa9lQ/iUg9+qQD0dgl2syo8jQY8Gz92Xr13bQwi9eT
         nmQBqeRXleF5lvVGBufcesH+tEMP/sAPMWaA9NPvqxGc7T8SO8wOOmMWQDWmjgt+nJ2E
         ZHx67TuwZmwDZaw5OoaImyD+rJzRhOjFZReLWvt+4zfifm4hj4wQj8GlKS92fMf4UeDH
         rDNoRA6IPXhZ+4vW3lQ4Nj3go5TVx9X4h2hV0oEB+w18TslPdNnrO0JmynqmHIsBGgWw
         anMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321056; x=1797925856;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
        b=cfaknZ2WWpo0FLDMTO+DH3+oT3LfSOezeWX9F//fKLPrnvzhQqxYCDkcpxcyTMfmld
         2jHwQIveXB06rkQxWTCl76/poYf7lm/qSNI4BuYlz0Gk4h1D/bbIdzfL95KP8V3xEOEx
         I3a84cA082+olFXLAiupZ99pEKu6hFT9DFwa1Z/uV87MvzA91ylegIPusJjTmhHKc2+9
         AmCeEGv79KAYwFtXbAxYpq1lwDao9HjB8jNEKzHOI/B2+ZENnbLwbCBG9bV9LpK1JDl7
         hqF/qnuVPwqazH4qb0tCNM9iWdRmy6yRxZ+bWOiJAJSDxuT3yDVIrpkDJ/qejqAkmk4z
         OzGw==
X-Forwarded-Encrypted: i=1; AL+hErG+J7Q0aRpoVndIqBgmGQEsBPpQyNcx4sYdNSxhJkMUp93okKUA2dvu4EFXfec/zzV422CmJxbSgpA0NH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlhjlE7ZALQEMnvsmC0epcBEHAgHF9pXRmHr0eN1TA/ZnyRhcU
	kFyFDX922JAC7HqvgCNO3A7z3OrKjOnH3C90FLitDQi0W6KgF1DuuEdDkOtg2PcuN/b9I1c6mLk
	VrNC/IRXb0XF5tEExFr92u55HoRLAkPgXAJ4lvpeHtMlefGpsUmJzSwgIG30HGdpDoS4=
X-Gm-Gg: AZFdTZdfj6KaP2jWIhnY5e0rDoc2wKE9VvZfCg2OEJ5eki7LO6JiiGtLv4e13KTiuO9
	09f6EKTmLu6YrRI/ttskR2H/+qROt359DpZ3f2uMDgaUV0nqmi5IyjkmijD1CK5zJwWNY2LALLb
	i8HVzcL24f9hAsK6sTogIkRFZYw0pfdQZj+WYH8iFDZ6qHpmTi8fkEnPAP9Uxyj+w15EebU4Pqc
	VKLPdW8MxtZLvgGrnRLl3RmHc0xinwTbYT+0+qlSyNt6qfhN7ZTPly2i/DZVyMnEcSh+9a5SqH3
	kmlvrfoDOPCCfHWml/Lr8EmVj9huqd2WWGGu8JMInEjVQJjJF2RD5wTpDbW54ZHD2xaKrs22nEH
	L1WJT2H+MA2kbHW3gCqrv1YcMfqdb4VfekegC2iLaf9dV9Ny8Rhw4xuQg8PwwWp9ShPPTI7IwFE
	8zxnWYsIvLCcMR
X-Received: by 2002:a17:90b:37c6:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr7161823a91.3.1797321056048;
        Mon, 14 Dec 2026 23:50:56 -0800 (PST)
X-Received: by 2002:a17:90b:37c6:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr7161803a91.3.1797321055569;
        Mon, 14 Dec 2026 23:50:55 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:55 -0800 (PST)
Message-ID: <989149d7-958c-46aa-8a49-df97463f08da@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:52 +0530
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
Subject: Re: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX7RhdZcL4164u
 44pdZKzdsyEtJ31c3E1lQ9R7Zvf9bWCr0EkrI+k62w30YsRH4IsSy4VrDqXE+pojkBQvHmzyYF/
 uMcGW74YipdEGesOzxFbvpJOYKdt3vTGXjATju6wqNijo1CnCN58q9BkqA6v5bfFI2gAN6YQkYO
 6x58ydSw/4srTwSxmgSYGwB1VgAYUwdvfcZqowSkfNwODCIDUKKVb4PV/OQzrN8rXzqqzyj4i1T
 xGriE19dP/+skhsUlXn+GzxPb+AWrARveTZnvHs+RDW/sPn34heWufzkg9DijrbqJ9FyHNbCIlB
 0huNZnEHxiPmws/Ogzh7LbxKqn81zkG5vynN7aERaaLCV7sRB0CpQlQo0o2AJpIio1XD1/WUGcc
 w+o4JPn8LQas99Cc9h+dzsAwUrZ/IUZuFzOgy+SZdoRCqCyJyhaTI889btOWc/K32AXCE1UipDP
 ZX+23VjCd0yvVxyaqXg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f160 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfXyVqcfyGXOR2K
 vNJueq/8RYlBfzCHvsMRnKzk9X3+ZfoQrpzD5o0wUS3MPR9328+RKQYLsN/h0DM4nZ4JAARQIPc
 ZBwxBeOQHOu/M7wVrRTwVmmANjmVLZM=
X-Proofpoint-ORIG-GUID: 2eDvX_pIAKbRVUQYF0B0rhNfjgiyXVtP
X-Proofpoint-GUID: 2eDvX_pIAKbRVUQYF0B0rhNfjgiyXVtP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150031

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
