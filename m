Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055318;
	b=ocD5ZVVgQAOiBX5Us3HtXw0Uu/i5V3Yvc/gCGcmZaxY79Rd+xCqzXhXqNap31AnTT4h5
	 swiTXW/f8jch1aNi6Pxws3hOG1p0NePdH68tlsnVY8yjlEPCk3DB6OE9ns18iEPv8Wy1C
	 ZfRdkBtkuIU9pcb8gR1X0YSFjCtCgSfX7yMNeiMrUuwnI7C6LH1ND6h288gsmkwtS6vUM
	 Z1GxUTZp7gmHYe3DOgHIHdzENWOi6RjrCdS2/hABSxT5zybCswTFbQRdLt7JeWDbDLD3v
	 hsUONoGr0+TZgluhXrAH1f0j/HLvvReCKHw881iXho98Iaf5IoJp3mfcsN4VsTyPUxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
	b=con/9FbtETgeEFPoscxsOTkGqTO7ZZ2eh1IX1tJdFnDTyx+cX5l7MASvfCWflRunR8Ug
	 fpnk4j1TK6gb+wA5hNnfcAHWn2kMRlp+gG874iWUM896wipJt+3m0Bmrr2eeaIbrbEl80
	 FWKvxUNFZF6YaCWiWPt+U/CCVeVCltguw8axaHIr3oyOOLie0gBHcqtUFO4wEAhbGrf3s
	 /WO7FOvHNKl/h13aJU1geW/mD/kJgJz/PlPDSfndYLC4vLhkeTdFFNngj0s2Yk4UsvD/Y
	 iFFRs8GMbTgu3qIimn827UcxA0+GapIIuDNxRT5eXHQGWyunjU9w5rsyCNcA3qhgtAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJ42y4ZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhjUJPg3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C07C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C07C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJ42y4ZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhjUJPg3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjt9E3449340
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=; b=RJ42y4ZYjv5rSBcz
	HBlh2BvZfRDzZ8cOxfwYCOIARHSHASBpHUynGyKYbMbQa+COoUVTbAu3GLF/y7xI
	fWXyURnttw4QUXF0R4jbhSTVNpNiVAfZ3byvPyGqOJCS+0VfrB2TmIXVaxJPLUca
	4P5A/1It/eQrGGWNqbJ3Tv5yvP5/KhI4brxGk9xJbbJvXCkR2bL05KYZW7l/73lY
	Glni7O/C1+ThhuRUt+9iYwzsN9HOTzdt1rbxEeVOmWSg234/KdJmI9ezRJ8GkPK1
	ywpnGR5ySyks6JtsdZkV37RhOhhKDXm4+jFC3WqSjwhwCTSWirFzugFdHRYdh2U+
	Dlyz4Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud9155-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso4897229a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055317; cv=none;
        d=google.com; s=arc-20260327;
        b=j4Bq6MMHxxbi5q6yD0bO/lTZEhdZcnlRhZBB/vvanVC+zqIwPdm/m2iztUPBXA4IBs
         pVRo46Jk1pxUs1OSeqLL2pkVVdBkmj+x716YjDYCiJ0U0jBu3i9W5N8bVS8yTJ0ye8Iu
         Af+ModNoGJQibeqxpObd2y1drGj8DHahjzCN+w5qMMY61yM45domO1Pe6fbAgPybm3Ye
         /bAwGdAJ545NU9y1xm2SigUBUP2MWkh27L0xX61aXy/309IvGbvCpyO1X4VhsLCYZa2j
         6neVMUeuP6lKp0Pfp2hJa7YRDwXcKKn3XfLro8f8cO7sGujA9kQCwZTtDG1uBZ7ivUHf
         m3CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        fh=5fwwHbI2+igQl0nTw2RB2CehdCYny26+WZwfM0fU8DY=;
        b=cc92waOMZzoAKf/OszZinouzWusN/6GjpU4mqcG2ZG3X6uKV2LwavxDuFfMsm3B4q9
         31u6PIu41nfaCPmhJLiLDfIhEqYuc+6/FrWpiTxsRUu7wifbi7e3SBvIwdVk8UlCcU9i
         BZaBDuhziQb0Bjo7aT6uD88pgAWrceIN4Ay2DEwOY9oQ9w6tU/un0Zcr2b9oCt+Q6Bj0
         teV6SWpCzLedszcY9fOrGlKNbtBOfRATxVbag4PS8Sd+yS+a+1q9krNKLaipjIVOG4E0
         dZ+kZDg857q18nF0dlq/JnLw+lQneP7/umArgIWvkoxyrzDRyTehIi2FKDUxykNQ16nK
         6AgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055317; x=1796660117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        b=JhjUJPg3ub0iezVnKozhWT956EBGSibV8cR1wLc2ClNMt+xkXJAAEj/RfhA4KmMmx1
         nVcq/sGN0WOkSjBvThTURzYBiL+BEFihtgFuQf8kw5hfQtSaSGN5ECfxOnr/5JzSQduC
         vzuWE2c4Jvd560lZqV0C+baZJG2fP+DlPxXD+ZikUVGNg6Xly1gu2r/bUq0P0JVg1YFy
         V1Guk+nd9nWfvCkeXTinJmGHqmwCboS8tzD0l8kHB2+1d6cNhaptOWTwPAmFgFg7dU95
         0K/05L9P/nZyqP/V8jnObOewOHZDhbxK1fx3ckp36UCviqBqTd0ivZ3/HWoWx4zu82GO
         4BxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055317; x=1796660117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        b=GULem/9PloUbLsSMv2Tp6DG/SkbKEt3wB/zTMyUWQyAGnXX38sJP7d/17KIaiY1Y3l
         jisiMlLMJVCs/Mggrsut5NEGdXybuyhV9BSfoU7Cs76l6tcJGwduZJwm6xI9a/+gC2OE
         19znhKYUbev2A4b96JmLCIFbQJKrmVWCcKy5ICMVKbna53FmTclG0+se+aOHQCJD6TTO
         Uptuqqsj5ZHw1EQTjrPSCzsu8S6+2iGcDhJ1aYkyucjCmJdU0AursetEZBdvvWj/ygVC
         Ij2jM5sIsKm0RH06cu7vxMJ/btyadC2//Ara8zgA4x4AKDX8Vhe8u++iaAL24sICuHF7
         7E6Q==
X-Forwarded-Encrypted: i=1; AL+hErGwZLTtzSiPb9wnz2oUuRdrt/n+P2V35FKumLcYzeAsveSNyzi0jiUp8zWQ7gRKYbp36lezzoWj/WZpg+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tYxgkHbQ2ePzr1ZeujfHJQwi323B5hWj76PlOy5N8TwtfsV2/
	qTrB6uh8OgF4RERYC9YH5wnGMUB9EwzZoTPHUrXEK5S+DWpjYgoSO9uZ275yGlONPtL6f4OAk5c
	r0AtCOO8pAMH+q5+dYAq+gn+m0gg74V8RygF1WzdoA3HLaEekdIY2A1iL5+3/mkdHkmDZtGdq5i
	SAEKWQaiAd4D6uOqZzpwJlu786C4dUh/ciGlbayVHVVQ==
X-Gm-Gg: AZFdTZc8+qFtyrhEP4fd69e1vL0TMtQxQFCtwtCUoCcDDm0rGAGXk2/eaxV+jsnf3oE
	ujGopbyOQYh6J1bT0azpC3s8JoE1eR6pw2nrYIvSphQbhpLVG6SklBn2YOPbrYe8cJknq8k7gQX
	OBMyohCyOw6Rz4Q1FqiLE4CaWg98LKEFZhF5wXag/+dy6MhdhG9yJJw230pA==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr369795915ad.12.1796055316907;
        Mon, 30 Nov 2026 08:15:16 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id
 d9443c01a7336-2f03f1cf443mr369795455ad.12.1796055316345; Mon, 30 Nov 2026
 08:15:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110043020.57040-1-mhun512@gmail.com>
In-Reply-To: <20261110043020.57040-1-mhun512@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:03 +0100
X-Gm-Features: Aa3M54p-4u_0taqZTVOXYwSNboKdk8HsBwZsU7Y6hMB6Kmcdr-MThzSxdb_da5U
Message-ID: <CAPx+jO-bmN0tjLRxCYG9_PQ8MLD4c22akiGSr-caKuaZighHjg@mail.gmail.com>
Subject: Re: [PATCH] memstick: rtsx_usb_ms: disable poll_card work on removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXygspEmIxBJBv
 eNGrEAN4iOw8Srr5hyy0AtqeyTw05uc1EF2OdjtSSQtvqhkAKKY/uVh8GCbjk7r+NGC9in8m7wo
 EuUeXscS2fR3B2HXfVa39eUu4IvOhyU=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0da115 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=pkE9SAm8U1tXZ7R7vYIA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX09z+QqsYOtB1
 1ttjEuzHAluDhUyz+cbrJoaJlriuNrGyQi8ljWR5FjYIi28XhxOynW6KqEQbXv+GNEnqungjvYi
 6PoIgoKiLI20GnRc+nkRF8+JFG4HRYv8YOQ8w//ubWmRx0Y/rY6es8+rkSqEvX/4pupUV1qTCVU
 poWcxXWvi8CKpBK3f4YZZMl6KxuqUPqiS50AQ3wc0cn+ZmiHcQWk/lxqBY4dmY9njlYgm7WLJ6V
 L/6OR9EaSd5OhQZqS3+e8nLFc6SDf2+kM/NPm9vdWHrwq9VtwYX9CIPuOyzZ50XCAcx2/naME0P
 I2GIxm3nhu4usF16rmJfT9xhgbmU+iJBrksuVhXd9IAnrlteSRkawcOQp/zTOGXsR05dlgXbQ9q
 lkA0mVS314jMGczCr6OfXvBfjKDUkNHXIET8LrfvHkWfEXxhsYV261IBHK2RNXLZcVA+k3r9cOd
 CWbHFajfdOhbjBCtx8Q==
X-Proofpoint-GUID: YksuE52IVIVtu8C2H2Es4ip7vK8KkOlG
X-Proofpoint-ORIG-GUID: YksuE52IVIVtu8C2H2Es4ip7vK8KkOlG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Tue, Nov 10, 2026 at 5:30=E2=80=AFAM Myeonghun Pak <mhun512@gmail.com> w=
rote:
>
> rtsx_usb_ms_drv_remove() sets host->eject and cancels poll_card, but a
> concurrent rtsx_usb_ms_set_param() that already read eject as false
> can queue the work after the cancel. Its callers, memstick_check() and
> ms_block error recovery, are stopped only by the later
> memstick_remove_host(). The delayed work can therefore run after
> memstick_free_host() frees the host.
>
> Use disable_delayed_work_sync() to drain the work and reject later
> queueing. Probe initializes fresh work on rebind.
>
> Found by a static analysis tool under development.
>
> Fixes: 4676741a3464 ("memstick: rtsx_usb_ms: Fix slab-use-after-free in r=
tsx_usb_ms_drv_remove")
> Cc: stable@vger.kernel.org # v6.10+
> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe


>
> ---
>
> diff --git a/drivers/memstick/host/rtsx_usb_ms.c b/drivers/memstick/host/=
rtsx_usb_ms.c
> index d5b3a96fc609..85a681e4664b 100644
> --- a/drivers/memstick/host/rtsx_usb_ms.c
> +++ b/drivers/memstick/host/rtsx_usb_ms.c
> @@ -820,7 +820,7 @@ static void rtsx_usb_ms_drv_remove(struct platform_de=
vice *pdev)
>         host->eject =3D true;
>         msh->removing =3D true;
>         flush_work(&host->handle_req);
> -       cancel_delayed_work_sync(&host->poll_card);
> +       disable_delayed_work_sync(&host->poll_card);
>
>         /* Balance possible unbalanced usage count
>          * e.g. unconditional module removal
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> --
> 2.43.0
>
