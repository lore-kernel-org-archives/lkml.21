Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029211;
	b=QjlIoRHDzgXGFDtLIFkX7zAD5EpBCxTCLrBq/YUvn4DxC4WC1vXVIxuKHZn6BQofa89j
	 57I4oc/tEQaNNKkxFwG96swD3U625ksraG1cwtFRfnmNEwUNYhfypTaafxeZtLNaK/dZh
	 kfLJ8aVkucI2x2FfwNtibgBa6uPhFOyGNunxmwH6VSeDIs78pTaypip0Kt/hDoBTA1nh2
	 T66VvHUriwtirbXVBQQyvCtBQeqP9hlAwFw3R2+Llgm54t0UUpOpYMW4OGxhwvbMf79/7
	 jDl1SUHjU9z5oqs77XuWsE8i2rNoN1hja6cLhP/1j4GSgFW6ch/9CBbC178cP+MzQDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
	b=j3eEcV1x9860/1BM6YcrIekG8IYxnLjKt66Lq5XHG7/yQKHZ/pRWWoZCNx5PtW7uZfks
	 ZqgIzX2U5liEeEcRjJQMezEl6mq/+47YIoFlrwJLzEfwYumhozN2AK3VMRyOS2zhrA3BB
	 0LyvEFOc0CW5LasNVsIAxw7LpasofVbkMyjc96L3RrWZ9fkk/jyxuiROxmjeeXE+c2hNV
	 LJRjhSR6qtEv32fdOP14NGCqBOBWD72RTMbQsiATSVzqWPTK8rTUeQYEqUc5phlXojMuY
	 9KeTqt8SATwpM7O+nB7pA9bhu9qjmbAMaKi/MPhzamA7QlRR6tVSb7MhWCZY8WNiWMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS6osyz9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlymtrQq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE80606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE80606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS6osyz9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlymtrQq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n6J61639887
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=; b=LS6osyz9caHyuG1T
	0LQUAV/C9eyChmKUk5ePLzrYfeRr2OqCTW++d1L93lwb2k3nmiBEXr0FiklFnpCA
	qx20PyJx+fuba+GNGsTXHhqS7FAlfdtMiv97W9vdjHH+d1xqHJ4MNXYkhI9046Cc
	dMk2Ojxke5REdpVW7JmH0Lif0DBh+Hf5Vs1RHli885qPXWx0Wvd1AatvyavhUX4a
	xWz7QAY9Fx++ZIzwnO/aJ9omUT/4Q/wew66kA+Y34iOn2Bc0CvAxFr+sG65OBKvq
	hjH6I4klPhsE1FzMMe9Ps4HF0YlW+5ylq/+MYp05/VfrKrSpTLvL6THQU+C6970y
	dksu1Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477ggcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso921552585a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029209; cv=none;
        d=google.com; s=arc-20260327;
        b=iJL5YRlTEZ1jGRCw69kvD6iI0EIHxmKik4a44mnz9QOe622EVTYdvCi/WWxVFGcuq3
         Tu8Ttb1zRrMjOxQoRvQ9tgXWvIEVgv8mSkcFbSzqlBYdCZCaj0RkOXsBNmJOSnZPiKML
         21kK/VsrbTsV1mA3iv/StvA/64hM/yPkGEvgDgK40+Xv5yykqu/FRkS3hHU0nC/MVlXb
         3pLh2nnIukYT/yQJzVN9xjPLWOlusR+nnLEP9Dvw/ESBFBVsYLsWicpJDBIDtWITH5DF
         gULc3inyrWI1ujSWskhuU6uBecISj2G+NuIzU5X37qaQWz3lEyu9TCJiQe9T0Oc+QjSt
         bjoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
        fh=kl6yowTV+H/nLxGsGM3vrVdB2ZVxJIkkGnWpcRYJPf0=;
        b=g053d+RmJpo1BzMvyR3RPTJbMu7JJQMfx62RE7FPS6ovVWCZd/u5LSWTvEe1lPZtea
         gZaK8SkU0bfb5PELr5vrMCBlUw9RYrMrdT2PXQAFiT5dEv3VMg/RcMtJXSlT4fqofEo4
         cZnTsfRJb+kGjGyU8hZZ7g0ymwTXrqhXPrn37EvOKicF1C+qBwGiI/5+awqHE6Ksz5yE
         V8THRv+8HHrtc5/0T9KqIKv4eC6yS7wQF6/4dGXfC3VCUvCDQ0L4yf4agzKrWstg/hsm
         Ce53R2nA4EK0E57m/O+NWmlaVP1Kg3WcDEf40GMaM0yCDXgC38IYQODnvosM0GdS+R2e
         1lMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029209; x=1796634009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
        b=UlymtrQqiE8DQuDzbz38FJcidt9nrkMZiu3bkfZITPrdmSQm3B6cH5HG1w/DGhIyXC
         W7/bOOBRVcheoWIkg848+cSFC5j1rwQrMKQ4uwrKamLcWWkiOiG7mcUXBex57UFfVx96
         gXHNs0URAyFwKc5r5ejhaCmGCDzDcJIquD9nAzbd9pEpADldX3iuZn05PJhHWTJypRko
         sPjIYGDKTTyorlqJlxn+mLimwjUbbDFrpBqZ+VYsNBElHOs598T0MRTuDs2RRqNtmMCA
         5KI0yz+z8YEyJ9RIfmUgiihcJNnS+9wJWEB03Owtga8vV2DC/bbqBg4ZK57ysJ5EFf2N
         qHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029209; x=1796634009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKSUqNQZBi2P8UQdVmkvriXxetneaJTbBP0Gc+mq5bg=;
        b=kMMmqwd9V3Hl10qrTGsAaJIAHvoxso5BFRm706KkAmMzr8qw/faun7Gw0TqQnMWrmM
         qMrCoYlwdgB9egxz3sSrA242BfRj8Dk9snhHdKFBxyVuXy929UmGd+6jqTmWyBYNf7e7
         7yQrrDEaT5ttY+MN0ZL37hfcHl2v9pC+upZASmEj2+gA/cox12S21g367Y6hxwJ8O0QV
         urG/K/+FxonLaDB5juoWXRUJL2wJlc45f1n0DFMzILT6sBPzZwelpjCEXNzq/Y4IqI+f
         GVvjVep+xm+4GY1W+8b1WRSq/D5SCrvA4GZotN+P4xfsHD0H0Mkyr4bWf4O5Hw5jc/CL
         xEtw==
X-Forwarded-Encrypted: i=1; AL+hErEdY4XfS1n5BfyV6LXfFgw7KvyiMEHu1Rfd2obqEriyIlXLchJ3p8u/bNRKPOHx3pzqFumUNFWMoldSchU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iPKTzWb2PnWGXfc0to0Yhx2f8xoyIf0Ca81BpviaFOPhG0ME/
	lP83uSR8tojPcyJhwYHRDT6SURFripZ16VlnoYBaC89Be4ytwJI73gH1IQns1AYDcBvOZWb1/n0
	poAFLnNqsyzKfjZ9iGz7h4zn33MoHsa0HtgYg6RDqgYpF+FUknehZhtj9DpZtcngrt/k6IY1ZXh
	15FP9fd12lnO5SeVb2qk57PYMn6rH3kWJOKAsQ5YYZZg==
X-Gm-Gg: AZFdTZeDdAfo/NDjBsVeYniLsohmiIvmfEL0Rd7I80UJ9WeoY9A8VHhjukdCTJXcLkI
	44BV//buZLbmtROrBoP7NQBLzPe6HVJk82FFbq4W0m0yBVphe12kEOUD9AT/fbGSfTh8fE492m7
	6qs7CDyk1MDbW6CeVZwxMwQPrjROSrR97iqbnOqHw0uxwVddJqBR0Mb/noAJReAGrWVWQI4MIf5
	WOIiG2WegFH+xh9HWifa5ACIB6U339mD/m+lqEovJeG10C7VAI/jxQiYy8klJ0B5A5nzdMhA3H8
X-Received: by 2002:a05:620a:2886:b0:93f:707f:28d2 with SMTP id af79cd13be357-949ba9b83f3mr6098111685a.26.1796029209469;
        Mon, 30 Nov 2026 01:00:09 -0800 (PST)
X-Received: by 2002:a05:620a:2886:b0:93f:707f:28d2 with SMTP id
 af79cd13be357-949ba9b83f3mr6098105185a.26.1796029208995; Mon, 30 Nov 2026
 01:00:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-2-vlwwwwww@gmail.com>
In-Reply-To: <20261128233157.966718-2-vlwwwwww@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:59:58 +0100
X-Gm-Features: Aa3M54rNQ5V-wLIZP6j8uZouVvVxkeh-C4QjmoaqPTREv4WCV1oTYHmITsy0A-o
Message-ID: <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only
 on encrypted data frames
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 7X3VWZ44ZbsxLe2K54zqRSgd4qe58gBy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX+YEF9w3QWKE+
 oouxDSMsihKbCsydwcrAFL00D54lvy3uoOqAMWBHeRmkLC6CMaOG84z4Y+nwUDuHlP7LRnt6/lo
 59xYDeGchspu2s3CKt9ATooI8/1me4o=
X-Proofpoint-GUID: 7X3VWZ44ZbsxLe2K54zqRSgd4qe58gBy
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d3b1a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8 a=cqn5ng0cSB-77C_hsDIA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXzq1sYNUTP2NU
 R5yX9kdxOORCXDiqDlUrM5LLLH2PSyNIaP1ATHPluzq8TuiA/qfTzL+Egz+1MD1p7jqB2fYWZR7
 xeum1pdwxbJ8ECsZADinrziJnw33DzMEyjujPDjnITA9ejz1CGp7U1xo3PiyFyxggeB89bhYVPI
 bs0qLIpsTS+8ShbUnWfFcFCDObXhtzHAQPD3kiQHGFfH/F0chTetAaOQO9plOJDZb5LPBtR0t7r
 KSKrWWmSWFdFBMSInvDhyi4lEZJKFHu1tKa4oUg/bpmIQSyCuyKzfpFsVe4iIkD7WsbFqjxbp0p
 qHUzmw1bzuqMmtdB7j+lJdL/xEwQkruPlkfrCeiVxyr+jLdHvkXkqxQ7w3DaxxLPFBB15XJHu64
 CxbGhWWu6XkayYAf1wXWCGM5ftxYCYPnD6lZfe98i9/MAIc5d3I5U3Emx1so1WU5346sI/PyssC
 LBL+DE2OJkqpd1/0cfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On Sun, Nov 29, 2026 at 12:32=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com>=
 wrote:
>
> wcn36xx_rx_skb() unconditionally sets RX_FLAG_IV_STRIPPED,
> RX_FLAG_MMIC_STRIPPED, and RX_FLAG_DECRYPTED on every received frame,
> regardless of whether hardware decryption actually took place.
>
> This causes two issues:
> - Management frames (which WCNSS firmware delivers untouched with
>   bd->dpu_ne =3D=3D 1 when rmf =3D=3D 0) are falsely marked as decrypted,
>   preventing mac80211 from performing software decryption/MIC
>   verification on robust management frames and bypassing
>   ieee80211_drop_unencrypted_mgmt().
> - Unencrypted data frames such as 4-way handshake EAPOL frames
>   (fc 0x0288), where WCN3620 hardware leaves bd->dpu_ne =3D=3D 0, are
>   falsely reported as decrypted and bypass ieee80211_drop_unencrypted().

Does this cause any user-visible issues, such as connection problems?
Should we consider it for stable, with a Fixes tag.

>
> Only set the hardware decryption flags when bd->dpu_ne is clear, the
> frame is not a management frame, and IEEE80211_FCTL_PROTECTED is set in
> the 802.11 header (verified on WCN3620 that hardware preserves the
> Protected bit on both CCMP and TKIP hardware-decrypted data frames).
>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/net/wireless/ath/wcn36xx/txrx.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/txrx.c b/drivers/net/wirele=
ss/ath/wcn36xx/txrx.c
> index 882699879..a554c59de 100644
> --- a/drivers/net/wireless/ath/wcn36xx/txrx.c
> +++ b/drivers/net/wireless/ath/wcn36xx/txrx.c
> @@ -355,9 +355,11 @@ int wcn36xx_rx_skb(struct wcn36xx *wcn, struct sk_bu=
ff *skb)
>         status.antenna =3D 1;
>         status.flag =3D 0;
>         status.rx_flags =3D 0;
> -       status.flag |=3D RX_FLAG_IV_STRIPPED |
> -                      RX_FLAG_MMIC_STRIPPED |
> -                      RX_FLAG_DECRYPTED;
> +       if (!bd->dpu_ne && !ieee80211_is_mgmt(hdr->frame_control) &&
> +           ieee80211_has_protected(hdr->frame_control))
> +               status.flag |=3D RX_FLAG_IV_STRIPPED |
> +                              RX_FLAG_MMIC_STRIPPED |
> +                              RX_FLAG_DECRYPTED;
>
>         wcn36xx_dbg(WCN36XX_DBG_RX, "status.flags=3D%x\n", status.flag);
>
> --
> 2.43.0
>
