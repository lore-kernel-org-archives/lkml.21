Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205737;
	b=RHyV2oetDxwmrTpjMw7cdGCLSUNWWJNcmB87IVRlcOaoYuJpx4EL7wbP/71atW7xiIDQ
	 eB7CPV+LYpKxqJj70qnxhAS7WtuU9DnxR9Tag1Y+tksfF8tkwyrpZ+V/pXuh/1yEN3u4k
	 T90j5Yqia8M+xWjMuT7xKVEorc7TFAsINuwF0B6rhAwbnruvuXmxAovrZQrY3m0D+dJch
	 s31Km/fBdonFJKqdnch/x/NuqLt8B51LpMupdtvjLUBBwVx26Lwv6FJgfizSnOk+EvVLi
	 bYJimHAEUQGAuciYhGcrVbIW4bHU+yXQUovz6Cts79L80Ld4reRoS/2898Scma6fQaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
	b=iwHGPqtafIb1KJhtOtk/DB3qwJXj9pDCd4WEE6YG39x8dqvjXH7kTU2F0GA21SQcfzm0
	 T/gU8ZYj4Smr28lCDOawc2P36qUlIwEfsqcvce6oH7fa53TuAY4HGHqkXH9KxxtAcF35J
	 gllBukF/8UZIvS+U33fGol+Rv1wrlSuaVfxTVAVETTTbJohOWRNRsByhZZipMCZjbYa5N
	 S9P2HiG6lGZ4A6KxnwDu85KHjNqcLncs9uLX2yGdgdkr5KS54dw3SRKGvHGXFeB25uiw3
	 bP3zNWEmneTYImxbnO1Z3g5oBYtwxpWKZ/j1kcD61fxRQejrLq1l+MURTGg1j6gPICQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKlGtRBh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Liddpth8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FF3606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FF3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKlGtRBh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Liddpth8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7F52382959
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=; b=NKlGtRBhi60e70O7
	OYC4iom8IBVYv94Roay+cjgXmwaaSin/K9jSuAHfT3Ol8kaFi6z6nF6iqNbdmoH9
	e4CfUckK977q7vGuDUznBFryyk946aHj4CjaXh1ftNCsXRMx39LDcjTcqaXKwuWr
	9pZ9MsS6ZEXw3bDcywsoKjALtbMqInGuNh16lNfoQCDmHz0r8DF7cXa66+gxKOmc
	34qWIjz3XSoUIJc9B2EFSZGSeIqrJaHLVubY4kZ25rxq2sJXxz47qVTfAD1DUnWX
	xN90NVPy2T/a88ATBoNfybIipBJ74riiZCRbc2GKgwp7vUXHr19PRRkuXgpKrOVP
	aBviTg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jr7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:02:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so2096739085a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:02:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205735; cv=none;
        d=google.com; s=arc-20260327;
        b=CrsiHgYxM+Snhuv+kBh4J1gS1iqOMxk7xdfdpPkDSDgOEpzV2VamGqLnWboNQ5DFpW
         dvH7F7QXWJbzflsowr/xDuiMB308fN85sWBEH3ILhzlO3TWJF/z44RGQI0s3VxgUvXg+
         lMtgpCxxzPduE8i+vB0KQ8ktAtldEjawl+Xgvthdb0OmMw5YR/XDfVLsCYGunSWbIAFh
         D0TMuOCTOT6JhdwW5WKUxCHxXgy0qnhhpmuRjcky2/KT1OkS/82QG2WIP7IRJurg/KBW
         cRS/EXwqwlbgO1aGZsryDSYY2MDCYJZ8TLhN3FbKrqL1UbyIULeoostYdy4PYgbvOjd4
         CE2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        fh=YLEfHSYpNq5xGsGvHxbsY5o/5GGkOBrAd7tZdin/RFA=;
        b=EJ9S9s2ir2fjcCTKC0U2bofgj2FT1nwSrIyBzmnKmzXajSjM7acYfdKdvPs7mOgmGC
         9A1m2Ipy6GsQa1nPo+XDTJBCkaGPHwFGYAiLl5RkrY+jmZJFZPdegs4u1PRxnOv2D97p
         lT0vQ3S94K/HiO4zr9o+S6o1Fwe1tnM3tbYbC+XD9XJJJ4/Kml12Haj21hy3ekBc7nhj
         SNecOLp3HLWRsMUBRTbXUnR1gttTZBW7NnvCzvZW2yn32VrE1fKnxswsrHvI4d8isPEV
         8Vt1tDKxNQsNZW7mJgzFCLpKjmTLJaUit/VYD2QIQ79om34UslTQJNvniLzz3zDdGz3V
         VQFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205735; x=1796810535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        b=Liddpth8ObEZnAYStRkIPv9x0msbHzOH/iNBkgEI3tgu1qdjHT48xEiSovCLJmPcnP
         x3eBjp4ymdrOxKV/MimBqNYharVI5Yq/n0F6b+zS4mohvekSiREVRx+FZUYvqyjDHgoR
         /YqGIojk49mKr08IOLSTQqiiddz1YRXxgLTsd/F95aEpXx6oxWWV1YPAWq9Z3Wu2niz3
         Gn9X88dzw/XJIQyBRFGOCUGrQaBCeaLfdfLT6m6og+QRKya3lRmyVYMKA/l7c0lHeibM
         NFQBaSa9dfwG2Hoou9GDkjM2qucTuqKd6goRkyDFhRApfXt1siasLycuR5qrzqP/b1Mm
         sZHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205735; x=1796810535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        b=pspnYvsiUYmqJSeRo5DwAy3ynrPhP7Zm/6NE/xohmwJDJhYol5IUxWciJtL494IdQh
         NZ9WmLNbpuZjUkGB1v3DL5Kf5Tt6eYItj+jpVMsTuxpmlGwNabMLRzErc2VwZJkQs9Ex
         +0hF/OIlic3ECpbXyJUlFhzlJ9ZDp19I6A3ndnxoT1S53PisyQZEkqmONVD5+jAnCfo8
         AfA0YEzR5LOFRMXvO/PsWm9YQgMSreKqMEETwIUBKQXTcv5YK4GfJ/WTe6xkFxFjSgiD
         uqgYQI5vOSXBQQ+n49jzQcPXY9Jlx/e3mp+DCgr9zjfOap7GLCmmJiKKAJU+I6kTAtl4
         gPrQ==
X-Forwarded-Encrypted: i=1; AL+hErECxqAqjyDU+4GTZ1dkAseADpSB6/1QVToyPycN5Xnad3WEffMWP/jp6bVu5s3+Er8v2r8UJBGbWFOtllQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ToOD8kmhA/2qStMk6YB1DXdByN5vzEafdCsO/oLn+AFW3ErT+
	ewt3RSRM6RrKJ2bH9cg/FYAT2yt6AM3PTBNfl57nIePPI82roDgFKqBKbHVzNijnklU/7PVw+JG
	4KcoVoQGVexU1C82K1SIlk75BBO818/Uuyv94rCqoMyuVzHbbYoKQ5wki8BjhlKhMQ9eDoxFdDb
	mZ461I9VGWx4Q716F5qrWsUNqdRw8smYOu9UHbYOqgtA==
X-Gm-Gg: AZFdTZctX+S81kvK5L5VpEOZ16wIIImrcODa17XgsGMFDPzfh2xehXF3ScPWYRVnHXS
	DkzYsqJJYy/Cz2DtaPsbXlwL4W2tVA5npFJHK9uThJklSclRwzeSY7NdDQXtUbAwwgCXHGw9yqB
	MeiAaZGLKVv/xDEELXW9emtiYz3urs6I5//F3PzELZdY0+ZEx8jnKO0chli5sSiGuaatu7dOXpS
	xNEpSt2VobDTtALDdYUgj6TPaUqfthCVgjiTB6tC+MBYGmMQWEjJ4LLi3olmiTHc7AnpV+GaGs=
X-Received: by 2002:a05:620a:170c:b0:945:f5c0:a630 with SMTP id af79cd13be357-949bab34e4amr7318291585a.40.1796205735085;
        Wed, 02 Dec 2026 02:02:15 -0800 (PST)
X-Received: by 2002:a05:620a:170c:b0:945:f5c0:a630 with SMTP id
 af79cd13be357-949bab34e4amr7318285785a.40.1796205734512; Wed, 02 Dec 2026
 02:02:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:02:01 +0100
X-Gm-Features: Aa3M54pN6Pvka9zpsgcjtCnSajvuC6zn-p-VMolsIPupnXiOIDzvpogaOZKoIMw
Message-ID: <CAFEp6-3=yYjeQqZFHANDOrCyc__qi1yCjtd2j99Nj4=DJV1n3A@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 05/12] wifi: ath10k: also wake remaining
 blocked waiters
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0feca8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=HLf8MSmgsh8yFXrxHvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6e/5pqyqaqKv
 BgaXX8gLXO6ICNbdBV/8sKsBa1s3S2QE/VYqFNdiQQ2PK5YiNfM0t7jpoxEl31vBVqL7bDWb7Io
 Eyr7N/nfSnQz13FxdtwaK6ezmIB5weo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzVSo1B5nCqQI
 wIGr2YHAWipI8QqYXnVZP5nf/nAbidZXrzuj+hpK56V/XkMOeZfcAEteupOq4q6/SHyZcKSyo2Z
 xRIV1nSV+0D12OX+Ucx1BBx+xz80XjiAp9sqi6iNWPxAf+wV9x1U31LtUn7kMw0x9tDUHVWS4kW
 ZRZfe22L+Tsr5/PHQYvYLJClTUjxO6mfbWXr90H79f1gbjDYlMwLdyoIdCPHqw/9FnAdxANzdcY
 MCp49c689T9/aEIdxGnClKnm3iv5DfylEzgHc8NynVyuqVrJ4azhKbv5U3xOpp9cuCqwC4SaQtQ
 QRITI/GfVX0sDfim0/NeCNdSRkpesldwl6ObG4a0JSmZ2SnEchlatL80GutnMXO1RsmBbjtyGqL
 M92lz8hF10La9+iOoT2taWflBXR2igmoxBSfnPMaCM1yLJ0ZKnm1VGbOMAMnODRakI8ubx9O547
 p6wDjRAskcdji+kBPnA==
X-Proofpoint-ORIG-GUID: SCObjGpcGDSm5-ZzerR5_dOc4zSNIxs5
X-Proofpoint-GUID: SCObjGpcGDSm5-ZzerR5_dOc4zSNIxs5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> ath10k_core_wake_all_waiters() still misses several completions,
> leaving their callers blocked after the driver has given up on the
> device.
>
> In particular, callers waiting on peer_delete_done, target_suspend,
> wow.wakeup_completed, peer_stats_info_complete or wmi.radar_confirm
> continue sleeping until their individual timeouts expire even though
> no further progress is possible. The WoW and suspend waits are on the
> suspend and resume paths, where these delays consume watchdog budget.
>
> Add the missing completions to ath10k_core_wake_all_waiters() so the
> callers are released immediately.
>
> peer_delete_done is not otherwise reinitialized before every wait.
> A completion left signaled by recovery would therefore make a later
> peer-delete wait return immediately. Reinitialize it before sending
> each peer-delete command. Introduce ath10k_peer_delete_start() that
> bundles reinit_completion() with ath10k_wmi_peer_delete() and use it
> from all three call sites, so the reinit-before-send pattern is
> applied in one place.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c |  5 +++++
>  drivers/net/wireless/ath/ath10k/mac.c  | 14 ++++++++++----
>  2 files changed, 15 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index e907ca1aed3e..f47727d461e3 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2542,7 +2542,12 @@ static void ath10k_core_wake_all_waiters(struct at=
h10k *ar)
>         complete(&ar->install_key_done);
>         complete(&ar->vdev_setup_done);
>         complete(&ar->vdev_delete_done);
> +       complete(&ar->peer_delete_done);
> +       complete(&ar->target_suspend);
> +       complete(&ar->wow.wakeup_completed);
> +       complete(&ar->peer_stats_info_complete);
>         complete(&ar->thermal.wmi_sync);
> +       complete(&ar->wmi.radar_confirm);
>         complete(&ar->bss_survey_done);
>         wake_up(&ar->htt.empty_tx_wq);
>         wake_up(&ar->wmi.tx_credits_wq);
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index a51eb070d987..576262d0ab6d 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -837,13 +837,19 @@ static int ath10k_mac_set_rts(struct ath10k_vif *ar=
vif, u32 value)
>         return ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param, =
value);
>  }
>
> +static int ath10k_peer_delete_start(struct ath10k *ar, u32 vdev_id, cons=
t u8 *addr)
> +{
> +       reinit_completion(&ar->peer_delete_done);
> +       return ath10k_wmi_peer_delete(ar, vdev_id, addr);
> +}
> +
>  static int ath10k_peer_delete(struct ath10k *ar, u32 vdev_id, const u8 *=
addr)
>  {
>         int ret;
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> -       ret =3D ath10k_wmi_peer_delete(ar, vdev_id, addr);
> +       ret =3D ath10k_peer_delete_start(ar, vdev_id, addr);
>         if (ret)
>                 return ret;
>
> @@ -5893,7 +5899,7 @@ static int ath10k_add_interface(struct ieee80211_hw=
 *hw,
>  err_peer_delete:
>         if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP ||
>             arvif->vdev_type =3D=3D WMI_VDEV_TYPE_IBSS) {
> -               ath10k_wmi_peer_delete(ar, arvif->vdev_id, vif->addr);
> +               ath10k_peer_delete_start(ar, arvif->vdev_id, vif->addr);
>                 ath10k_wait_for_peer_delete_done(ar, arvif->vdev_id,
>                                                  vif->addr);
>         }
> @@ -5955,8 +5961,8 @@ static void ath10k_remove_interface(struct ieee8021=
1_hw *hw,
>
>         if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP ||
>             arvif->vdev_type =3D=3D WMI_VDEV_TYPE_IBSS) {
> -               ret =3D ath10k_wmi_peer_delete(arvif->ar, arvif->vdev_id,
> -                                            vif->addr);
> +               ret =3D ath10k_peer_delete_start(arvif->ar, arvif->vdev_i=
d,
> +                                              vif->addr);
>                 if (ret)
>                         ath10k_warn(ar, "failed to submit AP/IBSS self-pe=
er removal on vdev %i: %d\n",
>                                     arvif->vdev_id, ret);
>
> --
> 2.34.1
>
