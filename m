Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211561;
	b=l7XCm+nTl/l1Er8bkPN2vg+A9ToNKpWd7iq/dLLhpEXUMi+6rCkAZBQIvcLxzTyvmW3B
	 AXvNf4twcW+6T3Shr0BtClHgzQ9o8G2hkzaYg+ISJqjSydDssPqi6bMPrlrPvYQnO7Pl2
	 /iOW2H8cifh9SxJ/yfDZ+gLxduA35A2QVSC+63w0ZhGTWB2vReig827I0bGtZKrPXseFJ
	 q+y0YfPBZJdsB0DwYrVjpCx8R6+C1euX4c8DtgFeMcuyb3BFHzUqPvXWS53z/SZd0VWX1
	 9zaCa2EFfLHcX2+OoYWdsoDxOzWIxZAWw1xCujbJReuRzVJRuGnV9Rhdry85Y374LWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
	b=CVX5JejXj5CO1T1mnT1Ut5Qh1l9or/RT8fPjX/uOQnK8NcB7rwTq7cH6oq0yEy8+/lMi
	 f7PIe1SA8Ujr5YihbgLFlh3C0ySWqt++cA9mCfoYo1pukrYo1cDcdEzYDmr5MESvZtfOl
	 ZSqPsls1nnImUDZMqY2gQhBhP6P/RK9NaVxCLsloGPtZ5SwddwrzZHz9a3vEXKSTpiPGz
	 VC3FBS3DNheLNgvK3hceAcL0EkE4Jv6ANAe+gzxBCco/e+RnFIdTu+OKq3PRKP5VbPEHk
	 9fcSUSmoXOuGf6BAuWPJ6EeBNCiz1nOPTfykqrhu8XaoZ8X4WsfOp6LlSoLP1V2uTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbpShydG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D288606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D288606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbpShydG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9fB3684769
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=; b=ZpEjI9sdn/iUUXti
	JiVLug3cHYF3jvq+KBhnjyVsdO3a5oRjSn67CvstP9iGkjzuVyKXMyI/fGvR+GFB
	93IvfxRnwzWBAuiWsaJXdt/lB+WUR2PKdJL7G7q1p6s+ApAvicjJ+x8UhhYmFogJ
	IfiLFYQWkzKSRKGRKypx9h0QT1ul9jtpynw+6dw0ledMpFcANnCDpyNJOIBWQnhT
	60u/I/B0WBKRZXl21UFoom1TD/eNKb+asp5q2PxGX4k5U8rC1CeJ6ZM+0kum3o+k
	bUgS7zlq84ZO5jss/529gKevPt/Rfem4ebTGODNNoSb3fTvTGU1CoMotRDq56ffV
	icjtew==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bchn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:39:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55b9c41fc3cso34112061cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211559; x=1796816359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=QbpShydGASN8WUxfIl6HbJBD/S1fKjLfNVwms2LQ3KBN3yNWzSG4sc3Pc/sx3bt9IG
         mcW3+tPR61KizS76HLZqhSV+9ElONGKQoLY0fpKE6dww5dJ+BrKzgKBEhx/7VPc7/WTU
         gzcSZbykrTcw050e1UXsBHjd5sPHKOyfabY5lF5SRocS0gL/vUWErEEKWEmYQQpA/v/Q
         qM35ADQBIPIdA/rTKzQzLgpOO5g5mrKuwQ1Cie0h1M/5iwTT5QCg715LxnDYJKijrRdK
         d25C/GdOXi8bgIKptHspQfg+Ge6uSz+i341hX8IUiAIueOjQftMdQqJQjz7sz7ipwlxJ
         i27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211559; x=1796816359;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=qwXaJh/JpdNtQJxtcYY/b2N/M+gaY5yX1PGTJ9kboDeyLPSzDtLwgcI4Fun1RrKMJr
         C//JuuL7OgSQMTP/5dZeWj8kvslZrw3KJIM/f1VL44E6LtkFQGbuZBpYPjPRS1fC/rD5
         +L/iy/KpPdZlbaaeG+Tn4RFTVRGRNnIQaRvan+t2BJwMinM18yPivmm9TuWXVYY3rjt1
         L/VRyQxPv7iiRL9AwHlxI51vBYiaGuwqizNam5w30g6y6VEAQKYgROjT9eiQJaddlPv1
         FoOxh5SY2byOmZMdqgJaAIQPwpHFqrmE7IF7hfI5kQW1F3UH0ucW5fDZXHnThY8PuyQi
         pu7A==
X-Forwarded-Encrypted: i=1; AL+hErHdJeatGn+UI8iDkPBkh4WeeWAVhFLu44JgFA+L6lKdLe8dXUk+/4SMrbsuu0OqSktSdUS1oBGNJgY1wWI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yAc+3DpU/ZlV0iyRVkTaH/0uBscxmiPOeH16AyGLpYL7VCGow
	uBo44ifhwJe3cF7jnL92c/+GxRS/EmriNtUQBpdtl6lnfKVES+3KfqkAcPfHG86/X5jV2qI/Oj0
	QnLMEEC2C62nv8STTxjq+IjvBXELMy+D5dR0LbCCor0vWJ8AIAY4yRI+FJfkeDctXRsk=
X-Gm-Gg: AZFdTZfKBCP3ZyeCDrb/AM2mjAMLBKg/NUUpJUWFDHky/rRIoAAZztyBRcMxVDtHw6p
	oxB45rrIsselz9qnJWZ+PMvK8aDqCueebZLzK5/toKb375Gsrbpz1PrhLahm64Ok4dt8tEtxpzE
	xUTgF44fDaitCv+CgRoGTmCXbqV/+MfXAmkgACStRK98HRXbLCoL1hRnPTLzYsHiYqw81uSrb6X
	rMSC5lDPeVPlNA6Rm5/GI4wG5nv4wX9nD7HClWM9U5fqp5BjoDOpjLj3+tvZ8RemiFjIuNyEreP
	4bnIfC0cq/XxdAMPFMCp6GRR5j30sSZdhlZqfpxUssBEecSlSM1uKXksPg5wDITTT2h7i8T7tC9
	davA+eFZwm5Ey3c0j9g+GV31BFtDd7lNlGkp5ZhITuBD1yeCRl0+/qgqQimunz3m3xQim+A==
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685425371cf.3.1796211559498;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685424871cf.3.1796211559061;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1317105466b.37.2026.12.02.03.39.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:39:18 -0800 (PST)
Message-ID: <6af5da6d-28b5-4cfe-af44-85ff1034bb29@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:39:14 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
 <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9oGlyUJIwYnTDh49Q4sEZTooyoSf6Bk7
X-Proofpoint-ORIG-GUID: 9oGlyUJIwYnTDh49Q4sEZTooyoSf6Bk7
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b100368 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=DmLa_iL47MCeHTWdcScA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX2eMsgXvT/c/3
 WngV2WdmzZmucLZ9xRafGePv7snv+AEfTtGZ3xG0Y44xGKsk5QDuHkXOcUkNBlajupefb3yACTR
 /6bPo6+nDSXZPUpt0eJQs0YwbXEix2fikRQzTbYiTXHUp8QjRfW2IMnQCYWeON7p8LRym2rPhqO
 Ihll98dTMC4ElvN/88eVT2MkdNe/8+SpvdIM1/nShVAmVODdWtPV4dvgpH8+PE/UMG0mc5YeGtL
 zQCUFOpmwhazYlVuzSkaUroJgWir1yCilnJ0l1csWcriZjr+Fl6S5RcouMgu6ssS4tkcHMAjxxY
 rHurAOC3PgyUZcrH3wsmWyb/ch8+7tEidJeaD4Zl9VfcGiRO42K5OgZOfjOgpoYvo78WHL1sK5D
 UDzbJKcVocnkju9U0zwJiKbgUdvcWsTZGEdqLSypkpEbBH7JewH0v6ykTRpZNpGqeaIN4CU8DR3
 lvq6DlsDdMznasjI9VA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX+eJlNwq+I/0T
 joH8TzFUDAo3nKAekTQ5iLgrs7fcX5x5S2Hf46mJFwhfrOm3SQqhDWTfYQqwI22ZgmObNTG4wq2
 zIfernOLSN+XeGIx7O4+hidnvy7xgRg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

On 11/24/26 6:54 AM, Abel Vesa wrote:
> On 26-11-24 01:21:34, Taniya Das wrote:
>> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
>> contains a GP_MN clock divider that produces a fractional output
>> frequency from a fixed input clock (typically TCXO4):

[...]

>> +	/* Set default rate if not already configured */
>> +	if (!clk_get_rate(clk)) {
>> +		ret = clk_set_rate(clk, 19200000);
>> +		if (ret)
>> +			dev_warn(dev, "failed to set default pdm clock rate\n");
>> +	}
> 
> Why are we setting the parent clock rate from here ?
> 
> And then we just don't do anything with it.
> 
> I think this bypasses CCF clock tree and that's not good.

Right, isn't this just CLK_SET_RATE_PARENT?

Konrad
