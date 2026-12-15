Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328052;
	b=z/EJK27bcAxZpvt8S8VU+4ZnETKetkJVDIhwHfaoLBrRbhj9m0+djjAmUwfX+gLD9nCE
	 Hfh3jcVw4ismup4grMBL+VySC/9SB1akACqezVfCEP/S+8Gs94/RLJCskfnWu+PhMGiR/
	 8zZ4Mhanx6DFzXuSGUkjzVg06qvb7l090QCS8o7+mac113+y3KNlpNyd9JVIlNBQST1A2
	 4wpolbbpSc8JwSA6+V0hruP4OnKks9YFsqg9codONcJkktHTWwlGnRvM/TiIRZ9pQWlI4
	 PoHaNHSsGOcwvzPKCXtgdQT2AZCOfmKrMvq5Gt4Cdgm3N2GQJSje/r7lUdP3IHqLUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=;
	b=jHW/oMENyrkAwbd6UBCBW4LFnFdX2XDC0YYFP4L6hcrqvGaKUGMotzpWPr/DDqnxtegS
	 RMf+ixLdYnPXAzN/SOyXrcwhbhVB7fjCus6OXFQGvDjcLlv9FlyVUIze4O9g0j7wNLotD
	 B/u1P5LlW7RCHPc5igXcAJ7C0FxOSogPPeLBWD+Nz6LEqecZfX7WoVD/Xk5omCsfZiV/Z
	 3CBNA96NWpF+h1Aw2gBjDtpio5VaO6VhlZPiy5NH/uZUTtdHGuNr6DiC7jdkVgpNbchvY
	 9XjX3HwcszcU5qoRSLoPG8U1FNh+xb3KV/GI9K5fW5uAKYsjYfgA1ZMAlLX36VZzsiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuR6yt3J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArSq5PDm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E45B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E45B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuR6yt3J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArSq5PDm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF95EYE2762996
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=; b=PuR6yt3JrwImCT9M
	ri/JxS0Gpl0ZoCLNs/TbSlYTOxCCwKETkLZOdR41s1N+Zd5c2iDVp0SKVF6UiJf9
	hTcP0/tTgbzWQx9PBJq1HSj03nlgCZVLjyYuWznKP6zUtNf+XL3M29AzO2fhYDk7
	6CDwOJN9KqbhEs0NUAOYquCZb3M9bdFqBucBoG8GnZn7mvbRTW1jhbQsXNKkFgpG
	G1M4uCfcnQUC4GJWbK2FXo9iBqAJsbybduyGnCx2JOHRDmG+S9MMl70rNpymv/qE
	Pz/8xybH5D5wYXlW6OLMpK7ofZdYW/O9NfyCMMtP4g7X5tvd/AHpN1QTwKsLeLdy
	C1CZLQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sakwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so1082901cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328050; x=1797932850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=;
        b=ArSq5PDmy3fMt2Q6KKRoCbi6dvE2uR+QYHas77AdI39Mk0ptlre4R4IhIgGFR9RtJ4
         FW3p0OLyrcAT4OnhDYLhpNIPgoGAy5nDbJibDnU/9aRNr6wVLLMYph3Tm5UqfhLy+nnz
         05IViUeKYUf/wm7P17rHu3Xghkt9V4/u4jN9udjyw8PFsgibdZg9j/PDbrEzDKERJwNu
         v4KPjUDRMiDHP+ncCiK3I6BLV7Opfy9atAE/0H03yRrOWio48lfLBcFQDiqq3hBy3Kpx
         27iOus0NH99BhWGmDls042biY2RlvremPa7tMgETjdTtMvD9+DVxQSH/5HeJt2aZN1z/
         J5PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328050; x=1797932850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTuoNQ/iMGdwG4s47NB3MHL7NnHOI4HEoKhWk35laUg=;
        b=NM19mxh1NvEplklt3A/+pfuIapcJ1RncaJxt4/h+Q3Fidv7biPmxTrwXzEDSqXyR7R
         RaxVgB3bDLitpzESXkGFFdyVVk0YUgJ+UPbfAAPYErj8YGENl0Qg93Kk/UfXJrHrE8Od
         /aaDfp7eNd4NBkrT97StF6H4CxfWAygxCUsTKPQUhQ/rzinjOtXWEojExZEJxR4rN6Q5
         sGo/YrstnpQVadpZ0LzMVJLnR2ZLuEOiLo2JrqzIZG8NQXzGdjc4b2B+doQsowOJxSlg
         cQIuI3YmQuhKu+x5KwJj1swPmCD4hLxrurZG9Jgt29hyeCus49A7WwY4RQN6I4EnwrA5
         t7xw==
X-Forwarded-Encrypted: i=1; AL+hErFXjynx9MPzy1jHVe/Y7xNsFdjCXb9rzhwRoJ6T+W0xPxgnK/8IGl/Uj9VdHAvHeSN4RfYjxZx+13QvDqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8neZq9JP5FegDRnmVVDCZEkYwZ/zdmQPIUJ4rlDJsHDiZc2SrY
	VsyUDw34DfT2y5vuHWj736/B8SmBQds+VHvFGm0Z1p8IYRPw24FsBGL66Osd6Kn69hBd2Rhr3Ub
	GkmTrw26k5za7iZrlbqyVadV3Fu5Jm7l0kQ9zzw7Muwlbcff30Bj3GZPHyAk4Yrss7R0=
X-Gm-Gg: AZFdTZcv5X7jxrlXqrNeSHqWwVFDOOEL3hfbdMICDDU1Fp0mecBa8Mn0nMo1D6uIS0V
	pFpqwGFT9c+ZiznNAoeOZW+VlPsaRiWj9z+pO6Ycy6CVKg9Rr0ImPNI+5ENbowfcoD9ShudICbr
	Ot2zG58230WqQWdBZEcgUVKgD1ALOY527IEFaGd5ipxAfmzX51ZrlpaDaCTCIsP1YtxI5qYSSwn
	+ojxqTQE7LtqgLlaRtM7ESRCSidpAB0OcxgLAsidH6jYSevPAVCEsxxjv45a+jtP0gLsAskGKQS
	GvO0m91fmJxmPfD9+KZs8zdpN3ue+/+1Z5/PiybvJ1mwJjw2zttoBRmBS4+Xw/cMCul84APYF+b
	QvJIBAzFza/55LK02hP2E69n/Z7u/TR1g6Ib0XPzKG6/9+9TilSihghCCsktkkBzs6mzGaBU=
X-Received: by 2002:ac8:7455:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-56030270043mr27550781cf.3.1797328049657;
        Tue, 15 Dec 2026 01:47:29 -0800 (PST)
X-Received: by 2002:ac8:7455:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-56030270043mr27550551cf.3.1797328049147;
        Tue, 15 Dec 2026 01:47:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm37600566b.69.2026.12.15.01.47.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:47:28 -0800 (PST)
Message-ID: <1af88e6b-61a8-4b23-9142-bd3f5dcbd7b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:47:26 +0100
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
Subject: Re: [PATCH v3] mailbox: Don't log an error for a missing mboxes entry
To: arapaille@atlr-engineering.com, Jassi Brar <jassisinghbrar@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>,
        Peng Fan <peng.fan@nxp.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-smsm-null-mbox-v3-1-90d88f24a64f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8bXMI8c5P2wN
 sbKm4Kt+VnIUW/KxIQvILCa8STN4yvhCC1nd9IUHEqQbTXYEAVA/SZ+wN+U2Ia1+IEYVJOxzbqV
 e6ho4zDeCJzWKGXA0eluNTAW8JrU9WI=
X-Proofpoint-GUID: ZOuhb9mBNvX2_ZzOqJT4HBGEZQODFK77
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b210cb2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Knk3v0qlAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Vg7sUNg_9i_C9elkFLoA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: ZOuhb9mBNvX2_ZzOqJT4HBGEZQODFK77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX55A+WHMfrH4Z
 gjqDGT0FmS53P9XE+J31exhHDc2E4l+OEkVvHNfO0vJsmZXC0PJNPWT7VlpYpKWvBWoan6rHP/A
 RwsOQ9RKdisREwuXwmSUxMDnGlAaPGZemE2qHxe2MwEBo+iGOZXJ1qrSRJWtkLvD5Zi9jrzm92R
 jo0u4k2ViSGwwEt/R4tBI9Dk3BghsKE+2iIxTxsQdM7J2xWcewZPPtcFxNBZtcjtB+vrcGuB42U
 4vft2fyzM+0G+Vr8QZn4HCX4u2ap0dCy3f976hHTOEFETNObYJ7t0pEBAeeUNeSA3GD+Osi5e3J
 b00kj9vX7INnPUMSidpcnrDKJmkIhEPQWpJJmvZrcXLRjObdYOWalN8jyWrHeb1urP12idLyc90
 fq4LI5E6GWDLl/isoE58d/0cqiyYStZWhLVp4FBsEmsDR+3hefEUF1Qr6scbFgHtBQvw6UOVRFp
 AE8CMEKc7Xe4MNiGoWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/14/26 9:18 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> Since commit 8da4988b6e64 ("mailbox: Use dev_err when there is error"),
> a missing 'mboxes' entry is logged as an error, although qcom_smsm,
> qcom_smp2p, qcom_smd and mtk_crtc expect it and fall back. On msm8974
> every boot prints, twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Log -ENOENT at debug level again. Other parse errors stay errors.
> 
> Fixes: 8da4988b6e64 ("mailbox: Use dev_err when there is error")
> Suggested-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
