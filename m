Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264365;
	b=Tqdf6rVOyzwnKIOGBfOUFZ7g9Wv2dOUURj28e0JvfYI5E0XwB3xUWlOR1T9H5DuRlmgp
	 Nzqsc5JvWmg5Mf/+cOhqYYLylp1fbI7gsEr1hWbyUYgeVXhE72+wGTtQAGN6+f+uZ53BN
	 nMFR04NxKtTQvTwKY2/Wya2FCkklQ2O+hw+TjX19NCElQv0ulEqLUwji7CTHo5Bp2oI+u
	 f9bbydHbksY8zSb6qzHZ2DM1bz7lrsUlhKuBvN9Rd9wX52Kqr4m5jDDcMgIwjtCyTPa1R
	 rzU3PXq5+zv8HcRlYCDFneVS//zT0PjvrCzawV/wf9mV8ZKqi2JxJVOiQ+/NdV55vSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
	b=YLN1x3wD+n4C1pD0nOAnjxdFEy7p8kBsFh7Rnk6AP53aZaDiu+oHckWIBxzTijvkskhK
	 eo32d0XTR/0PypZjc/GAt4V2/cwaLOzMNVDfta0/TObSC9AbSBSiJzpY2TCOYWVH0idVB
	 8MKEVDxurRu+YW974GdB5QY/vbRYcxHbAJaIjfjhYsdqV5/3w14bccA1U4PKC1qy0NBkq
	 hsW6ouZcT2aWGK3GJzPr7pz+VsSQs4K982dBn9/Fjqb5xQg1xZexHFHzLJcXkp7PVNqWY
	 gfXhXNPZ6iHe5NGSwOWcMWMyfiJ1PZR4afzJMhTOxzed6QICtUjyqXbMMYXOOraDwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoI4stYg;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75DE606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoI4stYg
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cded3aee68bso100811a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797264364; x=1797869164; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=KoI4stYgS1/qjgX56owZ5ph74tD13jjRA67MWKbNNjhzGIazqJOVm7s3fB5h3DR065
         BfPNrdAJdpD5oeGPBbX7uSIpaQKR4d68u0rSRC+6x+ScrEVarSsQcrA6TkcIpTgSL6xa
         cfDVpswjwrw+0LN8OhmOslRdE6RYOIwCiWULgJlBV99J1S8lmIHHOQNCX+auePCL2Tuv
         onTFBXOZuC3XIk7IkfuIIvcst6pf9UBQPcRxy66L0pPAp+QkH7Ti2HNhHY9EYuz4qPzE
         lvqhk27ZKCQ5yFIaVM6pYLfhBFfo8mzqOuCrLJoMplxnUcyHWGqisufaT7QXOiHJhEHZ
         VOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264364; x=1797869164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=tv9D8LIs5fNtFFz9gKT1IO83qXMNQuJjmARMHSK8rhVsvSK43i/wyDSUKk9VZTC6ep
         uOM7YVD6cBpEFhGlrANw3fW1Jfl5sdNHNp0iyziuYWw/YB+pQsbp/qLMBQomEstEXAbQ
         buCELcfG1LxAyA3JoU2M1dwXExpilhcXVJ3wIdFkJ31FZVhWV2nNQEDomLP8IQF0iZEd
         nB5RSEsRtlMJ40GuQqm7FYaVPDrWsCZNpIvZHnZPm0EEmJFoeNXExnFmNRyXJpIr/PlV
         PKcpfBYDpnAsCZjFYWDtZbpLObsAmBrqZWJwo0xJ8i7ZQWkHE3RpgfSIij8Brfimpmdw
         7atg==
X-Forwarded-Encrypted: i=1; AL+hErGA4jc77efasg+tG9SZCAONPJb7kbkYbiJkvKhie6DClnN7xtyLIPOgts/7cOb5/+wpzcEljpiirA34blU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPpoxY/uOEWz+isDz0BAxzsd9l8pBowFdrB7dN28IgPwklWQCr
	Zt0aylegiQ244eNF3hTKRBTdjw2hok411DxUQJgiXxIJtOZtM6VyiHVadJ2tr3ftKMk=
X-Gm-Gg: AZFdTZcyPmDlVTY7bFC4uQ1Fie1xIkPY6H4gJGlyaHJ7Iauqb35L/NDmBKzoHHdxkc/
	0OYObmAhqbyMFlmnF2N7SG11Olw1iaDhYEGFZXkoz0U8RM79uxdNFxWeBstrOaG5W0Qt2hWJz3z
	N4ETkJibnVa7H/9xyrWwvJgi7W7meAkty3+JUMnOGRNjPwy+llX/P3a9hqAeaO5ct6jMScplDta
	5lT+J5cbFYBl7DZomoYDoKTsx/Cui061p8YeKlxQobThbhziQOr9Uu+aDn71ZJlm+aCHPGEllD0
	Lx0iGAQNd/9u68CaBdXNIME2REppOZxPnJRNQ7feO6kuV9ocnyYq8lnm3bfZs48950P3gYWMgdk
	A7kDX64aWYs56JcmyF8ujqTnXrmH9gpHTgwcbYBQ6aRUXEgMWzEoYh8xu5y+VU714Te0iuc9Ipj
	gpjdiHWPr+uhAC2YjWjHPHnXxyQCnIWwYBLbE17cpLFjSPRFiADbmGS4u3Z3HhFpOcPzWcC4Ocs
	BV5Nu6ShRB129nQY55ceos+uJbgW8qpk8vlHnQiuODOCCKEh5xGpw2fL42vREq8wqZGn/e6e5Z4
	ttQLttAh5/wL5g4lBBWgzzJhgmgy6pHu
X-Received: by 2002:a17:903:3b8b:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f4faf02ae7mr4433725ad.9.1797264364062;
        Mon, 14 Dec 2026 08:06:04 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2e7asm49295575ad.28.2026.12.14.08.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:06:03 -0800 (PST)
Date: Mon, 14 Dec 2026 10:06:01 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Bjorn Andersson <andersson@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	linux-remoteproc@vger.kernel.org, Lee Jones <lee@kernel.org>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, weinshec@holodeck2.de,
	stable@vger.kernel.org
Subject: Re: [PATCH] remoteproc: imx_rproc: revert channel freeing order in
 imx_rproc_free_mbox
Message-ID: <ayAT6R38EzWzJ0kk@p14s>
References: <20261110-imx-rproc-free-mbox-v1-1-3e33ff98570d@linux.dev>
 <avMgJNyGez2Eyr3a@nxa18884-linux-1.ap.freescale.net>
 <awPmc_4VFkcpW0C_@bombadil>
 <CANLsYkx=M_TXN10qAcQC0be065TYnzfOae6E8ss-9DTj9MzogA@mail.gmail.com>
 <awaAMLAk8HJz9T7W@bombadil>
 <ax-xZk8uih_LITbm@bombadil>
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
In-Reply-To: <ax-xZk8uih_LITbm@bombadil>

On Mon, Dec 14, 2026 at 10:07:56AM +0100, Richard Leitner wrote:
> Hi
> 
> Just a friendly reminder for this fix. Maybe we could still fit it in the 7.4
> release?
> 
> Or is there something still blocking this to get merged?

I missed your reply from November 25th and was still waiting on a V2.

I have applied your patch.

Thanks,
Mathieu

> 
> Thanks & regards;rl
> 
> On Wed, Nov 25, 2026 at 07:32:58AM +0100, Richard Leitner wrote:
> > On Mon, Nov 23, 2026 at 08:11:04AM -0600, Mathieu Poirier wrote:
> > > On Mon, 23 Nov 2026 at 01:09, Richard Leitner <richard.leitner@linux.dev> wrote:
> > > >
> > > > On Tue, Nov 10, 2026 at 09:46:12PM +0800, Peng Fan wrote:
> > > > > On Tue, Nov 10, 2026 at 01:29:08PM +0100, Richard Leitner wrote:
> > > > > >The imx_rproc driver is affected by a race condition in the shutdown
> > > > > >ordering in imx_rproc_free_mbox(). A received message might cause a
> > > > > >virtqueue_kick resulting in tx_ch access. When imx_rproc_free_mbox() is
> > > > > >triggered between the if (!priv->tx_ch) check and the mbox_send_message()
> > > > > >call in the imx_rproc_kick() function the mbox_send_message() then tries
> > > > > >to dereference a NULL pointer on the tx_ch (as seen in the call trace
> > > > > >below).
> > > > > >
> > > > > >Therefore fix this behaviour by first freeing the rx channel, so no new
> > > > > >messages are received and therefore no kicking on tx_ch can happen.
> > > > > >Afterwards release the tx channel.
> > > > > >
> > > > > >This problem was encountered on a fleet of i.MX8MP devices on about 1 in
> > > > > >500 system shutdowns, resulting in Oops below. This Oops was recorded
> > > > > >from a v7.3.0 kernel before the work-queue removal.
> > > > > >
> > > > > >    remoteproc remoteproc0: stopped remote processor imx8mp-cm7
> > > > > >    Unable to handle kernel NULL pointer dereference at virtual address 0000000000000008
> > > > > >    Internal error: Oops: 0000000096000004 [#1]  SMP
> > > > > >    CPU: 0 UID: 0 PID: 32710 Comm: kworker/0:1 Not tainted 7.3.0-XXX #1 PREEMPT
> > > > > >    Hardware name: XXX (DT)
> > > > > >    Workqueue: imx8mp-cm7 imx_rproc_vq_work [imx_rproc]
> > > > > >    pstate: 40000005 (nZcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> > > > > >    pc : mbox_send_message+0x8c/0x178
> > > > > >    lr : mbox_send_message+0x88/0x178
> > > > > >    sp : ffff8000897f3b70
> > > > > >    x29: ffff8000897f3b70 x28: ffff80007a07b248 x27: ffff0000d90e1a20
> > > > > >    x26: ffff80007a07b328 x25: ffff0000c1d31300 x24: ffff0000d90e1a40
> > > > > >    x23: 0000000000000001 x22: 0000000000000005 x21: ffff8000897f3ba4
> > > > > >    x20: 000000000000000b x19: ffff0000c1b24240 x18: 0000000000000000
> > > > > >    x17: ffff80006a453000 x16: ffff800081ac8000 x15: 0000000000000000
> > > > > >    x14: 0000000000000040 x13: 0000000000000228 x12: ffff0000c115a3e8
> > > > > >    x11: 0000000000000000 x10: 0000000000000001 x9 : ffff800080cd6570
> > > > > >    x8 : ffff8000897f3ba0 x7 : 0000000000000002 x6 : 0000000000000000
> > > > > >    x5 : 000000000000000c x4 : 0000000004400000 x3 : 0000000000000000
> > > > > >    x2 : 0000000000000000 x1 : ffff0000cb268000 x0 : 0000000000000000
> > > > > >    Call trace:
> > > > > >     mbox_send_message+0x8c/0x178 (P)
> > > > > >     imx_rproc_kick+0x50/0xc0 [imx_rproc]
> > > > > >     rproc_virtio_notify+0x3c/0xa0
> > > > > >     virtqueue_kick+0x4c/0x68
> > > > > >     rpmsg_recv_done+0x224/0x658 [virtio_rpmsg_bus]
> > > > > >     vring_interrupt+0xbc/0x158
> > > > > >     rproc_vq_interrupt+0x40/0xb0
> > > > > >     imx_rproc_notified_idr_cb+0x20/0x40 [imx_rproc]
> > > > > >     idr_for_each+0x74/0x100
> > > > > >     imx_rproc_vq_work+0x2c/0x40 [imx_rproc]
> > > > > >     process_one_work+0x194/0x520
> > > > > >     worker_thread+0x19c/0x320
> > > > > >     kthread+0x134/0x148
> > > > > >     ret_from_fork+0x10/0x20
> > > > > >    Code: 37f80574 aa1303e0 97ffff39 f9400a60 (39402001)
> > > > > >
> > > > > >Fixes: 99b142cf7191 ("remoteproc: imx_rproc: Request mbox channel later")
> > > > > >Cc: stable@vger.kernel.org
> > > > > >Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> > > > >
> > > > > LGTM:
> > > > >
> > > > > Reviewed-by: Peng Fan <peng.fan@nxp.com>
> > > > >
> > > > > BTW: would you plan to fix the other issue that sashiko reported
> > > > > regarding imx_rproc_xtr_mbox_init()?
> > > >
> > > > Thanks for the review and sorry for the late reply.
> > > >
> > > > Sure. Should this be a separate patch or added to a v2 of this series?
> > > >
> > > 
> > > Please send another revision with the fix.
> > 
> > As Peng pointed out, the sashiko finding is handled by a series from Lee.
> > 
> > See: https://lore.kernel.org/lkml/20261123172140.3547896-6-lee@kernel.org/
> > 
> > Therefore I will not send a v2 of this one. Please pick this patch (v1),
> > ideally as a fix for the next 7.4-rc. Thanks! :-)
> > 
> > regards;rl
> > 
> > > 
> > > > regards;rl
> > > >
> > > > >
> > > > > Regards
> > > > > Peng
