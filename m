Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605505;
	b=Eaoatz8I2h8Zq7Sl/HR8AG6M+zEYNmERSNlM8UVowcbjOhvaeSQ3R3m9YaZ5FVvzR5eM
	 jrKihmtcWZQaFgBZxNxIrJVwxpwsmi9Lnreh5D4z6AwUR5b1kzr6/Ue4K3b+moOzTuMVi
	 XiWeaiIsPiPuIixTbECzl3mMritKeWY+pzwLf7tAJDOGfkY5YLmmdlyXeMIBU1PZKsCTi
	 csne1oOMN10yDkfchtDZHGHixX1hFwuqrlRHgsHuIUzDmaeyv+o8EyEi+sCfwptwUysSx
	 S/4SGF1ug5mSQE5Nx09fzLbpNn2DJXDmvAT6D2APYyt+1GsC7V8kDTzV493/Qg5oylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ctcUJmOgpAzNrRbviqxhH2CcC76bQfQvmc+fDjLPQgQ=;
	b=fRm02nFurd5qyyGHc/2c2aCon932O8E5xvK8nkiR90AEdMXh8UtL8omc96GtJzCutlCR
	 feAb/EKrtEz0m31bkz8acb3+6dn29eKKu9iyTNtlYa9RCCm8dQhL0hrXaYX3b4AZqMwku
	 hRxtqZ3tqFn6pLrg5ydd6fGj+HdoZ4LwJfK49d32v6DOAqtEwsEZefBO3nVNckgmRVe+O
	 EIeXd7C6O5yoGp9Z6MzgGdaakg3Onr/lXim47tD7CA/60IAlPPJrHDeQZg00hd8guzMGV
	 WLhrSh6QUYlXvP82efK1UwWe/ZvofgfBV+gDneuajWBbp/DKfo+60uXCOvPdJ/6H2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqUIZqxt;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F87606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqUIZqxt
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so1725321b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605504; x=1797210304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ctcUJmOgpAzNrRbviqxhH2CcC76bQfQvmc+fDjLPQgQ=;
        b=mqUIZqxtDLCP3maOBwuh3GZyc0NfEIRd5avm+9+C/iZ/2QRSbSP+2OaJf8a/C/8Ya4
         vZGHMVVix+/VPhwkFtiDqKwRFLVc6+GuNzwVbrtHVEbkDFbFzFyKAWTX0ktBMkznXhki
         9hAAxaBjUJ7SXwU1MuWRlwBeUmaXCDgePMuGaQArDsrJgaMuS46AbEmN9pnNMD5OzDvd
         ZR2MTOjiStS7BH+5JB+6SMDButXtY1flYL0NvdQDXsFAYTGaOwJ5tmjK5IXcDFA2TCoo
         WEsaL5RIMgddsJ98l1DMIc9gDfsPvqj+j5SSLgVSGk9fBSJYzWbQxBqV9Sylx/cs+qMa
         wk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605504; x=1797210304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctcUJmOgpAzNrRbviqxhH2CcC76bQfQvmc+fDjLPQgQ=;
        b=oiNGXiktUxS1wPV36lFz5z38am6sImRNoh//YiGcowo6zpKw/1M/fICuHpVvFd0nvE
         0dlqFiC99WWiZw8eIazK/NARxWuaVwfydVi39DzfWQVXBhb2/qG3Dza1NHKNffJjHfcl
         QXcYrDuBLabiHGAZbtzc5C+FQ4dox/HdDP2AagYpJAdb/Snaqw8lunEkvTV72ixQnnzU
         ZN9DQw1Z2L2DS51otjirjIDixLQFu3navwtO8QRbhA3A7miG6BcaZ1MY2azV7vhDtZIj
         q4LzbT/MLGrHzoeGwLZ2TkDJrK7sQDQQbIygsQ8DRAtqdA+lM6fSkj5iLUawRINUdIvB
         yGWg==
X-Forwarded-Encrypted: i=1; AL+hErF/nkb4u98R6TTdHTT8DIVwQMQ0Tq/Gu2z6VOQkdZu9mGYs1HoFg2LSHERJcLgaTsp/sVXOZaMwLvPojc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z92i/qPwKYBK2u7mUAgcpPnS1qsjvN7TCClSmt7byz30jouKzie
	eTHp8ox763+qjlIO9YDztkC85BiY91TuxOZJiETjqWJe4tGk+vlAX4ko
X-Gm-Gg: AZFdTZfnUCPozLf51oBogeE5o9LgMsNb8cU/YAvhb599BvUDGvUTmfVwTD1etIWR5lq
	PLCBnQeVVOzktj5+xJfGXBN/kJEA+caFqMCf8bnS5csbdZB00wEv6yN6msmMy5DmoKhAD3jWBSp
	Bed2ZwcumGDHif/It3o4tovtN3TgnvO+PQKU07YddQyli3nwLvf3KSsEVmwOAe/tsIgzqn8/Grk
	kQBTNLJoaO7PCaEnPU1Mp9Xnz8t3Y4cU57UO9Drjf6Ny9V0pUr+knK8Skuveg4w+/v7WNRkeuyg
	LNw2gE1ycoS9x8dKqdMjPpreXvtW76rC/3zWxh6GO4YQapwwfpVE9M/Jnp3BmpO/b79aQvdFFik
	X0Hj96SDeMZBFslXYG9mC7a0oJ0b1Hdo/XAT1WAHPtab1wxyiKfQlme+KyityqIq49HWfoFiU7H
	qWck3ADy60O6gYWJAkKpbjg7TIeY9NrO3rfuVojqKCsGhD2Jqydvs/zKYYNpecLsbfyt/PXJxVa
	ifuYUvcEN8Ql3C1Hn+81qx8Dx2DgAB4A/ldVgV+RPNalD4aq54WIlr4Muaz6ZmiVoM425meZZ8i
	cSLq0yRpkNBbN1xbjlrChR7AaA==
X-Received: by 2002:a05:6a00:2907:b0:8b6:5a07:7761 with SMTP id d2e1a72fcca58-8dccdb96733mr8164158b3a.38.1796605504375;
        Sun, 06 Dec 2026 17:05:04 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1a929f8cdsm678416b3a.14.2026.12.06.17.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:05:04 -0800 (PST)
Date: Mon, 7 Dec 2026 09:04:53 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Minas Harutyunyan <hminas@synopsys.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Felipe Balbi <balbi@ti.com>, Paul Zimmerman <paulz@synopsys.com>, 
	Dinh Nguyen <dinguyen@opensource.altera.com>, "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v2 1/3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Message-ID: <axYFtYRjhCMj-9gi@inochi.infowork>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-2-inochiama@gmail.com>
 <axMRKl7Cmflc4dmh@vbox>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axMRKl7Cmflc4dmh@vbox>

On Fri, Dec 04, 2026 at 07:17:30PM +0000, Thinh Nguyen wrote:
> On Wed, Nov 11, 2026, Inochi Amaoto wrote:
> > The connector ID work initializes the peripheral controller and calls
> > dwc2_hsotg_core_connect() even when no gadget driver has requested a
> > connection. After a host-to-device role change, this clears SFTDISCON
> > and lets the host enumerate an unconfigured gadget.
> > 
> > Check enabled in the connection helper. So the device will keep
> > disconnect until the controller is ready
> > 
> > Fixes: 510ffaa48eac ("usb: dwc2: Initialize the USB core for peripheral mode")
> 
> Can we Cc stable?
> 
> > Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> > ---
> >  drivers/usb/dwc2/gadget.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> > index 6c8a9f05fff0..5c8e85493289 100644
> > --- a/drivers/usb/dwc2/gadget.c
> > +++ b/drivers/usb/dwc2/gadget.c
> > @@ -3664,7 +3664,8 @@ void dwc2_hsotg_core_disconnect(struct dwc2_hsotg *hsotg)
> >  void dwc2_hsotg_core_connect(struct dwc2_hsotg *hsotg)
> >  {
> >  	/* remove the soft-disconnect and let's go */
> > -	if (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD))
> > +	if (hsotg->enabled &&
> > +	    (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD)))
> >  		dwc2_clear_bit(hsotg, DCTL, DCTL_SFTDISCON);
> >  }
> >  
> > -- 
> > 2.56.0
> > 
> > 
> 
> Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> 
> Thanks,
> Thinh

Hi Thinh,

Thanks for your tag. Since I think this patch 1 is good to go, can I
send this separately with Cc stable? Others I guess it needs a hard
time to fix.

Regards,
Inochi
