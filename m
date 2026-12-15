Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333934;
	b=wuQISUyF6lJVcNG+IQGfAf6uS36NXdceqBJuAM0wuFG5xwDb421PFsAFzCpN+vW15QV8
	 adt9vGGGZan1WrIm/Qh58V22C7dbZKzZ0JlHADLvJvNLmzH9R08kpYIdyQcRN0zxg21TZ
	 SSib3FdXQ7b7+h6TKX1Irz+uigAn8gxgoBP21RRAw/QPa1yJzoLI1GLAOI44qUXby1ECF
	 uUlTp4cMqtb6Yct01D8t2Z6f+Q0x6rJehPcvG0iVz4flKaxvK3tF0C1Mo/g89B+lIOisV
	 ttdv+mTFL6iHnXs6b49Gi2o0j7w9bRwQoh2FC0Jgu3eku9fegV7aWdEojHiWSpswzQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
	b=29q6EUE/slQUp8vlXiadS+zFxdvOWx9vASvgdlybrSvRRigrDgwRDtIWm5t+CJHhMl/0
	 JZ5ea6hboRAFsa+2Yp6ltj8xNjXkXkLPSpxMGXRPxt/7eIznDJ6nG50VxYPrL+uRfjsmo
	 0vhH1g79AmjAcX9GKMpcawaPBpoqLsu/3Xn1OSzoniNON1DT/0Mz3fdNq4Pjyrq1mgEC1
	 xzwt3jj8cBwLC3dJedE9aYkoJ0Aaxs6NS5PgKxGUNTC07U1iX+hnj2ev5PWSHn5L09EGY
	 6I0uz1HAUm766VpXZ23jJBRtDDZMR7/NmLb8SvnC566iDh/7NIYfZLgZ/NS1SQnipaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jZ5S/hrX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABZt6W7d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3588606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3588606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZ5S/hrX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABZt6W7d
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9IZ6i2170086
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=; b=jZ5S/hrX0PkMyFG2
	uafve+beXI0dxxYXHWPPH4e3i9ErVljBBQfRR6baCNvxNiN/Wnb4rn+HTfUFcyQT
	eztQ2wqDJmXDGpsS4Ft21kNkwsxGtXMheMvcYhANT20uTX6Zta6EhIds/F9jwtTt
	5FGLy/UUs8F7aL1wgKqDHLXAObSPS/5/MbdHM5nbbnQyrb0KfSwvK1LzMbd+iXlq
	sjj+P4MGWopl1dqFdwZr/H1GUHXbCH9Y6n4Dtvbw60fcFmeLv7Q2D96rm6/57p2n
	X38FIUsZVrLIKez70IcsTA4uo1e3okPa+pgx0Xokqjmzo3PU0h5npd3bz2hfgzkC
	0q4r4Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa2s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:25:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b08c7a969so16683885a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333932; x=1797938732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
        b=ABZt6W7dw3hIljLpxoSEDwBh6ZmQv3eqNoQLYwaHFXoqVeVpBFWXoh7xO0rbV6ARTp
         KGKYzm6loOAPfGBufhGrKEi2zUheiVT9S+r4VlQ+0D0sCjlM5OZKlALTR3ISrKQf7jrW
         frcapGD/CWz2QUCUjxt7CS3/5QjBFFgaHvyDHNWouK+JEkD1ToidlmOsuZh7/SL39WIt
         sREsOIjw6K+bM+h1UDXEvO5a5ihUHNZ4j+SViLk3wEVvNYH14qoWKBvktcMUgg1raNta
         5O9RGCTD5pSbqN4/SNfrHhzUthZwchdRxQd396dianuH3jJzfdjmlsTUkF8XBcamqe8P
         Sw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333932; x=1797938732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
        b=gxhJoP0l2Do4j7CIq/lUv13rgASHRrReAUrNvTull/0nSBsftNod5V478CABPcAu4X
         d43Oz1iv0iE+cIqJDWt1FvplyvWvQ0zYoNxIKRwOpo0trmz3lBun5TF/XL/PdtpyPGSH
         1pKljCMD3hrLvm8zgAPQbFRUH3xzdL3tUFCCMH9IBMT7fl/ynpJ6rKz8CBC0V5EmXXib
         ONLOzPIwwyMhoUHIU9oTgomMqKAv9QDJk9VQUIGae5J69pL3k93Cq7E/V+53Ljcp21cR
         42H8zvWK/8EXn1ATmd6s5AElxKcgf/ln4JFB5Jp1bazFUXCxplTLg9eGjDRBLV5O+nL4
         hxuA==
X-Forwarded-Encrypted: i=1; AL+hErGJGLkAl528nOyoB5ZPslvDuCLwvCHwjpkd+R99a6pUVWLXIh1c0pNDYUgVcUUU1WGaDni5StoaspNqpIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnqznQXcy2d7+S0CoQFs/dGIJ7ForOBa718+QkLJ0KNKj5Ig6L
	iVzM+Joj0NdweUb3d9ky3YT4rtYgMBJy2s7M/2wmHTRVySyCUVwP7yYiGKhI9IojdHQb2LBIBEU
	Yf+WiwsM8GRT9GQONxYixf91pv76RiEAFmUhn5ukiqYvNVIotyeU8zrYqZtjh4IQu4cw=
X-Gm-Gg: AZFdTZdh7cSLeyJd26VkVVquTGQZzOhcUSYlUlNkimmAPzFvIkekxSa54Mz8raid4BI
	8m8IjNOc8OkjsLGhdRLNwFp2PldsnxGEuX0YWyA+8cJsdPcH8JcxMgsl0RrP5TfxPD/clmB1wzF
	/nj2Ngh6MFjvjxkYzGTirduX1qsv20QJi5Z2qSZZMdY2Bv9wdtLHuPYtbLeVxZ5OeG+JA5hYKDi
	lI1vf1tJ3JcEnPOCkhwpTpGwkOuU3VOqR8enl0yoUU2SU51rojkr6K3LW/X4klOBV8KZLK/btRN
	ijQonEm0rNRc0bSECkGaS8Fhu1K/DDHlJ7NI03qhn4/9WKIKzZYLwaZ+4KcOe/v0ww306C6WO14
	wdkwntKnulmOsVGMuhMxrpVe7y4tfMLx/iZTXyNIyB6Kur2HxX91AYSFD0AW76h7B7UrWcZI=
X-Received: by 2002:ad4:5c85:0:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-924238c2017mr39787326d6.2.1797333931963;
        Tue, 15 Dec 2026 03:25:31 -0800 (PST)
X-Received: by 2002:ad4:5c85:0:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-924238c2017mr39786776d6.2.1797333931377;
        Tue, 15 Dec 2026 03:25:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edc5sm46878766b.31.2026.12.15.03.25.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:25:30 -0800 (PST)
Message-ID: <0df2e461-aefb-4847-b96d-532d2a9160a2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:25:28 +0100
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
Subject: Re: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS
 power state
To: Tapas Rana <tapas.rana@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Wesley Cheng
 <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX0s74O3d/KFLv
 fKGA2E7zFoYFrwJSWI2q9GKYTsHOGg0P3qNY1qsvwljgPvkwDYvV+oim+We9l1X4DsOAIC4MsIf
 mCsOzSSzSYXGFHy6ZObj5Q44YDZPkic=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2123ad cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=lrr68znjWR4eJLSb_qsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: I4sVk8pHjPGR76kWy4WHlcx93KqDsYK9
X-Proofpoint-GUID: I4sVk8pHjPGR76kWy4WHlcx93KqDsYK9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX22bO6L1szgh1
 tA/2PK7zSyOjNZfEfq+sAHktByqFwyVKVocFgHFgSvglVrZ9LMNXQWb0daudY4GiMjN73aLhgec
 v9yux0p+0CPnqMESKc9i7fjjBhEQqaL6hQinkGQPr9AMT+chZ6t9E8GB42bEedtwLyXV1RD9u/Y
 v8pXxrNEf/2NQuvMXZDSDwtHECmqcW1c1DVbV4F8RJUGc16HxN4mP2rOnfo6ZjTfpwGcmF8QDWn
 Y7uEUN5u8zRxZwPpBrhY2fpI5UXO0gYSP9zHHW0zJYr9WcLTclwEa3dE9yFJMDw9ZvZG2GYzxvv
 7Na0ErmpazaYkY+4U7DgAQ8jMCB1BbcGGCjb9e2MF23UE0yXe5ChwheVX6mItGarn0aemArVcYR
 YKU//fbxpGli8eGaJNgGZT4PHOe1frzpD9irfIvKPSFI9ajE1se6z9QrR2ojcWr4ULUiCDrcuqK
 ucyOf4b9THsSv+8gqAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150045

On 12/11/26 7:08 AM, Tapas Rana wrote:
> Two registers in the glymur USB3/DP combo PHY init tables are left at
> their power-on-reset (POR) values, which differ from the characterized
> targets. Program both so the PHY runs at its validated operating point.
> 
> QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
> trim. POR is 0x20; the characterized trim is 0x0a. At POR the
> charge-pump/VCO bias runs well above target, shifting Kvco and
> charge-pump balance off the characterized point and degrading PLL lock
> margin and jitter across PVT corners.
> 
> QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
> sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
> shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
> instead of the always-on analog supplies. Without them the PHY forgoes
> the lane-LDO power optimization and loses the margin downstream blocks
> expect in those sub-states.
> 
> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
> Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
