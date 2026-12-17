Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797530185;
	b=pEvO2FrTzqCn2FtRBrIRnYajqE9gfB5sbnStFgj8zYvUe59csn/COA/OOqUJDeZ+qPfI
	 JD/Nj4U5+eAoPUzmw9YDfgdnBLs4Mu1bWOvQ7rtXv62zVM6rcMvKJS3ih30WhoVTAhn3b
	 5p5z7lo1Jrt58CQN3Sq0aLNpL06LD19pAUPk6HfNdJ3eN82Y8gL5UQxgETUhqedYNuKGK
	 SKFmpQMPNkV3Z8/p3QyzBIXk7e4kgi/YfxkOG7AbbJ81iH2HbuhNMYoPgUPrLG8CJI1pw
	 BBLvaGD5uKQEwZyyEY/iDSR4Hp7j9eGDakWZ5lCQ5nZkgACiOfg+67S4Hy4nzg/TRSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
	b=wiOohIWsVbT4MGz/R9iZtchl/qOZIEtLAnhDABgK5Rbgg+g7p/trP9oNr/QCLPb8RqBw
	 kxzIOJAWm5YwTYolX0SrG3A3iyAYDGDAXrI/WWtAZqJuHgY8Fp6xx/60Bed9WlP3ItG04
	 gFsoP1mxLIURDhjmfIa6+/ZLcyBcG/IqKo++ig0maG3nHwYjfGvjevIFzvskrSg1PNU7V
	 S8aEgqWKwyzsRY7RPZ2xpnyZKKcMi/0jSJHfwepatHMLAwvrK7YOJs1Bl7O+dNTF1EC+L
	 OidrXXlL3Dx1UKDNS/DsB6dZjH+3yIU83DDSpe6YcW2JQtQpwRt2IZbZg2GafYHAOYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwWzddDX;
	arc=fail smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C800606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C800606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwWzddDX
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so611804f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530184; cv=none;
        d=google.com; s=arc-20260327;
        b=D+S09GThnIRoy9C+aV8NdTB+nu1KBjzKVEfM55uv4VqsnsovgoBTaVhfTwouqWlMBr
         SRz/NsOeBTF7FTQY+8556ChVAfm2mQ2joF6mTCW256OtbolNGC1FfjzFZYnt4UUmCkXh
         Dfhr3YpbxOg0C5qq7Xc4/w5/eIOpB15QctMzYtWekT2ko+e8YYgTazZ0Tk6lrNg7+Zk4
         +iewUJMEkGUU03YBNBziJT2UhagNpF315fzDdLlGWNf6DTWKO7QI9YcYe1GrgDW93Ax7
         tnR9NyaVB4QoXQ4CTG65bUSxGZwBaVK9W4Rl/6MxkG42FpBRqIwMH0ysRZBhwTa6tMiG
         4n/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        fh=9M8oOakApiLIg6NDxgDDFPsL1HY/sDf3cyKyTzeQrH4=;
        b=joTT0dddYGZpS2cNUgKu8Ru1ABJN6+QktnXQF8RVhGfi0TSxyRkqtwHocDlXwO6ae5
         T5dI9225xNFhFQ1H9RgjBhigL8q+lCoJa7TrQtJQH7MIdD/sRy0vVZ5zA84OWB8rvDlx
         mTIWIz5U+ZzFtkWKUlQKgFu6YUI5ar/8CMuTH8akIvSryDViK3LdffMdmTAXl7F/pdxC
         fcPWp772ILi1jQ0jxgwSEAgh/iKzjrgnPjsRB5Fg7jHSzK1Xz2ei87vxLgahIRl+OTgv
         6CgT5uQs6YKSOSWTiwAec5Sqbvxp8LLpOYnsiqCrKGo/Sg/ibBelWzdAKzoSgD/HdHgA
         6m2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530184; x=1798134984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        b=xwWzddDXR3nurgggxfWb9dEZl4XGMHLuYNYdzYwTQ4KnaEBwuyb5H/fl53H6NUu25d
         i9U+c8jb5oBoStj0vsd82P4DW553LN0GKuwYko7InFob4lgkoDmgSlPj5xUwsDG7MJ+2
         dAJT+Ql6wh4m9yrjaRDWOLgh0T6nz7pSDZCCI7Yy2QXCc3UUtCGyThMIK/v95owhMP+p
         e4cdYyyUh63bY1sqfIwTPDKrjU6Zmtcke9pIIBgb/KvKpBQTpK1uLCTIXavvINwbxwgK
         gZgwgYKAQEM5K07bohbnbLCuCV8SYrW0ASiwFtfhmaBn9PfyE8iEQi3IoFULCIbAapEL
         7FGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530184; x=1798134984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        b=SUbtdOYb3Mg8uapoz5qpKou1L2lHaACL09CZQ6V9Gn1maiutnqQS2uVwmzmvYvTlI7
         IEPV19DsLao1oLfbrxulkG8Ss2x+xUaEB+RJzuUc8agHEZ40M3vU3R89ocTVDaEi9t+h
         YTE6Sf+o4oNlFRrkVWaGAfZ0NCMC4LwZtWBOdmOcaM3MaOHBOIv8ldHuwASda7+wHSk1
         5286YsHHwAvikokRVxN2FCVMubdNrXQ2A07Kn7ifdlCOfhpYi3GF0O6YtvU1j+IrV9VD
         +FJKAppwK/qYyz8Kker/1XEXlK7gDeejJ3A1QJZIyWQGFRsvEPisgWgugd4wstWMy3ob
         yo5g==
X-Forwarded-Encrypted: i=1; AL+hErHid9N3ABcpt0oIxrcMw8dZX3ToznOqU7KTPXdvrD8EvYeMDFanUobx6k5qHtkyaemS1FdHgovgPOefWRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw6YOAvQny0StRs88C3urdv4hZiwMg1KS6A3ZZI+CjlJcCmHrt
	cTztfLIrrMTQbzJbd0f9x/H11RNIWxJ0qxb/koeDqXG65kpEBJJ7hEbQc4G+6lq4fNkG/SkraYP
	rGAjATRsmn4/QuTKOInyObrswoRZe77Y=
X-Gm-Gg: AZFdTZe2dJPRi+T7UCRM9lkuAW199ZWUclsjUVn3ee5088tX5zZPRijwFET8qQ1DwiU
	AjRgPHn0Rj2RtoVM4rQwAj81U4fpzw83USeS6GJGP6AdlRnaxUZ6JFbceuE8hIS3SkkUesar+jW
	h8IACLuTch5g2OylNyEoXJUItfhQ2cOQBGviC9i7/p6K1Mr9MEY3euaXrETBa0fLn46PugtiTz0
	BEajZeJqaT0gMDJClfetWPWp37crpebl/Yh47isLTGa8X4QN+08+fCDeBdfUnH8qcHfwfK9IXMC
	HHMHa6J8gV9yukU/3fKMyPUFMb13Ol6sRnI5fn7D6QqH7OLLFG0Vvij1sK646JaT9/IAgHkGDdB
	GtnmX30hcymnENU1fkKyzP4lmvEP7momW/QqcAr9aqC5RIn2TbKMh/URdm3dlu3zTdfjOZPkIOF
	+S8GdaDz/nv5ZneQoV4Fy8RqELNZrUPvRkcXYYSA==
X-Received: by 2002:a05:6000:2882:b0:4eb:1759:1cd4 with SMTP id
 ffacd0b85a97d-4ec1de58203mr5231252f8f.23.1797530183574; Thu, 17 Dec 2026
 09:56:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com> <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
 <87bj6l9tr1.fsf@bootlin.com> <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
 <874iccdjbz.fsf@bootlin.com>
In-Reply-To: <874iccdjbz.fsf@bootlin.com>
From: Wong Steve <shyckless@gmail.com>
Date: Fri, 18 Dec 2026 01:56:10 +0800
X-Gm-Features: Aa3M54oiQySkmh7xCexQDWy17cJLKLVb6nuMqV-ouMLsS2mUQlTcWusDDBUkCpg
Message-ID: <CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, alex.aring@gmail.com, 
	linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
	michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
	kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Miqu=C3=A8l,

  Fair enough, I'll drop 3/3.

  1/3 and 2/3 don't depend on it. Can they be applied as they are, or
  should I resend them as a v3 without 3/3?

  Thanks,
  Suyuan

Miquel Raynal <miquel.raynal@bootlin.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
17=E6=97=A5=E5=91=A8=E5=9B=9B 23:21=E5=86=99=E9=81=93=EF=BC=9A
>
> On 17/12/2026 at 20:45:10 +08, Wong Steve <shyckless@gmail.com> wrote:
>
> >  Hi Miqu=C3=A8l,
> >
> >   Thanks for the reviews.
> >
> >   On 3/3, I looked at waiting for the worker in the cleanup, but I don'=
t
> >   see how to do it there.
> >
> >   mac802154_scan_cleanup_locked() is reached from
> >   mac802154_abort_scan_locked(), and both callers of that, the
> >   nl802154 abort_scan op and mac802154_slave_close(), already hold the
> >   RTNL when they get there. So the cleanup cannot wait for the worker
> >   before the RTNL is taken. Waiting with the RTNL held, for example wit=
h
> >   cancel_delayed_work_sync(), would deadlock, because the worker takes
> >   the RTNL itself to set the channel and to start the device again. It
> >   already did that before this patch.
> >
> >   The worker also calls mac802154_scan_cleanup_locked() itself when the
> >   scan ends, so a wait in there would have to skip that case.
> >
> >   The patch does not hold the RTNL over the whole worker. It takes it
> >   before drv_stop() and drops it after drv_start(), so it only covers
> >   the stop, set_channel and start sequence, where the worker already
> >   took it twice before. Sending the beacon request and waiting for the
> >   next channel still run without it.
> >
> >   Did I miss a way to do the wait there?
>
> It's a complex situation. I understand there are downsides to the
> current situation, but I haven't invested time in searching for a
> solution myself. LLMs help a lot but tend to paper over the bugs rather
> than fixing them, and I believe here it is one of these cases where the
> locking is not ideal, but this patch makes it worse.
>
> Thanks,
> Miqu=C3=A8l
