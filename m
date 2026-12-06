Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556023;
	b=arOpqeGBuh7koUot3lWk0h+Ooqrbnh5lvUMVWvOcIlaKwjWIbyxVkVfDEKfpTHQesmP0
	 1g5zvh34YmIy8ATs5Hq6gry1Hl/5qsGFB0Y59+Fj/xOZggxWJOeP4f3ifkDU6dTw3GIzV
	 xgsi9mtjKuaFm/pgbTHZPC3Gz6syJE7G1AyOSWo2Ig6TdN2OUKAo8MY3W4mR54B6aPh1g
	 Z/CvWe+61TJVFbacoD/A3reelOPFGu+KNFJ4waSKLO6OOFv+0r7BMQ6fO0PgnCHmbzGgM
	 +/VgcZkcyBapeGuAPAiPX1IsqnH8qYHNIaFQ9sbuqBPL0eGBfOV4OZG9EXdM56CkL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
	b=HVDxizJQfY3KfbAFelqHr641Dt71KfN2rwSx/ky3El8tmnaXDaQWJUwFWXwZzMIWX4Wy
	 yGcgCKL5OxVJP9C1rphFXFqc4N7U/w9YwIr0a4luFW1r14sQwsRlkdJHdkraFJqwR4leh
	 Dv/uBkW7F6cDNzF4fwAbRpzm7FgnqwfHHPDU6hiT5Mdk2ohMYH1tFDsRfCdNvZRCAyb0C
	 rpuWCtRm7c2zHrTRAunO/bOdcN1dRO6Q/GIA1Ecr9W1fuSDmzWfd0wpPzZtHb4RnF5Gvo
	 DF/Au0DPYzPyG1VQxMjnwBVqpjvfxtYwAa99twk33bgTRtlPG7caxeleElexk47KYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ldqb4IEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRNwgF48;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E46606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E46606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ldqb4IEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRNwgF48
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALBSL346686
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:20:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EhAuZzvOVoZsbbh1m97So67e
	a0aTIforzjOXW2CN4zU=; b=Ldqb4IEaJcHZoZUifKlOFBoXr+utpCuzdJ1C2Yq8
	8+yS9p5EOwHUVP0pgVKwtHeO7EwRfT30sLuG0L04tl/OCPN0DWcHzsVX4js5E+6N
	RguD7+BYO3xkZW26Ulx+tu+tvNRKaPWrkxFAKOU53zP5/Ipu6N82Tqby9XqW3KCh
	pTid1TcnnGm2UiLjdPHuf9TqKXptSP2iRET8LnLV8qn6QawvUs//inVa/S3Iiabd
	B33HpqZYlSQxkyW5dk4e+b4vtTx4NqXm5pEgIvKI5x4mKQhnufcF1QFFJs4+5iUk
	+EcJ9Pv+HxtczS1VAFhNF84o6jbsD1B+7zm6iILpcVgDWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3drt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:20:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so412169885a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556021; x=1797160821; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
        b=CRNwgF48Rj/R1mc5n1RHMfDaIpSS/TzzTdJpiT9LusJRyWNmumYdf9gjdw+B6q1eIT
         5EISNwSQw6Ry4vf7SzuK+KZunUDdI1uCfWngkh7N6kD9ok//EDIiCXVBSYUNM2iSm4tG
         GpfJOTZ6fWzwD5b/v+O+9xVQIIZObHldFY7yltgu1pQptX/3zVG7L6Pg2moDi8q7NlmE
         MyBhsCn8NcJNU03KpWj+GQDk9ZxhuBoACsXOUHgJxxdcapwmH5AGhzIRfzMK0F2Kvrx0
         LIz+VEs598u6Hgm+vaFtKDe8iVVrGBkw8tRGmttJIZ3ufbCDyJ0eE/m1oQGnJwzPpcd0
         qcYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556021; x=1797160821;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
        b=I/pkcL8C5f8fg2jAvCQQ/BXS09iJ7CuYIkwdCcBFXQz/e4qwnGUfWf6JJZ9jeNmdx3
         Hne1tmoj2QZCYiXRdwz+e7Hq9KulIT1aWQdaiLEvBL3QXCzHPdnliaO4/QmfOUUEaeIk
         HytN1cRlEDKDGmZWeBssU6GIXbfBMK89s6g/na/LOVJfnuF+WEqFRJIObWUYbAwegHXO
         ugrppKhL4BrU4otIhdrRcdHyLAyYyb+ihhnbiijzFX8NqzM0acCMxqSJ/vy5aDzQAlkn
         8eMV/YpY63wVOtlpscapTrBLP3dlpWxuIsmD+19O5bnPg4dnmEdkdDEafE39zdX9zBYg
         WHmA==
X-Forwarded-Encrypted: i=1; AL+hErEiiuUR8vdwvdZOkJm2usF98xESOxH6/9ZbBSFaL5WFvEtKhUgcJ0+YHH9lKNw2ftw3vK7tfCtsuZC4ROU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H5uojepi5VwNzFpzWNGu7jpXMsmLEIF3nuR2eaUXpoItJwuKO
	Qoab2bjgdNJIL5PUr5pf+Cb5EvqNa3YI6g0v2Oy4sggfhuDlauQWTUs8obcZ6puJ43cD/lsv4Sq
	SKfKJ5Gnq1EbbNR0Naz4LZmqLnHl1gz5RebjNcyBv7O1vAeOhNKCHgWWxx55XHp0+qVc=
X-Gm-Gg: AZFdTZcPmJcYsTcdngwT7amfzZHI9loVb05AVf7BOu5VKnluzmU7cCr7dnzegM+LCH8
	0F0pTJWfmkhSXcHt7PyWVSZefX1avq2XdnIP5kLpypUeG+n8OdafyG7LMpNs/sh/8uNP2bf1mA/
	sfOrCaqzioDXzTpRMVRD1pI1y/z7nG4AXQvcsZ4fFIqijSJNPpQeKdkEsIUYLS15wcNG02I/gM8
	b88Q4Pyq3FnhMqjL6N36hN6SSwgLw47NsN+LMSD9PCI0pQ1OUxqKIquhXyi56yD1J/x3hJS2ZHp
	6qYcCICvIG7vU7rHl1sOqknUrAoBCdc8MXLl+Ysfoi1UHT714U1xKTP6kKOoD0OJbo2qa4egCA6
	K/E3BZLpyZZzJ0Pxj8kQmwReNpKeGwFaGbWmXXtNX9xWJ/TYXjl87417XC3tOa3wAC5SzBS9mSc
	ItRbrKnmy+UwvsjMgBT0T9PltxUfB5tEBcABEJJkgaQ9FbBxdXXZN/PeWMxqIX
X-Received: by 2002:a05:620a:444f:b0:949:6b0d:7309 with SMTP id af79cd13be357-94a82e1b1c9mr1107035785a.75.1796556021525;
        Sun, 06 Dec 2026 03:20:21 -0800 (PST)
X-Received: by 2002:a05:620a:444f:b0:949:6b0d:7309 with SMTP id af79cd13be357-94a82e1b1c9mr1107033585a.75.1796556021091;
        Sun, 06 Dec 2026 03:20:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c398f76e2csm526432e87.55.2026.12.06.03.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:18 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] drm/msm: drop the CTM modeset hack from
 msm_atomic_check()
Message-ID: <k4vsxzxia26d3qm47t4wculy5paeozx6hvno4pucxfsun7qqsz@avrjtidk4ppx>
References: <20261101095754.33840-1-beat@softbase.tech>
 <20261101122943.8155-1-beat@softbase.tech>
 <20261101122943.8155-3-beat@softbase.tech>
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
In-Reply-To: <20261101122943.8155-3-beat@softbase.tech>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX7SmRGeivr1lE
 JxlQM5J222QVISBw4wLulq4X5GcT+CdPkwd4YTor0UDqKdzPa8pv4vfcmXjDlT6Til0SsQ88Snf
 aXER4JEk1Ps2AaZzSSEXokYFbntjCns=
X-Proofpoint-ORIG-GUID: s-5i6q2hlfAzy7PDd8yS3NxkwxL4fAVf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX3oH3txNOZhNW
 nzLgU7QKg5XvFMWEFP6kPygok/CL4JcSAZS4rUT05KY3GmydQEl/m69VtpNTgNEwp7cGuqZ1C0/
 4QHAAhrTySXgn5HYsCJ7/kD2N6nlpJbjihPBwXBj8J0gP8UM9hApyP7yLtt8n+OWLLeQvEn0uK9
 E5CCyvZ2fKpSuol7LNxwD521aIfQ8bE1UDtjcQyJVi3FPEzZK13wxZtYIql3Lu/qidOjhq1d2a7
 elIt/EG1KXTg2Xb7hOI0ZA7oR2vYnJm02wXa+3JNSYEkdy3tQPEUjdmWB0sjt1moEAKG59nakYt
 LjZng9I5dvLFFF9AXUtj/dwv+7Kmsg7JzdFOkBmoMqffR7j80ZYCnLtQOF/X+h6znh0zKJgmvcY
 hZ3xGyhuyzE8vX9pUOi3glJmuSsb0vfErtl0Pidyt+xoT3NxUQrQAu4xALKjMNfECIIVZLhLhpY
 aZOvIhSCSYHmnFHxG5w==
X-Proofpoint-GUID: s-5i6q2hlfAzy7PDd8yS3NxkwxL4fAVf
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1544f6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=J3dXz60RvATZ9Ja-4_YA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Sun, Nov 01, 2026 at 01:26:58PM +0100, Beat M. Liechti wrote:
> msm_atomic_check() forces a modeset, and sets allow_modeset on behalf
> of userspace, whenever the CTM property of a CRTC is set or cleared.
> This was added so that DPU could reserve DSPP blocks for the CTM.
> 
> DPU is the only msm display driver that exposes color management, and
> dpu_crtc_check_mode_changed() now requires a modeset whenever the DSPP
> requirement changes, for both CTM and GAMMA_LUT. The generic check is
> therefore redundant. It also forces needless modesets when the CTM is
> toggled while a GAMMA_LUT keeps the DSPPs reserved, and it overrides
> the userspace decision about modesets.
> 
> Remove it, as the FIXME suggested. Commits that toggle the CTM without
> DRM_MODE_ATOMIC_ALLOW_MODESET now fail with -EINVAL instead of
> silently becoming a modeset.
> 
> Assisted-by: LLM
> Signed-off-by: Beat M. Liechti <beat@softbase.tech>
> ---
>  drivers/gpu/drm/msm/msm_atomic.c | 17 +----------------
>  1 file changed, 1 insertion(+), 16 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
