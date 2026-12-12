Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797051408;
	b=HnGwFDVquSLZyNbzEnbtv8QZf699sG5H7VRBH56G0juax/VMMIoTQX8K9v9lraJIfTDW
	 ZVZG5cdCbbXdxSl+Wh/ugcAa9AmtFPckckHBArUJ27/GUotE1D55vKU+ui+X9lFA2PQ5d
	 FAtvSBBO/E4vyjxaGts3FfxjsadQSa1YjfhhXm+i8/NRt7kj/nbpA5Ok0Ff3iblJpWoc7
	 WSxoFPyIi5pz4MQOhqZyBB90typnf4x7pcjd5/4f0GZOey/ZDqlHmlbEN7lFSCylL9RLN
	 HTTr0hRyuxe7/Q9p5hcFS/nCJy2myo5gcScUlzlkoS7drMUmFQaOqwFKnk1yI39G3BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
	b=ZTz4BdpLGBegL9gr4khEsDJzAZZzyPaSt+WHlg55yrrR69vqDr+1USeey/BkfgF6ey6+
	 PLpI3JqCh2xoOMzQQ05dW0g7kXPSMyaTqze76ANYLKqHvxZYWbzRF/Ebf/tcW8S2eAmqY
	 60VOGLCUjTcK+bkf+k624DjrXYOshf0PlYb3J9CMkiR2XevSQqXP3ytQxmYONhuxQbs22
	 jz6MP4FW9o9+FABd9i3gq9cq9y9qQnKU7POpfaebz9goZdTa/L7LgIeFheXZo1wwcg1JW
	 E7/Ljls8YoKaAExbNt3FzK9RpZtj4O/laQ69q2OK53F/0e2PyNn+XS2Og487/lps2cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCGtcQhw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7AD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCGtcQhw
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso215110a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797051407; cv=none;
        d=google.com; s=arc-20260327;
        b=NyTW+VtxUVFP68MCL8k1+zv4Pd8djNkO7+VPGYsex1Uljh0XQ46mj3Pz4t2eelne+D
         613g3c0Mk27s21NaR95CXqkUYfNw+1q5wCL8RdrbNgapsGYS1IfJmAqVegykW4IBCaRE
         UlY8328iPeGYkozCEr5u+BQ6gjzOu5/vbBoNXOQaZf1ihbyO4Mef/qoeXQ8W6JyNoo6r
         rHvGn8HYU20FvT9HgYvfvnQGKJfnb1IaASpWobhedbCZUOaBcbuKxV190rimyuMyKA8Z
         N3bcOLaG9MBERp+uvEN+gMPCYghi495ClP/PkaSMugTBXu0MXFuFkPiE1Yz2QugkvSIU
         E3GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        fh=XiK/cklpjJdIFfej0X6RdK3//RQh04sDxe0ceScq1X8=;
        b=NuZ/1F6X5k2pEM1e07W0NGfH6yUwHEy1YVqFH3cBcNfC8bI0AIiqb2EvKuAJOFUX7Q
         Bs9k9KVCknASzGbpz7+bX5wP1767cUbbWyWMk29vmR3YQsBqF9DqT1TAb8W0x7ngTlZo
         YDOndOSLORzttKRMsXojs5glI91eeokyu9IzZaz7MZnWPGeLAdw6rfmB88XxxXU1SBe5
         aG6tf4PHNSZBmf1vqV3FSIQmoYlurNDvUUsLhlAs2V2zrYXA2gzD7vuvTxM/0Ww7wVT/
         DR6rt/0B8AZNEHSaXw37Je8W8hKdHVkbwb68raGKXfUcuOQTNOMOFTmY5jouQL/3XvCX
         aORA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051407; x=1797656207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=JCGtcQhwI2TulPSbadWFEW0yxcC1lrdQ5DvYKJTZLIy5rqloS6kD2Xlqb1+KzKoU/d
         kyH4IxegYArjoWVb44/iQVL+H5mQC76h31GGe1RKagtbvtwNAnFBZSPDuwlCB4E2m7LB
         qHaGv77S4/CseEr5AmwJMOQY0hPtyY5mDqvuj+vEJa/f9VQivJQ44673p7vH4Y024sOD
         AP4cHIlZvDvzrvFygb2e8dMTh9gbFwT9BsYOSpIFIEzOF5wODZSWLWRTGH67THmG9afJ
         TFy49eQH6sQOPXz5oGaUjZTGLxdt/MPiB7v4XWvTfAvCzBPin+04jgoMLXDLGvoqoNTt
         8NzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051407; x=1797656207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=UKYTfHF9D2gHqZ4Nc7NkheyLi2Y3C70BXfY3NMk5Tl35VDPysy/DvveaC47uV5auIF
         DN/rbbP6C8geCQCXeHphPrxeYeNQNWJHiKgBnEVMzynASdcCjuc+L3E40ALiRAqiYWTE
         c4YarGDx+skZ69x8x9V3j6RmTB4wCBEhiQzNxK77kX+dLLcEeQyq/AKuv1XzpLRsHlZv
         XDMoMGsFqtoWpCWrEESeSSE8cOEFZwlvMzJnHlsCrQjIH55d1wmgzY2PLi5GlJx8ACye
         fov//A3W83ecOdLyhGZPr541+n4CyRTu7nWcR+r6Jdr7DlDXnPlKn8zT5VtCwFck1mrO
         XCrw==
X-Forwarded-Encrypted: i=1; AL+hErEyyar3Q5v/FNY58kKWFkMxYBWHd6UggPUfRn94RkoHVKz0Ns4GiWDNm5uZeqHLLvpT4iCPE4t9OSy/LZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkAlGFHCYJtQ2vNXi/PUwPdcZ9xQgDUs2StB823/TKr61RsFCM
	TjzQaYPXtkjcnHxR5g8CxC8fzhHIdXXaKLhxs96ysvaURokaTZ7v1Gkmk8MnqpmkANdyCR8FhVb
	AV4Zrj1hAqUSKbMYzNSPVssM4Vgbd+dM=
X-Gm-Gg: AZFdTZcBSOmewLss68TPS0GkOrFmfGL/66I83H0d899UH1WsjMBMH6gSdft1SFNqkFK
	h270Z5Ti5rQKHNGH3RdRdAWR9xqQIdkXg6p5VCV4SDKopn3r1X4XtIty2OEf7ABB95yQvHtgqlT
	PYWQ5QwQbeT9lyWZNV8CSHwFyeUoFcs5ralU4zc4lG+kJMUXPJ5PhHYQbzZkBHw0qjwMG/AH6GO
	x4wQjbD+M3s5RqxJdZKjepwX8UYv6A+ChH3GNVdHgOxzRczigP9LqUw3UAxyqjJMXVWG/YGkabM
	sqaB1LpArXPebQ0gCcXU5xcggVsEEEfytDpcytxplD7bGnz2gZML8Fbz42rjBcZRrv1PvJnAwMz
	HhkY4fLME7YuAqFUD7beCTsxAFAleUd+px7NcdCTQSwv60C19m6PZUWVDhtkbF8QzvIdqNtDvXo
	UZxemgUHFa0ssQEgJLcm9423f0QzVR0N5Oyjv2EAzMOK+lYpJxfRWhB6Dd0r2NLlgmS2nA85Vgq
	5YWExXt2Z7MEFJjnV81oVb8X67oWxd1qSja1iMZqTpOCzJ1NiVVJEOdkZ5BV2TRj8zkoF204jX1
	6pXHFO0Ruv7BHi/v0Z35Go6RCwao3/E=
X-Received: by 2002:a05:6402:4388:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6c16c7bced2mr2438238a12.32.1797051406589; Fri, 11 Dec 2026
 20:56:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 11 Dec 2026 20:56:35 -0800
X-Gm-Features: Aa3M54r6GDujDcDHBqe_VqUnSgwIbgzaKjFBpraGa4z1q3K--uLBLyj4kAzqcWI
Message-ID: <CAKxU2N8=etzj7qH1BpfvFTj3R7Ee+mPMMB0d+X3eVVLqxreVkQ@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:18=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
> which releases RTNL before returning, and only afterwards assigns
> ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
> from devm_alloc_etherdev(), whose private area is zero-initialized, so
> between the registration and the assignments ugeth->ug_info is NULL
> while the device is globally visible and usable by name.
>
> During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
> SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
> CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
> ug_info->bdRingLenRx[0] with ug_info =3D=3D NULL:
>
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_dri=
ver]
>   Read of size 2 at addr 00000000000001a8 by task trigger/77
>   CPU: 1 UID: 0 PID: 77 Comm: trigger
>   Call Trace:
>    <TASK>
>    kasan_report+0x96/0xd0
>    uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>    dev_ethtool_locked+0x735/0x3a30
>    dev_ethtool+0x5c6/0x710
>    dev_ioctl+0x1a5/0x7a0
>    sock_do_ioctl+0x147/0x190
>    sock_ioctl+0x2f6/0x410
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>   </TASK>
>
> The crash happens while the trigger holds RTNL, so networking
> configuration also hangs afterwards.  The ndo_open path cannot reach
> the uninitialized fields before the MAC is written, because
> eth_validate_addr() rejects the all-zero address; after
> of_get_ethdev_address() writes the MAC only a few instructions remain
> before the assignments.
>
> Fix this by moving the four assignments before devm_register_netdev().
> All right-hand sides (ug_info, device, dev, np) are already available
> at that point, and no failure or remove path depends on the fields
> staying NULL until after registration.
>
> Found by a static analysis of probe() ordering in network drivers.
>
> Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Reviewed-by: Rosen Penev <rosenp@gmail.com>
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  =
The
> window is only a few instructions wide, so a kprobe module (included with=
 the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node mat=
ches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Befo=
re
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widene=
d
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.
>
> A reproducer for this issue can be provided privately on request.
>  drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethe=
rnet/freescale/ucc_geth.c
> index 7af4b5e3f38e..0e4427b30c95 100644
> --- a/drivers/net/ethernet/freescale/ucc_geth.c
> +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>
>         ugeth->phylink =3D phylink;
>
> +       ugeth->ug_info =3D ug_info;
> +       ugeth->dev =3D device;
> +       ugeth->ndev =3D dev;
> +       ugeth->node =3D np;
> +
>         err =3D devm_register_netdev(&ofdev->dev, dev);
>         if (err) {
>                 if (netif_msg_probe(ugeth))
> @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>         if (err =3D=3D -EPROBE_DEFER)
>                 goto err_destroy_phylink;
>
> -       ugeth->ug_info =3D ug_info;
> -       ugeth->dev =3D device;
> -       ugeth->ndev =3D dev;
> -       ugeth->node =3D np;
> -
>         return 0;
>
>  err_destroy_phylink:
> --
> 2.43.0
>
