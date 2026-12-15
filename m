Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323864;
	b=vtHSUZZ/iR5GAstAZBbG+6Y715OgG0Fjxq/LcqvCg1xgnqjksPGIDkjbWCzskd2A0bdN
	 D83QOD1JUPjxHhYYJ8Pw/+CvRS1+rb5WUPtfaGu441eDFa0JdPAMCd8n5g2x+uUow8G1A
	 k+dBxENzQVbTasY7kx10kMYYGHIS7QLZR5jaI1/dMr37wl+V4HgAR7yYFnQJdivLL9lpF
	 9JYyW1nel8hVLwMV4gL8JWpYUOMw+caGuM7EMYnJsobHc7QUPTQ+0OWLE3Tufe9IzkHaE
	 NORU+Yuxh2nFSR2yri7+m9+JGajKny9Kbn0oHU4olZGE0AxSE/8z7ZsRNiC83hJpt+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
	b=oLBO2EbUjX31Yy/UEOpvwh+6DkMq79ndXa0b1qpzjghjlwaR3BLOcBE8trccyd5179Os
	 eWYaD3EKFDqTAXN4tk462J9tVvvCAAEbkyBOioJfU2bytABX8YfmjrXoW4EVUeKjdzstE
	 cVfBiVsWZhkFUNNgdFeNcCRsr2AeuiM2Ns5B8nzwnfBDo8r/xeAD89YuppPEm8gyJOpCC
	 JRDfCgajT4+ZsQXriP+fyyPx5Zb3O+/kiJzunZnfPxrGQqtIWKdCcHn7U9u0sQ6+6/oFl
	 Dl65f4dewa1wdqRcPLZC57jzb2WTc1AkcH0EFxcQ4VBhHblh+I3AWOkYwR1/C9FKOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Vx/LBTRt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JhEgA3m/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0702606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0702606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx/LBTRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhEgA3m/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKht2763124
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=; b=Vx/LBTRt406gHySl
	RzFhedacpnr7Q6QL6k5L0UhnLjGgMeyHDHbfTsJKo/MxTC3pDCKlLGLdP19P6WeL
	P2P5x/po6eri7zQP8Sg4GEInLANZkaexejzRAV9FDPCC7930oktoObOaTig3gtNb
	d3ihKMTB1FPdXPDgi+1sI4I3uwQGHGOlsOxgMsyFI4qzChThX4jUDFYRld+Xqidv
	q8evat4cQT+XwnznpwHbwQ5T/fx1X/aMtsLjPzmiQ7YmMS22td83NS+JihS8670x
	aZS1lKvayW9Lc/aCCMZFvFptDWk+d3ySIC0VEpRj3EYpqUC+1dsHO46QOnFBASYR
	HlKIuA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa7nv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:37:42 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd762487so12502766d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323862; x=1797928662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
        b=JhEgA3m/T0yDpq8Ec8YyWPyIpSSb8Q2hl7a0P/tJoqaRN1mVUYKUWD0Jd5H/M/Pvy8
         aTzg3N387Gx5l312UO4g1rsPSIENuFqNrBKZW1BKa9Bj2efceSDYbTzLreqqYlP1+xHZ
         CxEGi17A689wfyncxrzgBYQM8z6ZaE90vKExTroIUjZML/FQ18T1pYDnzlnyGRyUGoj1
         zuURFPYKypMMoRoqo6gwEEIe+ipmT7qRrtfPz1PgQ8/h81ZN4qOR18+UyA/Fu1TT8c1o
         CexpADvq1tQwaBLdXUzpMW+jA/TyU7VC3yS/+M0bFmRTncxSVFVsWyXByUiWCzJ8u6Lk
         ws1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323862; x=1797928662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
        b=F4po/8Hs/p9RX2nQAxJxrx9WhfU5CqCAGMVLxxxxX4oMw1gsIAJZUMuv2VDVYyDNhz
         3//RA2fmtVTfjpNO4qv18hVG5LYSgWTm0+ycdLBPBowh3Qw5xlJkGrLKVdbQj6RWRGlx
         xnsn/HmWUMoDr23YablkRyHxjetjCrGEHDAbXrFgawel2rq1WClGOuHABgPNRfbAqShg
         p4OWLO3ktelwOeYMSCMdQKQicSVARg8evcLAXFg47QLDt1XfFSPlRNlDRLL/d4GJrZAY
         L/WfbcirUcPKkRLUXD4yW25lSHRKvAkmJE136WOdESeyvLGMzef7RPoOrz3b9hC8BRgh
         1ZUQ==
X-Forwarded-Encrypted: i=1; AL+hErHyk4yXFDDbtGnWYm1wrsS6vjXQkjoC4hIcitfBNfQpY5P7+njfF8MUR22+9pM/XkLQJaZJpMmH6D6IXMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z964aXpK5wmFZPnKGzeO0ZD0uY3poXY1V9Ip0GdPYqACwk+UdcN
	1thbPvaauiXGrfe/gqc/lxl/LhPOdSlHfwt48NpTjrippOrW/pz3ErDEdbeH3TXvubPfxRn5fLK
	rtNla7whZXiRjXUNprIhHNmPoeSqWzwYQrmTcvXZ2Nz9E8vOdtQmQgyqLcuLQc/oRwQw=
X-Gm-Gg: AZFdTZcMvW9DK81v9kiroMo2SmDtiBcC62+m0Qzn5yHRM5S6WN3PbGN6bBYj0war/xi
	Bl1ns120do62MkaC1hviurxl34qPzjL98i7IK8uwWCO7zaDx4bZTndJ71FWuoIcfTtOGYZ/JH4u
	hzHPclWpslp/N7qU/C66jTHu1IgyiVP6+tDszgVL2YC3hAtQ8iVqI+dE6gJ+KWQb2xGRhZpdo2V
	0Q0tnt85I70aqqeOTKgzApwOb8upcawm3LwpvF+6bxE+2QDdSKQkq52GxxEk2uDPXpRrdNnNzab
	11nSpMQxTgj/ENoSCKGy/jHyy/c+0wQltG2Tkl4CpuBCu9hb02UQa+zOIOnPYq9sNXjRq35cJ0V
	VrAWO9xKQq8N4g6cUom76xwQRd5SU7cfniqu2HuRyol/8MVECtHyZ/yPfZ8nRFWqdZe7fFHEkPv
	8E88KBw4wjIjEznQ==
X-Received: by 2002:ac8:5a14:0:b0:55c:3b4b:45 with SMTP id d75a77b69052e-5602fdb7f9bmr30390101cf.24.1797323861875;
        Tue, 15 Dec 2026 00:37:41 -0800 (PST)
X-Received: by 2002:ac8:5a14:0:b0:55c:3b4b:45 with SMTP id d75a77b69052e-5602fdb7f9bmr30389801cf.24.1797323861444;
        Tue, 15 Dec 2026 00:37:41 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8794sm32047166b.19.2026.12.15.00.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:37:40 -0800 (PST)
Message-ID: <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:37:39 +0200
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX7+GZ6k9y/2uo
 rQEp+Q4nws2sOLEGIJnIXjoBPaDyvDOnlZRGCHidHnp64yYYuZ1IMDaWpG6w6HO/YRly8R2fxBe
 x0amQoZKgATBK3fgWmH6WJNrZ81iRa0=
X-Proofpoint-GUID: mpiouqscT1UagboUrcZQYCOdgKQ9YvXT
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20fc56 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_micQMDAO-ZVZRlpQbYA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: mpiouqscT1UagboUrcZQYCOdgKQ9YvXT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX81ihqpknQHg+
 pdkWKXD17sZz6hg9psCBRashnjptd0v8PU++sniSLecqOMcuic8OrCzYEodcQ6tcTnDKfOonaoQ
 zge0/pgDsHWgXd/EIC15RSl9wOVnrPV0p45HOywebfMYXU10US1tnPUpy5McCjPR0rqEKhmVDLG
 Rc/oshgvcnAt4LNtgvfQjy3tem6DCTpWyYghMqAv/aZtpDazUai11AOjf+mBkJkrk0wRRTPCTQr
 0bQDyqsJZGpD+udIMjSDCVnwpYMO+rtVCZ4kzvzRKQp6wwtnV9rgtl9c+/eibze1Cr1dMFeJDh9
 zRvTVVZbGDWpvJqM5nN1lJ1fisagH+bX7xM4S5rcZmOx/BLy0CiEjh34K2PnrFOegE2epq1c5bj
 A1xCY1fxBEH4toDhV85qs5jY++p50pdmfI3cyTChlXHqb1szUY+i433AZ/50LRmL0fZULJMAYGq
 AlhAoSZU38pIXNDOK5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

Hi Qianhui, Vijay,

On 12/15/2026 6:26 AM, Qianhui Xu wrote:
>> Does this cover multi RDI concurrency on one CSID, where the sensor
>> and CSIPHY are shared? Say VFE0 RDI0 is already streaming and enabling
>> VFE0 RDI1 then fails. Does the error path walks all the way back up, and
>> since the CSIPHY and sensor were marked enabled by RDI0's start,
>> will v4l2_subdev_disable_streams() call .s_stream(0) on them and
>> stop RDI0 as well?

Stream stream api support address this issue. And i think is proper way to
move forward. I plan to remove legacy support and enable stream api in
all the targets. Please check my patchseries, the v3 will be posted soon:

https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/

Concurrent streaming and routing on one CSID with multiple VC was tested and verified.

~Gjorgji

> 
> No, and the stop you describe does happen.  VFE lines are separate subdevs
> (camss-vfe.c) and CSID has one source pad per VFE line (camss-csid.h,
> camss.c), so the RDI1 pads are skipped as not enabled.  CSIPHY and the
> sensor have a single source pad each, already marked enabled by RDI0; the
> .s_stream() fallback stops the subdev when no other pad of it stays enabled
> (v4l2-subdev.c), so both get .s_stream(0) while RDI0's VFE line and CSID
> pad stay enabled.
> 
>> Also, Nit: other camss patches use the "media: qcom: camss:" prefix.
> 
> Both go into v3: the prefix, and an unwind that only disables the pads the
> failing start enabled.  Teardown of one RDI still stops the shared PHY and
> sensor, as the old .s_stream(0) loop did; I am not changing that here.
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me


