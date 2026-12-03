Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325750;
	b=I35gHiVpHQwVA7WJFxOt0U5sxtq68TU0r5sCCOSpNX8kvet1wW6l5d2W27onc8cHn8uc
	 WHpt1MS6uYPkPcqXQsWY+ClqIoGcXbknJzxdSLDDEvsqWrUf99VRoEfd2kuPItReiC9p7
	 snY2Jll4fP9rvmPwSUpMO5TSIwc6emIAEEGN963g7xhy0mdAaMOXLs3DfLqAC5lUq6Goo
	 CDfVoU4nsfPTMZ5VwPYy5Q+Y3u8XlG+WRVTKlZfhqdd3zfgi/4pe3htLDyTJQI7TgCzYz
	 t1dyevcbGaSg+QnqoM4WcVaf53jkeD1TnWXmOtza3fUO4pktDb8Ya5r2mO3JooTYywg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
	b=08t9+KMH1/DZEetHB1EQz36tEgbO/kmwjZZc+V95gKA8z3ZrrTWEqBAZSR22Ihsx4c7i
	 du9p4w/YfOeD4C5l9E8mOu7APSNlkk6QpG+X/iq0T07XS6mlw7Zpbo1fge1AuNKkRioxn
	 JeWIIVIC8+Nwb09gIppF3QbUlEEj35SQ1VgM83UPoBFKzzqbS2nEzd9uXBDu6lEBWEjA8
	 7ac7peulI0dk+TajuLJ/hJ7/BQb1pBwy7Nz+DIRKKLVioppAsElswtlVAF0rfpYjRy21r
	 2Pz57npOtNpN5MY0KyVnpiiHATL+EBFbSlXHsNGDCCfGqMhYiI61EaMTmZxTqzgRwbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7ERDkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D8D606A693
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D8D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7ERDkI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IL4rQ522903
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 19:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=; b=i8oCEE0ktCwlmEy1
	GpOr16BDv9Z7p8czV3JNUmoP7UnA85yHmLILQOhyNhTMhFGqxzbvsXhuJsyWrJEL
	Bv7+CRN5oWKWBufUTAe6UHzw939iRSiEWzPJHRvcl0GQkvdLoO3hsI9zQbSc17EP
	g5y2bKUg2V/i2rcyHOcrcpbT3UASnojySeerUr/WpNdNeAb7AU/r2jgQ3ON8cR3c
	1t+/N00e70qmlQPZ+voU2Q/grdsVVVzSHgj69Z942awS4cOED83eHxQ3zE4Vzt9n
	qAehwLtz0Iw6FXHWse+jQcwvJhGjsF2FNNoi1td1tR3VYPH4nK9l1nA4gBwfQkfU
	DSVDgg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9b40c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:22:28 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d9a3a6edso3868006d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325747; cv=none;
        d=google.com; s=arc-20260327;
        b=DaAQuv2d2ojYVvkVlOCQlUa16UTAhFjiwymZ93bdpdn3JrUGM8Wnz/o8jy8pVtfCbP
         9AqJSRrRCyQb3bTBRCKYENiJt7/Z2tvy3b4yPYKlYIZh9bz/Kq68Id94LVjbGpNQroKV
         2DFP2eFdkSw+O/RM3tZlQGFyeKAjaBTgp56F6ndVgj2dQvUWvAtJ7CWmSsaou5vFBDmd
         /UMTb1lxMZDCW3arKYrll7Ca+xa/luTK9Jm3hb/m5pnZyw30GTUPgg8mY6KBm/62KMwI
         e0ld1VVQQ2sdyf/WIJRCMw2p7UOr2C+LpRBvRCoSl3eB1vG+cM7fkjzHPRU22V+zk8AY
         IJmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        fh=uldDEPedHTAazYx541wmGvgOA1jjp30l34gNTMQ7m7k=;
        b=jjhinEmfNGlxKX3NZbnJ62r1aC5FGN9ayHi1MjFk4bRjCiLNsXcSPJVbOBb9YwvwtJ
         MR3XOPujZKGqAH3cpJBORGtf1a1D0PIyJ6A83QlCX43G/UnZ09+ZucI4pT4fNv95rqSI
         hfvVn+SO94ROoK2wDEvN96hBxunp6eDAr6Ko+U2bqoSfROlhTaDg0WMzgmL6G+HALBcm
         dWtkoiDEGfSF9062D8gn04TsrrY4zeXW9sKeOvgvH56VaXMPRw5Pt9TwLiRutNid8QPU
         IGyd3XBDfLOBC6fJhXYSWmEGUqozAFnMBjF3Fvz09ldh386b1RMTH761XcbFCrj5rnsy
         IxbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796325747; x=1796930547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=VA7ERDkIddmAWa1IP8CNiYuQfwnW5u24G0aFSsdCoF4JDZ0J7Nml9y+KAy+Kwx5cgU
         /WwOF45JvbiNtPA6cFPLvPyq6nL/wg4GWMCgUJkjGn0hovDyJTRauhoPnl6j8+JFTq+2
         QNNbIV30e7XFZQrgIvP5tmgmSzevroP8gFuF6DIj1HULfACG5GlshaJtcF7UTp+VgwuN
         ZpJErajZHWZaXiGJVIgz9Oh+0v2Ah7J3/sAMztjX+koBo9Ip+ROHBckLKzHAsDbolXVh
         54Be4NT1HTkUYKixgez4ixpTuQbonSEBsQTA6kD4I5PSVrCp83DBviFAq2rOsVHxcxr8
         Wlmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325747; x=1796930547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=saJizjvf60J3Ns7IuXdEkOS2rb+x1xVAZoQScNK01YKd9KS1L5ZZ5AP80Iv5Ri0EMK
         vKkRJGNelVYTHHID9fTG4u1xSuLq1+wKQHe9B083FXSTxJHcVRTxFoEy4FmlMtVDDhrl
         T2PL6LZBGXpCQgo7eCgo1G8Icbv5IfTelq8f4x7fcPtqgRYTS7k4hunbczaSBT1jigP8
         BumWxlLkPLOmSnSjjgHNZudB0TAuPcSxanpYwUidTg+OzfA3waLO0mxXoLAqI5hQr5ac
         a0tEZv3wq5yyZpXeXBqw/BZ8MWJlQDjafWVbiorXoJkynaPDB6n1TAYGYiIi0kM6Kjn+
         kgfQ==
X-Forwarded-Encrypted: i=1; AL+hErGC3n++e+MwzKKVo53KLSZTE3cI51Ta3ZRN4djYBAJR9865x9hXPf8RWP8D/uqxBXy8sECBoUfOuhBOHNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bYdrUo8CJx6pkgaQaOUcKHzzhPr1uwlbLuospKkpiEkdJIi0i
	JZCm6KXvt5pD+x75Gs2waKURlugVaB2GHdN+ogH/g4AZ2ZKCiWsHodw0T1mGn94tFMIPU6bW8Kk
	fKVD4e0UOVVAi7w6unG21RYK5RdJpHg1AXWbmB7o8WukOZXk5RoGZJXo0PonfkaKQeXpcb3n030
	Oo8i3VB3tREr6JiU/AcdHO2YWfBvvVQye0HmB06vTjQA==
X-Gm-Gg: AZFdTZe/RowPLf1qLKA+4czhMxRk3jTUXwzCFrXGOP7Nz+AEf1IIeyakaEfr+gDM0Im
	YoL8FZf7x3vlm3ymvegzOyFjoLGeyZrDrsouLPnrQspVtVft9RXm2WYNMHVb1xOjinOzJ0zYRb5
	yvcnyT6R3aNiu+klunG8/PvkKfLvRxg3+xJEDraud26E443YSug0E5RS8hFvxGzjlpsiunj30g8
	wr7CryaGC2yLon8JvotTeeLe4D7xj1UQgy+UCFX4jSeleKbvuJzUG8HkpXRM40fWukzzSkrCDOI
	oMnI+7zoH5EmQ5XfVtewrwP5oto=
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id af79cd13be357-949bab3e8d1mr7568966685a.82.1796325747342;
        Thu, 03 Dec 2026 11:22:27 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id
 af79cd13be357-949bab3e8d1mr7568962385a.82.1796325746876; Thu, 03 Dec 2026
 11:22:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com> <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:22:16 +0100
X-Gm-Features: Aa3M54oHn4-dI0UJZQpy_4HYehtCOkregAPKbd_bg-rDZAAr6ezKN2kG1mzS30g
Message-ID: <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11c174 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=StVHgFPQ5YFMKzf-z-8A:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 4qa7rOca6ncfq7yOgfyjE6Aahgoum51K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfXyTLdlwjMO43T
 voeM8XXpjXA7BBhklpyZ2vEk5EJ2iWuaHe1L5oX6C4x4A/gzzMg2Oq2yI8GACBwpoNS4dOP1hhC
 MZNGHJeU1xkxl+NfDR6Ph3H4YZ1lO8XB2F9Lme++lxhIbmLwvQt8xWCfI8S846lodCzdveivWPz
 8IctDnz8o3ExFKoXZvASFlZfsRdDlv7q92zp57+Q9G1f7KmkKRvMFftqHnzgEj/bFccZU0NB3+5
 RHfyoQomTqN012JUx/M75Dhzc/CLEkGyGsVvesRbypbkfCedl35LXIdMQJLt5OGx6qkHjJCHrtd
 LrXdKloEdsqWeixLHqoEO5mE9+LKig+su7Cnx/UcqA+Hkj3aEA5DVClh723xfveH2Xaq7veQ8zU
 VRbVtoR4wYCkyImTKaHA1eHUWnN1Wqa5oWKQ5FjXi/d6dPyGutkpMLmGhuYARg+8KoWyaDK7YkA
 wpJn7fizmGpAWabcVKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfX0FrRXFHKLQ2P
 22PkbrGzVtEhYb2s3qOSO3ATOEBDcKbpQ35EnX8SVe+QBEDeCAn7ezUUmcxKenoaazINQwKZ3C9
 eshHr72mSLK3YUs0r6Gx1mMRPr0pUHE=
X-Proofpoint-GUID: 4qa7rOca6ncfq7yOgfyjE6Aahgoum51K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030077

Hi Vishnu,

On Thu, Dec 3, 2026 at 5:11=E2=80=AFPM Vishnu Santhosh
<vishnu.santhosh@oss.qualcomm.com> wrote:
>
> Newer modem firmware can use QMAP to carry several data connections over
> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
> bit 1 is set in the signal byte of the OPEN command it receives. The
> driver always sends 0, so QMAP stays disabled.
>
> The modem sets the same bit in its own OPEN command if it supports QMAP.
> Remember the bit for each channel and set it in the OPEN command sent to
> the modem. The modem always opens a channel before its network interface
> is created, so the bit is known by the time ndo_open() sends the OPEN
> command. Firmware that does not set the bit is not affected.

How the user side knows it has to use QMAP/RMNET vs using the
interface as raw IP.

>
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---
>  drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam=
_dmux.c
> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8=
d6a8bb52dd9fe89 100644
> --- a/drivers/net/wwan/qcom_bam_dmux.c
> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> @@ -32,6 +32,9 @@
>  #define BAM_DMUX_HDR_MAGIC             0x33fc
>  #define BAM_DMUX_LEN_FROM_DMA          0xffff
>
> +/* Signal bits in OPEN commands */
> +#define BAM_DMUX_OPEN_QMAP             BIT(1)

It would be good to make the name reflect the field this bit belongs to.
Perhaps BAM_DMUX_OPEN_SIG_QMAP

> +
>  #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>  #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>
> @@ -90,6 +93,7 @@ struct bam_dmux {
>         struct work_struct tx_wakeup_work;
>
>         DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>         struct work_struct register_netdev_work;
>         struct net_device *netdevs[BAM_DMUX_NUM_CH];
>  };
> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *=
bndev, u8 cmd)
>         hdr->magic =3D BAM_DMUX_HDR_MAGIC;
>         hdr->cmd =3D cmd;
>         hdr->ch =3D bndev->ch;
> +       if (cmd =3D=3D BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->rem=
ote_qmap))
> +               hdr->signal =3D BAM_DMUX_OPEN_QMAP;
>
>         skb_dma =3D bam_dmux_tx_queue(dmux, skb);
>         if (!skb_dma) {
> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux=
, struct bam_dmux_hdr *hdr)
>  {
>         struct net_device *netdev =3D dmux->netdevs[hdr->ch];
>
> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
> +               hdr->signal);
>
>         if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>                 dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch=
);
>                 return;
>         }
>
> +       /* Use QMAP on our side of the channel only if the remote support=
s it */
> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPE=
N_QMAP);
> +
>         if (netdev) {
>                 netif_device_attach(netdev);
>         } else {
>
> --
> 2.34.1
>
