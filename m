Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450354;
	b=38+anC8/jQahzk4eFOqPBeCOuMx1bQxe1W6FO7/YmxrEqVfIdoj2L/ymFLJQQHbgHrDM
	 GrFppjVMBUsqF6/IKFkGqCBdqEY466BwuPU0ka9hzdDXO7Vqk/T11hqsQJaZv5Wmn/Hon
	 q9LW9QOcrOWMlIkXf6yuO0tdUi5Mzs75yAE1GtQyB1wtJjLzuT9hA+s35Fa7WsZkL7U5o
	 rtLUznioWLrHEZkPlbE1F1groi9zi2F1cgJJ7M59nw+scRGV4dA+zsVFUWknkPza+ueeV
	 ADSU3umlyTbM1bl8EVotLtARLcDPIvSEA2H+2W5Xip4Ak0sGrILS4jwy2q8Eo40Dcow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
	b=yfmn0KneTenuz5Tnx1fc3wU3DXS5NxVuTN8A2Lamfh8XtHIsdwR7pNSBPsbgZB0xk5Pc
	 USdUt56myuBonDHdLDO1XCpt+ZoLYQXgCLaW3+kcHTAIrui74+PeV5L2sbEqsQth8QLrE
	 fOz/dvqbqRDaQw/0IO6dgDFiRsDvlWt6dEffiTwICSHCSdXWX3ZazwKJysjmuB8GERSsm
	 lc3RIUIMWm9XODdI/acIYMUv+cFL1PK7P9ksTUAE++x9vkJaM49fv4nnzRSooZ0Da0Pps
	 qD9WPR2CtrcgPkR6MkhPzbaIpnGW1sb06Zgj5ZegPuP6NpmeDUmyCGBjPN6xgBfIfUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJkumxAJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC458606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC458606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJkumxAJ
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so1447156e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450353; cv=none;
        d=google.com; s=arc-20260327;
        b=aKaMGMRbqATaIBvk9qJ9xIgdo4umgBXuFydIWIfAfciuVltvGlx76fIaxYLjYX8/mN
         vBRAGeYJVXwz6kjcYz04tEqhd2Xz8kM+mkVO7TtJyrbJi01uUtetJYvP3WyAbjiC9u/C
         kffTNHH42Yr6Kn8gtULg4ZwKefk9Bc1MK1Vqnws0OBUyQEAwRqTe3bkNLS7vWxgG7SFn
         hZ8lTVihEPfPiMEKr2l555VYMcEx+6tg/dQq6wDxSczcYRazLpgrXCwwJD6/Bl1EhwcS
         8Xd9pm6XRmo/n3pMUvwYQiK7sYApwqtX+7H4oS9E6J59MTu0XUNxdV4wLNsVvFq2fyVv
         KnxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        fh=4RMb5DeFCN229+zHqLkb3Hf4UsXvSGenvXhQv0/NFY4=;
        b=QF/k0k4gjRTT5iylnPNinv/VMjAIRgWWJILS6yCHbXUhmQqOzfkrUTID/P83VzlrIc
         fS5dW46zd7S8cdGzvHIQuv4YlT6FgKDBJHgmcibow07430Ofcg4XluyV/70Im35/SWns
         /WkyTPediz04grufoUXtrBOL2KRACIV0zsBXbrSCQMhwzIP1mipS2hq0PxAzeWoQWijh
         BsDAoO9pneaNqz5dojS3skGA2CYE0BaNTiQ3eUN3B0TJJber6jPbyzhtR8xyZLM3Bonm
         JVVnaZq6b7pDotcqv37cYuajE6rFTNnuXGKsw5IY8Ah2mFq7CKHrmfVPPU+reM7Ajc3t
         2pRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450353; x=1798055153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=tJkumxAJjeK/tkqesirPo8Z8bmj0Spt5ZUhA1Lku4T/r2mMAkVwaR/1Z8RKLSAjQY0
         DI1Hbs1BMSMX41LZAeqr/MNs1MMJIEIf7alNIwnETDBuHi+IqD22HWf9nqghMxmPi0/B
         sm3QIf2lnUsr2K3Uot6wh41+pBIlUAmoMtbjOMTMwQcYBml6QDcLy8onjMtP4bgEcyhS
         CkaX2eAHDJLWs8k7PgmKCr8yqfQWddJANMHiszInwqdRLEnmsRKT+0OmgDn55BuwPHcM
         3FOCslp4sZXm8QFYEPOB13myxyV297LIOltGobPz4+SHkJTuRPkPEHtMozMF4RAKSV57
         /FTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450353; x=1798055153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=K/44MvSfXhzXRwxQ7ThGYX3AelqwKFWi+uVrB2ZXoXBYED5Gzr8DIXt36AQnz6T1RY
         wXkADlmHsYvb0MbyAj1fJZtNPTusrGxoRzmH/0nA6qNSSE7RONaPNYpA7pfymXnEAmvx
         P/Y3OtToj0FfWt4Ekm/vpLxUw+Exb2O5eAQpOwRrq5tyZJk4k6Fngdcxl2gBNjxwaz62
         280XfP6ZxbCOugN7Jua697E/K28QIP9tVbTLOCzlrLP8ZCcanzJ0Dqqv/ePJkMZi2KEu
         PncvpxVkYgoYmmy7nU4i9OQks5E9jmiugqGmDmEtyft4H5kY2veQJ4YrMKbSJ+aoDuVj
         dZew==
X-Forwarded-Encrypted: i=1; AL+hErHFFqlh4uo7yA7LtdQ8eTNY5Y6VBsHUuLjocTxCvp8KDYp3ItOA9S61RrszKhecJB46JtXhSaTNEvCUHKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBLUR5wCZZBSXporBy6XrDvkfst090/hsD4Uj34yP6XBrel4rR
	lM6Zw4d/VR3q/BKBucu8qRwHHfwwg85TZCmgj7jbY7R6ZVE/HI8gWMIlKlhy7o5NhsJ/BNGjxg/
	XnczlESE5oib4i35tZloG1D8/DU08KC0=
X-Gm-Gg: AZFdTZdJX22WtIfIf2ztbfMwDJ6ecnHdUv4d/DhbrYovYclZFxQPelgm+UdhZEjguzM
	p7xPbFsiYgmkTMoSxY76teXqxKEfUYOCNKy8q7d0kvPCZjE1YjQfcsfAE+GZlQCALHEqs4dmX+G
	dKlYNQkFyXX/kD6mSWX2zml1Rhipkl30umvEKqHhZfLK761H2hN7S8i+uf2cC271S0yWynLHpeu
	1G184BBPFnb+1Ip55e6GKoNxbh1kKXYlZbVpzkLKTA0zVf6N54hGAaLGCuET03Uz97BIOIY+pgE
	x5j4hmQHpBidrVPr72pIDtD48hACmrIkT+3s1KqzBjtGRncRKSFAxRalS48+uE4UZHNczz1dMhN
	65oIFlId29UvmiljSdtIXQ1vcVaPfTvqPq2wI9w6QwjHTCp8eN0v+hLSvnmN02o9byfpTw6393Y
	RaVVwt4kEuPw+t4G/HoVo7krRDsBq5YC054RH3hEVy62JLOYpYPcYfefZ2dR96IXZ4xza52UpBC
	RlVAtlsRPF664CfAPjVrqGNLsUktCqlFqhV7KtaafDHa3Y61dTA
X-Received: by 2002:a05:6122:488d:b0:5f0:42af:3378 with SMTP id
 71dfb90a1353d-5f1adcd2059mr1822718e0c.18.1797450352656; Wed, 16 Dec 2026
 11:45:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com> <ayLot2aaYbwy5kYF@SMW015318>
In-Reply-To: <ayLot2aaYbwy5kYF@SMW015318>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 12:45:41 -0700
X-Gm-Features: Aa3M54rT84e6sWL896tyPsMEiryobyzRTUOglm3o--DeP1ZngafJdXdAe4u5AtY
Message-ID: <CADvTj4qx1jdrUbRXdgyqAEbqbWTagT9vQ7WEL9=g27XxhCsRFg@mail.gmail.com>
Subject: Re: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, Maxime Ripard <mripard@kernel.org>, 
	Jens Kuske <jenskuske@gmail.com>, Jean-Francois Moine <moinejf@free.fr>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Hongling Zeng <zenghongling@kylinos.cn>, 
	Chengfeng Ye <cyeaa@connect.ust.hk>, 
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:38=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wr=
ote:
>
> On Tue, Dec 15, 2026 at 05:03:15PM -0700, James Hilliard wrote:
> > Polling a long scatterlist can delay interrupt handling and starts
> > on unrelated physical channels while the driver retries the register
> > snapshot or walks the link chain under the controller lock.
> >
> > Assignment, completion and termination already take both the device
> > and virtual channel locks. Take the virtual channel lock when pausing
> > as well, in the same order as resume. Holding that lock alone then
> > keeps the physical channel and descriptor stable throughout a status
> > query and serializes the query with pause and resume.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/sun6i-dma.c | 13 +++++++------
> >  1 file changed, 7 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> > index 0f71bba0cc4a..bac82b2bc527 100644
> > --- a/drivers/dma/sun6i-dma.c
> > +++ b/drivers/dma/sun6i-dma.c
> > @@ -219,7 +219,9 @@ struct sun6i_dma_dev {
> >       struct clk              *clk_mbus;
> >       int                     irq;
> >       /*
> > -      * Physical channels, pending list and registers; nests outside v=
c.lock.
> > +      * Physical channel assignment, pending list and shared registers=
.
> > +      * Nest outside vc.lock when changing ownership or pause state so
> > +      * tx_status can sample its own channel under vc.lock alone.
> >        * virt-dma also takes vc.lock independently for its lists and co=
okies.
> >        */
> >       spinlock_t              lock;
> > @@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc=
);
> >
> >       spin_lock_irqsave(&sdev->lock, flags);
> > +     spin_lock(&vchan->vc.lock);
> >       vchan->paused =3D true;
> >       pchan =3D vchan->phy;
> >       if (pchan) {
> > @@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       } else {
> >               list_del_init(&vchan->node);
> >       }
> > +     spin_unlock(&vchan->vc.lock);
> >       spin_unlock_irqrestore(&sdev->lock, flags);
> >
> >       return 0;
> > @@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(stru=
ct dma_chan *chan,
> >                                          dma_cookie_t cookie,
> >                                          struct dma_tx_state *state)
> >  {
> > -     struct sun6i_dma_dev *sdev =3D to_sun6i_dma_dev(chan->device);
> >       struct sun6i_vchan *vchan =3D to_sun6i_vchan(chan);
> >       struct sun6i_pchan *pchan;
> >       enum dma_status ret;
> >       unsigned long flags;
> >       size_t bytes;
> >
> > -     spin_lock_irqsave(&sdev->lock, flags);
>
> why it is safe to drop this lock?

sun6i_dma_tx_status() takes vchan->vc.lock before reading vchan->phy
and holds it until it finishes calculating the residue. Before it can
reassign that physical channel, sun6i_dma_service_pchan() has to take
the current owner's vc.lock to clear vchan->phy.

Starting a transfer, completing it in the IRQ handler and terminating
it all update pchan->desc under the same lock. The IRQ handler clears
pchan->desc before calling vchan_cookie_complete().

The one exception was sun6i_dma_pause(), which set vchan->paused under
sdev->lock alone. That's why this patch takes vc.lock there too, in the
same order as resume.

The cookies and descriptor lists are already protected by vc.lock, and
the only registers the query reads are per-channel. It doesn't need
sdev->lock to walk the descriptor chain.

>
> Frank
>
> > -     spin_lock(&vchan->vc.lock);
> > +     spin_lock_irqsave(&vchan->vc.lock, flags);
> >       ret =3D dma_cookie_status(chan, cookie, state);
> >       if (ret =3D=3D DMA_IN_PROGRESS && vchan->paused)
> >               ret =3D DMA_PAUSED;
> > @@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct=
 dma_chan *chan,
> >
> >       dma_set_residue(state, bytes);
> >  out:
> > -     spin_unlock(&vchan->vc.lock);
> > -     spin_unlock_irqrestore(&sdev->lock, flags);
> > +     spin_unlock_irqrestore(&vchan->vc.lock, flags);
> >
> >       return ret;
> >  }
> >
> > --
> > 2.53.0
> >
