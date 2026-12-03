Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308997;
	b=ZphmmG/c8g3SUWuUGGjiTwXF+cHvtRmgNDzIr6PDwu/ZKEdj8PaEyjnJYyt7F6UU+vX/
	 nkTbBjT1pu3t0A8OjFOE1sgtWrNXiJ1JDc0h62Deb10g9nchEmjUZXGmf9QVpxvmu+wed
	 sgX3jtXa2I2a7APOZ1Yj6d+TsxgMM3GdKLREEXtgx+XzoNLjgEL1bQudlkA1QArANFqwc
	 +cVwBSEoMk0KLnehEhnQjXennvR95ExR0QEFn8OP9vzLmG6cLWLiVzfCBzwkTj+OUFuGE
	 zr243ETtzbMKplRe2nnbOOYrSRdx53EwOhs8POjmrRa9Rq0jpp7VyyFcBJ781Iz0kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
	b=HYSyBWy6BpY2l0eY5qrJMlL3pGEpy1P7l5JRrR/qCw6P7ExKIQ+c2C/BqsrIu5Bz0H/M
	 lWBPwGa6ZCC40mf4jHQkHlFD3L4NEkuwLloJ/LIKg4BRwJUL8QBBTw/yIkztjjQDOOWcv
	 +S5UB0x9kORdXVxiQVHlJIs1eLGc2CCLSPJxKChO7PM+0uxlTjZHAxKFKk9njCA6WuBrB
	 nEcEtkmj+O3FVKtT6VfXgKu7z3KKmq/o1hIv9s5kqIuWrZiHOMWBvZczi2C5E2ZsdZngJ
	 WBYMdLYaCimQOeAhu3RofVzDzdFGmBRmgsUG2qozSWn7JUkMHBHcZ7pfKGsxvFULXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvkDc1E7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B8E606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B8E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gbj35c4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvkDc1E7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY9Ep784688
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=go4LKzu7wKhZJRfbhf1YOo/S
	sqcUfYwTVH2/ZYG+has=; b=gbj35c4YjIfM782MlF5IjWs37vJm/53YVtlKYTNH
	o9sx1A0OKA8ZCqQ2PNwc8sYUBAROdaQ1TNxMN+U5NtjyJed6kYQ1DnhYHGP/mn/5
	1OcrqCJz1ZZzy82fS840NFhC8DpcVX3K6+nCyANM8NVgU1RhKuEcO2s+NYvGxGqz
	+QGVzeVheYl6c0jMytVqR3as0a9278tpWqn+VDrKxkV/iL0K3xHnKkJQ0yOJWPZp
	4ypeZEgPz0T6j1+Ua3dI6nyLpy1BrDI6NQYk8HacKpTareew8z6UaQuuhrvAa36a
	NIW35CCmHDhXtIyX/UlLEwBMM6xVUCIn1+WDNXK0DwXDIQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cns461-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:43:15 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921286add9fso169441486d6.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308995; x=1796913795; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=OvkDc1E7Y/LbuSulH4AbdRK2tZKU08t5rgdQ/Yd3uSKF59T8sYE0y1ynvqRhQMubMl
         7GulkMsWNn/w5C52YwoJpFx+Td64PLN1rTEL+SbZMx2HbNU8xKix3bis/EhuTQE8yRzL
         Nq99pnpKyj5gMQX8pqq5NZkhHAbJaTeuspDC1SsaLp3oz9mVshXH14a6eXfWirjybG6j
         7CJ4twcjLSp0/1Y59FKmsnTH+wXlzgaswJGzJ3c7WFhMKrvXzKt/wiEbB/5pNTX7FfcG
         mR9nqXsJ+9CqJq8P1ivdNOx1mX/HhlNdyPgEAgOi/xYKqaU2ivUi31cH1Rr6kyB7iwHK
         pK+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308995; x=1796913795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go4LKzu7wKhZJRfbhf1YOo/SsqcUfYwTVH2/ZYG+has=;
        b=nFkWKKFKs+Oo97L3tueKwyHlTRhz942SaduDdD2cigIu4DMHOHWlbsCdHrneAqUkXe
         Gnu7QSpUq1YYaDMQrPT8RpIckZ/KorRQ4ZEe4jIj9sg6ZKUbMOtu7Q9K7BSef5Y0VKhQ
         HAnozUtxRMGiCKFXdbCTODMGiyis9snQLuS2kUzKU6VfXVis8b4DwS6kwX1IX61PkDrk
         jzkM8OQUEGDiHtURD14J/Eskfdd+wpMJToXQc4jTdEK/U2tXPzUMRjtJs/WJgKZ7tiFG
         7TLgs0a9pt8+1OuySa1V7AeYP97wPsbxA0J/wk0Ew2fmp7Y74+DkN49ja2y7NGkjlxuF
         3Anw==
X-Forwarded-Encrypted: i=1; AL+hErEGQCi7UYvCqd/0d1zqpq/zl/dAFt5K4wfBCcAfM+chC4h+HOlqj1+aiaGg5+yk1u+vCswYQM+oQ3AgysY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gRo5L8D8GE/OmCWaBeoXxS+s+psToDBqmFVnf2+jMsDGSWB8a
	f5o9SPJjNY/klBr4oGd+c/9kw9MUWANCmlBZcJt6cnomQEEaxO3wBltFbLcpnAHZR8Bs9CmDd91
	ir7/aVk6nWvZEEyN1X+GQ9xNu4/x1zAYyqgxvEawcwoiRFNGqntDQxP87OMMKpedhF60=
X-Gm-Gg: AZFdTZcIBZLUATvS0uaeSRlHy+D+8Ey2ilXhcjwIEuCKqk3E3YQI+paMn75tNa2DpDf
	N/O/mMHt7gfg2CC/7WCPgT4Tr/bI51DDuqSMcEE20V93VulBiFzBzoLI8+Iir5MCI8baLZp1AmI
	lqBX515q5qz5JOioE+LmVzlp4E5m/SXMVgQbVnfapEfj0onxP2Af+dS3O4gt3GLEIVEPg+v+DPx
	kmrOZmLmLWttz/ymG5YDfVTuMDK5P45KliKiB/PWJK20mZKwe1VuLhWKg5FwcRRhUdbsqfaUqUg
	81D9DcWu3NYqfPOM3MSYAjEYlXRKK6O3rZzZH72cqEt2i/PIgzEWtsj6QCJd3M2U6AjrWvkdVi2
	O/gBGN1Zcmxe6GNzWCV7p0CbQBpaJ//TVMREz063T6UWjqpOd9nwpCRO9H5VcMFo=
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552747585a.44.1796308994522;
        Thu, 03 Dec 2026 06:43:14 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3552742385a.44.1796308993833;
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86905337f8f.8.2026.12.03.06.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:43:13 -0800 (PST)
Date: Thu, 3 Dec 2026 16:43:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 2/6] clk: qcom: add the Global Clock Controller driver
 for Seca
Message-ID: <yeldfllsk457f4oy7wpf4ajx27u36qqtyopxkzvvob6cb7cjs3@ngzvlelwragl>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-clocks-v1-2-1781298e658b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: B_INZ-gYdi_K8tYjSvGV_zDvmjmb08PY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX0+P4ttyz+wxi
 YD9AJ4eYRSldrbZHsnx8ouzfuNGVpINPc1M3rhVtR9u0BkKFomY64CEi18UPkDBPb1/khIKFs4K
 np+qmNEpScNEDdu1aGqmBCJf5uTuEqg=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b118003 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=KLbTmeROKpvlb28Wmn0A:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9B54JSDAZC8y
 yjSUIS5b3zgRNmEIy4eLAgGs3HKX1lZDXAWYjDCfrMkGGJfxjhkvgDlEtpJ6TNdZl6JlaKTrmK+
 TsKLc0jCDiw9RCuHg58FaGrk7IIUBAzfiZgKFF/pO5SxQMHhGRzNZACfkNKvkO4ubS2m62jPAd5
 LF9kAvfS+M9uDMJsnnl49pyZYJO0zMmioRmsgndBhb9fCtWdf0fS7sf0wxGU65wB2L3oVFCsA8m
 cPwEl/qpwFlgj2haaPcWbJtY1pzGtZ/Q/tigsPN1QpWvcP9SpMWfj6Oj0DhoRuOhZqVjXidA6zd
 MaO3IXjsGJsyPYsytHln34WQfnzwRlrCsL7boOcAbauX/EnsWNTbHMrBF6TSpzHpF9B4FXkWNNJ
 e0uqvAXVTGFz5P30Kpaq2Uxi4W8+wGzdrIuvoDc2jrv7OZh0nYlelWNsQ2Vt+Vp8dyeRzXkuZ7x
 H/XeU5QHUi1LMeB/WPg==
X-Proofpoint-GUID: B_INZ-gYdi_K8tYjSvGV_zDvmjmb08PY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:31, Bartosz Golaszewski wrote:
> Add the driver for the North East and North West modules of the Global
> Clock Controller on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
