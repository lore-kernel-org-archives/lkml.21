Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987443;
	b=cW7kg7PsEVrgD1VLiXonOQX6v3gIHNM5yFKebGwz5CKZifm39HqSh02jQL2QlG+WgO37
	 Kx6URrlXO682p9YKs4w4gChrc9soZs1Ew2VpXwaGdBMdGVC2iIVVJi/9B8n88ZkB3QQ92
	 OBVpNSTx161K/UmqB8Zp0IvzHmQPONGx9kqCPXDzEsMCy3Z3L3ObtRWRd2wEcm2NU32Mx
	 tjbbJvB7su019MXpAUdz1FHyEEFbQgoq1iB0L+56m/mzq6LG1TXA2rI98nu60OkCbE0o4
	 c+KPs5taeYKrInhB2Z3N+m/Fq1WdVQ44v+wl9FaeRKR826+/g/syqp1bcP1tQanFOwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
	b=P5ufA7WPGrJxy5HkGtE4NsTGtxeQlESveHvpqDkp9+DxlfeItow9ldZn/5PnTD/w4NYU
	 m2UVhcMyjoNoZsXnpfADxsusTND0SxM+AZJFBRK3qt+jtAlFoPtJrsqP8k+9hPbSpj6Eb
	 kk2wdvIJjneuv5Ztw+AKqEsSehb968OmwGK8TT2cMgeKDpzws70nQbY3OcK+gZqIM8ozt
	 5uT2Ntt41bTjEj41Q4KfqY/HbvzYlV5e3u0VRwm+CKRcJYcshfy1Yn1AzNlBW6BtPZjus
	 /OOa+5YDWFviqHyluQ0SEnlhzjmgFTpn04FZntng3HSpEKW+8FM775f7PzLQbGHMRcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4hHqFhM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6nZbTWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E9B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4hHqFhM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6nZbTWL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pD312380360
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:10:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=; b=K4hHqFhMEgVJ/wCy
	58fE2bI5u7Me4/xNcvLEz5EDYJYQ+eENrUSXq3nY/8SbyzuIhC6J8YATa2SO8mVH
	dpt9xh8voqyquECrsuNYD5IXFNaFaIHRugGimiI6uzTuqHjUWKKfiezwTurCCVXS
	othE6cHTMDXxJYbZIxIQifwYU0OYFn6orgsjLjdZ3tZD0VV+ibomjcrS5CV73f+e
	VafvVlL6+L2BL9eIRdgvidw6LZ2wdz4qyr39WmvY2GKMevBZp54i9AxCn2xt5AUl
	jfqdomE72fl61/lPFhw409mYfet89AmyDZ6HoKkc4YC0oC9Wne+s6ov7vKvgHd5s
	3CqL1w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba49h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:10:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso9987525ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:10:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987442; cv=none;
        d=google.com; s=arc-20260327;
        b=WKJ0kID67Pv91U8VFgZ6tIpjeK36UaUQQNKYSd5GkHyVVvj2lwhTji2ruTWD1Yu5zp
         68yV+GUi9YB7/geW1pu8WsxxhprpQ9Nadmdni7uKBZpwAaNRd2Ftptc+E3RFGVYyGFgB
         NMzymDjaBP1zp0wkvU4TmX8p2JcRVIYslR5BZ3g4yv4o5XA7cm6Wx7FM3pe4lwN1HOTl
         klBgZD8rMUWeWlnA1DLBjLoFTcYZAhTgsujqGk0WAdHzSlmd1goiSJYmgcXxpkat1pD3
         SOIwD5EdH9WRLvrOl2OvugR1/q8g90WiMv3nsmpMlyu/RavEc/1zciotZ7YGNaw+Tu/q
         SSRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        fh=NhQdUDPgPl2VodZXY9Zsum72z4CL5kXP6D7BB4I9Vqg=;
        b=Y5WGxXcj8urSSGZvYQeM1i7uHswVNxbOagDeeGbZUYnOAUW/tIYnj4tdl0d3tajpfP
         liCMwTia2eYkD4JgmNr8UUMYfJSeEALNkhHkAOtmca3uB2x09f/ofVZoAHtaJWPGUn0W
         nK5ut6H9cne8jqhBUc84R4YOLZcNjE6lSQzqzefrkaCUgGAG1em/8N+FZdxH0DPTMUiO
         YBe8nNlo/aaNo69LoMRRW9WNrqQv+uG0cX0cqg1TdmRw3vAHYggpNlD/3Yqpxqs/4SV7
         T+DfXkO2TENa2byX8YpkOLC9VjCT2kDT85tAVT9k4KjPyBZ6+GeQ6lNITxhvBAVUkDOg
         NI9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987442; x=1797592242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        b=Z6nZbTWLphhSAN3nsqPfG/S5qjf48CBB/0KFNB/m9IIottw+ugDOP54TcKrGimCgC8
         tgnMLFYbIzBgKo5kclPd9hGvYuyJTd27//JMtT5G6uIGUxChkbuLuiFyoNuQb6HI2Vt1
         gKPDiq6SuFXkdzP7DwtSWyA9/s4OTAT9HJd09vwcgVtixMykXfTN7gAbg3UdjmLOptA8
         xekP+btSQZwjR5Nzz6AQCdVJH8m0V1uvs4ujlCSJyJoXJRT75GGMB4SeLJ6LzB2muNQg
         0EWJXOdJAWrLP1B1H8jFoUS2j8alKRcYru1mhNcw+fqkhZM7FA8K224g3/hgWSaetOpn
         lx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987442; x=1797592242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        b=rvq3WpuJ/Xnpvoab2+ltYR03uk+XGldHzsv3cEYM8ItFSCgepp8+xmdxMiGAMHsnDJ
         +tHO/LbvrApl6qIey/naFhU7HWMt4XY0gXLGAqrh/l+VTecYHwo4lBOAlya3DbxwCwpI
         LE/Pu8tL+9JJxsIpGW84aJ0WkRSy40yYggSsjrbWu17Hpg+PFLD6qbqGx3aV9c4sDPgw
         SxqWQhCpjrCqxrUDwel8+nFxOPYMhZw8hBvscNFE+XqPR+awWNOg2dHnZ5hnX0rFgaXq
         NNoF6LrdDJlDVMLTAWF1lex8RXVgEIGMYC3rcvgSjjrwv2WHgKtQpd2ANDDlqA56JGWd
         bbpQ==
X-Forwarded-Encrypted: i=1; AL+hErGzEUHgzidYxTLcjOWuL9Rguy+go89f6xggPxQBYvXYZicAa/IYBeuco2LjmyXt38J48szhKzFm40p2zGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNDmu5QLXP0n7y1l0/ro2ApAgEHjxhN9Zor5zrFpCMj87IAUE4
	qTdUvs+6oVJ5Rl3/wFch5eYtLMWxflnAedzjbsXpyVEmFDY0V0yPfXpEreJIo91r2h2ZxVI0iKy
	ooso6Ha3PMvCsJWrq4iEX/SVlaye3Rl9+4b8EsmxroaHSEOiY3a5OTh+URl7SViAQ0aNMP+/PkH
	BiYk0Yngo2BuSgOwI6QOakDqLE6g2mj8PuNE0FaSg95Q==
X-Gm-Gg: AZFdTZfC2BtWwImD+QBSSjVXiSWJ6ZvSqyyImHTpMvsXfnBMQHTQ7x5tpFTUGIXRwTs
	/prD2FjiWAgn6kmCtbOjWAs4LLmUuMwndCNpo2Pr5ATOMSJnk7JDE4aXqniyXgS92D5YrsfoWU/
	EgtsRGz45fvf06fPNPhqVrmcx2ecBzhL9+UnCPfjmq0Ez5O73oyID/8OKRqwR32ZO8TBSE
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr23828225ad.27.1796987441898;
        Fri, 11 Dec 2026 03:10:41 -0800 (PST)
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id
 d9443c01a7336-2f47bc508f2mr23827985ad.27.1796987441447; Fri, 11 Dec 2026
 03:10:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com> <179696968787.51584.15403150573113214875@gmail.com>
In-Reply-To: <179696968787.51584.15403150573113214875@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:10:30 +0100
X-Gm-Features: Aa3M54rEsTQupQepP-G8mlK2yxvvScDVk3_P5NOPnZXNQN9RaqNnAiiMM9_upcQ
Message-ID: <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: Lee Youngjoon <getfeus@gmail.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
        christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX2dx//szaRUr7
 IV/siR5y651XjBqsFmmJMvqoUZ5j2rc3t9JjXjTD5jOdi5+PwafBqh6CA3zQRmwS7lq1aoKDwMf
 XZb+71cfL54rhjgAN4gKTYT+jV2HYyE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX/9B1tpHkrEDQ
 Hq/xNDaoRjaIgiW25/GWj4WWpVpTEbF7hAEnVvqii6wtyy0nB+jc8vy5jOIq/KxASFI/q3RI4Zp
 RW9TRarXsP8GHnjFcMy1P4HmcKpxMW5R1VTh4IRqvM776Q7pGjEiVJ14b8Ikjz/M95HVfS+lq2a
 a/8yrgEkrHmltJajFQudXdP+DvfYz7yeeaYl+lFPthS3hmngzEFuFzM6MD1paY/GFQUur4x9ufS
 boJOw/lCtofUYSrXfjhr/dXWo82g57kvogcMPMhy0fxCjgZss3ZH0ElHxm6AGD9SCztsjukzj+4
 yC8uBS8tDQGBlrqSHr4KwgFhjO/oaNueEgLDwUliJhUcHUoBZBZ4HAhu+2aXuQx11vRLJB/DA3R
 d3np6zlL4lV16oU5fIHZKXS04cueW5RFA/yaYGDY1+3uODI/GUS/WjYogB/mG3uIkG49HcuJ+am
 MqqmrQn95Lr2xnmoj4g==
X-Proofpoint-ORIG-GUID: vUYswnBjD-WJStKXzUeHstYquLFBjL2y
X-Proofpoint-GUID: vUYswnBjD-WJStKXzUeHstYquLFBjL2y
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bda32 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8 a=RGzIOliKFIMUO2UW4zAA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

On Fri, Dec 11, 2026 at 7:14=E2=80=AFAM Lee Youngjoon <getfeus@gmail.com> w=
rote:
>
> Hi Ulf,
>
> With the cluster idle state enabled, pressing the power button to wake
> the machine brought up the boot menu. After Linux started, its boot ID
> had changed. The previous boot's journal shows "PM: suspend entry
> (s2idle)" and no corresponding suspend exit.
>
> I compared two runs on the GK-W7X (firmware 2.18) with the same kernel
> Image and initramfs, no RTC alarm, and about 30 seconds between the
> two power-button presses. With the original DTB I saw the boot menu as
> described above. With only the cluster idle-state reference removed
> from the DTB, the login screen came back and the boot ID was unchanged.
>
> In a separate instrumented run I kept the cluster state in the DT.
> CPU 6 selected 0x4100c344, and the diagnostic code substituted
> 0x40000004 just before the PSCI CPU_SUSPEND call. The Linux suspend
> path returned 0, the journal recorded suspend exit, and a power-button
> wake brought back the login screen in the same boot.
>
> This narrows the trigger to the cluster-state request path. In the
> failed run I have no surviving trace of the argument passed to PSCI
> or of wake delivery, so I cannot tell where the reset occurred.
> Attributing the failure to firmware in the v3 comment was too strong.

Okay, so it sounds like this needs even further debugging.

BTW, is this a problem that has been there in the past as well or is
this a new regression?

Kind regards
Uffe
