Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055312;
	b=uCj35Fee57kTBpCwEDWw9Mz/EHhogUmZ6d2OpJ2zAomgrQcLf5CZUvbIf2u4bVgG0QBL
	 +BI33kYfsKYC1u80KKI7UMTXCzC6eMRluatWHTW22jqi+erRB6vK4bBGo0cpt2L2jltQx
	 CafM7zoTjAs+0/TdAOIKyr2wpt3kad2NlmoWbc/jQ9/Df/67oPW3vgbRHYM1oZ5hj15CP
	 fU/qYiaxXVkbIZ+rBRNtgmC22JxZFJwDB9RfB32Wt01Jgl9xb4i/DGiN99cT/mLZFakMx
	 2TRNPkPak8gR70SedpBIrWDAS4EAqkDOI6Kob39lLPd/xb9Xe5V1/kEm7XJo6wdFsLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
	b=4zIq+D3LJydflUg2OJw0eDd0PaSSzt1QGqjaXk7mzdsEeQCMRoq1CmriKJHPZw4L6ldS
	 n+aHFgoKbGqCe9A8EqlGzQrqxUjWs2NoOr2m1kKRSaymjhnTiG9F0yomG0kffRMb9+MXq
	 uwweZPgrUevxDR533B2CpNixJ4g2ntXpqNge/TFWu7gO+59l3iOIXhRR55e4qRU5MPIiL
	 gAVvawr4tXQ5V5xTZl8R+7hjE4GCU6wquG57VztpEREZT+gndDvvxgMqXzSYKVwSfCmik
	 Jd8NRK34pPFLJid+wl3NJ+CEqOqmlxXm8XhLpoE+p9khAj32BcAhFkSWjSi6GgX+GBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6JLY3e5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAoyEBqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4082A606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4082A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6JLY3e5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAoyEBqO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjv8N1406656
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=; b=K6JLY3e5P2oZJY1d
	F5EKImKBMivLy8u4796B8/F3xi1Jvs+BgnzMgEYPUouSpNka3Tt/MIQjb6Ve5Tu5
	oAR0VHgGt8V8ZX3/aSocoE9LDJbvBckuNIcMzYEf0sJ9nlRYQmmT9yo4ZJ3300PF
	H/HnaADqBITCg6F1zevce7n6dlrdE0MVYaOqyAnstLhYx5izxtsAHLxH5OcxqXLg
	a8zMJ9fxFxEGCxGO3v7UgtqIXzgekKm/WAyRwH5zaduXmwMYseUE6/S5DuNGUha2
	hg7yWA7oCnBw8bvPakfcEs4F71qf0gUTNvNei/moPNWIZJ/w4eoc9Fr57oEDsnHc
	vazSuQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj5kk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:11 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so9039973a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055311; cv=none;
        d=google.com; s=arc-20260327;
        b=NrP33ojVfoNgFpt+iCM4aF27NE+TWc6K6x8pYS7f7IsZmoQPyq2kGn3BM82CPmSiio
         YgJpTaAqwIS2XjvfWGzIeHI0CeEnddOJQqVN7r/JFKi80/137sYKPUmlFI9JiAg/ExcG
         VjNc01p6OaCzaHHGpUScD4Xkgnhs+Yzc7LQRaiWDYlyM0525GOSeia4KVV7hfB0y1PH6
         GB+H+6OXKk120FSpE8+UUvxRGTZ3G134xi7s0pjf1GprMC1KZ3UdL0LT2TXxOxirZcUu
         KDcJHUpv459TIyUxUp4y36GfF0lu6z+wD/zMp23B4aRbeB6+HA2vooSppftZ3tHfdoxW
         88gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        fh=u9GScGlw1PglqNiWuAd8bnlOYjG8q0CjaUw4XQIRt90=;
        b=EK6hpIFf4iSMmkvGRLFy+UhfYxjMZbIZ7Szh7fNbsOQRql8fhIlmmqPp3N/KxN14rt
         w55VG7tyV2baSygdwGxdaU35WmmX+iWbzwY+W5zrMV6IQqpbdP/Nsw34Sa3kseWCB0lt
         hqHeZYwQvBjbPBCZsQJZDwaqoVgjAtgc9LvDMYIueilS+HGyH5M+Mg4Yl44gZtep5vlD
         iZYgaLFVKoiPRbxEr0pCTQ5o9SFaQvJLbhwt7dEYZ5OR2OQDBV7tbMI/j5QhnKc0gj4e
         4I2icc/RerC8hK1LqG+6hLNicv24UMB4QYZOfiivEJKBs+D6QY9mSz1Kn1FTFYJRHFis
         4SVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055311; x=1796660111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        b=dAoyEBqOh9Tcq0yoDcC7QP89idcfZzSpw06bIm5dIsttoV2QuBxnmohWB2YiGcu1PT
         i0crZHQy/t+1hDaa0DAz9skSzRgAwAFUPp/7sDZDXo/LedE6u6M137Z3UKHqxh7FHAGR
         hM9kLRKR6GbqYkPqSD7jqBfZfpF6BIObrzfwTp82p6kOo6Q/RYmaXeEGmveNl9LBkQ1v
         FGTDj0TSuLngIW3RLZWQYIAh+WMxLgD6e/4ENuNPZKOTxo1kCAtGsIs4ILXHuqECiWL9
         ZXhN/Sr2hetLoUrF1ssrbMtMUeYg3bShpq+ttZ4UdjevVQkoV53T0bhU8wwn3+9jGu9k
         gLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055311; x=1796660111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        b=IkzJS28aeRAZWeDCQKZIoPRJQd3tykRg+6Dw42D9r3fscQeb2jegdy0Vs+gDxJ2fdf
         /hLUTdWVSFo38mbSnDkbqrq+B40u9IwLQOq56zAbrAWqB5EbnSNBRZ1rfm9YT1iW5F4J
         g6i4wavMrPluzJ4s9eTqdAnjBdt1BAlhMn8RGemx9FVxzR4jRoYu/e2X1lzuCU2k0BC/
         EyO2SpFL4DDM5aYql7SJ3iXf94t+8ygSD+OaaMLNukzpoYo03MB2i/B3J+6vjF9Dqq+7
         Rk4egwFrQ9LptSiuRpIvtNXIN4uBObDegNDV71TrLZ5VgIlYPEGqUIZaOzvItS/Xb5uM
         /ynA==
X-Forwarded-Encrypted: i=1; AL+hErFyJ3wHNEugXy3Q/XZiqb4dOtUMs8MjzsCBQ7gzXXUcdeWROay8zQdL3mU5/hayqhFB4xSOGfa7v0TP6Jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nPSqj2nxtI32Ght5TSU4qmlU0VDS5SpeSxvzij8Gu+oK7weUU
	UlyMo1bvHi1T9WBXeFFE65FsLD6tHCUqvgLqSchktULRcLxA964hVWz0xaYAA/KcGUOJA1tF21a
	QhtnmEC2nK2Kw2ucK5kFnt/4T7JQWuyRnjDK4m7E3HcVXRWQTyVaiFCjWZUiThnViYu8uvaa/yZ
	5gdOb7eiS2tayoNRk05tv/U7f8+6HX1lzuH8XgiiHo6A==
X-Gm-Gg: AZFdTZc/EKBpIMpym3mvbo5PhdWa0LLqoSCGFaBzDezxIj5RNt1IEo2BVwZHiZhBoim
	c7MEJm72kVNC1/AOFwN6nKaPprB3T8WwSVlbRpSPc9txj7ZcRJXylwlZuuzUt+IKsvcuIfHeHp7
	fQxpXtclMfIDa1UXAZUQToG6EHK+UryI70f9et54OW8IgvZxuTgcKPmBR9PA==
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b41cd1cd70mr21556536a91.29.1796055310735;
        Mon, 30 Nov 2026 08:15:10 -0800 (PST)
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id
 98e67ed59e1d1-3b41cd1cd70mr21556519a91.29.1796055310210; Mon, 30 Nov 2026
 08:15:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110043008.56716-1-mhun512@gmail.com>
In-Reply-To: <20261110043008.56716-1-mhun512@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:58 +0100
X-Gm-Features: Aa3M54qi26K-NbDBXksWyAOQlftR6kTOehvQm9UBGsS0QOlCObTU_gNWU2H6VSo
Message-ID: <CAPx+jO__VyYvrOLFGFnPn_uCVRb_M8AGUq9+m43f+18B1mwZ=Q@mail.gmail.com>
Subject: Re: [PATCH] memstick: r592: shut down the detect timer on removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX29iUbu3whu8t
 KBATvjoiQUQ381ybbHQ/xt5NXHXZpCk4p7QQFaEqb26JRaT0cooyUhM443B1H1FcyZlSPBmfN9Q
 l8zWnLxcauZwGhVD/WjGloQqgYXilg4WA3MR7s1SvRBsxM28znj2wTeN+H5yrXuBt6MAwO7YLKV
 4yW9l3e3ULI8tIEN+Gc2hvmTh8asNQd9hKy5ql/zI1ZSvOoOwp4Wbm0Z/cjvN4SPFHqoTCxKZXI
 jzWGw8BOLFtxZpNrzCyclg4yhdwaDSYm9rUZBazMKjp7y5hoSP+acg56Pbt53EOxxaJZfC66Qyt
 Pqj25ADGn2GkeuY3LoNXnu60CL5Rw3WhCL4QbNjoGWEDS5uyA49wA3WRaqc13sUy8Gwi6E3HZjw
 YiOaVPZBQPHI7vdVZBXnKesHj5kPXN01MfkLLXS6wzFP5d5ZeAvTyvUeZfM3uirotXuJypKEXew
 l8qAhqxNrLc8RUyoKeg==
X-Proofpoint-ORIG-GUID: _Q90AatTtiZeqedDGRqbvDPpskxQwpnx
X-Proofpoint-GUID: _Q90AatTtiZeqedDGRqbvDPpskxQwpnx
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da10f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=GOt1FbNejU0Ibqb1Mi8A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX45jdJaxO6EGi
 9uww1nN13WcOzTMB+8ApB26VeoLpFdWrvSyLx5t9jpvikPYsBJDk+3PtLVtBMsSIHNPQi52Y2sg
 +XseSHQzgBuJIoQfXUgrAk8lBWNAIxA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Tue, Nov 10, 2026 at 5:30=E2=80=AFAM Myeonghun Pak <mhun512@gmail.com> w=
rote:
>
> r592_remove() deletes detect_timer before freeing the interrupt.
> A card insertion or removal interrupt can re-arm it in between,
> allowing r592_detect_timer() to access unmapped registers and queue
> media_checker work on the freed host.
>
> Use timer_shutdown_sync() to wait for the callback and prevent
> re-arming. Keep timer_delete_sync() in r592_suspend(), since the
> timer is needed again after resume.
>
> Found by a static analysis tool under development.
>
> Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to r=
ace condition")
> Cc: stable@vger.kernel.org
> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>
>  drivers/memstick/host/r592.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/memstick/host/r592.c b/drivers/memstick/host/r592.c
> index dc3de63901be..399873a61d1b 100644
> --- a/drivers/memstick/host/r592.c
> +++ b/drivers/memstick/host/r592.c
> @@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *pdev)
>         /* Stop the processing thread.
>         That ensures that we won't take any more requests */
>         kthread_stop(dev->io_thread);
> -       timer_delete_sync(&dev->detect_timer);
> +       timer_shutdown_sync(&dev->detect_timer);
>         r592_enable_device(dev, false);
>
>         while (!error && dev->req) {
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> --
> 2.43.0
>
