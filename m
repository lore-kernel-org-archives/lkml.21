Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320791;
	b=T1wVrAXCwRNre8jrerIA7tcfu+SU3x2HYYbDm50o6NoEnKMEBiTmv/wGMsexo6j5MhoT
	 39cJADqDOoXrbW1qwgRkbi0otVIv95DF/GH+E9LKssSkMQSxGoxUx9fj899ZLD1yNXRs/
	 pW5v4i8huAHZ96Y5WI0b2htkvd9n0SJqvPwYTCiO4eOcLELk+EUnbzT1kMssRrSw76eTG
	 BFww4Hx5xuCx4KrRKeFiQF/AHGa2je9dqMJtbIpcGVEWcUBlJIzoFPbK95XfpOYaSrcYZ
	 B6XvZG29th0Dd+mvQn2Gjc4hUX7XIMPXHnDmWQDEOQCBcXVhRt/1KWNUNP01ah+8LGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
	b=GFo1Uckua5XM7JYNBDl1+vKk4XY9Zg7AhGosWfIc8+wn6GVNUotHXtOG6dzjAw64CiHd
	 DEWqt2Xmc6vEQ1anBujrLfpI9MWi1B2cjY+/mbjJdqWU1z7sLnG2ti+L7n1iM0TKJg7+5
	 HrCiJNkXxZhMbdb8kR4F6e8Yqaxpa/seOuaFwIgHa4ONU+MeGczz9ElE/7CAu1XiO2hQa
	 YR4mbvhNN+WvNByvJaSCY/z6Cmlj+nFCIEJUNanQ4Vv8TTxPVz6PdDkngcOl8pI/cx5n3
	 V6N4UiQCV03jD+K4U7RJX9ylB9EfeK0vFcPvitBe5rrAwowPw9XJVYJ8JtWNAlBQ3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y/r/F35L";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYtwtKNb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB26606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB26606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/r/F35L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYtwtKNb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y0gP4029536
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=; b=Y/r/F35LoAYXwLKL
	CR0T7r3rwn92P58Jf6mQ53hJnrTqIhJ3KnVsLzjH7v58yywpH15iDNSRpvs2PYFH
	HnS7aqOkrkAvoqKSoo1Q955ceOs1ny+8nB5O8lyAr0NO6Uo8FLSe/rKjMFJnNgEB
	ODfR6xTnHzBS/q9yLJic4R/o/VTHeDWvtfkRZIIjbG1v63vEV+Ftbofvo8TUoKJA
	La7iztAjxWkG5ecQVC2l1/ZYACQcvw7advZxc2VWQdMz3hHntZtfw/4zuhXcP8xM
	Safb4WMfzsrOVrzdYJlstxfjrNS3891PzCACtvG3T5641vk+E3cPlXYDbEJ2/SXh
	CfEBKg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08f4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:46:29 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so7943015ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320789; x=1797925589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
        b=FYtwtKNbmjnEZxjR7qeWLP5hA2jaX/SG3FoYtOugDS2LfqLjHcmHZDtGOyxwz3tv+E
         cB+DgmQm/cZfhb54zN1E1WKOeYhpbn5SOXcZCg7BwgKp/UYUga8ri+Jw631lTLjKhRin
         tbsAHvVeLIHFYEBVIaVf25b2BLRONl7dQsm+EikoCXLtjNg7gtEyF9d8JtrNYhmgdENS
         f9DPHKWa9sDQw6Mg3vXDDT52KoAsBe9z8L8RQXorGcho1uowpJlzuldRzBpD913IWoa2
         1nfqyg9CYRBgOp7kRBHTxuD60GbY4OWSnhsWZG5/HbjzVwGD7ZBwvB3V9vi4+X+6KmcT
         shmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320789; x=1797925589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
        b=d9OCCIcKQYg647B18BAZ7NFgLmUcIULIGm/E4nwBDySSVbZapgNBYkbrhfyeTyZEvJ
         M9RLIgNFj0sNufcRkno9ofraHwmOK1eXWVvhjpw/WQEtXxVWVyruFxIgAcVeYEZxLra/
         X1ZoY45fg3dOpbeCcBNI/Z43eoXzsOoF4XO5XC1kB1gQYzSSanCdxXbmAFIbNNJuzgBW
         nUOOIEFQFu6Xds7xc7Ck46fCUrbzqtMxgy7hnkl+kFdDuC5qUtw/XjWoGz2nzw2NnAka
         HRvHzzL1Hx15GSZW15CJDVQvvZFJ9gIRSOQigcJUen4owm0gzC6gCi5opDzGaTSBIkcO
         z5fQ==
X-Forwarded-Encrypted: i=1; AL+hErFUwZe5PuBGJf34pEiGGAlnIgGO4/Gaebl9fXWi+ku4FSoisQako9M8yx8YVZkJd2w3Hsya2l/9vyoW+ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Ejj6c5bGcCRQPYKUKdH2sGbF2ReNUVJAx920vblMxUecVTVf
	9Jsgk5YHgs8V8QbIsp2MzzBFm2NwJNauh3Q00s1ydDalX8ILvkIAdMQeuwSGQMcqeNhc+ZBwMFc
	no+Y4laz8SYbsLDnKo5qWiy/PLqqv7nWWvlDRHnQwp72WvhCXkT6ZQHhA7hcJ8PXp+a0=
X-Gm-Gg: AZFdTZcBY0G54p8ZbcSI8NTAoA4kTDanSy7u/PH22wp1qbsjh7JOUDPTGIwn7R4xAym
	GrciUR+RUp9EptdqxKhnksB6SU6XAXjDDmRsAElGJ5AGjTw9vVlbT/08xkN6OTZ35dgqJCm/+J+
	HPB5O/rViEj9Kgad2xgmVCrQ9RuUOjfcxW/DsMITQt1ClqLz7wO7tWhrmYt3tg5uX4xwBMEt4Ht
	Ui/LL+37WRMi8HRvL6KmoVsao1M/Q3dzBlTV0Qmw6ANp2m6gCNkcifry0PbZdp0Osq4gInzoAPL
	nbYf5dn9Zxjs+bMjM220UuFBfJfG9pbLH/AjBlhA6YStMs0bAzaoos7TI5xIeIX+xFxtXHzhay0
	5cwuAtcl6FKdPuDgq6q2euxbOdFaEfhOMqqsa+Ktwn9IbveNWvfzkjn8lrj/gi9Rkzj8hNnV+6f
	hN3A62KfudmfVm
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr67085355ad.1.1797320789327;
        Mon, 14 Dec 2026 23:46:29 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr67085145ad.1.1797320788802;
        Mon, 14 Dec 2026 23:46:28 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm10353195ad.64.2026.12.14.23.46.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:46:28 -0800 (PST)
Message-ID: <3eeb8775-ab49-4028-ad94-32cf3478325d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:24 +0530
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
Subject: Re: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX08T+GF1JuezS
 njO7O+q/lD8BkH8LN2If5A4kX0P8XTB880xPzeZ10NrhCRYCiGCH2GP3zTcxR0g1Zw4+m13GgEW
 hl4NiklCx6bNQBVzGQZm5jlrA9eZX2vF1kvoIUdkEWxuikQu4Sf9GjkRJ99LrVipaWlDD5/iZkT
 q36+BlnuJmSMImYftH5yV7WmxbZ+JxNlHGKBTZTLywLmRZp7dfivrrVJtLzkKrVWNqdKqh+0iWJ
 0TXR64xqkWSTFePdc9gF/xAU35BE4BfQ1WwtiawQXoQEksD9mkdwHv40hi2puqVWfJLVNvc/G55
 XOaiNqRZgnjw79xQ/40m3gtxIyzQwObjbcjzUg/6rDB1JMxArthhm4Rhql44h6f7UeSPffQfUZB
 qthwi+xVC7bEpa2hal8WGjo8wJm2p4R/d9C8RWJA/QIEtcJ4PZcYRZf7EWZuexKgCmJfQINViOB
 ocbNFkRyDuUxYvLqQ/Q==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f056 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXwqNJ0i1bZzr6
 7Z/481/nc4yEcCqTxlhprydiEHjTwAEOO0k2BogZ0fKvGsgh94VgzzjdQ1X9KmnMaVJpswtYWAs
 MTitSjZNrQM+1yevBtPYrCk3j1Kk7fw=
X-Proofpoint-ORIG-GUID: 8-jMGJyZRdGSspuK4zKnTdQMWdHp7nB9
X-Proofpoint-GUID: 8-jMGJyZRdGSspuK4zKnTdQMWdHp7nB9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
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
> Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
> Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
