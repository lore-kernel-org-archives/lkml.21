Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344423;
	b=jFRALzyB33tsPPWNK7VDhC66YOcg27E2wfB7x/r0er4m99Gaxm8c57AgOsw3bxU59DJk
	 jkcXYjpsdqkQ6fHMjIV8D01cU+8OABBOTxjc3GLBqi/6WjNKt0ReoXAofgvlltOa9CRQH
	 HrF6JpfG+ZH+l3YZJywSSiXGF4zexboOktFtjReV9efNn4iuHgs5NoRgxCz+PlkyoYpyt
	 wYarSRqbST/yY2NjigEM7DrsYsqp3NkTkpZPhN3wrdPlyaLme5QMNE4639wR26zzPe1eR
	 B0zn5Rx9uO0k37O5kN1I02yY4wYPnnnkiWdxQaKdNR8zvlDEtoUzuScg54d3Yt582QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
	b=qmqEbsnJChlCTjNWfj34i6/QK7N4CZBbilgkoVtHvTzev4TWzK/aLcnaV2mwsANd+iGH
	 joz85sLjU+x6SKLGcNXembpldspjWv0LX+EkZoIIV1AQBtSb9BQ6zRYpTYVDKXVhnAJL7
	 FKMZWC8lGLWBzMg1hHYcRRiUkm7s2B1feYykHcl4yh4C7WhQPSLUG7AAxUqsrNApao3fN
	 vg7xXW+VKL6bttHYe3HZw0RFMx7LUN3yXSVBkxHzW51z/QjaH8dGNsAxRWnUqj6/QwCsf
	 6o/cH74+ij2m+pTprYmMY4rXn+JXsG14ONka8dsmVNlFRxQ1VncQqZLiC+yQ+OxsgAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJelh8bC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B358hy0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9B9606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9B9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJelh8bC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B358hy0y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3hYR2187554
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:20:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=; b=bJelh8bCO9qW0uxq
	jP2BMPFlNGZgcKhPKyK66ISzGAbVuDQc7e/i3aqbjfk3pjYOUiI2o/neOOfCRTCP
	Z+kIPMzNdvC+kMWugXt9DT0suTqVgF6x75YJa3OSLvn+V18fsmfXnJ4zQF0BTmZV
	ddChGcqxWCHFbbORgqIFzZMg26NzDKfsR43loBFTbDk5Ax0FOgObpQ4fRrvQCSUf
	0dJ30xhjddV+ZzijxrquDxiWp+esiCrqhYVsPxlKNg2hNbP97oAdWuJG1WeN1n/+
	x8esivOIfjmNLlpg9iNzcaNSC3QyMJgqoD2+u/bhMGWvNR7VnqYryIhp2743Y4Gk
	moIP/w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy82e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:20:21 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so210978185a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344420; cv=none;
        d=google.com; s=arc-20260327;
        b=DQ5h2jbRVZeIQnsqDoi5qEAGScZrSgBzRVS6Nf9xxbXuuPrcjPAVbj0WUZ/6IYN/qR
         3bMiDneoONR4jqZmn4OypT8c91VeidQm6uiQJKJKwV/GjdRNkAI7beVwUL7lJ5KA47Ux
         Q0wkR/ghTU7Z+FXRR5SPUmNz3W03khBWvavLn4T+ARYouiveFiiPo7Y0YoiuvJFgWq0P
         6jJINaQYZG1l8WTRnR+slPWI71ms8rVl/DIDPyzRUdSbF4HRkiuku60U5vR4eTMaOEJM
         tyLCfA1AVihjePHwmB38nuOVxrJVakiXW3Xe/2kKpfPGILso/MJRSxt7QPrhOJMU/l7u
         iDtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        fh=N8WqVON1upGREFbbb+GKBCdMftPdstVI/FXo8pU2UJM=;
        b=KyGMreGp6nmGCTfH45rXOPwhLlYDtGt/V7HOW7+USscQyXu1nZO9/YR833ryqB1MfR
         f/yA8CR9zPdSLv7GuzUtKps7TppwbXrEXFW7RBvD7vAlmsp17u35vIVb0Cl9yDpoUc4m
         TAbHx7X3WtwbnMwwtNG4zWDeqvWFIehPP77nzqCK/tZ4fPfdC12Elv8AyVxOTOIE3p6A
         FCnSLulFm0spGA8A8Z9IA5MXzAuYumXd++mO18onEFncWZLQZuIHcB7Fogfpya1V7nUH
         QW0v+aq4alUJPm5DbViKf1l37cP6GdwGXilkw7e71OQvO65USOHi0q3QzbTYvfSP7p2w
         YSnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797344420; x=1797949220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        b=B358hy0ygbnf+viIIi/cbLCQgwszQSawXtHschoGygaSIMeJi/BKc41vLUv+OP4AQ5
         yhFfmkYBWRkaU6DoYTeKpB57ZvQDo4c80Zm67azjeF7tkJcGhHGrSrhkQwC/dZMYUEGT
         k/oKOSu+H2RAXd/ehT2Led3OxthF2kgsEFKUJL1YOOqF+fVO9n12yHigoqUUtSTVFjwF
         UTgLGinonC2555SZL0YyLuPMlcvhBfyxY24hHRV5xEXSXz4nO665mWZTkERDxp/gtBZH
         ZnqjD/7WeLPVEqQLqV5awXjmm9iiLpuA4l8EB2wl7MsSZBVW9WdtGBmSxScO3md3R5i8
         RKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344420; x=1797949220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        b=iM6wK0AodUkqFVQUP1W/5XBAaOmA5iNkQVxtePce+l9Pf7d9hQX7NEl05dM73Zu64f
         wHFq0+ErjvaOaHw5/fLrAlEibZ2R+uH3rwxWjd6sVu2eZa1XoQYUU8ryE3bXicG7xzwc
         OgbKkNij63rurIh3WnfjZbKtMAayg5VKWUyyhZSQuMKQoJ7U2xoB2BbTZTA/zUleP0Px
         rI7K+Q0qD5Ca1jWkrS7qiWU4sCSUQLiONaEVhIrSbo/rmk4MXwqeDU9uBjsrrKCw+OCr
         MzC7FUglYHsiWqTcPFytuNnF5+egIwmE5k3/R5DUFdRMa9oVdeIXj+5qJobvIP8leX1x
         aNPA==
X-Forwarded-Encrypted: i=1; AL+hErGf2rSfkX7lo2qupcDHurmkr4Vh7V0ZlaKgkzb7pi7Go2gyrsZHGKMWrn3wgbEFSeT9SYI3Ie4rL+jp5Pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs4KDXIzpqfyyPPk22odCQe/YflpNlGWSKlzJ5hyTOBSJSql88
	VlQz4fh0rwMDPdMsKqLWoeV+7zuQNSQgWjshrRhIP6DiL3a2tgCmgBnVCYOgCG/DWRij+GZhU+g
	wrKj/s/zJzXjgIxeqfium9xvB2PmFaGeRLCAKbrOeidURW0MOei9mLNId4V5AAGcS/l17hU7QGn
	qiBf1QCDfXZrc+l3y88LvSdDEJapuE9taiPz5r5NpH0A==
X-Gm-Gg: AZFdTZfXO6ylUwavONBx4jgG9Wzq3gvnSc2jV7yI1xMxLykx77fHzA0OIcu8Gw2TI9k
	uqmDyNArraH7lThCCvXmZKfVcaIvqow0rcvUgDXdAIiUJGl/TEg/S+mwHPYTBYSLQGu0s/dOsQN
	2GTbElWytwA5dn6xmBGEwgE9v+KDTagoobTxJoc48tKyg4A/jBS0NZkTFFRjLRoMCp16Kry25sV
	PpafHIKrtzSUrICclHIwJ7jL7ypaGqPT3pM5FZRxX7MPxjrgwQAY/WMl++hODmXtZpzZlADWLA/
	Mgi/F/nCsT5Iw0MG3PXB4i2brwQVpnxXzPuowPw=
X-Received: by 2002:a05:620a:2888:b0:94c:8f72:5c3b with SMTP id af79cd13be357-94cae915370mr441287885a.26.1797344420223;
        Tue, 15 Dec 2026 06:20:20 -0800 (PST)
X-Received: by 2002:a05:620a:2888:b0:94c:8f72:5c3b with SMTP id
 af79cd13be357-94cae915370mr441280285a.26.1797344419622; Tue, 15 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-4-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-4-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:20:06 +0100
X-Gm-Features: Aa3M54ry6ZJ1suuba2dqwLSAK41IVlJgRQOIhni_7s6G8rPX2olCg8_Lv_WWkTo
Message-ID: <CAFEp6-1+OAsTMesu_EUXfqBHjzZG3wUvktqfPCVwVHEwuFiGog@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b214ca5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=IwHb7meqg8fBAX_03v4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 91_pb009PMPRC7eyrU36nR-e-1JFb_1g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX1O7Lmv9FplgL
 PHhl3XHFokmjkHhO0QX5NuhZjoshtXEqZ7Ls8RrmCMSoeiFbF017Wh7Bs3do3ev+ZZHiPHsWv1T
 9o4Wx1zQL/K2JhPcC8ohNOVYr58zpZ9tWxyQbE6c6SmF04oMPd1ZvEJ17xGwMsdYgzBffPyALbt
 iBdzkH2auxjUD/G30/RW6UGjAYXT+Cn9LsHe46vJaLHqK2hoVgnOpt+GAna/mADyCvQzbRjoPC6
 Aea/mHlSvBEYRy5+5S1eTEt2gQKbZY6+pQfJnU4XdFaZQw4FOOxnez8VO8ZBQX12jqOUAT/EyNd
 dX2SQjlw5cfBiTlQOpclOP50ykmekA+fcOvRvrl04SX7wU0UuP1GOBuya2l74mZtGKR4NSPWuJJ
 ggaswaWOkasIF/RxpJgLhH4uOI2nGr93gb04WuTl6KAnfWKglHqKIEgo5vGZ3SLla9AuRHH+vov
 0YKrR3kM/D/vnElUWag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXy8KR7QQAQDHv
 ExIGizEDZ49yiYFUSwv9ubyDR1O8pJcPVfalKTCtWIb9ZEYmE0t863Dd6ZcVTXaDmJ2/QRg6p95
 g6jaS7Ak2GT9pNKiU0XW9+yrYJBCM30=
X-Proofpoint-GUID: 91_pb009PMPRC7eyrU36nR-e-1JFb_1g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150056

Hi Michael,

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k does not report a WoW wakeup to the PM core, so the wakeup
> source of the device never counts it, and user space cannot tell a
> network wakeup from other resumes. Plasma's powerdevil, for example,
> checks the wakeup_count of each wakeup source after resume. It keeps
> the display off after a network wakeup and turns it on otherwise.
>
> Call pm_wakeup_event() when the firmware reports a wake reason other
> than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
> another reason. iwlwifi does the same since commit 06ae2ad413d2
> ("iwlwifi: mvm: report wakeup for wowlan").
>
> Report it before completing wow.wakeup_completed. Once the resume path
> continues, the system resume can finish and stop counting wakeup
> events before the report.
>
> On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
> wakeups, and powerdevil keeps the display off for them.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>
> ---
> v3: unchanged
> v2: report the wakeup before complete(), also on the parse error path
>
>  drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index eca6bb189577..e12fdd5aabc8 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath1=
0k *ar, struct sk_buff *skb)
>         struct wmi_wow_ev_arg ev =3D {};
>         int ret;
>
> -       complete(&ar->wow.wakeup_completed);
> -
>         ret =3D ath10k_wmi_pull_wow_event(ar, skb, &ev);
>         if (ret) {
>                 ath10k_warn(ar, "failed to parse wow wakeup event: %d\n",=
 ret);
> -               return;
> +               goto out;
>         }
>
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
>                    ev.wake_reason, wow_reason(ev.wake_reason));
> +
> +       /* UNSPECIFIED: the host resumed for another reason. Report befor=
e
> +        * the completion, so the system resume cannot finish first.
> +        */
> +       if (ev.wake_reason !=3D WOW_REASON_UNSPECIFIED)
> +               pm_wakeup_event(ar->dev, 0);

Do we also get this kind of wakeup event when resuming from the host
side? In that case, the wakeup is likely triggered by the device event
IRQ. So even if the device doesn't report a specific wakeup reason,
this IRQ is probably the underlying cause of the resume?

> +
> +out:
> +       complete(&ar->wow.wakeup_completed);
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> --
> 2.43.0
>
