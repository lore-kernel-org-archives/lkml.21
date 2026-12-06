Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555710;
	b=sxl5GgWxCq1RCK1BWP4geAbjrEXYfHqcG/2PeXuwtO4hBcHCU1TWnUb7zkXnRN8vG5DR
	 zBV4ySf+Lt8M0C6celL0J2zuPAVJlpp2mRZSHeKp4naY79gbITD9sf7UOKhUdFoELCgu1
	 wX7dIAJacelPpOR5Ml1J0m2Nbtyf78+h/sBmd8BC+Amj7z2NVrMVYftNozgwGogg2/yJM
	 J3wfeua/z/SxjZ/HQpf4Uzc7fzuftyj64JTPKcYylTuBi9M9TDiC1KdJcs2Rtlumqfta4
	 flieu6XLPoevkCnf/djaAfaqPdt6LlE/8hwEmtVk7DeE6+ahlUvaBjanyMDeRcDsHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
	b=c2LNtwm8Y/NJ/KwGvqjSQFJkgIXVJYcGYpdn3TJWv4PifWrOwr0HmnvOMRND0mCT/J+j
	 7zn0OdOGIni1A61825hQ1bPGYZF187VngIURnGBkuK6iYA8iiwGlMMxbFyrAyQx0DLdzE
	 7B4xoTu++xY6v5FiiLF/q1qgqJPVNCvgE825MB69JhyVIC41elg0wrgB0sKieBnJ/ymWH
	 khsdBkcQJLXZ3Yn3RL9n6ypRAHY4N0LD9WEWsuhOLHZOw5h4Wg1XxPHU+3xuuUFtRs1lk
	 Kv/47STYZUeNr7dBOEuHgcUwymSyiE/cw5wZigt/PlT0bSKu9JKjjC44jEO2yETUlfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie4qhaV5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7645F606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7645F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie4qhaV5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL0wT346490
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tDgXQckK5CdA8xB34mlbaC++
	mEsKoiCxfMozDde7Wa0=; b=Bi0xgMv3C1qXY69R06yPdG+92oqrW64Z5ACOH3Nc
	f3Nq7bZ3UUgvzP4KYt/6/Qia30PnzYuU8Tk59RDY4+mAJfeKUlvz8nM613biNaOT
	tUPcDsR8Ipjgjf1w6GLhZqbf7mmYRimFOn9zwY+ncbzMM63Ry9YIoXyRgcZ3OZox
	VBxBRMaqP3ZYTYVETRKQPQ1PYSJy7t3Mw3s55r4o0CZOZ9rNdG5bKkfvhByxvYW1
	id+kN1vjwRwJi77RNpRmj3mc+4wtmDxipT8t4Yt9j+EJsreqN6j+wyqVjbZA8wDF
	X+BzGZ9RBiX+YMvBsJFIOQkNCnkovh490HhwtQzgzJb0UQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3ddx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:15:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a75bc3ba8so385342485a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796555709; x=1797160509; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
        b=Ie4qhaV5UWbgQHPWiCV/Oo6QzVUuvU7nCat0ssZyPzEv7AoIGtNMZEZzNG55FpLxeD
         ha3bv8BGhV25LLNou4qq/DPR01mCbMXuYdpJ9m57jyb2ANcgAIKy0VCK/aLSekJAgc5k
         zMYjXDVX3AWY3MlbcbfVLWNBpdIo0QcoS6Y1M+kguzOx9PE7kMsO8ZDS0ui6BjlHAlS5
         KiFtiebr7DL+5x4fGdfRsjKeHaJ41vW/447Q4aczSCam5XF3oj+JIn0NYMUHEnrJnigg
         sx0tP4za9JVxZI7kJgu50u1texpW5VMy+54l9qQXUeccXjxwk+f1Y3TNh0mde6hCwulm
         A99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555709; x=1797160509;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
        b=XUn6sGhu1c7a4pNnn8FVZ9152hu+aFOfyXx4YoLK7ersku6ojUuWbpDihHVP0xwKh/
         k4iUsvtEC2TJXvnBfmesewv4haizSllUTu3BupM6eyTlUmW+SCjMhfDpbT9FgMPiHhN9
         yr0LJ0pnIyCZ2366dy76b1bbolUDrcBKBFvwjHscWmDdMc+zQKLNcqaerA0t4fHqRO5B
         TKUhyerGIG+dl/Bb6VV83dGAyKWmUHfbIaEorKNa2CoBoWH6pBtGcnv/UOTzCmTRJKMr
         DseYq5wBeZ6IuNTI2Vzc0qGEofxBMJx4KGh3zVjNoIl90f/2X8aQRevMitSA76gbS1AL
         xdIA==
X-Forwarded-Encrypted: i=1; AL+hErE8pznNF29oVpskZJ0hMHj+DZ4Aa7RPjxy/wvZBHXQoiiaxx/sgHtZO0GGGWLnN23z7NvXjKvkFzufYTUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+66K8mQjrY9h7nbpxui/sICPmrojpnOENMYzqwlUwsxlef/NXw
	Qq5SdlxX2qksw+nhOrf0T2MwDl719uwYokU/7ecYh0pJtqiktoCUBjwaEAkgMapUwgA6DmjLH2+
	SA1bQwwh6uClHZLUjgjr+30stXid+4YWL2mHPkn+ZcciiiyN5qPgi0P3eUyvrYkn7h5g=
X-Gm-Gg: AZFdTZdCpa9I3N6TFuj90b9QDQeNgPcCPv3I0mIpwGVv/cnJNPeDpC3BKeRPNrPaI1T
	JJ0PpiVEBTM53pfFSjCTboem38Fwnbwuv7S/49My+2CPvXSkslJh9UAmvzNo+nm5Fgz5Lzj/P+E
	pwaw5GdBM1r64rAoJkNWjbwngi3w94MCBb6rmnBSmW+gR2yr7Aj16fqtmvpHkqgGqN8UiTARrrm
	OQbNpA0/XES0pAmnBfbA5NEFyzASwv6ANqB/t0/HDImhOuwIFM75zKY2WMVQeVqlMSzF6SUzs95
	0BseSwF+4RvxBXyJflAw6YtD6c2+q4R8CIhcHKsLqofCXHLYtDpRLe6+Uxy5gYU/taWZ37UNbNj
	szX53YSq81lRHbXP/jsBYsddUxTOJmwQyXvduJvWcNahT6YS3x98AJceP0hOl9UPf5qPk0uE143
	FbFp6kcWq2HZhqRni28t4l3dtkUGNlh7KT/O4V06IEBd42dupUiwh3lrBfCw4u
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1152336985a.59.1796555708756;
        Sun, 06 Dec 2026 03:15:08 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1152332185a.59.1796555708285;
        Sun, 06 Dec 2026 03:15:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ffb49sm26664891fa.40.2026.12.06.03.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:15:06 -0800 (PST)
Date: Sun, 6 Dec 2026 13:15:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/6] drm/msm/dpu: Add SM7250 support
Message-ID: <qjrzuqxusohakyeadebrwhwnx5ioucfrjollebutwpeqzbdgwu@fckmrcog4gfk>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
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
In-Reply-To: <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX8W09vLIs+hj3
 ZnvDp5mvKJW0p0X05yicyQdK1Wp5xFtKmJ55EZYaKEWvU5AhThySRA8pftgrWhrY7h+KIEMNKMp
 e6H+EDgK4Zeb6oK3y9zyuwZ+cIV7qZM=
X-Proofpoint-ORIG-GUID: YuGhuy5jli2xzS55J0htjHpVxpXlqUd4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXwgOFxAnq4X+U
 5Xz3Fkdrc11syx67tFi4nf6AIyJ7jQt3+5+m8o/NDCa0tKfsdU/XRdj1R0Lydwi7MnW8mp/2RBj
 ujf1aq0hlWdiTwEa5qIlmEvBvKEOFr2/IDAO9G0tCICXeKWahAgn102YQvQkyaBAwti6b/OZ3ft
 5jwIWjHPAx5N5b0NzyaiWanrSH45W5BRjxwh8M9k9dGCrnMLs8ibLgCyS5Oi8fwMau+VDG6ANvi
 PT33QW6D06kqQMtm8HcVER8ZoVuXb0RoLgCSqQ7SMZQUBHZT4QWlXDBdI8ethxSmJeUPrdHuTxo
 s4FZXAnbaBP3B4nQIBORT52oD9PiHs74QTJLhIUYb23mEz0dTfUpQRQuAJKL7nyo/gajnnJmhUk
 eWx1b8e0nP2Mdt9xrxwXsY2G+znOBR0IaDS44e+w/F9TJSaxkYJ5SRocLH/Z9MCZTvS+JH64oul
 904YBDUCmA/woMowaOA==
X-Proofpoint-GUID: YuGhuy5jli2xzS55J0htjHpVxpXlqUd4
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1543bd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Jal6vLO4qNuLzgKlUnIA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Fri, Nov 13, 2026 at 11:26:38AM +0530, Ishu Brar wrote:
> Add definitions for the display hardware (DPU 6.1) used on the Qualcomm
> SM7250 platform. The values come from the downstream lito devicetree.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h | 309 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 312 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
