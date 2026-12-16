Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426902;
	b=VC1gKohjJUN9n3zOeymW59ueqfKAoZdppO645cvmgA7OuqFb7xLgeR4QR0kj1si5kZvD
	 EFOcfgnR0qJLw8BDnJSQ6uUtQICqcVd7DPNtqw7/VOkO6Oas96KOY5EuoDH4vxTmRnGtx
	 h7l0mMAyXFWIMaHGU59ghtoYe2tQtoS3DchK/ZErpjKOimw601YMQy7Za2nJboz1gb3Zj
	 rclQvIUlVKFAM/Qr4LcamToQU7d8ykLF0mGIY/ayAAfBHtykyzXNoqHvP4RuP5t2QTz1Z
	 7u+0BpKFo7ktO76LXhvPo/cUrme9xoRP/7lymTzRIFNlVehConnSgcTzgyu6l0ULS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
	b=lBG54Qdjd4PIz6u7PpE93JtX3Wz57Dnv4I23x/2r76GF2W3LDJCwuRp/elsoq5KuVMAn
	 h0MZi9qWj4X/u9vwu1V+q/VcL8ilyrwOgQ84uuJT1Rti+aj5HJqSo84KeFbNmEno7MeLr
	 F++eAN0GrMTniBelAaqN7h9gozwzDvlErpa9v+j/POocWU1ke5zNdHcGCgJSGxyr/EfSX
	 LEBGa32VuNYcd3qDQ2ucSWlZcltqhSQgtTAIXu6aDNHVjVKcZVkFSWd3YXBHaexibnvRT
	 ZI+Fz+YYFIVRn/Mn/y3C4P6ASbAa155yfUDHZdw5tEB7wg00nuesGM2AMOEqUx4ZRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o1/JF6LG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzDjPjhS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1178606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1178606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1/JF6LG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzDjPjhS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb743102314
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=; b=o1/JF6LGW+pYWWa8
	i35597uBWmiXzZvirFaO08YVilHINGDGp+6zuJrO95xzOYku5xpLYtVHrSTqMi5A
	Mv1CaE0S8+Ha9TwSS4DnocPtYVklAsmQERVesLHwCVNdeKRaEjnT63CANeaqyz9O
	KeWaSYPEqTVTSTqjU/S6DF4xKhr6kMT5DCFbkvJHeM2CPGsjJBLon4/nJHatOlC8
	qKjGoby0TQ8/gVxU6DEgnpKCOwyhEyM/TpMxpzoX658jE4brsuQFY9vmYYpP0XYi
	U4cXL+vA/alTe+7GRIYk+C7GbC2zVsDTk6DnhF+6MuNfI2uiapJ3aVvuwWJ01o8c
	ODrxvw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrgtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:01 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc0ae52207so36032137.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426899; x=1798031699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
        b=EzDjPjhSoHGiPycwWgWis9OFfJXvGE0ZupYDq6C0uTkfQoirczo+2ejqbk0BLwYJ4j
         Mbhdi45Yt6czL/3VJpoCE9g8UPvloF6AeEIDFyOIgepmDqC+a7JnwNY0oOW1bOsSiE2m
         TN1YTsRVw8MuxJ+ZxDEDp/zm5NKQY5evOUSnuwm7JNQ2vr1XlBNLwp5KkCPtcj1FurCx
         wLMZ0DeaOEdoCztTggbeLY0uPZCKBm8pyp03O8BxCux3In5wa2qxjxIt/fpJy8o3e/Xu
         u4l17RHlYbpb9O+GxF0sghhtWCtCKcSlJFe/+PvroLffCQy5eKukyGG+ItiuPYKphkOt
         M19g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426899; x=1798031699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
        b=Sftu9x584YAyVntR4z7kSpv397w2hvY90j/L4ear2sFLyBZiUk1X8SxlaXWhvYrMfL
         lymV9eGwbMJwnmZWAXY8UwNyqJQp5NN7FFjNoocf7VBSuNserqrRmS8IHVijrDXowc7Y
         kA+Ly7qYI4GgRIdeOqQSQtQLXcDTuiCJsLbn1nMoGy7Lphqhv2y2pY7Y8X9jDHDMeJPZ
         zmx16WuA717iAU9eGWQvflkzS18l5pX4uQkvaerTRpF/MSLPZmayD64NCos9GK6U1Sus
         +/bODv36TYlOUWIvTIfa1Tkypw7QNrn63Vg86YoVIrqLqczGpNkMWyRyQrXLgmS8T6Kh
         7CWg==
X-Forwarded-Encrypted: i=1; AL+hErGGW3T0bMYN8iuTd/0/wnnK6US8V2aZoXupyvvaRapcu3zRRln9FRyOz24OSeTh1710rT/IUFAjcgEjX00=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Juuy6Kzr5POgoOELVDMwmuKPmcv+cj3mPRpEw00hb7nfrQML
	X8yuaznH0CT9mqmAN+KY7RSroVoiMzcEibBnB9MuPfBJEyxR5OOoi0FOu1RJB6id5d3k95B3kkm
	70ATfrFBReRNqp45EQ1G7z377v+3T8TmzwEI3CK0P6Q2C5DwoLfYOf1S6F1aarjxJmZ0=
X-Gm-Gg: AZFdTZdhoC4LkSgXlT+fzCf5bzL3J9Z6DPE35BartM9eKaxcOFV/BITO35Om2jpWd0/
	DAIUBHY+0jpRv6J/USNyAL5yvjCNf57lMm+d9yzgSD5m667xzq8DljgQH/931X04ZFnkoSc+ZT2
	zDwZ8TIi43AtFMF7VwXFLXzg7Au2rX8TRju7XBW291NAJ0BEjVUNY7hn9xfhMI1LjFlIOHEYUmx
	ky6AVAdFE7L7cOf3uGaPFdCMgiCsJfvLfeRzFMrZn2asLqAP+BewcQbYL7hK4hEJm08Nc80w3kk
	OKvUR54yHaNNjxDNhrqj4G7r+EVgUTtrT0rVuyutr+EcK0KoDEo6Oht5yqKhdWHP6QgJkjlPMPV
	nkUjWxf0i5JHiebQ5If05BpLW3fa6rDoNYPRNH9D78oemMlMvyfBLpCXLt5uUiz+rfTgwr6Ceha
	ORJCvemA==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1552584e0c.5.1797426899142;
        Wed, 16 Dec 2026 05:14:59 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1552561e0c.5.1797426898680;
        Wed, 16 Dec 2026 05:14:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm79560966b.12.2026.12.16.05.14.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:14:57 -0800 (PST)
Message-ID: <40f123e7-3138-4841-9796-fb22ab7c728a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:14:53 +0100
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
Subject: Re: [PATCH v3 01/11] drm/msm/dp: configure voltage swing and
 pre-emphasis for all active lanes
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228ed5 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=AF7cJIjlEkqePo4KPkoA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-GUID: oo3mbRoaDJxl5sc5J6VwPQ3O_Pmrv5wj
X-Proofpoint-ORIG-GUID: oo3mbRoaDJxl5sc5J6VwPQ3O_Pmrv5wj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX2FrEL5ae5JSV
 vgnsswEBVyP7NiuqQKbU4+87Kw9b7Ms2J6y1SKZv+yvBWNSjMk1aCNL4gEwAnAdlM8ChtAvhZ/t
 fkqXJrsaGYgcEgvcKHY/+Lz2cnCq9GdfOe+woFp59TWG7cimSBcA0jd7AIp5kEQOyW4cHVrcsbF
 9SNlhuF2GeXDhs0R4zPmse1GCspy1Zo98SUSUWeBhw5QmVogMrXr7O2vUEI0IGlYfe2XlhbXBAC
 Y+CwZY9u8T/d3A0ZsSSKsnLXZcqCeMPLiYvpOnDidwMfxZfsbvJ7BPoR6lOZFCJGxYmQu/a9CXH
 Edz2vEWXh5Rtt6HpWn+Ywv6/lrJNSfF3fpf6lJYG4C8wPT15SjWtu1dN5IGLLakUn+ZbGPslNUm
 upzXUDdJW+vuTJBwqhxM+LryYb8eyqucVGjozQRS4gZsfsxLuW5ZTNN0U3XMYTGiUXdt4R5Be/H
 LPJta7LL13cJV/CHBvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX8Uhm5kYv7A8N
 nMMxTn4/8QtGr3Byz0Ru0GngP6MtSsXyNCXrlQp9qJsW10zEQYEInXwFuO9Vu1Q9yP4zsLVBekn
 59AgOBlAo1c6mRYd7Z5bdtcHYoLFtCo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
> phy_configure_opts_dp and relied on phy_opts->dp.lanes and
> phy_opts->dp.link_rate remaining unchanged since
> msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
> parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).
> 
> Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
> link parameters and program voltage swing and pre-emphasis across all
> active lanes to match the generic PHY DP configuration contract.
> 
> Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
