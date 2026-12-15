Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320621;
	b=ep8D8DhJpmT2WSf2wof9oSzPXvh1s2hynT5lAKLOYUvqRu3IoOekSh0o1qvvRpOaNiH8
	 nmEGl9lFe7cNCULiV7fs6OoIlSmErkVmvxjYso4zHF2Ez57Pzq9JatBqSf4gXxax4W4C5
	 IZyurXJ7pnYpTU6pT3TxfbXCNx8xHJMzubY5RRVFcNJzPhXanht19xlK9RaXKbfNJgxYV
	 Z6dQnWg3GA11phUFwgFswHRqa/Rt50vXZmTFVq97oLbtEWqRCBLch9VV8ZOb+hAdc3zFa
	 T8gowWpKHiuTY6glnDsB2t3izRX30YkAx2BLPq+IR5zJTmuDOw/ALFD3KlgwXlqBtpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
	b=HRxPL103GfWJUigx0A6Ch6X4Zon9Ebk5QoFsOayHDgUGEC4l/vKY9SyGsXBojVFDfQ0j
	 KX5Vwfqplt9yTT+AuXyPbQSUfmr57luJLUumD8qRlTm4kmLfpxCnGZY0nsrD7vhfWzmk+
	 ysdrBZ31hfgp9KG57NSrW0Clh9e4Sp6TOWYU8m/AZ0durLBMYTAtTT1XfsEXDujebYkxa
	 eOObCktgHrT+qDl9SE5O6+x7flrjRhVf5yWgjbeA5ERFcNd8NjSAcwjzfqaCv21LZsWlT
	 DXbavAywjSZNrzPWwi8FddxFuH78cmWTBUyIUusu2V0qE2A98iPDH1C/Dm3QJGMz6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hDgDj/Rp";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9960606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9960606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDgDj/Rp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GK6k2763127
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=; b=ULMsK7ia9gh9XngL
	xdJnirwgWp0ioogdCZmw6/MUZ9L6hcldyDqnMsHPtUYhK4ef7l5/I4cLRIUz3hu7
	J3FY1fXWfyd7iQnDe2LiWLUAPSVszmwnafmp6d9aFOpl79c7htCKIlFwhj0jFKjg
	MA3ogi86KgFAgpXAdcZBTtN4oHLNC4BUx6Ipk//59wZhLdM691mfZwMsgWY64CsT
	pft0j1+gaN458wQGj1awSjiLZWqCkxh5BVTZPQ9q/G4GPOEVKmE9ZsoAx7tmHNxr
	EcSBtY7N6U8NuXaQbUPXy4uWgq9hnEIxsAt3HmEUaZyVpFv5OqmBnffKLjgRiDl2
	9QcX+A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa03a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so501074a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320619; x=1797925419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=hDgDj/RpDLxCEqRYbDVCWhrvny0M9l5DkImuFwAFiQhc1zgjWquucIyB5DqA53vfeK
         kO7I9hY09gEeqiCK0RvRnNnbD3IPq9kKmGmjO7yI3X+Jk8C0gSpNKQHNu4EO0jTn/mvy
         POVUVboTvoogiDCgliRLqkDHPLPa/3ZEMcgDG7k884FBEfyl0EXrfcnFOttM8yrd9ZW+
         7p62xzTH5I9tpaJBG4YBNgAvC4AhiNThv8VzkaL7spdrO4GMqnoNYsOJnEaKOathoFd/
         hHBujxicvjhrwgrqDxCkyIBGt8lUsY3xbex8Uj98L3+uLKDZpLD32OVeHlKs8cTYHdRw
         Jpgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320619; x=1797925419;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=b/Z1kcpK0xBy/3bWpEOXJm2j8xea3R+713P3Bwd0UlaiLkF0UkZsgy3dRZD8usy5vW
         gJZm6Lt99IBQmr9VZORWVKZ8iD4AEec8dCinBtz4HzGg+rCo58AQxQv7kXT4lCeCpndT
         OfO+D61QGqfUi/d57KGydTH1rk0M33I9Hl4igE1S4od9zq2X5XI1hbE7F3p6j4kwwg7f
         h28Ot3BtmOe3yggYESYoEu4k0JbcZG/WTyzfor5V7gil3SswKPSRELzKDaEqN4CG5xhf
         vVvRUyzZPMWyYZg82oZkoHrmFivCknvTVuwNVFZUyDq4k6YyRzC4reGOpGI6shH62Nfj
         aKUQ==
X-Forwarded-Encrypted: i=1; AL+hErHuLOSZzsYAyMxdEnLOADQrhcqrQxFdO/D0IrERiv43A2330Dh/kBRQo41ao/r2DYJeNSFVnrFOSnxngss=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5cUgSl0nPFPBCkbhJXjzY0qPlcvAFci5r9uYoL2Sutuv479k/
	N26t4hlsC8/AEgPt1Fws8yzxmEkVMtL0Ub2Jbc7MOFVdkKigUpHL7jPWk6/1ZZ91zK4ozDiAbRC
	GFKg2LY0Zg2zcWaR+AjbF5AEXruKGyEUyRbxZK9yyf+prCr6rkhhOIKwYpZUEyALDUTo=
X-Gm-Gg: AZFdTZeCWug5B+fx5NFMv1gFIfwkEdLktc/d8CMd+BhlHnL5p3FpiOLypIVB5Tt2RYe
	CW3YZVQG0qglEAaX7AaEbgOIKHb1Kf27I/0B4qls53Te2zJmJzAz2syWj+n8O3JGgcVEACGn2+f
	2fJtnPco6gwrl+1jxhj22sZ7f19MwcdGTLO6uG3q49Nx2UM152Mwddy4AyylkNqTYH0OYolkbU0
	Yv81l6PPILuninpWx+MnXlD+qUqIF0fEsg5e7Q8O/MCKMS1Ta/KGW/pJLviz8UhPUnbUEseYfww
	TdpTAtp2MD6/j2azydmveb9VUaS1vALoJ77zKuI5oiMb78iuQZpL5Uv0cmtNfjH7UQMeIAZy+Bq
	svwiXUriIU01Rh/42vHoQ9T0w3KaprsGPFtRjqG+V7XjrgdDb1La6o0yse7MetvObOB3UqT62f3
	BquLmUrs3YRA9f
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341538a91.32.1797320618683;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341517a91.32.1797320618193;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm12939283a91.0.2026.12.14.23.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:43:37 -0800 (PST)
Message-ID: <a0dabf41-db38-4506-9bbd-708828f01aaa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:33 +0530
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
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg
 values for cdsp
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5iiMUoYw6XQX
 D7OPWa1AdlWG4jJTxIJRoedZEDwin+xtZZgipBA+tl5iwT1DLZOYBAt8ErRhyvb/UwAsHdrbsJR
 rZia75M28Ax3HPa8p7Ncd7ag1uwrEjo=
X-Proofpoint-GUID: AIxvQ5GgwFUj7UiWHT7DrIne1tM0t6Rg
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20efab cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: AIxvQ5GgwFUj7UiWHT7DrIne1tM0t6Rg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyxYVtjrI7a1Q
 yHBukioVU2rUIo22NTuM5TOZvNkC1woIhiH6DKhLeyouniVbnJZ2TUyN1tlB3hSWexHp+a0oSBe
 vXGivtzgoRL4uQG8jxQBZRTs6gzZaLmjj6zK7NCKlRnINO5McdIl4zoYVa18cJl0wovK86ZQIQ0
 RsSn6pzJc8eiRHgwuOQqXIe5yWGR21aXGQXapKwFY3Uq41rYTQrAPpHXHVwd5eEzcvXi6aJoLWD
 Hi/haP7ICDXpTZRo8nz4JAmCk7LVNiBJygkxHAol7KhBz3t4+F1uHLjgsDlYdAwLralZulslCgH
 xrrlgqfIp0YicJQPYFyZlfhkImiN8UxurLAZ7hYrhi6IHJx1d2GGHsbumxFu6hCcdws7gV1RPoJ
 UnO7IOEUokveEU1Z6me351ylYYDsKxlKy8ntsAkfki7t9XpXI4Z6VxGdeVMfAlHedyIYA0eB5fR
 zYyR8IJcYsOkpYT9KUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
