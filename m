Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900267;
	b=SQhPFRqRVDCJTxpfebyM1kKxHes/L6GObptU5q7UchuKEpYrlSpusu4bpm5KsnDpNXqn
	 R3wEcUf72sxHpENMjAVsgnT/rci2yZCub+hjLGWkp2R6iI0p3b8DRIp4pQni21ZY6ufMX
	 y6UQleG0EGwuPw37aSmEC4rOXEG7okyo+PbWRYwrTjJsSe3KwdVtUNM8GSU3ozj9pW/DS
	 Udav6AV8ILxvjpbpX6Ln/WFEidc4JGiH+lPkmk8TLsiWujDGBDFZUAYjftafRre68AFeZ
	 cmbg6tvJ3+BV3DA8gkI6p3GVE8c5rVKpaFkqEDjgt+vew1gz6zYMKN9Q6zmL1wvRTHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
	b=hBLSh0jciVXWqnY5sc2E6vGoeZmrlZ6YI0IsMBkOwdsgPDcvAjlarJpWclSApVJJnscv
	 Qeh1KEUx+ER6Pi2v8Kaoa0lOJ//xoiRfSYKlM3uPdkoMwtSPusmt0edzNdUH4kl2uSjcq
	 FwP2jQmMeL6YXhvnQRArIc3VJYoX/5lNGGYDeTlPMiqW8s4Al0LitdRN0kRf/DUj2gZOv
	 31MIhi9caatZzX8UQTkKLxCqN54GvFNrJXwQwo2mSkCBLXLtmpqUImCO5vkaZu1BPdDos
	 DabRTQK2WCqQnJk7IgPG3lxLQKrLpqEl5cIRrysehT39kxNzaPn2O8/90c5TlCdMOAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMdfBZ5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F96606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F96606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMdfBZ5F
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48df160bb9cso115383f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900265; cv=none;
        d=google.com; s=arc-20260327;
        b=ZB3fugfaFR97NHIs7Ten9EwKEttdXA1k7s5gva44cnHJ+hh5JnVLZcrg1ob5saG1zU
         j0nte+Zyr8oHrGrNL7mb4xpwD392nHoT1INxHUHGjwo6c1UDqxRHy6owYup04hCOh6bN
         LmvvmR1eNFfiF9OndkBv0UnqNPZsto3smqZAf/7GvlQ/joitisvxnuSMDiQ2IjRMELjW
         DKBOS2fa5rxd5goJdvMbltt+3Haz084PiknJq7z6PZvm2yDIm9dubvSvHF6aK4G7a8GN
         GVcAEQqQQcCw1U1fjKiv5eTsfqa5NNQQpXsrzayxryhTTCwY6O5V7kI3XbuJhVe31jo4
         +OMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        fh=Nymw979CTpXfCtxsb1hW3yJt68FSxSaehG00roBAkHc=;
        b=RSMiOCBTt/N1db6Ksyv0iNdHtPKwjZi7Kg/XWjIzY8CIOq3AV1L8naoikn4MqnhD+y
         P1nldzMsFOEQ0RnP6tgE86fu4dld71xvcZPJAykj1zqZaz9PggPB9lQlu4vdXagAh/Rb
         Ovnsm8jAydUGbbW6VDWU0Jfiio273bh8PlIk2LctmV2RywweNTTROhtyj7GGj6Of/cH1
         fiPjxgcbjgqjO9VopTfiiApT9VPX6AhzBx7ig5JsIFN1VI9BShyVhzsuIthZIPeuVmKW
         gZjz9xD8Db8qKziXsSwT3sNFWpSUHQexOXEEsxhHoeU2H3dM7LlXleZ5J3FMO/21oQSF
         lMcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900265; x=1797505065; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        b=EMdfBZ5FEFw98cXN//F8krDJgy3UkoQ2s58nU6urX9IFg+l/NlQ1GZ76suF5R85ynG
         3xMTgoQUmH2KC7HRH2V5RzZP3dGHsEUJpRxvwZbIhtZUaj19absM/uu/BlS0QoCuo2ro
         mOZdlZ0zEAeRSMoGXMnvzOzVFXnBBa3cCgdkwKx7XuzbVxvLIoVQc9BZxsxNwApkA+TI
         j6Uc92N3M8Uh3daN7k5++gTsNsPmc+5FrSACiV2uG9JMp0A09PZBkZdkcx7jSD2Ub/fF
         T0VUxsx4woo2zt/iNVWqrrMvHpMhcLQoLKY2Tz7Jcjobu982m7y4mfvq/SYfPW7o33hO
         endQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900265; x=1797505065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        b=SxVTfzT8HKRaVOzM0ImVR5qZ2DPJ/anjNTn/CkK1Zo9DJsUyFplzgiBFEOrnbXGCcZ
         g2/Y8oZdR2QK/76V80jlHH3KaYzj/QKkkAe8k6ZKfzIGYAjj7R13QLW0Pi1EOfVfOdLh
         hK7CbbrjH2N0aBjjfTn3xI9mW3r17IRnMzQj/tYtqhGXOzScqIFr+Qkcwqb24Uuaukg1
         q9hEqkoanZelTK6W9F7o1Z5/TqCgaQnELO7sz7wUuA3n35keQduGaok6JvbVtoUK3BJi
         oalTMQy0M6kK2aGUpu3CYAhX/meZN6hJPWd5RfrsFCatCB1BWyMh2LpTnp7lydoD32zl
         5uBg==
X-Forwarded-Encrypted: i=1; AL+hErFzQluf7wOn79sLt4atltvF5OBOQhCMijDB1BLj3p9jZQzM7cBq/EL4cg3Mnofr0V5kEzeTLRbYlu/aSRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm+8osZe9AocYjXK1Y56FJD3Gfuo8mIrme3mbcQeLUQ+3oRy5g
	/X8PypVAelCKB4hB1ZouPxUkuryArl0Df/Xh6kg0v+e4s9sDp3dkTTk/ScNEAG69/8DzF+dUlVs
	+rHdPf1BW+pEqZX8iVVDly28lNJaeM4I=
X-Gm-Gg: AZFdTZdEM1A1EFH3Sga5jA3fKGnXhLa0qkeQoiHiGJs72a6GsXfT+Zq18r2xww+C/3u
	E7EQupbA3xfUeC/bfE8WxvhF9vkib7WuvhNS5AaSTu+kd4wrWb8wRqcKyg5T2l5ET8XYf31r+JN
	2bX0wAzLlj2aNcaWNR+B/kwBIWreLNEjDR/puw20S6QHraUZ6nSnFN9Lxa1DT7wPnJJ7H3wz+ze
	nqIw1nnCqNSwoZmtfPqV0M17d2kiJUrQKauV2FxhJz3o91QeJohKPQIlRwZO1bBokHlnpegWwsD
	WsG2ODopvkxK5VFFM1CE0wYrM5jzV/xKKjALp/h6kHD7qDEKu/+I0f7ktVAXQfutJmty644D3KC
	gV/DxPStbYRRw7ZKc85LY4ZDTx1e9lJwpYOUR
X-Received: by 2002:a05:6000:4807:b0:48d:f4e6:7b2 with SMTP id
 ffacd0b85a97d-4e0f72cc03cmr7414913f8f.3.1796900264389; Thu, 10 Dec 2026
 02:57:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130140215.66953-1-ziyuzhang201@gmail.com>
 <740d9273-5005-4562-9a84-7d56aeac7fe9@nvidia.com> <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
In-Reply-To: <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Thu, 10 Dec 2026 18:57:31 +0800
X-Gm-Features: Aa3M54pTDhazgiUZS70aF1rOt1c2VRcEXO34bdTUoxrwJZlDso6L-7omXqLnJSk
Message-ID: <CACPoYJy90-M5hJ4aA6LB6XsEy2kDR_Tgmrm2R24J_7KiXEtqkg@mail.gmail.com>
Subject: Re: [PATCH net v3] net/mlx5e: Wait for flow setup outside encap_tbl_lock
To: Tariq Toukan <tariqt@nvidia.com>
Cc: saeedm@nvidia.com, mbloch@nvidia.com, leon@kernel.org, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, roid@nvidia.com, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 02:39, Tariq Toukan <tariqt@nvidia.com> wrote:
>
>
>
> On 01/12/2026 19:14, Tariq Toukan wrote:
> >
> >
> > On 30/11/2026 16:02, Ziyu Zhang wrote:
> >> A post action can attach an FDB flow to an encap entry before flow
> >> setup finishes. A neighbour or FIB update can then take encap_tbl_lock
> >> and wait for init_done. For a TUN_RX flow the add path still needs the
> >> same mutex in mlx5e_attach_decap_route(), so even a successful add can
> >> block indefinitely. Parse error cleanup also needs the mutex to detach
> >> the flow.
> >>
> >> Wait on the eswitch until all flows attached to the affected entry or
> >> route are ready. Drop encap_tbl_lock while sleeping and rescan the lists
> >> under the mutex before applying the update. A waiter holds no reference
> >> to a partially initialized flow. Failed adds can therefore tear it down
> >> and wake the waiter after detach. Successful adds publish their state
> >> before waking waiters, as do flows retained for multipath retry.
> >>
> >> Process the encap entry even if no flow reference could be taken. A new
> >> flow can reuse that entry before the deleting flow detaches, so the FIB
> >> event must invalidate or rebuild its cached header.
> >
> > unrelated change?

The empty-list change came from Sashiko's v2 review [1]. I kept it
because a new flow can reuse the entry while the last flow is being
deleted. I'll split that out and handle the post-action teardown
separately too.

> >
> >> Remove post-action
> >> rules, including an extra split rule, before signalling del_hw_done so
> >> the update can release the reformat object safely.
> >>
> >
> > unrelated change?

Yes. As Jianbo pointed out, handling the extra split rule in neighbour
and FIB updates needs a separate fix. I'll take that change out of the
deadlock patch.

> >
> >> This possible bug was found by our experimental static analysis tool,
> >> which analyzes lock usage and completion-based synchronization to detect
> >> potential deadlock patterns.
> >>
> >> Fixes: 8300f225268b ("net/mlx5e: Create new flow attr for multi table
> >> actions")
> >> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
> >> ---
> >> Changes in v3:
> >> - Drop encap_tbl_lock while waiting for flow setup in both the neighbour
> >>    and FIB update paths. Rescan after wakeup so failed adds can detach.
> >> - Update the encap entry even with an empty flow list and retire
> >>    post-action rules before signalling del_hw_done.
> >>
> >> v2: https://lore.kernel.org/r/20261126084216.26436-1-
> >> ziyuzhang201@gmail.com
> >>
> >>   .../ethernet/mellanox/mlx5/core/en/rep/tc.c   |  3 ++
> >>   .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  2 +-
> >>   .../mellanox/mlx5/core/en/tc_tun_encap.c      | 43 +++++++++++++++++--
> >>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 27 ++++++++++--
> >>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
> >>   .../net/ethernet/mellanox/mlx5/core/eswitch.c |  1 +
> >>   .../net/ethernet/mellanox/mlx5/core/eswitch.h |  1 +
> >>   7 files changed, 70 insertions(+), 8 deletions(-)
> >>
> >> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c b/
> >> drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> index e1ebc9b2d061..1522458213bf 100644
> >> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> @@ -103,6 +103,9 @@ void mlx5e_rep_update_flows(struct mlx5e_priv *priv,
> >>       if (encap_connected == neigh_connected && ether_addr_equal(e-
> >> >h_dest, ha))
> >>           goto unlock;
> >> +    wait_event_cmd(esw->offloads.encap_flow_wait,
> >> mlx5e_encap_flows_ready(e),
> >> +               mutex_unlock(&esw->offloads.encap_tbl_lock),
> >> +               mutex_lock(&esw->offloads.encap_tbl_lock));
> >
> > How do you bound this wait?
> >
> > Today the update keeps encap_tbl_lock while it waits, so no new flow
> > can attach, and it only waits for the flows that are already in setup.
> >
> > Thanks,
> > Tariq

You're right. I dropped the lock so flows already in setup could
finish, but the rescan can pick up flows that attached in the
meantime. I'll rework this so those later arrivals can't keep the
worker waiting with RTNL held.

Thanks,
Ziyu

[1] https://lore.kernel.org/r/179577195076.3135.5834107513573731411@kernel.org

>
> pw-bot: cr
