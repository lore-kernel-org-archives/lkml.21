Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628227;
	b=VbIVpenITU4xPSwwVs99m/Dt2qwisQDa3Mh0pU28+ButCilrcr90SN1rKKHkN4W6wjP7
	 RG4/CRK2dYbx0vTcn2n+5zXO0o/A4WAQYrBuKLNhN0rQcfMDWGIqwKVS3+P0CstP8M9e7
	 +XR1ck992frNOdomeP0oXdbQat10Fq5mGPU4ykO/0SKV5rEMzmIKRKugQf/gYgHXaNWsA
	 nsdhar06X4GMU5kIevFBNe0dmo9vR0ebXxJgX+tgQfroaRpjZZniZZCBOXGBjEci38fZq
	 PsmFml8BLaqigsnU8+xw6siMg23cuU/MNyeCwmHyqKjGg6a9fiv4ehNz0Xj4P7+ArPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
	b=u5Kb2Jk1mrkJSTV/5D5GWaFQe27kXZcUT/ojV4W7X1CDyvk04q/m8/zSWV/ePj54mm0s
	 03rj9C6lG0j54FB5OhGkNJHE5S6B0Nl/TgcdS8fu19i2eu215hMYMJYwliaz7Nb8QfnlE
	 hi4ytvRb7OYofLbgf6vTVsm+i7p2LLmgY3gbjVLIoH2G7Iqx4e7y2kAH7yig1aivIDqXw
	 +IZ/bXo8dwaziwPSoMFKlV5FBSgITjUSPFBuDcVASsCxxYqK142QmffjKDchaYrrL0zus
	 dmivvPFgqjuIecCUkqXgucjwbPuzpXso6LFF4gW2qmfckO2xReLNYNqdI0C+CZ2YNcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnx6Xoj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A919606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A919606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnx6Xoj
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b92735a6a5so56492257b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:57:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798628226; cv=none;
        d=google.com; s=arc-20260327;
        b=MVUN+Hbilc9c9/EZRZqDWuTEvuEWlndSfiQfURKqCqg6ZsESNAzF7nnaFNAYMXvoxZ
         KchH1Vo3XW4ZBtKbCnLA/D059z9GxJ6jKEoFmw6KkVPV1l9D73DtG4ed1O13CxjMspfp
         Jf0nD29keRrJnr65QcttlUARZkqyLIBdNIpOKfSi/YROfMP5Qow71kwAcgYNe7bBEzz3
         N+2tsv8xhyDOYpZOt5TtUzcQi0J1N48ZGFDAGuAG1elnecxhBAaGQg5vwvq3NN67AvIv
         gap4ZqIYUtfmcBw8ZHYQUxO+uu6suvjXEFrYCjdhIQUVDviHVxsyLxIMEX/4Pt+byOtJ
         M+fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
        fh=jk9n4DuaBv0FlSoqiEYb0mb0Efqodu53XBrwSolcobo=;
        b=L5OHOK8RPFy7Q7/b8FibpbmAHoQFLJ3jolFJbiLJg+sH/jgO3Ar7t12RL6FYkOL0Fc
         Y8notbaZJJhLsdwSztSugwA8VQV3xMLsbKHRjEc4AOPoR47bKqrcdAZZ/7vCtgQ3axQG
         axnsqmon+SXWm4gndYu8nNwL4alJF9gwgs0F3htlteqVTJC3EhL9bTSwNg2iBmpFotwH
         RkvgsTzekM+EoGaXIwPP0XJHrCdW09z/UmJH8soMYdyMv/ldUFBAjc/AnR5myOVk85d+
         FJA2bbXRfiD403IStSWtsK0g+uoIdYje4GNjB/a4B5sPZMZF/7Q9IRMYgwWrUJ0W2Ua4
         Dn1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628226; x=1799233026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
        b=uJnx6Xoj8KZzhWxv7iZtxa0LqbN/4bzTZu6ZnPpqcVIuBfD0ZT0VwR+5ta+C1xzojK
         g3Bw0ZavB4mQ5kib05VnVUGxFL4oe5iUX8cdIAGgy29IARnpHUDjD7ZNrkFZ6pl+hs/0
         9QN7CrNzcXNe+ef7nd4JLeeCHwFLV/L0OaFGmZ6AlygJLeqXQEzhK7GlFYjEV8Vm3BmW
         TT1nnRDQYtdl7SSJCA7UfT32jqEg+crmZgAbXlx482w4tzKEse6hViDTb04+ahOvxk4d
         +kY/aKtETZOCeEUUYPLrGrlwJkYHQ8xZjlNjDQMY/8ovjAKqMA5ANi0tlNeK867G8NI+
         48bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628226; x=1799233026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
        b=kOcmbLM80diqbQYaPgWMIyx6fg2RKC58MCyqsXX06foewfuEEGHo3CJ8H2z89bPR+g
         kmweOxzUYuBT8qikYvarX+8cpiqkyH03WBNPgqyrYZrhklkR3jfVnS6jEoeLgrypo5hx
         La4KMhb24q6MMSKI4r2O3RXwQdfyFQhmHV/53yLKHYrienQAu+lo+EwgQy5dC4R0cmos
         YX+ajBdJmS9Dpu1Kpnb/y4epc+zpsJ4IDYcrqF5AjQF8TR27zR0GyQMmb5CA74wbzEos
         CYj+7i0SdxP7y2rwev7yN5yFaQP3VWccYOb2pN9h8IWVwz7Xw9zBNwyw/eIhHoQtAYMf
         roag==
X-Forwarded-Encrypted: i=1; AL+hErHUxZpJ9mn/Pnw4g+5jmAtdH7hx6HuP4cYekv3v1P2MjGeqDUY7h6f3IE0QIiz0xldkq4ZLY/HUmR5PTz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj8qtHpygpMd78BZPpSS/5nQzelFgwRNlO+nuRZJiTh358ldk1
	lKO97aBuicZM/GF6Rg0ErwOjEicGITaZlhYLMYlMmLqGFbXaZ55enZQOjejHruUXGnphxZEyZQT
	JEf9fxV2BLGVudgxc+ttg9rmYGoXpKmYwl0Jq
X-Gm-Gg: AZFdTZeodWpxHGhqjAV/rOM4GHFTJdI2dwmsUGuv4Qr/NhnQj0wxio7CVEJ6b4/8hkW
	VI8TrA8ZTTBsuPPE9+up3viS+E0eBhu09j0baX0H5CdRC/Jxmr1YIrUs7ciTKykHZjUl4SfjCdm
	ApVcTKDrFLvV68vtDU3lTOt4pA7tw+65R+vu1gouwlbA1RRLrI+c1uf6dQjbwaLBE5YuKrrogO1
	RkJUAFqESc//Shj42qeLF58735U8qDPGcjHrkbps2kBSe0Y/Tc9HqaTV00VbBYor6emMGL79S8F
	jyfB8fN6CGNPHzFz3AkGE0lXRgLiP3N/p3Z3NMuaX+bLqF2Hhfxe2e5/k9eDQppOtAEbwBhd2iC
	aWZ/hKJFl6rMvM7NsJePhHYxs3GkhxLuD6sd7pTno4F2260Zm7eEfQYIl7aE=
X-Received: by 2002:a05:690c:f13:b0:8b9:3aae:c38 with SMTP id
 00721157ae682-8b93aae142amr55038927b3.16.1798628226150; Wed, 30 Dec 2026
 02:57:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-2-shubhrajyoti.datta@amd.com> <20261230004507.GCazRUE8lrsYnTXgcN@fat_crate.local>
In-Reply-To: <20261230004507.GCazRUE8lrsYnTXgcN@fat_crate.local>
From: Shubhrajyoti Datta <shubhrajyoti.datta@gmail.com>
Date: Wed, 30 Dec 2026 16:26:55 +0530
X-Gm-Features: Aa3M54qxxBQjCBZK1FSv1IHfe4rzMyBVcp7LNqPDoQ_Wm7J7AM8PwbGEu-eCiMo
Message-ID: <CAKfKVtE6_VX7hDbK5AtYz-pySBzgFwCVv23QXW85bAxSWtc9aw@mail.gmail.com>
Subject: Re: [PATCH v7 1/6] EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
To: Borislav Petkov <bp@alien8.de>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, linux-edac@vger.kernel.org, git@amd.com, 
	haydenrinn@microsoft.com, ptsm@linux.microsoft.com, srivatsa@csail.mit.edu, 
	michal.simek@amd.com, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
	Tony Luck <tony.luck@intel.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 6:15=E2=80=AFAM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Tue, Dec 29, 2026 at 01:12:42PM +0530, Shubhrajyoti Datta wrote:
> > The number of enabled DDR controllers varies per platform, and the driv=
er
> > registers EDAC instances only for those that are present. Teardown assu=
mes
> > all of them were registered, so unbinding the driver on a platform with
> > fewer controllers dereferences a NULL pointer.
> > Detect the number of enabled controllers during probe and use that coun=
t
> > consistently for registration, teardown and error reporting.
> > Enabled controllers are contiguous, and probe fails with -ENODEV when t=
he
> > platform reports none.
> > Also remove a comment about finding and registering the first enabled
> > device as it does not describe the current code.
> >
> > Fixes the below crash
> >
> > Call trace:
> >   mc_remove+0x34/0xa0
> >   platform_remove+0x28/0x68
> >   device_remove+0x48/0x7c
> >   device_release_driver_internal+0x1c8/0x220
> >   device_driver_detach+0x18/0x3c
> >   unbind_store+0xb0/0xbc
> >   drv_attr_store+0x24/0x38
> >   sysfs_kf_write+0x44/0x54
> >   kernfs_fop_write_iter+0x11c/0x1e4
> >   vfs_write+0x188/0x2c4
> >   ksys_write+0x68/0x104
> >   __arm64_sys_write+0x18/0x24
> >   invoke_syscall.constprop.0+0x4c/0x114
> >   el0_svc_common.constprop.0+0x38/0xd8
> >   do_el0_svc+0x1c/0x28
> >   el0_svc+0x24/0x60
> >   el0t_64_sync_handler+0x120/0x12c
> >   el0t_64_sync+0x174/0x178
>
> No need for that splat - it is clear what happens.
>
> > Cc: stable@vger.kernel.org
> > Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR con=
troller")
> > Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> > Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> > ---
> >
> > (no changes since v6)
> >
> > Changes in v6:
> > Add reviewed by tag
> > Reordered from 3/7
> >
> > Changes in v5:
> > Exit the loop at the first occurrence of the disabled controller
> > Rename the variable dt to dtype
> >
> > Changes in v4:
> > Remove a comment as we are not registering only one controller
> > Update the commit message
> > Reorder to 2/7 from 6/7 as it is a standalone fix.
> >
> > Changes in v3:
> > Update the commit message
> > update the numctrl check
> > implement get_dtype
> >
> > Changes in v2:
> > Adding the device tree parameter was suggested in the review in v1
> > https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.co=
m/
> >
> >  drivers/edac/versalnet_edac.c | 70 +++++++++++++++++++++++------------
> >  1 file changed, 47 insertions(+), 23 deletions(-)
> >
> > diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_eda=
c.c
> > index f9bcb3f978ec..9b1e1b38c032 100644
> > --- a/drivers/edac/versalnet_edac.c
> > +++ b/drivers/edac/versalnet_edac.c
> > @@ -138,6 +138,7 @@ struct ecc_status {
> >   * struct mc_priv - DDR memory controller private instance data.
> >   * @message:         Buffer for framing the event specific info.
> >   * @stat:            ECC status information.
> > + * @num_ctrl:                Number of DDR memory controllers.
> >   * @error_id:                The error id.
> >   * @error_level:     The error level.
> >   * @dwidth:          Width of data bus excluding ECC bits.
> > @@ -151,6 +152,7 @@ struct ecc_status {
> >  struct mc_priv {
> >       char message[256];
> >       struct ecc_status stat;
> > +     u32 num_ctrl;
>
> You're adding that here but...
>
> >       u32 error_id;
> >       u32 error_level;
> >       u32 dwidth;
>
> ... there's:
>
>         struct mem_ctl_info *mci[NUM_CONTROLLERS];
>
> NUM_CONTROLLERS needs to go. You can't just iterate up to priv->num_ctrl
> sometimes and sometimes up to NUM_CONTROLLERS.
>
> Especially the loop in setup_mcdi() which looks forgotten and probably is
> another bug.
later in the series
https://lore.kernel.org/all/20261229074327.1526185-4-shubhrajyoti.datta@amd=
.com/

that loop is removed from setup_mcdi and moved to probe
>
> If anything, this macro should be called MAX_NUM_MCS and should be used
> exactly once in the probe function.
>
> > @@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, str=
uct ecc_status *stat,
> >       phys_addr_t pfn;
> >       int err;
> >
> > -     if (WARN_ON_ONCE(ctl_num >=3D NUM_CONTROLLERS))
> > +     if (WARN_ON_ONCE(ctl_num >=3D priv->num_ctrl))
> >               return;
> >
> >       mci =3D priv->mci[ctl_num];
> > @@ -646,7 +648,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, voi=
d *data,
> >               p =3D &mc_priv->stat;
> >               memset(p, 0, sizeof(struct ecc_status));
> >               p->error_type =3D MC5_ERR_TYPE_CE;
> > -             for (i =3D 0 ; i < NUM_CONTROLLERS; i++) {
> > +             for (i =3D 0 ; i < mc_priv->num_ctrl; i++) {
> >                       if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONT=
ROLLER], mc_priv)) {
> >                               adec_data =3D mc_priv->adec + ADEC_NUM * =
i;
> >                               handle_error(mc_priv, &mc_priv->stat, i, =
adec_data);
> > @@ -657,7 +659,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, voi=
d *data,
> >               p =3D &mc_priv->stat;
> >               memset(p, 0, sizeof(struct ecc_status));
> >               p->error_type =3D MC5_ERR_TYPE_UE;
> > -             for (i =3D 0 ; i < NUM_CONTROLLERS; i++) {
> > +             for (i =3D 0 ; i < mc_priv->num_ctrl; i++) {
> >                       if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONT=
ROLLER], mc_priv)) {
> >                               adec_data =3D mc_priv->adec + ADEC_NUM * =
i;
> >                               handle_error(mc_priv, &mc_priv->stat, i, =
adec_data);
> > @@ -775,38 +777,46 @@ static void remove_one_mc(struct mc_priv *priv, i=
nt i)
> >       device_unregister(dev);
> >  }
> >
> > -static int init_one_mc(struct mc_priv *priv, struct platform_device *p=
dev, int i)
> > +static enum dev_type get_dtype(struct mc_priv *priv, int i)
> >  {
> > -     u32 num_chans, rank, dwidth, config;
> > -     struct edac_mc_layer layers[2];
> > -     struct mem_ctl_info *mci;
> > -     struct device *dev;
> > -     enum dev_type dt;
> > -     int rc;
> > +     enum dev_type dtype;
> > +     u32 dwidth, config;
> >
> >       config =3D priv->adec[CONF + i * ADEC_NUM];
> > -     num_chans =3D FIELD_GET(MC5_NUM_CHANS_MASK, config);
> > -     rank =3D 1 << FIELD_GET(MC5_RANK_MASK, config);
> >       dwidth =3D FIELD_GET(MC5_BUS_WIDTH_MASK, config);
> >
> >       switch (dwidth) {
> >       case XDDR5_BUS_WIDTH_16:
> > -             dt =3D DEV_X16;
> > +             dtype =3D DEV_X16;
> >               break;
> >       case XDDR5_BUS_WIDTH_32:
> > -             dt =3D DEV_X32;
> > +             dtype =3D DEV_X32;
> >               break;
> >       case XDDR5_BUS_WIDTH_64:
> > -             dt =3D DEV_X64;
> > +             dtype =3D DEV_X64;
> >               break;
> >       default:
> > -             dt =3D DEV_UNKNOWN;
> > +             dtype =3D DEV_UNKNOWN;
> >       }
> >
> > -     if (dt =3D=3D DEV_UNKNOWN)
> > -             return 0;
> > +     return dtype;
> > +}
>
> The changes to get_dtype() need to be in a separate, pre-patch.

Will make it a seperate patch.

>
> Also, you can save the dtype into mc_priv so that you don't have to call =
that
> function every time but call it only once, on probe.
>
> Thx.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
