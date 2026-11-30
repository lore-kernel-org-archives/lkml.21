Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071630;
	b=4jfwMy0vRFLhpbrcaKoC241691yq1Qn8uOdD5tHfODkDoDI+xgollDU4+IvNdZvarBt6
	 fTJXqDe9Klc/zfcofT4W0SnoP+lTu8dKrci5Pg5qsz9cWUrfnVSvAk9sImUUUAYIVEsVj
	 T1rl8zf9QW0yz2+RNZ+kqJ+93iQFiAHUJmFZ+fR2Q08rhMnH2qYwv/FsnlH4VYsLUtp5x
	 yZeodSFcPUCoMmeojvc6G0ZTBCaGxoFup0n/bOsxXObclZlrhvRphyTXhsDtXKGSm/po/
	 ig/Qug/bjRGA+I8/R1oZlybSefJ+9bWr+HE+Bgt/wb5+IEsdHzfyrZPjBlcoJemhKtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
	b=z0LlrGO/D6QPVdFsjxUTAKuTZOJHMAcj337myFOQjYxeghwPfjrRf1lGRrz9O41NDaNQ
	 /5XWkUHs1Pgw5E089m9q/PikYpjWNSsyzkivBkFmddV8hYSqfMVsSvy/EG4zzWukNDWhD
	 7ngOjMKbH+98Wf7jjsBN9dcOh0cnLJu5AHBVwrQTy6O+FawaP3w/j0OOKtkzDZNxil/qx
	 l6wiZt3liyIQvzykB1vXKnffXhPHFVcg7O5LBCGBeKc5zpC2+ggUaU3VFbesD2ZfUO3VE
	 1AktcwB9kYcq4rDQEiJh/aDT8/c/IjnBkIuCPS0Wi9ikiyl44SuBmGqUVP6ntygj/uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nccV8tjt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50F1606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50F1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nccV8tjt
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4324904b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071629; cv=none;
        d=google.com; s=arc-20260327;
        b=igvtmwH3y6RSgkMAioSUzdbbRK5SDD6HxIu8bPF1Ad8MwBL9LdV+5/2Qo0bhEgF9Bu
         1EaERrWMyuULybPTbrK5Ri9lOTd1XrSYHrLesxP2tr+EDe1eDLif0hy9ZyacIIyqT5QF
         g6u/4i0m2W787X3RhsNlc4hBJAhD3CvXW4c7RUxTPoSvztonTDs8PPA3n9pGTlOwOMuJ
         qx5HY/7HIwqHcVHTHsW4Zukm0ewRDWI2lb263dcikphkIrWCXdKYmSQgQRjNnTvucqKk
         uxRk4EIvaOXkFinWddsGkY1mjkKbxLzouttD+XuCSJbMWDfMBcanbCPhGyNGeVi3m1JS
         3vbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        fh=dIU/QLiLnk6zUmcZY5jznAlpT+RpIFk23lJV6W6SC+M=;
        b=GkgSyCG3EQpgGEpYf5HArXLjdT9Jif9fWSQB4z2YoqiuC4d4ifsVridTZrpDwOYOMN
         d1moeJ4rucCiGHKGwfJwEtNDWvm+8Oc8BTVKlEF4P/Zxy0IrWLGBszW32P1U1ZV1b0Yv
         EhE3spvlLXBK5ICXInYLcMpSPjsIwqvWn6/hhaiUxhRm5n6/ewxUKgB6GYZYsVfqPlri
         N2jPGyYLRoDLjloQubPfYXxUEeyhC61fWt+Pz72SonQZGeRzkUiyADZnr/KGrpPvfCeI
         e/Zo3p28OasNzvfSRwhKegpXtbn39LYVFU2GZ4Tfnmdjyfi8Lh/i4tXbUDbkWYDOpdmp
         NUBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796071629; x=1796676429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        b=nccV8tjtGmt+p7+8cEy1SnoFYp+kQdq1AoPivACIPYchM5Y/nrcE5rMpsODivQSxed
         Kv/UJBL1TOGVQ65cVOnduT4vpnTHOl0v46dEep6Pi9NldcSL0xuStXT3nBQexAuxdyPr
         /l1+P2fWv5P82Bx10asYOXOC8mEX/sR3Q5P3fbPxYwLWgzWZi/28rV4eqp6hd7ZEbGtN
         wbmUvmnGoa7Yad+fFqI/OhQTlFO6HR7xGsbz7a2cbQOZyuxh96HeGrfvhh/QjLDTnTsA
         t+mA1+l4EHN91wnDfvlDQT7AtG8RQn7hRfkWzizqzqzrjhTaKXlz5KEQDN0eoH355M4t
         MHEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071629; x=1796676429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        b=UFKibxgtr+eb2DzU0Pe7rCAHpJo8+blCnz6k+G03an89lzh+Z6AXOre1GukfJxOzn1
         C/3ZAvjNb6km+HNCRe0Mr4w3qn/y08pkfP7WuSLYkVfotFSPnwUhCs82o2dLcIny+9g4
         0lUR1uff2YdF6cz6gFzyUCODNPasC02lvyVcuTfF3v5vidWaRjVPMBQ87RlR34otUPlS
         OzCeMgDwiMxWUcXvAS1UIA/329psstpxANLKfENZDBovWIMtwWkqnquihmddtWKb1DI8
         qYiQww/7rVa2pGx2i8GCjzt3qKF7xcOxnvGpAZIRnAvLTtP30iiKMSiMG7EptZvjZllT
         5WOg==
X-Forwarded-Encrypted: i=1; AL+hErE2dpXo8slmYY8WwLmviR7E3rugweERbvioUZLkoCouA4d2KrTHPwo4Skn0esFl57RCqh0D4N1y0TuGN40=@vger.kernel.org
X-Gm-Message-State: APuU4Z94ki4FP4m+0/uqJMaWgDBg3b64/JSAoez8IeTzitUT+sR7rXaq
	VnV8YTOSxyfcXsX0r1o8hqpmxbKSck5+6F8JFXiLrfvhm8rIiDSHFVS0f6RrwpucTKHf3wI4oCX
	34e36I43f6eXCjy67R2RfK86f5awhTYyWGYzFu6RE
X-Gm-Gg: AZFdTZcZ+BV6+TgZ2nsbPoBfSvsCUgqSHvEJMmV6QiTP9UwTqXByeMgyuvwM//jeKb0
	n8Q28cGaUfK4HKnasKdBNVpcgcBL7aey8o8EMSjKRXAiajFfHzRzVjhrxSOOpPUshSENRoxgXJT
	/d2QELsuHOomAmffUOFtHCmHYprWB9ul+z37cb85cpzsgIx8+VIAgKi9GVF2ov2/3kgNl/1Wfan
	2i7WcxOMDotQN8fVj2v0+aZt5jFFmJ9x8fmKZ/8kNHVcfzR9CVEE3InX5ut9BQF+q+i4/8QnW2K
	RkGdPhoWsXFgUwAkMcj/Av32NvOJx5X0oPvW1actDbcnQmByt2K1x2QsKxunzTBhYkdP1kIG0+b
	q2dOsUlXbnLwURZ4VIrQOwAGIaVU98NxHuA6D/7Pm/gvHhn3IAqNakke4eAwZMR36g13K
X-Received: by 2002:a05:6a21:48f:b0:3fd:16e3:5868 with SMTP id
 adf61e73a8af0-4014db57f2emr35867948637.31.1796071629263; Mon, 30 Nov 2026
 12:47:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130204412.632027-1-xmei5@asu.edu>
In-Reply-To: <20261130204412.632027-1-xmei5@asu.edu>
From: Xiang Mei <xmei5@asu.edu>
Date: Mon, 30 Nov 2026 13:46:58 -0700
X-Gm-Features: Aa3M54q3MFF_I-8zdmIivhYohXxNuVcDE_Tox4eTQLUR-ipeLvjyeDqQB9xgumw
Message-ID: <CAPpSM+RR2CobHuRXuXhE4ozF780jB45RTU2bXoE2jeiCmeEucA@mail.gmail.com>
Subject: Re: [PATCH net v2] vrf: pull the full IPv4 header on xmit
To: David Ahern <dsahern@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, nicolas.dichtel@6wind.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, co+bfd69dd4e073f1e9@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

CC: Nicolas

Thanks for your review at
https://lore.kernel.org/netdev/32381389-f6ae-4a1e-b3ed-bcc445430a5a@6wind.c=
om/
V2 is attached to this thread with your suggestions.

Xiang

On Mon, Nov 30, 2026 at 1:44=E2=80=AFPM Xiang Mei <xmei5@asu.edu> wrote:
>
> A frame sent on a VRF device with AF_PACKET carries an IPv4 header
> written by the user.  vrf_process_v4_outbound() makes sure the first 20
> bytes are there, but never checks that the packet is as long as the
> header says it is (ihl * 4).
>
> With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
> bytes from the front of the packet.  If the packet is shorter than that,
> skb->len wraps around to ~4G and ESP walks off the end of the
> scatterlist.  An unprivileged user can do this inside a user + net
> namespace:
>
>   Oops: general protection fault, probably for non-canonical address ...
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
>   Call Trace:
>    crypto_authenc_encrypt (crypto/authenc.c:201)
>    crypto_aead_encrypt (crypto/aead.c:91)
>    esp_output_tail (net/ipv4/esp4.c:600)
>    esp_output (net/ipv4/esp4.c:675)
>    xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:=
597)
>    xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
>    __xfrm4_output (net/ipv4/xfrm4_output.c:28)
>    xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:=
33)
>    vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
>    vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
>    dev_hard_start_xmit (net/core/dev.c:4084)
>    __dev_queue_xmit (net/core/dev.c:5101)
>    packet_xmit (net/packet/af_packet.c:274)
>    packet_sendmsg (net/packet/af_packet.c:3209)
>    __sock_sendmsg (net/socket.c:818)
>    __sys_sendto (net/socket.c:2283)
>    __x64_sys_sendto (net/socket.c:2286)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception in interrupt
>
> Drop the frame if ihl < 5 or not all ihl * 4 header bytes are present,
> the same checks ip_rcv_core() does for received packets.
>
> Cc: stable@vger.kernel.org
> Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
> Reported-by: co+bfd69dd4e073f1e9@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  drivers/net/vrf.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
> index 79d433f49f80..d90b7e8fb158 100644
> --- a/drivers/net/vrf.c
> +++ b/drivers/net/vrf.c
> @@ -499,6 +499,10 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk=
_buff *skb,
>         if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
>                 goto err;
>
> +       if (ip_hdr(skb)->ihl < 5 ||
> +           !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
> +               goto err;
> +
>         ip4h =3D ip_hdr(skb);
>
>         memset(&fl4, 0, sizeof(fl4));
> --
> 2.43.0
>
