Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343989;
	b=sQ1kbW3CnCTOS9N0kSIL86GqgUgQFGhuNB83K7PpRaLqL/7cHBsIUuYnp9XOgokiVAsM
	 No3fXObO8kzSNj6TRUV77s9I4yNzsnjFrzAfXvX1c1Vc0phC9TqcS0en5ahRh60Ls4A6d
	 x8xfAfhghVuar+IwKR35CibMLh3kJrU+rACj2zahRVcw0pPy3NLE8CtvY3lseyJZSCzDw
	 j/JEEVtvP5QiKpv8DCDWo3FCgnPx0butO5qQoxLe5LRZBqp0LfMS4+7BlSs+/Q8jQpSRX
	 gWgzqTeVjBWzITNkU8s8jD39cI8MUxIZWN6XqquU3FODR6x5UkZirhTsjP5vzoWAXeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
	b=sHCTTTATL/JGTz/CNtBgGhl4fNzZrXTviXy0YuQxqNDC5ooW1rcIWUptL3FFDXBmc4bN
	 rdBXYJDG5cxywmxubSwf1WRcaLS9sgXQOlu+L8Ajzhj4jAdKECgtVlmWB256ouA33zHIZ
	 +sbJaBEEK3rKp3tQ3tPBzgQuPD0/WlUhMtMfikRvC6oUxAH40M4pzWNZzs83xInbrf8J5
	 FZINrtgKIi6gE9olafJgb4At1ANcrfvJpbW8EP2NPoXrbAvafPbW6sffWYVMGvKIcUEtd
	 avd/g3i2jFmmtEfQCPxJIOR68Mpnln0su4swvbTnPMIIW4PEyEGZXZesLE80A9rXz9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iackbfgt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JK898ELh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7C5606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iackbfgt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JK898ELh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24Zs2573062
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=; b=iackbfgtjDQNxyOG
	Y/7h2SWX/5zMbtHq/rYReewwTOrP/FG9j+fpbbKdVJOY0Cl5lJq/vW93BE4lEtvO
	RZL+BMw60AFggNewg4DlmI/lrCouxIPpL4ejJ0BczMASEKiue3mrxjPV8qdE6jYo
	c+fdZhSisvd7UoA7WPLjw2q+svpPXycaM7EYQBGSDn4rnICBipENFq8ezZQWjOV+
	wyjAuiSxmDc4bYGCcxAwgxYPpXkilVqgvVR3WTC15iwtCyZIa9xhKMcOMq22657x
	Es/0Yos0/y+FeNooMnT9Fk9+oUYuj36EHzye1GimzUd58c3aMoVbncFn5QovXf8H
	6sahgQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42a7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso123385985a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:13:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343987; cv=none;
        d=google.com; s=arc-20260327;
        b=imG2GKJqW2HbGSx5z2ud6dABQzkgxvB719tOsUg5mlkHQ7Xw32ydU7HJqhLrFQPCUd
         LyvvAHoH++7gCs5vC8W9iMOrmpTfuIzCIVWFlEGB9KH/TorA4rJ6Q3uFamO+gy7bBKd2
         B6OqSJSiJALOJmLImsn8LMtyH4TWvgxzc4Nzy9ap6GBGt2w8nEdJL3GOggKVfz2FZawy
         zNcv9XIlHrrWiQjMqi4qCPQwjeal5kgTaIMGw7dl0Se+EKfJZYqFEp744j+I1Yt+gh12
         FU49saYO+sC7wCv+1y8VIcmSXOvT8oTDxI8GenkX69KsykkAdpLvLvYLoeswMs46cYKB
         gKng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        fh=UbyKqX80eclTNueTN9zLIfFnJXiBvShrtMdvoFKURns=;
        b=UZna+X1EZhVai26CaYiiXdHoFiPchusda4/mTqhk8ald+w+x0vohHiTW3WIhTizFxT
         E6FX7vQI+lRbmn0pAVqZG/Gg6bnnJ14wQLMrGowxqxN8nP0w5seO9gwuy0Rwl2CrjJRM
         pi6Y3UGJuG9iztfkRPZHUfo9PwC8oGc4HO7XcKa7OIYTuKajhehfPoRHzQiFzL9H6h1C
         q9J/c0RuabvM8heNym4Fw5uDp7+TeDjRFYT/oNogw4NnFOcOGo7QpGy3tIS6emFQqudC
         zPyVg3zRatN9Jyry6yVU5RQMezheJ6lay2e8Ef9IXQ8BqTzNtw4pYpDTYXXeFRxiZerP
         SZCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343987; x=1797948787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        b=JK898ELhMzqEqMF41zOVlVDil0zp4idlMUvNVVEZEjf5rOvH9MkHmEE3P2TDRpQhQ9
         fWjIN8Mobouzxha//GaH7ibBTvp0aB8O+xHZo5MTdYK44Q43wQxrGkiopBrnR+jn2Ffb
         wm1RuCUmqrqXWK0FMiHpMPBoxss6iN+j7i0X2o87fXixgiinwlr3N+GkBFinWyF+d2yy
         y5qfslTy/yP0MxDIgM6DxfnjPn1E90xBAdRPdKY+qXb+KnsnBqLfIP83mRzBJUoNx/WK
         kBg6c+PK14JVLn8rWZcMmeO+sCt3mYiae6+LE6fGQCtLAgh/ueoOII2cFWc3l3F+kZZz
         g/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343987; x=1797948787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        b=0ivmSDYOwoFMxl5c5f11EovPMZLdSsTh8pouYM66V7hoEMr64hI4EiPBW8j1SuqjyS
         loNFnL9VCCbhTfEzCP5kL4R8EeYQvfA05WevGp8uMe3fR2YyR1gt7yRNsI1KAJW/xAKQ
         r3j26iQD45KqmvoHHLjBIbkWsZIA5R6vyPVtm3i+oO5cxo7XME98vyYAPvG9XGzAJ4r/
         gtx8NSDgOOIQnjv77F80VUuUrvPFuXnyTcXphMaPWgCPOM0ni8XfBXQgTbxwidIz2n+i
         1w0qdufNBmvE3eA8sQA8v/SsKS32ph4rO2KXNhfiPdQPNLtOi9Ty61lkhePbUEX2CbI+
         F0IA==
X-Forwarded-Encrypted: i=1; AL+hErGkfiHTn3jxWYA+yB7oobvUVUROVGTpUf3CpQFOKYuyQhO7hEkgq6ZAMGGrdEv4I2rezNXxd6ybBI3YLyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlmDpcPc1BVqG05MiPQQPTNhUHRkodaTY7FJsS+ssu0PKG38Ho
	KyNjHvHqVzq8556xlKN+P1vTkCtm5iC9yNQP9ueBfKuBK871OK82SRiNBY1d/oqfVfG19bRww5h
	7s5UteuR4QRE8TJ+kj3uNcWidRDhhMJ11MVrhM3i7FZfsaCUurVbjoT0Y71eJowV3UlK4ORfpsv
	TVu3bY8wLVc9+lN76qjcwzbNDZBmgSQDQ9p3o3fMn56Q==
X-Gm-Gg: AZFdTZcdN5lU6dkuw3qs58OUG7lvxlAiG2I1WeSTVffCo9HgelYxcanqjDVDmoK/L3h
	3YR3UCxdPmViJ2XELV0s1FJy/5We1RDDg5w+S5byeqVKUFh5GegF6spkwm4R4u19Ht9V7sZZsaJ
	vc/orzMBLBoTyT041ZQZWiNy+bd8SG8JLQ3i56UKrbPHgKtCWJB1y9R63lUr/JZtD0Kknr0SnNJ
	alGCo1FWZjj8iLC0QIQn81gvrB9jQobfBQMSQu4bJKzVlABXQ82NxULRMnMInMBXaeNGTYCBb2m
	noXjdG/aaUDG3VwZhQ/r9y4Ygyv9qX2eLI4ayhc=
X-Received: by 2002:a05:620a:1990:b0:94c:a194:bf1 with SMTP id af79cd13be357-94ca1941069mr869410385a.23.1797343987245;
        Tue, 15 Dec 2026 06:13:07 -0800 (PST)
X-Received: by 2002:a05:620a:1990:b0:94c:a194:bf1 with SMTP id
 af79cd13be357-94ca1941069mr869403185a.23.1797343986640; Tue, 15 Dec 2026
 06:13:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-2-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-2-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:12:55 +0100
X-Gm-Features: Aa3M54pCBZYe9lOuJcE-eKWUZseOKOvq2soXw1v7RKz8KG5PbopuQ_8r3VolOdA
Message-ID: <CAFEp6-24gwDEDZCNvkyZ62d7L1i96Va8hcTQjREby7wGkVEbmw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] wifi: ath10k: add WoW wake reasons 28 to 38
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b214af4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=ICYLl7Pk4l7hwN0V23EA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: G_CnOhCFwqjR_LvzCy43RqA9_yuKqwC7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX/PRs3LusWp+X
 o/QA6+kI9oWM3yTgXcc+ttUDndEidaxfvlZVJVr9WJPaViGDDfL+XSAJN9F/wf0TH9wniGU9Srw
 LIk83L12jPBM/VwELFklkx72AMAf+9fkG+YEGyHFeeOjiDpXR4ayd0Kp4DVrGhs3QochD0iKn0g
 bo816cRq5Qe/rwXUVRqj0fNTBtIASS7hEkJgBkZuHUvHeFky8OUZMynz1siClKRp4OsHK/JX5dj
 xI8YdIvez0qrsxEM+SPXpff7FfOoTU4vTKHl5yENOoKRGj1NbpRMjJR/fpck+0TRofyz1qJv9RC
 8z9myNqdxNK2r0OIGF0LHEtGQABnXamhlps2WuT3cisnARdCAqzBlv9pL7vlQvvXdyDzzcl3BmR
 1jNBAjcYSSDkrQysB/RlUDjf5H7gG/fKKolcxSxM29ld1ETCrOl5yKyjT9NqU21XF2fHY5QEdgs
 lfT6z3xlC989W0O3RDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX7gMPl+h26uA6
 RbpDapXpDGsJ0m7mVeiy6hYbfRIfjPaQm4dW4mPFR6aGbBm7m5CQ6ESG+iatXOq2CeW6xtt7LGz
 AYqKV2qHKs4BMB1fgLQoXJ7qe9DEpjc=
X-Proofpoint-GUID: G_CnOhCFwqjR_LvzCy43RqA9_yuKqwC7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150056

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k's WoW wake reason enum stops at 27,
> WOW_REASON_CLIENT_KICKOUT_EVENT. WCN3990 firmware also reports higher
> reasons, for example 38 (WOW_REASON_ACTION_FRAME_RECV in Qualcomm's
> fw-api), and the debug log then shows "wow wakeup host reason (null)".
>
> Add reasons 28 to 38 with their fw-api names, and also print the
> reason number, so a reason without a name is still visible.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/wmi.c |  4 ++--
>  drivers/net/wireless/ath/ath10k/wmi.h | 22 ++++++++++++++++++++++
>  2 files changed, 24 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index e57588c19c80..eca6bb189577 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4673,8 +4673,8 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k=
 *ar, struct sk_buff *skb)
>                 return;
>         }
>
> -       ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %s\n",
> -                  wow_reason(ev.wake_reason));
> +       ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
> +                  ev.wake_reason, wow_reason(ev.wake_reason));
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.h b/drivers/net/wireless=
/ath/ath10k/wmi.h
> index 7f50a1de6b97..b59ec3728f13 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.h
> +++ b/drivers/net/wireless/ath/ath10k/wmi.h
> @@ -7060,6 +7060,17 @@ enum wmi_wow_wake_reason {
>         WOW_REASON_DFS_PHYERR_RADADR_EVENT,
>         WOW_REASON_BEACON_RECV,
>         WOW_REASON_CLIENT_KICKOUT_EVENT,
> +       WOW_REASON_NAN_EVENT,
> +       WOW_REASON_EXTSCAN,
> +       WOW_REASON_RSSI_BREACH_EVENT,
> +       WOW_REASON_IOAC_REV_KA_FAIL_EVENT,
> +       WOW_REASON_IOAC_SOCK_EVENT,
> +       WOW_REASON_NLO_SCAN_COMPLETE,
> +       WOW_REASON_PACKET_FILTER_MATCH,
> +       WOW_REASON_ASSOC_RES_RECV,
> +       WOW_REASON_REASSOC_REQ_RECV,
> +       WOW_REASON_REASSOC_RES_RECV,
> +       WOW_REASON_ACTION_FRAME_RECV,
>         WOW_REASON_DEBUG_TEST =3D 0xFF,
>  };
>
> @@ -7095,6 +7106,17 @@ static inline const char *wow_reason(enum wmi_wow_=
wake_reason reason)
>         C2S(WOW_REASON_DFS_PHYERR_RADADR_EVENT);
>         C2S(WOW_REASON_BEACON_RECV);
>         C2S(WOW_REASON_CLIENT_KICKOUT_EVENT);
> +       C2S(WOW_REASON_NAN_EVENT);
> +       C2S(WOW_REASON_EXTSCAN);
> +       C2S(WOW_REASON_RSSI_BREACH_EVENT);
> +       C2S(WOW_REASON_IOAC_REV_KA_FAIL_EVENT);
> +       C2S(WOW_REASON_IOAC_SOCK_EVENT);
> +       C2S(WOW_REASON_NLO_SCAN_COMPLETE);
> +       C2S(WOW_REASON_PACKET_FILTER_MATCH);
> +       C2S(WOW_REASON_ASSOC_RES_RECV);
> +       C2S(WOW_REASON_REASSOC_REQ_RECV);
> +       C2S(WOW_REASON_REASSOC_RES_RECV);
> +       C2S(WOW_REASON_ACTION_FRAME_RECV);
>         C2S(WOW_REASON_DEBUG_TEST);
>         default:
>                 return NULL;
> --
> 2.43.0
>
