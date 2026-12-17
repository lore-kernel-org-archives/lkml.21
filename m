Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500613;
	b=4yAB2ynAb7e55TGW4vys5769QYGyRurdsDU+JyFzAph9x4vO9hb/E3ozoHUTihAKm4V1
	 Q58ZMxEaon6NzgXKzW+j7QAgFf1I8PsyrgPdecmCcREj3YjOy72y2DX4eDBLe09+ibeJM
	 wgJKCUq4oESsWp7B5ezGhlLpG5yHVruQgqBpPJd+BSCCqK0lkSbZnX+lCDHalaEvSEWoQ
	 gLWt9+G+lJbRNeLu4z0G7GQMg7lIu0WNOt27UTeyzONWY5PEEbLr1cYgQNGQ4f32L4gEh
	 PONb4lQh+A/EPChqVkAojBW84zJ9GPoVZIhUa+FeGFrVg9AVFFH7adYmIi3fa/4gtEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
	b=Q0AouDy5cmTQChqSP7LZApXOjKCv81m3MNjeAo8nvaYd8xW02LLWX4qUW5ATzNrbGBtW
	 yFX6EO2k4SLGsiunXQRgwJrgYBWZo/N14OWPRg2QGx5zBrfyeByKWYq5KK2uDm1YDmhxn
	 C/eeEf7LL3KZhRv7TjWAWlfrZ08c+KG1mzxG44Hr6TQnJ99MLo/T6oJeUqpqQyWEInNM1
	 tR6Lt3K1GKtCmASz+vBY5ERugfhOcW789AxyBFrVdOoDgDoP1/pK69cwKS4Ern4fcJwn7
	 57dBSC87Z6PNvwDphxDh71bkHlA3fXXFIw8mZZuY/o2k2Y1H0qs1atkLWOlH9/jh0GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOfMsffd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcaRd7KF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9521A606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9521A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOfMsffd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcaRd7KF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9ANJO1013568
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:43:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=; b=SOfMsffd4AkkcLza
	LRpAVaTHBiqtbUURo79mTotFJ+gSBIowRFSjw5DOq4TLrv+ySeD0C65E5j2iRKcq
	PoTdQJVXWOqSej6R92yj2i3YQmizrAbyl9Nxyvwi/3mzpOvO0F+XB0zD4c+ofdEe
	bWnrU/JD1r+h0pzUfAL+dF0GWSx14w4th3SC5yyRgEuu9/6waUWidicdA3xAdowM
	gGovG21JuGqeYTCX+A9BcgrHr6LIkwNH18F4e3RGx3G8DPTQrwPp3uoTTLAN0Z/a
	iskmF84nHUd9UxxTWkhMNSwE4E+pPUjG/wBtiTtosBwYZd9zg/d5IkC4zludiM2F
	DdXhcw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg48j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:43:31 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7560321e0so5367237b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500611; cv=none;
        d=google.com; s=arc-20260327;
        b=kuITECK0JlsdhtWgC0YvVls0A05xXwL4Y5dJigWwLmupIt8cJ6s41gmrRaAhAhqQ1E
         fuvv7Dlbhx+Xt+GHyPD+K/dvus88Q6Jb6fX+OknnTPr+wK1FzYNB3HU5s2LGnosrrsAH
         xiHBBhAXoidmhDj13OI6dVE8V3nGb00QH9vFA6JoPfs9VttyVEtaQdEfIqgYopUQy0tH
         SJENI7UptgvrMKoIk8k8lRz+6JpvIu2ShV4uVEEQARA8KkCzlD3iXXDgMGgBawf6jl2x
         dM+imJsAoqV+rCQ67mvRfpZ0bsFEtNwECamZ/hzQnRqKRAS/v127BjTpizFJoVIaRgZa
         r1Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
        fh=H7fcElxgC69U2tvLtsi4NtBWPv/Bnb6NolX534qGSEY=;
        b=ZrNHhlJbQcVcL8Y/EJlN4qs6rKTH7fJafvLNhZZpljIsmv1aoyNNmA3roiGDZl2jXZ
         oD52UDegNZkUPXK7TR9queS+Duh6Yvh8kPjM7TdqbXiTYBcQK0kGxGRGVaBP20qI9oZx
         ypV0HXqzUOJ9Hd2SnAXgT3c1UgC/SwudSm3ullLqT/bU+cAFE4s+MYS9ApnAtdGrdjzn
         oGZBUGomgBLNsP4TXkAHA2vSDd1Cp4ZiVP6tp72PaAWuADb5yhhZvWeRIluvX+Ezf+JI
         +Ijnope5vMFJ3MIYip/GID5R+w3OkQHTJiPA8jAQJkYpM3rTtVY0LxjQUJ8qmSEq6+qY
         6EyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500611; x=1798105411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
        b=AcaRd7KFFORKp2kRcY8Xsfqgwbb9KX6mz8vmr+cOGswcxEPn1OKg+UK/3gVO8LNUc9
         heRI3UmKGAACkjyQ1oR1wULcUphqmCNVmgZ9Ffmakuw0RCjv/RTKv07MDSBi2H4faPUm
         UASMw6Ktkdn2RFELcA7Ytuv39QjCwveqXwkJ2eHBGG04aWsH0UmdOeBqolSn7U/YW+68
         nPXwD0NL4RSDl1QBnnqtfxGm5MJt1qxRwic8ZO2l/lC+UHuPauNnwN+RVOQt13P8tLRN
         zh2CF9K+WyTpQEkgEbNOm1+P1S8RE/zRo/fqwfpFrhaFF0WdWc7WaKVhAProrvclcv7G
         2yPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500611; x=1798105411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2DUeF4ytWTtNJU/5zDe4eBZt7pmCdCSmYdz+4HEQj+Q=;
        b=w7Yjv+62SSyAJTqc9GXDuBNoR4NssFuW4tOnKyjrgrVlfkmiNowwD+kguaiLm8evoT
         mvWR7zbEa7U0nCsV/Wr8qAb6n4o3zTcoOoGB+0hT+kr/BwDwEPWlq4OhCnSpzy/RfHWK
         9zMgNqJV0/Oyi8f4cx/ZBD87prm93jMSadsWQlPL6SbVMsjsKSrwT/Ynqb2RlSeJH/d4
         gQ0jwDIprfsS57huR1wxq6MGrsM/9HGvDNyazyEO/IbYhWhYs/0lfXHBuFq+qOd82v2e
         DLQZNSjCA31XZV+7r2VsW/5aF1hBk5ialGzstsoeNjIJsgIeegtV+OjL5X9FAINK9jBD
         OUXQ==
X-Forwarded-Encrypted: i=1; AL+hErGvOfdcSY3WLBiXYpUZ6ifcxqpTcbMBRreOOFgNpgMyXA9wejSi6Pv7rTyG0xuSlwd/GHltntEDGFe2v2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ1YvFlLGOuljmaoB/3zy4JzPUWMp3OSaExRiUf50YCiu1XlGx
	156Qdr6ItBWEvfnMVrsQpDd057XxqSoUX+YK8r0kIyQiXwIUFkzt7EwGAVFxozcKsXQfffpEVPn
	osR6RHIy1jmlyKL+FtvCkSKqArsbhdhnwZ7+yW3WLaNqdKqIPydf6dM/F3LRVamCB/t/gKQUe9Q
	NLfDXqwiBipj9cEE4bg+0HD8XWLx5ykM7XI/jXUHSyjQ==
X-Gm-Gg: AZFdTZdE6+5kzw7Nls14t6L/T890kHhfpjUMZ9wnaAjF0+DhUicc9rmvwVhQVv7ZC9J
	Ly91v6GWu/yTv/0fKOiQEe1fWQbh/wF4S9UPv4U4zO0OAKlb3ap2fAvnmnAUaiANZJaQ818cVQI
	ivpo5NCeb4IDc7aPBkaQnWk1IhnAHtCsuagiDa2EA7YkiaOvbyhBOVEfwNxvDkCV/ggUg8
X-Received: by 2002:a05:690c:c19a:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b7d8a2dda5mr3112597b3.68.1797500610178;
        Thu, 17 Dec 2026 01:43:30 -0800 (PST)
X-Received: by 2002:a05:690c:c19a:b0:8b3:35d2:c49e with SMTP id
 00721157ae682-8b7d8a2dda5mr3112477b3.68.1797500609426; Thu, 17 Dec 2026
 01:43:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
 <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com> <sashiko-outbox-274604@kernel.org>
In-Reply-To: <sashiko-outbox-274604@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:43:18 +0800
X-Gm-Features: Aa3M54pv1LUCAy98vcpDSg85eBxVLgo5srsgu-Twl379mvECZwSSxmWeS2d1MsE
Message-ID: <CAPTcHHT=A5dzgY+ByPj-DSkXfuY-sUyQnQgSBzE+TphyrF0M0g@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX8GmfKfXPgJly
 knB6OFwnsuhr6IgBxNE4ljaAL7rqD+Nqmhm8mCM43qcPJjBoj6N2NhkT5ullCeg9yxGDWJXc/Fx
 kEKUqVBhlUwNOpkhLyj/mYTmlvezDPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX7/gROjWkJzjA
 ttmlmjlEYVmBuVbkg4iNjnIjC4urpXPaTJIqmkw/E1vA5j4maxAe2D5R8p2OdX4/uPi5Wb/GcFd
 BZSN5cYgWXyovLPtiDT5vN7lQOWRChyUEvY+S7YuIJxVsnsWd1RYC0dXns1z5/rbG6hrD1Gl15G
 asPrx6RqEAcZwAtvwTR98O1mqZcFgFhkYYPiSntozrW2C27DMqmNeTstM1O7J8vgMarchIUE77H
 YsmhO1CvXwVqrPJYBf13J/oudOYQvkr8Teyuxtoa14HKgEg0+l4MJnR+LDcV+p3gQUjf9lDmDUQ
 YP3F4FNbdke86HlLZsgbiXZWufMkgG3NSJXRNbL/Iaf74GvPXv5ULpKFl/1wgSYDoNADYSaKYWr
 hq7WlRWPz1KL7vREhbmUewRhP3/Zr/lad6FjA9F5dwCIj3ZBzx67rycaV/OOsrjFsO4GDZXx+dM
 ZJQTrXvtWzur7Wvs59A==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23aec3 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=2zTIS1P0IiWbpbn5bmEA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: uC1U0lUFbQnO27nDIDGy2ESiEZofre12
X-Proofpoint-ORIG-GUID: uC1U0lUFbQnO27nDIDGy2ESiEZofre12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On Thu, Dec 17, 2026 at 2:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
> - [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
> - [Medium] net: stmmac: non-RMW XGMAC_MTL_ECC_CONTROL write and ungated
>   DCEIE
> - [Medium] net: stmmac: safety_lock adds single-IRQ overhead and false
>   sharing
> - [Medium] net: stmmac: XDP guard breaks safety feature lifecycle across
>   transitions
> - [Medium] net: stmmac: data race and TOCTOU on xdp_prog with
>   phylink_resolve()
> - [Medium] net: stmmac: per-IRQ safety_lock overhead on single-IRQ hot
>   path
> - [Low] net: stmmac: commit message contradicts diff and omits ABI/XDP
>   changes
> --
>
> commit 6bc1c6332067614b52da9b48e9d4dd36208fa831
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> > net: stmmac: fix MAC safety IRQ storm before handler registration
> >
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> > mask all FuSa interrupt enables and drain stale status registers when
> > called with a zeroed safety_cfg. Add such a call in stmmac_hw_setup() t=
o
> > ensure HW safety interrupts are disabled before request_irq(). Called
> > with NULL still means enable all.
> >
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
> >
> > Several functional changes:
> > - dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_C=
TRL
> >   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
> > - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
> >   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_error=
s[]
> >   exposes a new RXFCES ethtool -S counter.
> > - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
> >   netdev_dbg() to avoid log spam on every link down/up cycle.
> > - to avoid race between safety status registers draining with the hardi=
rq
> >   safety reading, add an IRQ-safe spinlock to serialize these register
> >   accesses.
> > - reordering phylink_start() and stmmac_vlan_restore() after
> >   stmmac_request_irq() in __stmmac_open() and removing phylink_stop() f=
rom
> >   irq_error: (consequence of the reorder)
> > - early return in stmmac_safety_feat_interrupt() when !dma_cap.asp
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> [Severity: Low]
> Does the commit message accurately reflect the scope and ABI changes in
> the diff?
>
> The bullet about mrxfee and a new RXFCES ethtool -S counter misses hdmaee
> added to struct stmmac_safety_feature_cfg and five additional ethtool -S
> counters (SCES, SAMS, SUES, RXFAMS, RXFUES) exposed by dwxgmac3_mtl_error=
s[]
> through dwxgmac3_safety_feat_dump().  It also omits the
> !stmmac_xdp_is_enabled(priv) gate added to stmmac_mac_link_down() and
> stmmac_mac_link_up().
>
> In addition, dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config(=
)
> disable the ECC/FSM/DPP hardware checkers and drain status for any non-NU=
LL
> safety_cfg rather than only a zeroed one, and dwxgmac3_safety_feat_config=
()
> introduces per-field safety_cfg gating.
>
Will refine those information. Detailed changes doesn't have to log in
commit message one by one, high-level description for the chagne
should be enough.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7cd..36e1de772a1ac 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > +             value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> > +             writel(value, ioaddr + MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +                     writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Should the status-register drain also run when safety_feat_cfg is NULL?
>
> Both dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() only
> drain status registers inside the non-NULL branch, while all in-tree XGMA=
C
> platforms and DT-based DWMAC5 platforms leave priv->plat->safety_feat_cfg
> as NULL.  On link up, any fault latched after stmmac_hw_setup() starts
> MAC/DMA (or during an XDP-enabled link-down cycle) is left undrained and
> can immediately fire a safety interrupt and trigger stmmac_global_err().
>
> Substituting &all_safety_feats before the drain block would keep NULL
> consistent with passing a non-NULL config.
>
As previous already commented in v4[2]. No need to drain for enable
path. The drain happened in disable path already, no safety interrupt
can be accumulated in status register before enable.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b9..c7bb4d3d215cb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
> > +#define XGMAC_MAC_CSR_SW_CTRL                0x00000290
> > +#define XGMAC_RCWE                   BIT(0)
> >  #define XGMAC_MTL_SAFETY_INT_STATUS  0x000010c4
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?
>
No, I double checked, RXFCEIE in MTL_ECC_INTERRUPT_ENABLE register is
bit 16, while RXFCES in MTL_ECC_INTERRUPT_STATUS register is bit 20,
bit 16 is SCES.
The dwxgmac3_mtl_errors[] should map to MTL_ECC_INTERRUPT_STATUS bits.

> Every other correctable-error enable bit in XGMAC_MTL_ECC_INT_ENABLE
> matches its 4-bit-strided CES status bit in XGMAC_MTL_ECC_INT_STATUS
> (TXCEIE at bit 0, RXCEIE at bit 4, ECEIE at bit 8, RPCEIE at bit 12).  In
> dwxgmac3_mtl_errors[], bit 16 is SCES (MTL SGF GCL) while RXFCES (MAC RXF=
)
> is bit 20, so dwxgmac3_safety_feat_config() leaves MAC RXF correctable
> error interrupts masked and enables SGF GCL interrupts instead.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09c..845037d972493 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
>
> [ ... ]
>
> > @@ -837,26 +839,110 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
>
> [ ... ]
>
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTRO=
L_MRXED |
> > +                    XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTR=
OL_MRXPED |
> > +                    XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTRO=
L_HDMAED |
> > +                    XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_EC=
C_CONTROL);
>
> [ ... ]
>
> > +     /* 3. Enable ECC control based on safety_cfg */
> > +     value =3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRX=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXP=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAE=
D |
> > +             XGMAC_MTL_ECC_CONTROL_RXFED;
>
> [ ... ]
>
> > +     writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
>
> [ ... ]
>
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Does overwriting XGMAC_MTL_ECC_CONTROL directly with writel() leave
> unlisted ECC checkers active on the disable path and clobber unrelated
> control bits?
>
> The disable mask sets bits 0-4, 6, and 16, leaving bit 5 (between TSOED
> and HDMAED, alongside DMA descriptor cache errors DCES/DAMS/DUES) cleared
> to 0 (active).  Because XGMAC_MTL_ECC_INT_ENABLE and
> XGMAC_DMA_ECC_INT_ENABLE only mask correctable-error interrupts, an activ=
e
> checker can still raise uncorrectable or address-mismatch safety interrup=
ts
> before request_irq() or while the link is down.
>
Actually this is pre-existing issue, the XGMAC_MTL_ECC_CONTROL is
written to 0 entirely without reading firstly.
But it's better and no harm to read once before write.

> Separately, XGMAC_DCEIE is set unconditionally in XGMAC_DMA_ECC_INT_ENABL=
E
> for any non-all-zero safety_cfg rather than being gated by a safety_cfg
> field.  Using read-modify-write on XGMAC_MTL_ECC_CONTROL (and setting the
> descriptor cache disable bit if present) would avoid clobbering other
> control bits.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index f5c0ff3af1d25..fea735b0be32f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -359,6 +359,8 @@ struct stmmac_priv {
> >       unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> >       unsigned int num_svlans;
> >       int sfty_irq;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock ____cacheline_aligned_in_smp;
> >       struct stmmac_msi *msi;
> >
> >  #ifdef CONFIG_DEBUG_FS
>
> [Severity: Medium]
> Does putting ____cacheline_aligned_in_smp only on safety_lock still pack
> priv->state onto the same cacheline?
>
> ____cacheline_aligned_in_smp aligns the start of safety_lock without
> trailing padding, so msi, dbgfs_dir, and priv->state immediately follow i=
t
> in the same 64-byte cacheline.  When no dedicated sfty_irq is present,
> stmmac_interrupt() calls stmmac_safety_feat_interrupt() on every DMA
> interrupt and dirties safety_lock, causing cross-CPU cacheline bouncing
> with hot readers of priv->state in stmmac_xdp_xmit() and
> stmmac_xsk_wakeup().
>
> Aligning the field following safety_lock (or moving safety_lock to the en=
d
> of struct stmmac_priv) would isolate it.
>
As stated in below comment, safety_lock will be remvoed.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..6efbec85b8ed9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,11 +1085,39 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Can gating stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled()
> leave safety interrupts armed after stmmac_free_irq(), or permanently
> disabled after XDP detach?
>
> If the link comes up without XDP (enabling safety features) and an XDP
> program is attached on the running interface, stmmac_xdp_release() frees
> IRQs without disabling safety hardware.  A subsequent __stmmac_release()
> relies on phylink_stop() -> stmmac_mac_link_down() to disable safety
> features before stmmac_free_irq(), which is skipped while XDP is attached=
,
> leaving safety interrupts armed with no handler (and risking an unhandled
> IRQ storm on shared lines).
>
> Conversely, if XDP is attached before open (or across MTU change, resume,
> or reset), stmmac_hw_setup() disables safety features unconditionally and
> stmmac_mac_link_up() skips re-enabling them.  Detaching XDP later via
> stmmac_xdp_set_prog() -> stmmac_xdp_open() neither restarts phylink nor
> re-enables safety features, leaving FuSa disabled until a link flap or
> reopen.
>
This patch actually doesn't changes any behavior for xdp path, if
these issues are valid for xdp, then it is pre-existing issues which
is out of this patch's scope.
I would keep as it is, if any users suffers the same safety irq storm
issue in xdp path, they can raise a separate patch for it.

> > @@ -1199,6 +1227,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can stmmac_xdp_is_enabled() race with stmmac_xdp_set_prog() here?
>
> stmmac_xdp_is_enabled() performs a plain unlocked load of priv->xdp_prog.
> phylink_resolve() calls stmmac_mac_link_up() and stmmac_mac_link_down()
> under pl->state_mutex without rtnl_lock(), whereas stmmac_xdp_set_prog()
> runs under rtnl_lock() and updates priv->xdp_prog via xchg() without
> stopping phylink:
>
> CPU0 (phylink_resolve)            CPU1 (stmmac_xdp_set_prog)
> stmmac_mac_link_up()
>   !stmmac_xdp_is_enabled(priv)
>   /* reads NULL */
>                                   stmmac_xdp_release()
>                                     stmmac_free_irq()
>                                   xchg(&priv->xdp_prog, prog)
>   stmmac_safety_feat_configuration(priv, true)  <-- arms safety IRQs
>                                   stmmac_xdp_open()
>                                     stmmac_request_irq()  <-- IRQ storm
>
> Besides the unmarked data race on priv->xdp_prog, this re-creates the
> safety IRQ storm window during stmmac_xdp_open().  On XDP detach,
> stmmac_mac_link_up() can similarly arm safety hardware after xchg() clear=
s
> priv->xdp_prog and before stmmac_xdp_open() re-registers IRQs.
>
This race requires XDP prog load/unload to coincide exactly with a
link-up event, which is an uncommon operational scenario. This patch
series is fixing occurs during normal driver initialization without
any XDP involvement. Addressing this XDP+phylink interaction is a
separate concern and can be handled in a follow-up patch if needed.

> > @@ -3099,8 +3130,13 @@ static bool stmmac_safety_feat_interrupt(struct =
stmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> > +     spin_lock(&priv->safety_lock);
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> > +     spin_unlock(&priv->safety_lock);
> >       if (ret && (ret !=3D -EINVAL)) {
> >               stmmac_global_err(priv);
> >               return true;
>
> [Severity: Medium]
> Does taking priv->safety_lock unconditionally here add lock overhead to
> every DMA interrupt in single-IRQ mode?
>
> When no dedicated sfty IRQ is present (priv->sfty_irq <=3D 0),
> stmmac_interrupt() invokes stmmac_safety_feat_interrupt() on every RX/TX
> interrupt before stmmac_dma_interrupt().  Acquiring priv->safety_lock on
> each interrupt puts an atomic lock/unlock (or rt_mutex acquire/release on
> PREEMPT_RT) onto the hot path and stalls concurrent DMA interrupt
> servicing on other CPUs while stmmac_safety_feat_configuration() holds th=
e
> lock across its MMIO sequence during link transitions.
>
This issue is true if no dedicated safety_irq is available
(priv->sfty_irq <=3D 0), means safety and DMA share common irq, RTX/RX
DMA interrupts can be extremely frequent in high loading scenario,
mutex aquire adding significant overhead to the system.
The lock is added for a previous comment that the
stmmac_safety_feat_configuration() drain can race with
stmmac_safety_feat_irq_status() reading, the safety status are drained
before stmmac_safety_feat_irq_status() read it, causing safety event
missing.
This becomes a tradeoff now, considering the drain/reading race is
just a small possibility event and doesn't harm the system only miss
one safety event, remove the spin_lock is a better choice and fix the
cacheline dirtying issue together.

> Checking the summary safety status registers before acquiring the lock, o=
r
> using synchronize_irq() on the cold disable path, would keep the lock off
> the normal DMA interrupt path.
>
Both the suggestions are not proper solution:
1. Checking the summary safety status registers before acquiring the
lock - re-invovle solve the drain/reading race
2. using synchronize_irq() on the cold disable path - disable/enable
irq maintainace requires more complex design, eaisly causing
un-balance issue.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-stmmac-s=
afety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
