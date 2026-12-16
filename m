Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437776;
	b=bUjfwaF61SSeoQbwcLAdcTXwylDKD5jzHKXzgtlJU7fZ7a9gKv6CWWuLQMVd5eCMVTp4
	 /MD2Ucrq4piM1KROIA4ntQ3tDEZiTNlTG5FVgSuy4Lor4gAEl6enEElJhV4lTqYShyqbx
	 9F9lIUL9UrXbLMVlGFTxkfrxyRB3DKijXDlFV3xHi5mBO5kYswQXNtCRahR0W/69xMRMk
	 wGR7H7zrn3vw3dREDuAVpqatdAuiufvT2rWyirYfuwKuaMwWYjRTRmxZ/CxhbRz1TZ1Kh
	 +7JOZqsQTM9GOwvLxEeHooqRjsq0TRhVOtKqWCjYb5L75k2tsJzr3aJFLxu0TV3SUVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
	b=U1yOThUWIWCO07rvbYhVHqRbXkgzvNBwiaS9uY1ER9jLH68hZkinkp0ltAFjP1DdmVnC
	 tEVJB1Fek7kgPS01/1cBYJl9P5q3X632pTra/A4v3JU+yDYGcDHVGcufUuGvGM958U/mc
	 dTIDcFdqJoI/m+K3y3ez7eo3X/hRXnbKSmmxi8jkNBldRWLl7chBR9nx6VC+ej6kxC0tB
	 IZb1322Au2bYkfr5VT8Oq6h3HAXqcBcLNq/nCpowF3aclVBW0xCFQng5gCC7K/hX1UVqD
	 2XRTJafvl5Qyv8+NR52BBbnoCyNO03KnRxDX4XCOSQ04PYIg/NG0bhK8YuAywhlbD6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ex7afBzl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUAA98Ej;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66322606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66322606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ex7afBzl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUAA98Ej
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGForYV2893603
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:16:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=; b=Ex7afBzlm+zracIm
	wv1wQmnzCPTByCO9s89fUa23kFQqQJDQnilM0momcXorGQn5Mt+7PUr5EcyfFCZP
	39fNHvW04QTHtKBnUYAwq7zlo2WKa39XWpVZPbOTL9zPtDi/+pKW1uhrQyBA9QDm
	PpdZB/0hEFqmbZbaZfYUk41MjMXkUUoye0pK1wtBo/A9E7/B+jdYhkMOew85uFee
	oT/OQtG3HLv+m1PnDTR0uYXR9L86lxj/8uHjy+tjYUFuGundmL2iJxYksndd/lX1
	EOD3VzhGPEuKTVYZMQr4ssnL0aJJk20qGNAz81g6mcvKn9O8pm88/j2RDldb8Nf6
	wybL8g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crfsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:16:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso275319eec.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:16:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437774; cv=none;
        d=google.com; s=arc-20260327;
        b=l3Laep2ZsZgfbSshw7oSLv46YRVXqexJJwVY5OylM/udvYynXkUKOkPcWfOXGBewDm
         e+lHdezAheKVM8hRHbEQaQlo1C+wIuRVwvlhY7HC3p9VOwe+N4F3QWMCnvO7WEKZgtp2
         YpI/Ht7I8EXbXIld/oFs0Xe1j36niPqRp92agaiP1lcSUyn5WAf+vYmFTUzQ/znlbATt
         7PwFnuoeRlhZclAurki8VtyCNk1MHTIkkbq0WcPgSTKH2X0Nitanz6W3J2rvO1Iu8ZA/
         WGiLzYRLMW1IfjpxfyjW1GUuzOgHKcdU7Q4eL3IbDUHam2esyybFMkZcGuGsvBksY+D4
         Ssrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        fh=qDUt6y01kG+o8dCJfj7KMjRqpwB/p6KZcnU2pacRxrw=;
        b=X1kHBBfri2H6W9XQvzHg6leOrHY7pg3MEweVkIx0FJO0QLwKJ+tF8qsLWGHZrLy1Gb
         89h+kPXmbAFxnYvfcTl3chuTJA/fG5D8hb5N08GHAMOrMQ4FiNjSKXUQzwErAJgZjJj7
         D2wmZn3i/KB8qLKYi34frjSpjhmRq0U2yLA/iBAVUWK9OPyfh5t+xEi8djfQwuWvlif+
         VdUWwdXuXvOBRLdVRmI0cfmg0OdRkHdP8jerVr3QYMdH8Y+N6sGO+yBzhVuVyN8MhLeL
         pUJi1IeUzVcMTj57tgZ7y4wc/NK5hb/WgoeFmcMWOzDNNN8woblqHjF2GcNQcUj1MeDJ
         VTvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437774; x=1798042574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        b=OUAA98Ej+StcvKh98Ww/HBu7pqJZgaY8VZLwh4iiCN6P28A5hR+84AJFCFkB9j/peD
         3e7knabJ9puzO+P9INRpUWdX871JDdX+oI0vL7vpzWgIWLVAb7bdaNdL7IAKkFtJwIAj
         bY6A86bbdbR657j902vYfpv4rucrzzXamUCNZHorF7PzX3YtmSlnb17bzBByzDteHFEw
         PptvhTITuCjyr9ynGoiYODru/FA4tBg9ejEMnhyJEWX5OUZKUvijWnQdlBWPg3T517cX
         da3MhGYOtETKFNzweeW07Na2QgRdTE1xxjd/lrXW0UrU7jCsIHddECyUfYXw2NX9PWUd
         9VIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437774; x=1798042574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        b=Hv7V2tNcRphKMq0fGKKkCLk+OugaWlhE67zS++D60TMvRadyPMTFrOyLYNrFTb8RGE
         EflONIqZW5NnIYzC9dQMtIBbGm6tOFPhnxyXkBGUT8a+RXBnYrRNxE6ToiynrSqeNgal
         KbwyBz2p3OOKFd9vQlJ1XL1dPwXlSJOryE1CRmhmwRjFpEjNIDIW2iT0PH7zdXqsQetU
         fz3+xzk1IS3C/r1hOt5JYpuZ5KfdzfRlhdxSdrikblhvudUOb0x7wnYcchJlYkFXdLsS
         2BqanFwkTzWn3BrgCI8x4Pc5uLvuriYzlHUAR6vhf7Pk72AuS2EmbD8O5qskiwO9cV8e
         fc8w==
X-Forwarded-Encrypted: i=1; AL+hErEn/NvK21KnPLh+G3K4DTy552fEHfDR+Vq69KWu9b5TSJ0Ft6DVgotX3zocCN+mN3KmSWk3LJfSIeJPlHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL9Cp/0U1QBfMVuk3gXcTrs5LFf5wsIlSCibtM+43A+W0WKLRY
	/cRfIcnm9uM+LMe0S8PPLZg3ZT9v9HD4dDWyBWY+mnhqz9K34nA4zHR7E8tGhqb5818XsMhBHuv
	9VOoNnVd7UnR1VBO3GJ39G4IJcLPmzIDMUtwExKhDhafdBDxnb+Jg88JU8c7VdY9a/ueGXl3qyf
	i25lGfAoArrAlo7KU8m7FTYH4UTwSB3lzCM/Aks35b9A==
X-Gm-Gg: AZFdTZc6MZ9wAt1qxnuoab3GMJRWuEVX/xPQ8UKrNu0+zksXVMzBuvZsNKSVDhDr4Hc
	mhjPVbhG7WCpgip+pvRzsMr2235wqHug7Rqe693AUGH5WcJMo3e3vF51mt+aSr3MiB6jmQXIrNI
	Fob3RaD1iEKPg2meFWsawy2tDOW750RmGtbY+yP3jiFLG1njBihNHSNP/gddoyknZ3Abps5T7W9
	hy/G9QyO8dgqyvsJ9tMAiYBqwL2
X-Received: by 2002:a05:7301:6910:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38a53f47a88mr4253154eec.0.1797437773589;
        Wed, 16 Dec 2026 08:16:13 -0800 (PST)
X-Received: by 2002:a05:7301:6910:b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-38a53f47a88mr4253125eec.0.1797437772852; Wed, 16 Dec 2026
 08:16:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018171803.1545946-1-julius@bairaktaris.de>
In-Reply-To: <20261018171803.1545946-1-julius@bairaktaris.de>
From: Tamizh Raja <tamizh.raja@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:46:01 +0530
X-Gm-Features: Aa3M54orp_r4M9OXcmI8RB-wPv33J4CS0gm-ixJH_JLvwl9ilQHL_XujSnNGz0M
Message-ID: <CABkEBKZ7JVGGJX_3w3UURwojdL-afTWn80xPypBr=MkhVhA=vw@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath11k: report TX retries in station statistics
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org,
        baochen.qiang@oss.qualcomm.com, rameshkumar.sundaram@oss.qualcomm.com,
        john@phrozen.org, kvalo@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b94e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=RHWpWO8wlzsXRCjxs6AA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXwdYOIScihlkf
 bRb/rKDYsIlDHdBN7oUMsvEf5q+LK9xBI8bvB6Fqs2tQ6T1+7hMUPYX5oFV8WKchhvTr+pA7VSW
 zEgJve5aEcaOGNB1CRchtLAWr8CzfHM=
X-Proofpoint-ORIG-GUID: I7K2JMrV_Z4trIqCXBkMH1tXV6udpg3l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX0OIrDvJ/4nKF
 12BkVz2uXvlt5jgV3Wm7tQT7iqJaFuTmRP6ZxzW3bpvUm/EcVe39ABTRRFyTH1eBXB05b3CYJLE
 3wAF7CfCqXW24XvYHwS7cnrcGTYAhabdVbZYnv7GP+3zCmV+uCkgiJJAHGLaFmB6UQHuZfeGeZL
 qdBVYx6WDpQtt61+Xd0rF4a5UjoWru6G2j4RHNO1yU3QcwoZ+7LxAKgqWv6KPMPreW0S7nAopCq
 CKD+pJ4brpbHDAgUj2g3VhQfmvVRa+k7Xx3ESZ69Cid9xFHGIMAx850cu1EVYW+PnI34We8JiZT
 1ZX9G1wdBrs2x7kbwNHicv+RYUMgtkUXs0VcvRqSQBHhw5D30+pPeYmNkMlNQoq5ZRoYyiexIf2
 Rt+UCRH7zuYAAiOT+LnNoMgYEsdRABGDGioZ5A+bx6Ze1LNhATlgxTtlJjb9KB8YF7dhxwMmPZD
 nXYrMqhG59EWJbQ3EZA==
X-Proofpoint-GUID: I7K2JMrV_Z4trIqCXBkMH1tXV6udpg3l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

On Sun, Oct 18, 2026 at 10:48=E2=80=AFPM Julius Bairaktaris
<julius@bairaktaris.de> wrote:
>
> ath11k does not fill NL80211_STA_INFO_TX_RETRIES, and mac80211's TX
> status accounting leaves it at zero because the driver reports no
> per-rate try counts. The HTT PPDU statistics carry the MPDUs tried and
> acknowledged per user. Report the unacknowledged MPDUs per station as TX
> retries and leave TX failures to mac80211. Over 6 runs of 30 s the
> station's TX retries track the firmware's pdev mpdu_requeued counter to
> within 57 MPDUs.
>
> Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  drivers/net/wireless/ath/ath11k/core.h  | 1 +
>  drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +++++
>  drivers/net/wireless/ath/ath11k/mac.c   | 3 +++
>  3 files changed, 9 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireles=
s/ath/ath11k/core.h
> index a0d725923e..f7ba888b61 100644
> --- a/drivers/net/wireless/ath/ath11k/core.h
> +++ b/drivers/net/wireless/ath/ath11k/core.h
> @@ -556,6 +556,7 @@ struct ath11k_sta {
>         struct rate_info last_txrate;
>         u64 rx_duration;
>         u64 tx_duration;
> +       u32 tx_retries;
>         u8 rssi_comb;
>         struct ewma_avg_rssi avg_rssi;
>         s8 rssi_beacon;
> diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wirele=
ss/ath/ath11k/dp_rx.c
> index 6d95f7b343..726a9fc807 100644
> --- a/drivers/net/wireless/ath/ath11k/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
> @@ -1454,6 +1454,11 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
>         sta =3D peer->sta;
>         arsta =3D ath11k_sta_to_arsta(sta);
>
> +       if (usr_stats->cmpltn_cmn.mpdu_tried >
> +           usr_stats->cmpltn_cmn.mpdu_success)
> +               arsta->tx_retries +=3D usr_stats->cmpltn_cmn.mpdu_tried -
> +                                    usr_stats->cmpltn_cmn.mpdu_success;
> +
>         memset(&arsta->txrate, 0, sizeof(arsta->txrate));
>
>         switch (flags) {
> diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless=
/ath/ath11k/mac.c
> index 1a237adaa3..066a503d76 100644
> --- a/drivers/net/wireless/ath/ath11k/mac.c
> +++ b/drivers/net/wireless/ath/ath11k/mac.c
> @@ -9435,6 +9435,9 @@ static void ath11k_mac_op_sta_statistics(struct iee=
e80211_hw *hw,
>         sinfo->tx_duration =3D arsta->tx_duration;
>         sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_DURATION);
>
> +       sinfo->tx_retries =3D arsta->tx_retries;
> +       sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
> +
>         if (arsta->txrate.legacy || arsta->txrate.nss) {
>                 if (arsta->txrate.legacy) {
>                         sinfo->txrate.legacy =3D arsta->txrate.legacy;
> --
> 2.53.0
>
>

Change LGTM
--=20
- Tamizh.
