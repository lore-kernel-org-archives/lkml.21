Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261150;
	b=2V4avdlFjf2KWjvX1LtJHwRzRE3+h7P2RIe1FKZfCHpDuuUyEPM2O0USeuVeC9l8Y7U1
	 ZgiYpCS6EhGE+jXG7JwqCmZ79Cm4BHFb3XyIdM4ZC94VX1SCfFkIJPRize1rdKvAU2A2H
	 uMxj4YsYiBmEWe3S8dC7rcoV7cBR8n8BZW1zzRakuAr6SmwrwB9PJTC07bz93wj238qIM
	 /fFnL4UcEhUR0H1tQsxdc7n2+iuWLS5igyPwhNnjwjD1cAw5XY7mUJ8UvxMA7kQo79hHv
	 +7LA0EMOvXuVOIEXWSh7tXjWvR6ef2CqDo6OyZXaPKZ4PFzcbMw+KxZmAdsPRdvbEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
	b=XB+XANHYEetYkDbnJcY8WC6NYp4wX4Ys1Bij3OYIB46xnIAy3V7uTV42+CvK2SJxmHgJ
	 HfCc11veJnFQfiZAl5UOGRaS7gseqsHvOuEScdy5Z/okXAy4UqDmcQH14mxZZ0l7ttFir
	 mgduXWrVbmNrC338PvvLAFtVfOn0TUaNW0U8EC3SOcvtaRhrAAbHsc+AterYqbMXhJyJv
	 u6OLCrTv3k9LWU5p6mMexF3iEsHrlDC9DhI7IT25+Kca9G2ZT9WW9PxV0S2JqI/XcWVR0
	 XlW9Q8K1H3824Tw9tDaN/B8LNV0lP9AiMy4mvK9bBCVSOcr9rXD1HSk5fQL3YugZBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2aWqwKU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H90vWSJ5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FB7606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2aWqwKU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H90vWSJ5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqwv2324219
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=; b=h2aWqwKUM2G2rvgT
	+SdgR4fmEyFwsJUQEFpxgVayJw2x4HeRVjmlg3A1E0zyi6u5hmxJobmmE/kLjMHe
	QSCgtSJw/eN2Z2YPxVt8EifqLaCmDFnT9inVyn9enMUM2tGogkNgvxpuEvbFw8Xr
	Y0Mxt3PRIt3EUp41YewVdYewdNU48pk4SLG7Kh17A/EPiHkYsAt1ZXycimcNvFOD
	/F3GXutQw6+D9E21I9u9t9VBVWGAkhFDvxTys5UhZ88ufTPMPWZNYgDntc2pewTQ
	QdUyY+dX5zNEN8Uy733OWWrtDikMXbrtZqWFYAVhPSpmSmRGxgvGjnxT667iBWk2
	0F68bA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1k1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:12:28 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b036d5778so15767285a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261148; x=1797865948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
        b=H90vWSJ5N3bM57ZGz3VsKWYs3G9gq6F2Jrg3hIOpu3WSnADTpHkFUrZt0srBWwIN7v
         zzwocLX2uBEN0dXXE5naB8R1Nk7uD8k32wd9N4YD07g5kvdOvSwJYPLMqr8iWuByYG+A
         XXVfpbxJ09He/ZJZrnGhwWMLQsN8/TdMHgqiXL1snAT2b1L/EVt7a6k1HuvG6ic5ccMK
         wuEymhHwFZFWYJiQM7ZDx+kYVKxqY3+pCNdAngd2yqrqpP38WaiWDka7NqicohXkxok+
         AxzQFqrkVJHOuzpUqSVkDhc88Fi3psojBRpWXHr+eW6xrq+LJkYr0T+qHOvrBxesDqZ2
         U8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261148; x=1797865948;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
        b=LWHoA8sEcs36q5VYwsbo3DwK7EacGLuURjv9ODRbGCPIIyoWdusLQPfByJw5C6tbXc
         qjHTzYz73R2zbX7DkywnuqugFusBCulu31GU7n42GVWMmZWr/Y5rX1AB1imes4XUmk8e
         JnW2CHYhokqxa9kGXTKQWvKIKsAteAVn0WMXJUOqmO7dPuI9gEJp6G2FdB4sJ0KmTrez
         76ta4amfy++d4I3HL1RaFmpn3DxXJF9fl6ViBB62OLHlP2ymGzq9mNHJdkEoVAWphlB9
         rPjJre213tl16+HadDhkEinscqgYO8bIHoayzLr4cP0WUjsdki2MtdA6JN/RZoVHqaOL
         Lzkw==
X-Forwarded-Encrypted: i=1; AL+hErHKzYjcKa5UtyugUB/OozfCyCXoRI0sAY1BAnlQfTTM321pIJ/G47uiblIvVX9ADwteW9au8nYjSFVoHS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1yxLJcHxQLaMR0J3yDFYB921V8Cy0Yj1Fymq9wCWfNX6uuK7A
	qSdQmhGk73DcwCsqhjAYiowRGC21hoyC4cXhwW0QD1hBfY8bHxnSNrNycVJ/AbiEU9VN388Fdsp
	qThU+YWRCS5V6xgcQlBCxToaV3bryEIfiMdfs0qGQTqJ6MNM44ubb0TY+HqIZcQxg48I=
X-Gm-Gg: AZFdTZeMRzpVmuwxxN/2/Ut2wV+cCVm8qGhjJIRz3shwn8s/Wh1LML6hNAIPY/s8IFs
	XOaAYZXlTYUjwDofcJq330pjkF8hy2S+65F9/TzWxYLrR8GcPluo74xgMbb4xAfk3yB+sMDaVHL
	uPIzsu/PiqDqHazm42p3M+ma3v1llC/Fh+CECql8fStNnuJ6Y/g+mVw4uukbj50KzwydcMAwKNg
	MVfFkjuD1TzYbGEj8xVe6617N/6FE+fdGRVkWbUrPVqJkhKTYxjSQknqd0afqBhpHUWSfyufMX5
	eW3n9hM9UOAQTAVfd7K0oEcW5M9cqGjBq+USq4nomxm2T5sj3KonCslqakewcIvREYdjMj8XxE8
	qPM5YCn8NPSMQI9VwOeJkxgtfCgnUI6qWKTTkKia/rRV7ZMJARrLIRzqak+6zPsD+5XB7+l4=
X-Received: by 2002:a05:620a:538a:20b0:949:436e:45f1 with SMTP id af79cd13be357-94af840e730mr1334684385a.0.1797261147643;
        Mon, 14 Dec 2026 07:12:27 -0800 (PST)
X-Received: by 2002:a05:620a:538a:20b0:949:436e:45f1 with SMTP id af79cd13be357-94af840e730mr1334681285a.0.1797261147154;
        Mon, 14 Dec 2026 07:12:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm2304249a12.31.2026.12.14.07.12.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:12:25 -0800 (PST)
Message-ID: <baad6ebb-6bc1-4d15-809d-680ddde9ce93@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:12:22 +0100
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
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Suyuan Wang <shyckless@gmail.com>, ulfh@kernel.org,
        adrian.hunter@intel.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261127163447.238-1-shyckless@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: W_gwnTKM-VYGNK1DGc__ah8sJEBq47jm
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b20075c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=SK9qz8axB9l6T8HXXM4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: W_gwnTKM-VYGNK1DGc__ah8sJEBq47jm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX3i35pxGJF5lY
 RNP40K8SjJ2zzTVlLsONWtqa0jPDhOIgdkfwlFoaqrZN9shg/lyXnT/6kCZPHGK5EUJ62Xo7QNk
 4fgC2uDXwUsImb5eKhHjJ9VohQceDciysZkItGupGicZyjQaAbV4fFXOUzqHeNL8fONDox84UmZ
 KyYrv856yzkl21+ujNE3PeyxjgyaPyyUrW4qpHJxpLVb6YEzTQQW1tSJVWfXXvgT3rRng/xZOiX
 dC8eiDt0DMWKiIpXfDoJ5qbbZjX7q/BK4ok2rfjxuPyoiR2wGzctm9hJxKBeArB4UTqG3Ie9DAI
 3kOermkImJIkN+RZI5xPOCTa444MUqmRMX5y58yRx55qpKhgFRxYu4JPV2KB500OzTb3nRIN2hF
 e+KO1UaUfusyW/MvxAA5Kj5zlKbXmv2kYXjgRGbzN/7Jm5XKyI+BEcN9/PGwFzukNDciEfXwAYp
 NxyR7RZdJGij3FlKFeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX1/M1FjlFh/bR
 eK7pi7g451HW+H0KAj3QY6i5y9BAZSbqoRccVs5zriKnaHrOHOOvRBtzl2Ggh3bYunHZudTZHVQ
 0hvAYmvM093R+aTvjvl03Rue0qECvX4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On 11/27/26 5:34 PM, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
> 
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
> 
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Sashiko has a number of concerns

Konrad
