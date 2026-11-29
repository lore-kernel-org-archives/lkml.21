Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992773;
	b=g34ra1HxmS8LW+wL6HI7gB//2C5LKDPCmsPSW0v5kJ8Nln+GXfSQWRWYVwPYiFd9LOz6
	 r0oJYENe1s4Ev8N2MreU8KmWV3IIOPVWcd/OdGxAwNW212GS8a4OE+ZQfU/REsuR3FpMN
	 65WijLFW8BOw2e61Y9s+ZW3OM52SUjMT34QJluNkA2F0MiCNYWBuKSCN5ksP8hTSyIr/h
	 BtbF6IQVuEj2mfwqtKYf31NWE6qCY9aWm7h3MVw0Xqg+/E/pd5J4RdUIRBJpEPg/w02Qk
	 nnwNSMfd/K+S45lNfqZpDmPoXoZnATpCvaBb+nw4VgVraD/YTb8LfdwvP3aNHIBIS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992773;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nmGDtLDDNy3yOCpRv+PSVq47dJ3S2Stvm/3yLS5Qiwc=;
	b=r7orFC7LWcck5iWSSNn68xehbvVvNiZKRLFLUBc1v+eJZ2o35KjAi7J8huxD6cArUPFl
	 JuAAx8TfIJKQg47HGR6iK5wyrzylbpMdQdGgnleEnVKgYVtALB7cB0v4oTgHV6N2bToEM
	 Ga0vhvGQiOnKGU11MVd4P31poloXV/y86ZSwsxcGuzsaVyuMxxkyWJsaaC+Pwsa/lmqgO
	 Tb8tpTwh5j38fYzk5O+kP3azDzPqaZwkyuy1OCi3wuYO35v/pP9v5wS7T1KZEqe0jezV0
	 nTRa4L/Rv5szDgZ3U4QPUHuAVQ3bK0TLI6AeuoqhGOW3fiReWhMjUFGkb4TwRU3YQZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc+IVm8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9139B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc+IVm8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4838C1F00925
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795992773;
	bh=nmGDtLDDNy3yOCpRv+PSVq47dJ3S2Stvm/3yLS5Qiwc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vc+IVm8J26NYNio5tTZ0gBtPZg0XdjPrgb/M8dzvJLxQKTEK8B/+RxMKoHqWuLmP1
	 KL/Or67SMKa/83kf60cMIyNL0PZUTXzCjtCTsmB68dYZciTNONbKfPzXkBBFUkNcJS
	 LgIFdnYf+ZLlj/lTvHPgHMy0SgP7/FeL5TnbIxrxuWPhm0d2qnxttFgjMVEQ8YlooS
	 LXOsx2lNqJ/oRi1pEPym6ILfkMpgacmfdA8v+8/V4MXM7vJY5Sw7jdMFaanvgvciM4
	 AgWEyG7DHPo6OSAKZMPIBWd9SfjJY3vzDmHd7a9EAr4i6+9H4hzRvPTsZtTSQ8RoDo
	 6i2FsSgdG6GnQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5bccecba199so9523846e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:52:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEeWWzOmEi0nauRdDPkpk1sSWupANYvJ3hjs3gq993kr2XZd98xEMh+7ZmOYVphVcpCuGEPfaVKm0Qm7RE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MtCg7+qKavWS3+0QeABiZG/j5cgxt4ITsXgt9BTqjqb0xSSze
	dx27zzXAehyb/5zU4MG+/UBaq6JsbE0uhVtgo8JyBhWxbcd/JO6enbt76yQUSv7sJ4mODHgmEuF
	famrL/vj12of4eVbZom8NWKdsHdVW+/w=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4a5d:6ae1 with SMTP id
 2adb3069b0e04-5c1bc7c3479mr11424318e87.14.1795992772042; Sun, 29 Nov 2026
 14:52:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com> <f8403d48-39c9-45c8-977f-f029c04b3f02@yahoo.com>
In-Reply-To: <f8403d48-39c9-45c8-977f-f029c04b3f02@yahoo.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 29 Nov 2026 23:52:40 +0100
X-Gmail-Original-Message-ID: <CAD++jLkF=4bHOSvMNU=-rm33Cx3r_TUGAH6ANbiTvT4_gZ1aQA@mail.gmail.com>
X-Gm-Features: Aa3M54o8oUK09nl4FJYks_sT7kiA3ryPO5yN6L2GZLgY2avEiy01F4PXvsrahes
Message-ID: <CAD++jLkF=4bHOSvMNU=-rm33Cx3r_TUGAH6ANbiTvT4_gZ1aQA@mail.gmail.com>
Subject: Re: [PATCH net-next v16 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net, 
	edumazet@google.com, pabeni@redhat.com, linux@armlinux.org.uk, 
	luizluca@gmail.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 4:12=E2=80=AFPM Mieczyslaw Nalewaj <namiltd@yahoo.c=
om> wrote:

> Family C has separate per-port registers for the 802.1p PCP given to
> untagged frames (0x0851-0x0852) and for the port's default internal
> priority (0x0877-0x0878). The shared QoS layer hands the backend internal
> priorities that are 802.1Q traffic types (Best Effort is 1, Background is
> 0) and writes the untagged PCP separately.
>
> Family D has no 0x0851-0x0852 registers: its per-port PVID register at
> 0x0700 + port holds only the 12-bit VID, and
> dal_rtl8367d_vlan_portPvid_set() rejects any priority !=3D 0. On an
> RTL8367S-VB the PCP of a newly inserted 802.1Q tag follows the frame's
> internal priority, so writing the traffic type as is made untagged
> frames leave an egress-tagged port with PCP 1 (Background) instead of
> PCP 0 (Best Effort).
>
> The vendor API numbers family D internal priorities like PCP values:
> dal_rtl8367d_qos_init() maps each PCP to the same internal priority, sets
> the port priority to 0 and keeps 1p remarking disabled. Do the same.
> On family D, convert between traffic types and the chip's numbering at
> the register boundary: for the port priority, the PCP-to-priority and
> DSCP-to-priority tables, and the priority-to-queue table. The PCP of a
> newly inserted tag then matches the traffic type whichever source
> classified the frame, and each traffic type still lands in the same
> queue as before.
>
> Add the family D implementations of the qos_iprio_to_hw and
> qos_hw_to_iprio hooks introduced by the previous patch. Make the
> qos_set_untag_pcp hook optional and leave it unset on family D, which
> cannot assign a configurable PCP to untagged ingress frames. Use the
> absence of that capability to reject PCP trust, while keeping port-based
> default priority and DSCP trust supported. The family D hooks are wired
> up by the patch that adds the first family D chip, so this patch changes
> no behaviour yet.
>
> Gustavo Foletto Mora, who reported the issue, confirmed on a TP-Link
> EX511 v2 with the baseline QoS configuration (no CONFIG_DCB) that
> untagged frames leave tagged with PCP 0, tagged frames keep their PCP,
> and the QoS registers read back in PCP numbering. Neither the rejection
> of PCP trust nor DSCP trust was exercised on hardware, as both need
> CONFIG_DCB.
>
> Reported-by: Gustavo Foletto Mora <gusfmora@gmail.com>
> Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-706729=
6792
> Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>

Looks like a reasonable fix.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
