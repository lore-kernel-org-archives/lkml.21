Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205926;
	b=GPC2kCluqXvFXMCUq3GEpiI/gcxKWmETxMw4GfR2klyIgfhMGgG3LCuUkmI/hWW9hWdy
	 vL2j/apGQhxnlLhSnHAx+GUNmJs2wv+hxdxnyUniThdL6hG68XtBcZufnRuw10vHCAuCB
	 YShFDk180FsAT42JW4NT8Ctp2T6FL9RVklXc19JzW3MQu2DF9vu4ZHXehOW0MEf4X0rq/
	 ZPoVszqRGpjsTfCuz/ZpH8/ieCfXSoONJ1ebsU0iuITld7kbnxFdQWCIZqUhVOd9tfOcw
	 d/H369b/17oFKEaTYeZym92mUJXIjlNWo+BWrarAv0F1i8xEfBAFb8Fj9TVHgXWwtCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
	b=Y7ILmTJgTSOXUb8AYPm3eMYZriZV1xDTLi06Sh8gTozpQ8YrJAZPOXndvFtXcbY+CAjA
	 MloAyvNoEKJRpfr0cttGxoj+DjH8Mz+hyom6diEjcCHnYA86rr1Ie3m8mYz7EtqCl8LvV
	 LF+KFm1TNmAt2Vkd2U812e8KMyfqR8XWPwwxwuP4F/oYlKBR2PT93jf0m9SM9dNXNVL4u
	 Z5EnY10gLyh07dte2f6G5F8vmTst1YfBFcmqUsN8AHiADRc/2mxTrAz/5jGKBD3eJp6NV
	 GZoSsOpDKsYOoQ7nnUzt5i03IpmmaFHQ+oFhymiHGXJj6qSMnlw9U0AKBzuCfoE/JoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MFZFyT/1";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRnizZOF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD5E606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFZFyT/1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRnizZOF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGcK3829953
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=; b=MFZFyT/1cDWp6NdO
	hLxgp5RtL5PlcKJplIRqr7l+h6I9ehmMMYMp6W5/BT30zG6MHCHaLSPkmtaOPfPX
	y9UgwZwATf02QNe3AHSk7DYJYEqUxbkHUaZm6TxzHgaF4Ib9IOjLVxBebXnJ2EtI
	xA4PkxkRuC22nr9FnXbYthUXyVHJUBTS80BYRAe+2nE+er7OCYbBO4VqSkkirhC/
	G2FCS+0gFg4pEsaaavo0bntqSLy5RFpG0IsN3JPP+TYjGvC1Cdc21cuq6rImxNpd
	2u9F7DfhxK9WqjGDU8GsRnI03zNy+Trnrsz+S2mGsdhoYAEBwD/F89LcMDFv890M
	8xg+SQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jxwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:05:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94961ed97d6so2133948885a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:05:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205923; cv=none;
        d=google.com; s=arc-20260327;
        b=RV28/XviOwKyoP+71smJWUPJCRSb/nsOB+BIHfdzMqv4DNgzPn7XEZNNWrQAqjrCrd
         gTJU21qzPqsDLbz7BVCmhcwS2gmHNPUY07G30/vj0sFSLLIJ6qLYrpwNxQiiGfRnKJWu
         cK/YBNO5QZK9X8n7sS+Qd3G+J7dlgjq4Cr87InNdBoAjQmELT9Y3LV8yyZR8WwwSrkk6
         fZsIsyT7QH6PBYvqcNbktWZMSEWneQdX40NyARi914AjOPuzuanDWaRGkQjurGaZlmBF
         Qb81pR6JraWQFQXh4UCBJXfWduCYQIIrY10DN/z4ENZy3kYNDIFOgkE/6PSlw0IA1ji6
         AA3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        fh=iR7/9pq6l1GtrrYYxijMCyFAgFWkA7mB7QZv4Oh58r8=;
        b=DbrLb5zog8Ng0+g3QgtveYc3luXam9nscVD+wvh2eG2jCAzB8XEPRx0TwrmzTMoz75
         8wf2Yp8uLHZxLtD9B+6ybahE4i33b7XcfGDE8dhVGkczKLbBNdX+EZMkjMw5i20JQK75
         ytSwVEZoFm2APTeJI8NkinfnKSSMW+doJ3sVOZ0QtUwB10LTP3/TBSY3jvYt6qRA7Qop
         JoRkfeN1u1ex5sMTSN225KBQYM37cIym+CWLqF3fYFApYhVzEEbiWfv8vfHUeerx9Jav
         Vule5P56WGx6YpMZ73W1b9e16CUyHYg+u5pLBBB5LBzNP11LCWm8cQdh992UueQdmt4G
         mvdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205923; x=1796810723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        b=WRnizZOFij0inht7SQymdIthsaDzI0pME3KOdoRM+BH06y40Wy9K5yOMh8BKmnXrly
         4t6daHvX4O+WNSIislbSaD367nc1eQiS9IlRI2fE66NAMqP4k/YFKXqSsbGCSrzev52h
         h2+cYwiaAggRi4jEKiF7RXNcCJsc5eu2cRs5c2yrF67G6XMKwGMJVxR/wRq5JbrecPin
         GqCGn7NCSleiSwbJaSaOp6hxhwxvW3XkQWRvcKu0w55tXk8H21kE/QxjCDcYdH8HCbxC
         FMJfxP7wQIJK8uk9QsCx4uWbo8plsCouRQpFg+LZ2dbBByVJ6w6lRPlUQAGgLo2d5YXP
         2+hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205923; x=1796810723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        b=eoDDdeA2mQoOHpdFzXRRrL7TnXYXG5/VFpy1k9qrrovJ6QUfqanfs3rzS0G19CN2cZ
         gEwnFLoUHsZYlWQcKcpD6V9qRNwFSlshsDIzGxkhCEXT0SEFu/Ea2Xc44IL5gq0upJY+
         E1TR45hLOkTB+JEORfIwuDcZ3HHuYspea2qYxo46HCeTplm9j7YNs87tH2UllOHkxIxZ
         Q/ERFWKGMgct9BshkCXpJtjB7XdOYYI9LPpilEN872hEm/bKgAaMSL3k6FaaEA1U6vZc
         0I8Z4XKGZBDGs+FCNa3G9/+GKuL/gaijJselTGx0+pH1iaRjvw2NFjk18IzYDn+Kt6E+
         Bh6Q==
X-Forwarded-Encrypted: i=1; AL+hErFcTm4d7uYqJRYA0v3sEDnb242LLFoo/vg8rWtv0QsTkiGw9klwNjBUkS/3Q5ydiv08jNjevt3CjHmyDu8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/n5vE2xcEln9Pa+XsbZ7seyuisogSul6osX16DgLpkID3SLAaB
	R4NuNHkAIfUnwRosAZXlO3vvHCYEYouIrsXnM6mmm2F21ntE+FfKRCB2Y8sHe2Mf9d8Y5JILGBs
	JXB1FPObhfOaonKT/acwDofjmhOMlciZS5+Js7B4Cd8ulBaJ1NZoKttcrxDEk71tgGBCTUYYd20
	3s4puknKpxy4Pac5L6YJFLJBcF1T1NGVGdLwDvDJIuUQ==
X-Gm-Gg: AZFdTZdmxVOKJlvukKz3o9M9n3dVs8Gia1oXi2FIfLz2efOegT/TvRA5SPI/pOw5q91
	JjOiypuVNG+7O9aNWtz2xiG/UBSfElZHHkw4DKa+wAIipbj7fHzNvlN5MQYUQRUXcKo+bpnjJg1
	E13dXI35L96tHtuX0rHonYu7KGDIHe1TcBNt/eLgMmUPuZ+vN2nPrvS+yFCAO3KaIxIL1znSE21
	vPvs3Bm6bLkvyirXXlCG7msldP5ITjEEcImD04ifmP/GmPnLs6ZHmHONNrfO157hmFu07buhA0=
X-Received: by 2002:a05:620a:130f:b0:93e:95ce:5394 with SMTP id af79cd13be357-949ba81953fmr7087101585a.2.1796205922925;
        Wed, 02 Dec 2026 02:05:22 -0800 (PST)
X-Received: by 2002:a05:620a:130f:b0:93e:95ce:5394 with SMTP id
 af79cd13be357-949ba81953fmr7087097985a.2.1796205922477; Wed, 02 Dec 2026
 02:05:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:05:11 +0100
X-Gm-Features: Aa3M54pt9PbeCjsJerIHI9RQEBCmuLEZVXk0BFLxajNHGStCGMksZvsaGEBRT1g
Message-ID: <CAFEp6-1GgNgv4CDJK62LKOmGMp04vuCs5Tiy8hE+9gviSndiyg@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 07/12] wifi: ath10k: remove now-unused
 driver_recovery completion
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 2PlrVk7ow0mXo2NyM-WU9OAYBRRTYMqg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8aGuktUUXdGq
 05JotQ/hdUJei+8yQm92U6ek/LWvj2oOGlTy5KZDGBE+xLcFzvqdHLRSJmPE0oBGtO0r7XHE/C+
 o1xynhOoT1nBH2xeBuSa1siXy0e2m4w=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fed63 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=3EeqPOl3a0inpRUtf_EA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 2PlrVk7ow0mXo2NyM-WU9OAYBRRTYMqg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8RDqZ/rZIuzV
 K86+trKWGwpVekUEeDziuLTPxPSWMlNA5tEpoBbFJOoHH5WgDuGJeqIUiq3X+6WJ4t6hmNf7BgV
 xKPMtwmdgCnC8638nQ7c53KW7r+4sEMUMuXIq/vfcq7QPGt5Sg6TbkUZ9AYIesM3jlwcTOBOeEs
 9KDQiqen6Qgt6i4jVR0TwYV7P1sRTtaD1WP4N6I+cs7og7vOyWTjGCT5YlkK+ZK+cbwXVdrX7tG
 KLfP5RHutzI04jqtVoSCf3NJPDrNK0yR/c5R/0r/0oGobMHEsq/SVKNKyf9lGKGXruPl5ewZ2de
 J2TSb+d6m7DvpkRW6wXZL1KIxFaeQLNEeFc8atZ/Ne7aIOychUo7220EqbyuEndNkrKMG5+Fb6M
 ogAqNezxSfZZxEoOdpkpjJh7kd0zQK0Me03sUZJTqHQoopeeqDdKJ/D2wyWpm2+gvj26yHpFV1N
 I3PzJ18ky4N/ck3yLDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> The recovery monitor no longer waits on driver_recovery, leaving the
> SNOC remove path as its only remaining user.
>
> SNOC removal only needs to ensure that restart_work and
> recovery_check_work have stopped before their resources are freed.
> cancel_work_sync() and cancel_delayed_work_sync() already provide
> that synchronization.
>
> Use the work cancellation helpers in the SNOC remove path, then
> remove the unused driver_recovery completion and its initialization
> and completion calls.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 3 ---
>  drivers/net/wireless/ath/ath10k/core.h | 1 -
>  drivers/net/wireless/ath/ath10k/mac.c  | 1 -
>  drivers/net/wireless/ath/ath10k/snoc.c | 8 ++++----
>  4 files changed, 4 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index c3d1765e852c..6a6a5ea25cb5 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2631,8 +2631,6 @@ static void ath10k_core_restart(struct work_struct =
*work)
>         struct ath10k *ar =3D container_of(work, struct ath10k, restart_w=
ork);
>         int ret;
>
> -       reinit_completion(&ar->driver_recovery);
> -
>         set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         /* Place a barrier to make sure the compiler doesn't reorder
> @@ -3733,7 +3731,6 @@ struct ath10k *ath10k_core_create(size_t priv_size,=
 struct device *dev,
>         init_completion(&ar->scan.completed);
>         init_completion(&ar->scan.on_channel);
>         init_completion(&ar->target_suspend);
> -       init_completion(&ar->driver_recovery);
>         init_completion(&ar->wow.wakeup_completed);
>
>         init_completion(&ar->install_key_done);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index 3e4d19289de1..74a1a6567bbb 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1061,7 +1061,6 @@ struct ath10k {
>         } hif;
>
>         struct completion target_suspend;
> -       struct completion driver_recovery;
>
>         const struct ath10k_hw_regs *regs;
>         const struct ath10k_hw_ce_regs *hw_ce_regs;
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 576262d0ab6d..b79f12103d3a 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -8183,7 +8183,6 @@ static void ath10k_reconfig_complete(struct ieee802=
11_hw *hw,
>                 ath10k_info(ar, "device successfully recovered\n");
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
> -               complete(&ar->driver_recovery);
>
>                 if (ar->hw_params.hw_restart_disconnect) {
>                         list_for_each_entry(arvif, &ar->arvifs, list) {
> diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireles=
s/ath/ath10k/snoc.c
> index 8f171ab6f4de..1ec58ec1029b 100644
> --- a/drivers/net/wireless/ath/ath10k/snoc.c
> +++ b/drivers/net/wireless/ath/ath10k/snoc.c
> @@ -1916,10 +1916,10 @@ static void ath10k_snoc_remove(struct platform_de=
vice *pdev)
>
>         ath10k_dbg(ar, ATH10K_DBG_SNOC, "snoc remove\n");
>
> -       reinit_completion(&ar->driver_recovery);
> -
> -       if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
> -               wait_for_completion_timeout(&ar->driver_recovery, 3 * HZ)=
;
> +       if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags)) {
> +               cancel_work_sync(&ar->restart_work);
> +               cancel_delayed_work_sync(&ar->recovery_check_work);
> +       }
>
>         ath10k_snoc_free_resources(ar);
>  }
>
> --
> 2.34.1
>
