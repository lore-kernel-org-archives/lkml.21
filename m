Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192533;
	b=u2kFloDd5dhLK5Et1ZFuHRNIkSjPuYGpAXsRNWgc2kUL7YTsX7MOjCT1duGOSBB/MRMH
	 mWk4YR41VLxYGi7Lx3l5PzcAQxktrAa7KUBLo2g80F17eqzcLpdq107RqNhU/E1tjiJrd
	 c0s/Xs7H2VGfrzFn3g0zjxk6n61EXUK+24j1TCTruVNd67Ex9+6FpiTojWfiMfCT/bFxc
	 GtDhRlVvP66ja5+69vNPSnQhQZ/PY+x1syugsuCGzkHCzHhDo7+ES/unjYrQ2EfSNsLZr
	 j82PzvhAHj1WIBhQU3smSpJu6tmOWzaKuw13lafkq3JQmPQngPNWxINBXUi7A8ni8JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
	b=nHmhjCXSZRrVvWIgMj7/DpmAJfi0yJNbVxS4QNaL272Lk2AJ6zuUIXNXwD6gcXx2cGv4
	 CeloIt/e8LeK9VktFyi9cu86ELT/FIrUa7QeR4ElDbeDbm7CGjTKY4ZxhHYXegs7hcrAm
	 qFnQYwEkN5n6HBlaxIWP+Q5175ORZirlOPi/ebn3E2XDzsLo4zShkOEPB3gwksvJANFv+
	 s+v7j6lD+3VuqV4wpIcNKUpNgORKJxCXtUrGtTMeuwgtF2/EQJUVaSA3HndUFj4OcIBbO
	 iO09oNb8RvrHHuLrt+ZIXle+QRZWPs/TFFIwxAQXIlbqOwy/dFh4kA4LJ4CqViE2TtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzFLw9Au;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4736606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4736606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzFLw9Au
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c102ad8420so6816480e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:22:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796192531; cv=none;
        d=google.com; s=arc-20260327;
        b=quTMRjawE/xlb7eKNXd+XJ1BYMcSbyU204JqCFI/SCXpwCTaJ3hsQ+9823Bu0qfUsV
         Fc770HEKx6EGsfCFGrNWgF0PjTXST/mCb4YcgNtOIMkIaxSY49qbcyM2WwAEB+o0VVtr
         2lPUSpviprwdyROjdFSN4cGIeLAxpGe/l5sbXg9uAWUDQie+azwwymaAfXpAx4qAY7EU
         tPsfCp6Sae2U4xXcBq4aumDS15NA+wTVjeyIKAuI76sAXH81HaCBV2cepPDIerk1HBsm
         WB/QpT74Yd16T6OcAEEz8Oibe1XfRjLX/Vc51yuCQk1u6LA8UK6nPxlsdVu1xv0zPuR6
         Y2qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
        fh=DgAinboFJJVuqqQdxhGaYrnwG19xn72H2dCRoc+0gmU=;
        b=A9v9w+14Ar624QU9cyhbqN/qP1C4OeeQBBdI9ch/zjaHlzQV0u8/LF8AQ2HOeLOL30
         AgmbxlTsxSsmghFe24dwHIVz+vmXmt6pWkyxPUEsNj6yoIHv2MEIb61Hpnc+xmq7hafK
         bGGjEl8bvuCHPuMOyYYvxvn1SKtDfdkdUDkOwy7NVpRLHR09Z+reu5wUoTzwMUtw9fH+
         Yg8VLetpDBNHJmUCpEXUzgvJRUXaDdXINNySkWNN8auEXzcPXevChqEPzpmjHS4aix/g
         4DeTONRIf7L4HYBOi55zi+hHIPvHpD7azoMC1Dgnl9POglMsQZU0cOn9VPUQKxOspHdQ
         5K/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192531; x=1796797331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
        b=dzFLw9Au9X+MxU6pEVLSNaWebi2jWFKg1Emd6xcgjqeF1VYxfuAYxGTX1IlW1k3mol
         R6L2SLyo4K0QCYTkKFmhyqYiY1QFrgG9KJvuKDeYA6C8dPzBRacshajePI5MmBlUav/B
         FJNpn974FpDzbxIcGuhAja1c8E39zVsnHnizXDfo+uHt2Y3Wtp1/df+1W5qdOJz9iRg/
         TLVD6K3PcZNOn9+JhDohzKMKBZLXmJ8S5CoyBfzr55mK9APeI+l8t42kpM+apfaW8jUq
         TwfbkbQd7eoz0sjjmYUGAogvAOxg+ykAPOXCt2sjRGPtOsOevRsOZIOF+cDaRiZvoDkA
         NfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192531; x=1796797331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
        b=sOZIBMjjrlxwg7zvTKzEjvXT+c2Pz9Yfe9EJY8D/2CL5JrkT5JfcrDU9zhtV/EeV0y
         WVqDrbwz7CGGHHv3/rAw6SO2UX9yt4O4prk+2pFLWSXwb5BROlXWm3C7YYxr6l7KGPKV
         o4dL73fSBeqNJom/X85czO7dXTkKxuhQ/50y1jtzpnkQQOlcQk8IZXUk1uIXgixO20W8
         K6foqODlML2kj1uGwH4u9UvSTBeZP5qw2OjSZWD067/WZAj3z4VtpUmC2EarPtDH3nzI
         taaC7TdiCgirWl/vx4e0S5lclnWKvmvuSHhCZBwJmOC3rHVN3bneO1KfuGOjStSmee7R
         MN7Q==
X-Forwarded-Encrypted: i=1; AL+hErEs9vrpCtKDkentiSwHooHoWK5lQRpTewcqU8unrC3KSWjjhSr+H24cBM9geRaXNYRYhOTHu1h3VjchblM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MN2E99uj+zuA/sSfypTHGU8QX6Pn3DsVJKbNbjphFLk6c4tty
	kECX2nzhL9s3muGXfUT11HCRm34p3W5P1fYs0IKd8TNbbE9ZqFgutke2QD6nIyQ4uF76pvbjzq+
	maAUxSjKsVmsrOUnxURMCC12ETai96KvU5BOSMlU=
X-Gm-Gg: AZFdTZcALHsJHaffzoACqmVHmesuB1ZeOC2VENtXLjoeIIieOemOi6fSaW1pNAYRoWX
	lumEfiyz3UFsADSRowl3oVqZ/m2ccVJ0SsSC27N3QM2RofOeJ4H62JiXg7GPp6YF/QCqUNpS9fc
	aIgQuwckVdmPIInlDMAiq2eT0m5HMNoyLK/+tf3cQpZF2rUfeWxk2d4/5ku0C3xInWHvp80RRCP
	CJa7H8N5ZfibW/JJ90K/NZiS2wObzi2MaXabiBilPjIjksKmWA2fb5Ie7ABdiI7zZum6xA31/SI
	CshOMNcA9ZyoW7Kz2utUPyqFglgCpI0JFz8QZatSOK/qIdfPcpFl8yIERu3wbcULzQfI2ghl2tp
	lQKGr0Pr1X2LR1eW51gdu36qSgoOsZjq8xb1DQ4XUdnLN1LIQ+tNPB2s8bpCu3P2EZaI/kRFXps
	6w/zPa/LYjqVPwKg5FwVsaWGcN1xw/1Cw5+mF3S+fiU+fGUzkp+F8=
X-Received: by 2002:a05:6512:6685:10b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c1bc7d33f7mr7233077e87.32.1796192530634; Tue, 01 Dec 2026
 22:22:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145718.70868-4-tianx@yunsilicon.com>
 <CAL+tcoCB69Me=4NC5WNUDiN16U_EMeepxGR1NSf0mJ8g6FDiRg@mail.gmail.com> <65f9fb97-fb21-4ffc-9eb3-ee1446cfad8e@yunsilicon.com>
In-Reply-To: <65f9fb97-fb21-4ffc-9eb3-ee1446cfad8e@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 2 Dec 2026 14:21:31 +0800
X-Gm-Features: Aa3M54oFgunSBhrrajRGE8BVOLMbGJTjnT_ThVR7oX6gdEwHL957xlsXulHTo5k
Message-ID: <CAL+tcoDPHFmPe1E_GP9z7F54v5N8zFAmccZEGbS=fY0rFRLSfQ@mail.gmail.com>
Subject: Re: [PATCH v2 03/11] net/xsc: add the command queue
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:22=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wrot=
e:
>
...
> >> +static int xsc_cmd_cq_polling(void *data)
> >> +{
> >> +       struct xsc_core_device *xdev =3D data;
> >> +       struct xsc_cmd *cmd =3D xdev->cmd;
> >> +       struct xsc_rsp_layout *rsp;
> >> +       u32 err_status;
> >> +       u32 cq_pid;
> >> +
> >> +       while (!kthread_should_stop()) {
> >> +               if (need_resched())
> >> +                       schedule();
> > cond_resched()
> Will use cond_resched().
> >
> >> +
> >> +               err_status =3D xsc_read_cmdq_err_status(xdev);
> >> +               if (err_status)
> >> +                       xsc_cmd_err_handler(xdev, err_status);
> >> +
> >> +               cq_pid =3D xsc_get_cmdq_rsp_pid(xdev) & XSC_CMDQ_INDEX=
_MASK;
> >> +               if (cmd->cq_cid =3D=3D cq_pid) {
> >> +                       usleep_range(1000, 2000);
> > xsc_cmd_init() creates a kthread that polls the response ring every
> > 1-2ms, even with no command in flight. 1-2ms means around 1000
> > periodic wakeups/context switches on one cpu.
> >
> > It reminds me of future RDMA support. I noticed there are a few
> > production applications where frequent create/modify/destroy of pairs
> > are unavoidable, meaning the latency there is sensitive. It's unlike
> > TCP 3-way handshake. 1-2ms will possibly add huge latency
> > comparatively.
> >
> > With that said, what I had in my mind is there are three directions:
> > 1. event-driven as you mentioned. Patch 5 already brings up the EQ and =
MSI-X.
> > 2. demand-driven (dedicated) thread. Keep the kthread, but let the
> > submitter wake it and have it sleep on a waitqueue once no command is
> > outstanding.
> > 3. Or drop the kthread and let the submitter poll in xsc_cmd_invoke()
> > with read_poll_timeout(), using a staged delay (udelay(1) a few times,
> > then usleep_range(20, 30), then 1ms) as bnxt does in __hwrm_send().
> > This also removes the fixed 1ms floor per command.
> >
> > Any thoughts on this?
> >
> > Thanks,
> > Jason
>    This is an intentional trade-off for
>    this series. The command queue only serves the control plane (QP/CQ/EQ
>    create/destroy, queries, config), not the data path, so the completion

Yep, but as I said I saw some applications heavily and frequently
using create qp and friends.

>    latency does not affect throughput. This version ships a single-channe=
l
>    ethernet driver where polling is sufficient, and to keep the series le=
an
>    (the earlier ~6000-line concern) we keep only the poller for now. We d=
o
>    plan to move the command queue to EQ-driven completion when multi-chan=
nel
>    and RDMA support land. So I'd like to keep the poller -- I hope the
>
>    rationale makes sense.

Sure. Sounds good to me.

Thanks,
Jason
