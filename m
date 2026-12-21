Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851626;
	b=xS5KQW/E4UFUyZDw3JIaEVdwH+8s5WMRIFD8p03rNAoy17o6RXc4EOCJvZDj6jpLqMES
	 rD4yG5tPlCYfd8+yXGu78/iGKqmYYVL0MF7QJ6uOgLaeedGYhm6MRZl/H76o/b6h4czCY
	 x0qFHju9bA8ZFGr6cNAKsg2DMpt7lyt69fTF7dBlV7saZoffygcWs3wj3WBTh0XDv4So2
	 /M2h+xJNFPzEQayGODTzkTZYH5TTed4hLa3o62Utg+q+PsFNRyF45yzSLSY5DheUHC8u7
	 xYRq53OlGqqcxRFS01wHhAGCQcRuD60oZFZblbNrE8MGxZunytsDLxvz/jbkL9jm6Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
	b=2Hp309S3JlmZRj7zZ0c4x8AOTZIa8r3oDSDA1j826aJPEVx5GFsRZM80j3WNjgb/NPxF
	 h9Ew4djjHqFry1UIizYK8H6UWntTl10riKFVza9llYNzxFliwCLVx6OMr4JyIYwg/Uiu5
	 30OrNed7jE43ird9EIKukFTJbDAfqIFGhrU0onLKAKZAq0mHoa9ftodcinZTB5K0SZhia
	 x0koNzY8BTo4iPpod7FXfjDjBM5QyHPclDxYZdjXPY865FkZnloPstpWSFASeypFatHdJ
	 x+RevOJl8KA0I6sgrwvr2+Z6v4x+F94r6fYO+k1CSgtLeDNGTzSnOBNfjOC0zXHAusw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xF0X/tHu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7C0606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7C0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF0X/tHu
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681ead3b7d8so934759d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:13:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851624; cv=none;
        d=google.com; s=arc-20260327;
        b=RL5otLa//9yCF5VHy/0mH8cKlXr4YLBWS/ykg4/54UTzq9+UmFLTuy0tkYpQlpZ7vR
         QkhlbxMQ5pPFDhrvMH7oKz1g3A55cjjqLWTR5MHa5NtDW6xReNpSABPqkX/soU8KzdhA
         SPKOmIRq7dxIcgeBjv5Iv8F3a6UsDE1GgZWhgssdztWRSJj1QkU0naO4WRtaghLpIa6p
         0xJGnfmxGhu/Tvu3t2TcSQnFm99zMpRytCG9f6Yxh4CcZcxxZD1lWx4IqRiq/FAlhzA5
         nFcFOvkqlJlEUEPu/fLdTMeARJi4AB0fwYwZm89TqesFp+ICm93quT9n1czm5fBot0sx
         S6Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
        fh=P/vekw2ZvHBLC3HJnqlrUbO8rWxtT/Bjy+o2irgYuSI=;
        b=k6HF+Sznx/XvuA7HPpSB4xakFBocbvlh6geIepQPLrDDIbRqkGX65nlGytVE//c2b0
         mzhxcCNR/P73GN4qy/wwuI9MJWvhHyeGU78BNm3MXZ3FZye0Aq+NLXa8HnyyAV5E0/wt
         ao8IezucjHzgTFGQdUaKO2xBNi9Aohbwa+HUSCfT51/Zc9mTQD+eC/ZUsm5lD70MdmU4
         g7jz3cPkImSXwWz44Im9nTDWtaLdj/BOjbRsrrOOi+FciZOZ6+EDIELjRUQpoWyy0sB+
         k3WTvXbE+aPnNPrP+utimItAPtUppYkqve7yO1FglME95c0Vj5pj/OldeqMaROm0eHW0
         42sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851624; x=1798456424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
        b=xF0X/tHuZ2Esc9zgdp/p+pxekApZUXnhsytckFl0psmaacSCwZi6lBGtd7JzwpBBsA
         E52EViK1DM3LO4bZ73Wv4vh1hxM8ZZIZEdC7+qgAtw4uaet0aV7val/13zuaKboy8oy1
         FmsSPmRXsKrL1sSXFHdiPUhECiOTrWWkSrIyagPqYiFP7Qs8dc4ke2ZGTRBzyFWHQ0MW
         k7u16jC1qRdWCCiYEvxN/9CLe00UToi8UV5xe8esJFW78LcaJzB/AK08bVB2r7Lo5K86
         P30GEz52Y1YkorLgYjpc10ENsU0uQQ9/VbYrHKruYHKc6XSiiST5mJdDFU1gez+MDn8H
         Vvvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851624; x=1798456424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
        b=tDlb1vX1XCCxj/Ql7O/tVOfNkIXIn1nJAWtDnideOR2uJstup3D+OALDhHNKf0FLJ9
         q2AMpbaYXaiU2jASnfuuE5+gpC9aHD3m4bLpLKAbZnedsuEiRoJYJUssGsudrvO9+fvx
         U4Z+lCa0DMAaikLyQvATdDw1t2qTjVV0Dr/qmiFTGqEk7GhlGdfndObudtv7rRDSCvP8
         SbpdxXBw8dktlHhtMghdQLwmxXHyBaOeMVag3D176QezHKwbe+K35+8o4P1dYeEQLOMb
         BeFousJTv8JOu+NIaEosiLlCmrlsmLKZ0qNmayJWgQIP8TUbdUsEeqPTsq5Rhg7m52H9
         PtYA==
X-Forwarded-Encrypted: i=1; AL+hErF56+W8pLv21zPNsaFBNQvyXKGzFUYBOrX6QJ/x1wHVGR+lqrBZ7AAapyuyy7zY8tmfMkJx4STFE8AWZM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnIXPTWoJ3p19PkS07lN93OrgmoWe015QlfOC2JF4Aoxbt/hgT
	RserItey0n5wt89oeuVB3zGexszB3RCXgdK44Pm6JzQvJlyUVvD18WXRFzCwa+izeZWUa+x3Csk
	0AnEdiyJMFAyqC0InNV+toWXflcLMHFo=
X-Gm-Gg: AZFdTZeMrOYabg3NGajsYLJdRxpie6Yx1s77hQFzWBE9VdVaEepgby3NcNHVxoqImJa
	QL0NXt8xxMC5mrrtgfS2mnTybJh6xY/cdUmHBTpJARs4K7Q0mDo3eu4weDUCGC4pwqHuqk4h5ai
	KkHN96QPEsKM7dR/gbwrLi3M09T1cTAj3AaAhVi7bjSPOFI42MZhwNY90QkFqDTvslnQtfoP/bD
	ZRqwZ/QiMek5+pnnq5G3iBGcz5+Fybex/SK11Hik1J1prX5XkPqQLcjV1EwonVmdDYLXJ+LZEgT
	7CvVHy7FsTJ6VuDvpWRXkRuyl2lZ7N5AIADOXsHC9mQwecZd8apF84+iK6CASsiax1Ejd7SeVuY
	eLuPFe7fAi6ECbga1kCm/UJaAixTK8zmAd26hElh6LZxqMj7HzPqeR/++
X-Received: by 2002:a05:690e:1917:b0:681:efa8:ff4 with SMTP id
 956f58d0204a3-681efa81251mr1055821d50.91.1797851624371; Mon, 21 Dec 2026
 03:13:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220122132.4030-1-davemadmaxxx@gmail.com> <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com> <20261221074926.GC15982@unreal>
 <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com> <ed6c76c5-3b68-411e-9f90-d686e9f09358@linux.alibaba.com>
In-Reply-To: <ed6c76c5-3b68-411e-9f90-d686e9f09358@linux.alibaba.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 08:14:52 -0300
X-Gm-Features: Aa3M54rnEShmVblMzuF4-YOWvPvkUR6DntzmVsED2CIfR9OolI8huFiKf9GEkK0
Message-ID: <CADy8qZhJcKzm5SmK4w_tX2OaUevH2o0pJQpbBq8uykYWXC5kZw@mail.gmail.com>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
To: Cheng Xu <chengyou@linux.alibaba.com>, Leon Romanovsky <leonro@nvidia.com>
Cc: kaishen@linux.alibaba.com, jgg@nvidia.com, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cheng,

Thank you for the clarification and for taking care of the fix. I
understand the approach of removing the check and requesting only the
required BARs.

I appreciate your time and Leon's in reviewing this.

Best regards,
David Maximiliano Hermitte


On Mon, 21 Dec 2026 18:51:32 +0800, Cheng Xu <chengyou@linux.alibaba.com> w=
rote:
> =E5=9C=A8 12/21/26 6:18 PM, dave mad maxXx =E5=86=99=E9=81=93:
> >> The Linux kernel does not follow a defensive programming model. If a c=
ondition
> >> should never occur, add a WARN_ON() check or delete it.
> >
> > One concern about using WARN_ON() here is that, with panic_on_warn
> > enabled, a potentially recoverable backend configuration error could
> > trigger a kernel panic.
> >
> > Would it be preferable to retain the existing validation and simply
> > move it before the PCI resource reservation, as proposed in the patch?
> >
>
> Hi David,
>
> Thank you for spotting the resource leak. Following Leon's suggestion,
> I will send a patch to remove the check and limit the requested regions
> to the BARs used by the driver.
>
> Thanks,
> Cheng Xu
>
> > Thanks,
> > David
> >
> >
> > On Mon, 21 Dec 2026 09:49:26 +0200, Leon Romanovsky <leonro@nvidia.com>=
 wrote:
> >> On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
> >>>
> >>>
> >>> =E5=9C=A8 12/21/26 3:55 AM, Leon Romanovsky =E5=86=99=E9=81=93:
> >>>> On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte=
 wrote:
> >>>>> In erdma_probe_dev(), pci_request_selected_regions() is called befo=
re
> >>>>> validating that bars =3D=3D ERDMA_BAR_MASK. If pci_request_selected=
_regions()
> >>>>> succeeds (err =3D=3D 0) while bars !=3D ERDMA_BAR_MASK, the functio=
n jumps to
> >>>>> err_ib_device_release, bypassing pci_release_selected_regions() and
> >>>>> leaking the requested PCI memory regions.
> >>>>>
> >>>>> Check bars !=3D ERDMA_BAR_MASK before calling pci_request_selected_=
regions().
> >>>>>
> >>>>> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> >>>>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> >>>>> ---
> >>>>> Changes in v2:
> >>>>> - Add Fixes tag (suggested by Sashiko AI review).
> >>>>>
> >>>>> Found by static analysis; compile-tested only.
> >>>>>
> >>>>> drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
> >>>>> 1 file changed, 6 insertions(+), 3 deletions(-)
> >>>>>
> >>>>> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/inf=
iniband/hw/erdma/erdma_main.c
> >>>>> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> >>>>> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> >>>>> @@ -263,11 +263,14 @@
> >>>>> dev->pdev =3D pdev;
> >>>>>
> >>>>> bars =3D pci_select_bars(pdev, IORESOURCE_MEM);
> >>>>> + if (bars !=3D ERDMA_BAR_MASK) {
> >>>>
> >>>> I'm curious: what are we checking here? Is it possible to get a BAR =
that
> >>>> doesn't exist in the hardware? How can these BARs differ from
> >>>> ERDMA_BAR_MASK?
> >>>>
> >>>
> >>> Hi Leon,
> >>>
> >>> The erdma PCI function is implemented by software in our backend.
> >>> The check is defensive: it verifies that the exposed memory BAR layou=
t
> >>> matches what the driver expects, in case the backend gets it wrong.
> >>
> >> The Linux kernel does not follow a defensive programming model. If a c=
ondition
> >> should never occur, add a WARN_ON() check or delete it.
> >>
> >> Thanks
> >>
> >>>
> >>> Thanks,
> >>> Cheng Xu
> >>>
> >>>> Thanks
> >>>
> >>>
