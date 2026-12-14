Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247120;
	b=KUlhxytryvLxx0eATPKecjdCf0UEBJW6Nzh4mHN0VMbgcXaczQMPBwBSwZARh8hogUaA
	 NgqhEs1G1Yttp9+yMJUovJrB8CO6z5b7F9aD0JnZZVDUEV00iMApss3cOd/SiN4/Hl/1b
	 U1ySmD2nO5c0QaImWN3upMgoSxmqfQckKU12DQ4UAlTPM0ZgjWquR+kOqIXurXxEXCj+l
	 YqYdRSLXuUCddTRTcmcW9bnZ8R6VyXhfnC7fNE8KpRwVQAmcgMTde3r7s8VohjCDmNoT0
	 sIJYhYFtdO/jVOeMhShXw4DHvS2IN+Fnw+UhwVD+ZYj/gzd0pMetb2MmYIAeR4uQkrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247120;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
	b=esWtufhHfzxMvB7nMVUK997bt+RTksEfvQ48oQqhBpTHGJAJvEczeiu9mK5j20sRM1Vb
	 SZ+RZpRVmGDe89ikIOf2smq43d9tycurhrZwWIZdzedr1pOZFfP3MaxQpXdWFZQWf0O9L
	 wd8WzpoKXpArb6VcgTAtb9Qv1w24RIcGgT7o08eRv1aQ593khyAu8x8LGIDCQqAy6NpPK
	 Nh107AKJ4WCGXH45JThdeZrrjt+IKTcL7qMsoKltkVYj8mwL1UjhTfQRd68e1l9BRW/G8
	 Uw8NUod1SWykxnDaEI3NXKKZI8T1agvts0qIb8xhN4HoNjkRxl5SjY9syIxKLllbxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gaE2xaB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Whb3LwX/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815C360A3823
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815C360A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gaE2xaB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whb3LwX/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKsv3927269
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=; b=gaE2xaB4XLg9hay0
	TDO/F06HRj5C9dJDjiTSovvPfyVNA4s+CU6RK46/AtZNYznM069HGHtgAM9Z1BCM
	TqrZx43ABvX5zn+11NvNW6AINN0OZxgCHjSMjaZWJXjc0YAgVzIaSxyjPaNBk2q7
	AytX3Lg914UZURCQqTiQuyh8lXyRRuaOA4m/1Y51XhKXZjlbpiR/QUOD1i4sjaz1
	hWnZhvdAXGfmrbGR9Wkbn6FzPpQffTtPE3/FkcQTG5eg7qH5rik5Hct9q294/5RN
	r+h/zDws7RWMI+lOFf5RUeSFCB0TBIYZwgAy5zaa//eLCTQqp7CLX2ouBwfff2H+
	qhFeDQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg828-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:39 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso2747653241.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247118; x=1797851918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
        b=Whb3LwX/UX1juFhBHIaFUP+7zVk6L3Upme2cJZnYkRXfOlBN2fuJ8M9kElxqtEwr3y
         F0xE9mrwEHaFqB/z0JP/U/HlgjjCzpt2ZcwP7uk6VoJvSYIgKqflEfrGaMmw8CLpKB0m
         hMUaCzBszLI/0l9DvuGLW9dTI83Gc6q621fMRJdYuGZsIL795LM9UG6Rhe3p5v38AMTv
         8hT09cOCDMLy+jWJd7EAMVgEMJN82VCVd8NM89OMEeaMULXAI15LuOME2+8c6dDrcnc7
         ipxuNxQXFwoh+/sa0AKy6fuIkshivYCaBHYHqOVXpEzyZ0c6loff6TG/sXb9YRRFlfQm
         erUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247118; x=1797851918;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
        b=L4HRZfqEDOfp4Ub/qoETTYfmhGKjQBTVF172nB2GCCISQHgijH2lrcv2SJ8THCa4Lj
         JKySUy9YUnWR7VE5x1U+rcWziKy7IjVKc/ZU1M1zg1iS4qPKcfyahPXWSX1taDMwla8X
         maIKrab/o6GAbpI1BYNY8XjrR+JVJmJCZfXC0V+h3oiltS448VywY11HAQgtFMD+IhC3
         HHVC+6Lh8Ld3A8VbWIavHHdYZNcPL/KkiF8jHX3oSEH9H4Sn0hDdjx4CbPEJqI0f6JjD
         gHDYFtKEZOewuNySyLJwNPnjnqSNvKud+WyzbvP2faEvbvmrHOkR34FaQIB+VTUNZ70W
         z1Bg==
X-Gm-Message-State: AB4q+uFhhXBHVi/2nCmFI9zrctasM7hD64OpHWRKSvEQIMNuDEAu5QlZ
	4HjL9mc/aqH0mmlKwym74+uvfKf8XFa3oiGHHd2BM7X78MoeM86OvXf4t4aUHZE/mHuD56yP+XP
	SNpCYUyOcNxfQ8cF4z32Yd4akNF5/m3eElS9yfYW95XW480eVBFkEiCZPdCBd6jzY89I=
X-Gm-Gg: AZFdTZdyjGljl/fnEbWHbarCFaRPmObLPwD2GRcNhBBksxMl6ISCgoV69fguvdjblDQ
	xGrQE/Olvbs5rgQu6etBdJuJahhAXO7gLXv9v0u7PSzIhidmz+pnoYo4uLp5MolZksHSOJ7wwI2
	TyucGFdgHZKISqzVX02TPcC8BY8H07A5qwaDG5L/0A+paNPuWyQIUrcD+6sZ6s5D+q8BopP5JpC
	0OcVwVIqwpcI7cTPH4scY8aJoSx9w+CU0Z/h7h30GDpXyZnfm5sjLoQxTOTU1eAJzDCkhYRlEI0
	HviUrR6AOIQIIK/R2JHGIk9nvPjR+kmaJgE1sO2JWkeBQhALnxptDdFjALMkRF2/3IMYxUV8DC3
	9XJiJIZ88e9vFTL+SyhPBro8/cr7go1yK+PfZqmy1ad8+1WbiEIXZ31kFjK46QuzR6Uo1beNAY8
	K8VY4+F1AG
X-Received: by 2002:a05:6102:5489:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db8e196b64mr3092559137.28.1797247118063;
        Mon, 14 Dec 2026 03:18:38 -0800 (PST)
X-Received: by 2002:a05:6102:5489:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db8e196b64mr3092537137.28.1797247117427;
        Mon, 14 Dec 2026 03:18:37 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:36 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        =?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?= <nfraprado@collabora.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Haipeng Lin <jimmie.lin@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler
Date: Mon, 14 Dec 2026 13:18:20 +0200
Message-ID: <179724681408.601956.8034846678791344366.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
References: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: p4nzp_4vEsVq44CWzPXuG-ToUQ8KDCUx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXxqIwV5OC0iHG
 s1vAhM7P7m4bjsSFz6rlkInkqje6OJMaPMr4guc2rgpkdXJlNIXduRq+oW4TIheWbqDN4K+h8r5
 tvtbdJcpLlz+A7tMUn67U/NqykyDaaCnHKFz67APrIZIzx3i4M/SFGSKY7HDJ3T0xkak4KHLcqN
 9kPieIvHG2KOAvSx5Z2GcqBIQTogYvaMWp+r5IvcEyLXTbmzm2MZ4gCypFt9gS0KjZ4FJ53TanK
 2flEirUkfzMoMe1/Srf/uJGmwkJ/Xjh2HeoHOkC1C7fsTQQbB2h9wQkViZWTNKAIcN+0p90qEDQ
 e4x8VA5/Q78PHhL2i6fFQpVcUELo3MzUqUVWlDtAlhfdzMhCinA2KPxWahYrRWrSTBKd4yyyGjc
 IwvbD3TBxm1TpgVV6rax3diGcSeIbNguSI1s+Mx6RPlLHd4GsjWtM7faVdeCnYNO/n+rZPJJaHn
 I7j/NMMYHNR5/jHs0EQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fd08f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=N0kxO0_B7cy9Ro93dEsA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: p4nzp_4vEsVq44CWzPXuG-ToUQ8KDCUx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX3zmiLBXMsmJ3
 5S8iDIUgtLaUQkhA4PqVowoI/jCOfE2HhO2U07GuzGk/F11HAEQLJFF3LXYg9/V3/7onzqXBov/
 fO91WN5oURqjRv6xHcgf1etT22bYaYs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044


On Tue, 08 Dec 2026 01:16:18 -0500, Haipeng Lin wrote:
> Each SPMI_SLV_x_y_EINT register holds four 8-bit slave status fields.
> The clearing mask and mtk_spmi_rcs_irq_eoi() use an 8-bit stride but
> mtk_spmi_handle_chained_irq() divides the first set bit's position by 7
> instead of 8.
> 
> Divide by 8 so the calculated SID matches the status field and each
> iteration clears the selected bit.
> 
> [...]

Applied, thanks!

[1/1] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler
      commit: db09bf5cd728ca1843dff5b9f336c8a4bc1225d5

Best regards,
-- 

Abel

