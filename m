Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496654;
	b=axp60PQPJlBt1IeZ/XaDu8hYUdQWjoyLu9W7A3bofxHPjf0ZwevukoX/23uaaPP9KphM
	 9nUF65fLsT44dbfeArTfHStnQTxr+U4xnmuTNY9EHZdCA+TvAq5n4lg6sF9c7/6LqI1Wm
	 V60PdXhcbBQ1zzqLZYoJndNdb3ImZtjzCHZRbRGthrRVkjc0Fd1J81yGY6x6ZwJ95zpH3
	 EYuz+/q17+SrRzpHR/E89U9k0Gxncu0mroMrhMBUGUiIjoMkvNHx94bc+tjLLGjStUVZ9
	 8gOUz4mqHMSL/YsGQJSGT+llWIHcuDGc0w1pZbePR4VFIx03q0+NurMy6pO3IPApNRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
	b=GJ463/Lx4ZAniZjijKMNhe0A7Z/VK/xeJ8t+RRwzsw6KBk9Ou31zDsr0rMKmbretIpRB
	 KKvwt+Ie+2pqsneOdA4HpMfJiiUxmwALH5AJUg2yYT+/6CN8vWxwqeBxqFZKvNiZ5A0pb
	 uPqSreFlEltoj/TC+NMIFG8wXar8ady5B8qvCdkAlO/bOEvbrIBeXk912pgjAggE+/E7j
	 yUBTJpSA55vGOZfz5ZgXOaCSmbN19eBtunEplvlROW/iW1GGB11VBgAXSrYq/lG1xZiOr
	 yZ9U0tyQOc6UZhgqsabIOEm6N5Li6F633XsR1LuWAuxWguad5ekqCmrd3MJADt7tmlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JavjzIBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABEA606A689
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABEA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JavjzIBw
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-980c4258105so234714241.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797496653; cv=none;
        d=google.com; s=arc-20260327;
        b=VFbVttLaGIH1OYc6lxWm897clMP1kft12Hcs+Ri5ZV3lGdXCcxOXxHQ4S3O9E2oA0L
         UOO/bP9txgB9pHa+v+s3Jb6UoCdH0bJ4FpYwxVO9BfzlyNUF+eZtK4vjGcehCQsD9wrz
         6KIelPNG8GbjRX4PXb+6XTQKW9RTJ+bemGLCr/OFTXyHty4SxMIQlvyGuZ7yVDwuU56C
         t76KQse7vkklvYLWkT6sqmqt0L1zOGOvwRcmXmIoLlyawZ4teB+0au9LJTIZW+JkOybZ
         x6zatWVJ5xbImXAE4pqo5z/Q7rOIGPPaGDyZ8wjdUcfY+gGCwuRvAbGnXugmeKXbMG7w
         Beig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        fh=/SePdi5g20PruZjJSbGUU6BMdkE6f7odLuY3IxF4fbw=;
        b=i0XJ0/yw6zPNAtb6DQ/vTCRwa814pJFHddLGKAa8uNIK1Pbceptyayp7oeCu8LgfC1
         AFXOctNaa+sf72Dg5kE7SLVfhi2jUtFfwzelNwZkEhk7zUG+kIZxmpZCEcE0S0dywSqO
         xPUOr9AHWaLJFKdhjDL6HluFrHiapsp9vcVQJUHeC/3OWFN1Px0UbsDZIIHLUy8OcEO3
         6Uv/8OgKPf3XhsMJLILo2qsZdK95B075dDfnMXwiXUvp5jE5bXueEa+f1QCtmzmUdDxB
         vPM/LsPBbzGoQzGdW5N8Spqoi0aYb/WK9B1q4F4STqGXLDHVo2C0q2rZR+elomx3Fyew
         ljag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496653; x=1798101453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        b=JavjzIBwLBkh4KR/mvrt+0ScC6WwUCZ5LJc5/vJEPdMVpdx7qs2Qmc7RJQui0hv/pW
         stFaNAp6wjKWPNeC3/ufaB20JvCkovdwsIBqUBIasiqRXaRo/JFfIrqVEIZCAj8vRK5Q
         iNLH+wZVGKHrrybRgqY4oo0z83FyqbFrGSTvJgjRccLXstlgUBsyQJem8zDN0J0dsypP
         uWOwLYfJ8guWXHGrTo+NfTv8iiWC3ImMJOduIN1+iVzHRD2Ozn8O4mlUCwefONsjFkrK
         3DR4TdCWA0nfvdTWeueJb2OvGkCSJHgMjBy8efbg4fkDJZfps94nTNd2hoHQhQ7nhvxI
         IiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496653; x=1798101453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        b=2YP4MeXs9orsOb4509bWc1ehlMCsP3oupXNwS0AyFgMQDhhimeDPA7zz012fNW/+RB
         j53n7ck7trS9LNbELHw4bW7bPxq4WBMR/aZIYWNkggXX/DFGtmBI4T+W/X4t5l7miUGU
         mk2WU7yDxBtfQFO4HMlPVpHq3eKGyavwn7neqO0IbOjUUFTe6vG8yy6yiXRrOA7iKPQ5
         zbwLzKrZzRD61NWK3pBANXjJQ4Jdm75+tdQBRn57XczvSCixEXtsjh6CZrR+TdelskWL
         D3l0/sOa5AFU1jCiN5qQZrAvj5kmWE9NL2WZWIa53y3VngHBm9wHGUnYC244gydxVea1
         YTTQ==
X-Forwarded-Encrypted: i=1; AL+hErFRXGcqfSxYNKZcHaFc2pxyZOqa7urMmTxnVxEiga0z8MbV/nFLGZ6ytb4vCxf89Ldp1gR+rqq23GSOxLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY+e7yjyMSoeNrvurp643SMYIZSSI4Gek5wLC3cRaKjw7Huzgu
	4HVU6UgcFCBP4mV9uIOWpbXPgFMSgSMdqVDFvadogWeC/t2tRqEUmr2jT+zuMIQVGvO29I5s1NI
	iRxgbaFWd29ZPoZTCuWWYZfSp1BdTbDQ=
X-Gm-Gg: AZFdTZc/6LLDE2BxiV6+p6s7aB4SS6eUjKSnJIXh46YxGPkkIPey7YwH+SttM0VVmsH
	RskgKkbB1runk3/URWgzwpoch3aHsd03ggAQM74tHsx/4iVtOgfnAk8nS4kIETTuqG9qaqpyPUR
	Q+FJEZhQYXl3ZDC1QPsd+NJ8i2ssHIQeLcyTx1aIhSz94f44Da8tY3wsBfF3dMbfIWY86serUe5
	1qJznDtL27uq79K9gbR8HO7H1PddqfZ4f0kDZiU4DQET/27jvyJaB6h4zMvjYZgSACwz9OhfAhY
	FMFSRveyHYrc/jlbw5xC7fz38idm3feRkZ/Iw4idmRyXEAwRh9tkUiQPGPVGYVX/YMRKJneQkId
	//ww65b3EVQ7HVzMLhEqMD49jgNHpa+301ME2mlUfyOVJ/+TiRdvQn73nnLA4amt5VZdF2TWJnb
	aSWi5QXrmwtHmvlaQ1Pfd7VCeLyK+UGhshnIxeitCywHqN1nBaoq2Rhn00gO5ID1u36WwshTwrK
	pOnfqJZcsFtelj0egC8MkLQ8RMyQTf9uAmNxs5dSCCsuBDvQi0WjdDPoCdjq/zE40u5hc7kKA==
X-Received: by 2002:a05:6102:2926:b0:7cc:94e0:ad23 with SMTP id
 ada2fe7eead31-7dd6c50bc2dmr346882137.31.1797496652975; Thu, 17 Dec 2026
 00:37:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
In-Reply-To: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 01:37:22 -0700
X-Gm-Features: Aa3M54rGrZi6TgV6-Z2l_XPD6OkGPQKvoUhgm854_DErVjG9TeRqzEWaj-twZkE
Message-ID: <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Fei Shao <fshao@chromium.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:51=E2=80=AFAM Fei Shao <fshao@chromium.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > > Yeah, frankly I'm just ignoring these as it seems like nothing is=
 being
> > > > > tested locally and they are using us for a CI service for some re=
ason.
> > > >
> > > > I have been testing with local sashiko runs as well, but it doesn't
> > > > seem to always match up well with the public version running on the
> > > > list, that could be due to different model configurations though.
> > >
> > > Perhaps, also due to not good enough testing?
> >
> > There are currently a very large amount of correctness issues that
> > sashiko and other tools flag in this subsystem, fixing them all at the
> > same time is obviously not feasible.
> >
> > I can easily find more bugs that need fixing, the hard part is finding
> > a good boundary for scoping fixes so that they are reviewable and
> > so that they don't trigger Sashiko for pre-existing issues that should
> > be addressed separately.
> >
> > > > > Perhaps a LLM gone rogue?
> > > >
> > > > You asked me to combine many of the patches into a single series wh=
ich
> > > > seems to have made the sashiko bot more prone to picking up additio=
nal
> > > > pre-existing issues in surrounding code. I had kept patches split u=
p before
> > > > to narrow the scope of the issues sashiko picks up.
> > >
> > > Putting things in a series shouldn't have messed with sashiko, as the
> > > underlying issue is still there.
> >
> > I looked into how Sashiko handles this. While it reviews each patch
> > individually, it uses the state of the tree before the entire series
> > as its baseline for determining whether an issue is pre-existing. So
> > in practice it actually does mess with sashiko in a very significant wa=
y
> > that's somewhat non-obvious.
> >
> > Sashiko has some rules to try and prevent flagging pre-existing
> > issues but AFAIU when I put patches in a series Sashiko then effectivel=
y
> > widens the scope of the regression analysis for each individual patch t=
o
> > effectively everything the entire series, even when the patches are not
> > particularly related. This may not seem like it should be a big differe=
nce
> > but in practice it is as Sashiko is so good at identifying bugs.
> >
> > This widening of the scope is particularly problematic here due to ther=
e
> > being many pre-existing issues in this subsystem and also many existing
> > issues even in other subsystems(i.e DMA subsystem) that then get
> > flagged when the regression analysis for each patch is actually being
> > done against the changes in the entire series.
> >
> > > The point is you are "churning" out patches faster than we can review
> > > them, which implies that you are not actually testing them and they a=
re
> > > being created by a llm, not a person :(
> >
> > Avoiding this is exactly why I was isolating patches as much as possibl=
e
> > and not putting many of them in a series originally. It's significantly=
 more
> > difficult to avoid Sashiko related churn when unrelated bug fixes are p=
ut
> > into a series due to how Sashiko works. It also greatly increases the
> > quantity of patches on the mailing list since I'm then re-spinning an e=
ntire
> > series even if I'm just fixing one issue in one specific patch.
> >
> > I actually was the one who added support to Sashiko for b4 dependency
> > resolution to make it easier to keep unrelated bug fixes more narrowly
> > scoped while still allowing for stacking of further changes that touch =
code
> > which has pre-existing bugs on top of smaller isolated independent fixe=
s.
> >
> > I don't know why you wanted me to combine the patches here into a serie=
s
> > when they didn't conflict and were addressing different correctness bug=
s.
> >
> > I had carefully designed my original fix scoping and patch splits to is=
olate
> > fixes and make them easier to review, combining them all like you asked
> > kind of broke a lot of that.
>
> Just my 2 cents.
>
> I don't think it's a binary choice between "sending 10+ individual
> patches" and "grouping them all into a single series". Scattered small
> patches are harder to track, while larger series are harder to review.

I mean, I was already using a mixed approach, maybe it was a bit
unusual so it got confusing?

What I did was when organizing the bug fixes I split out an initial pass of
non-conflicting fully independent fixes. That way these initial independent
fixes don't need b4 dependency references or stacking in a series with
each other.

Then for more complex changes I used patch series with b4 dependency
references to stack larger series of fixes on top of the more isolated
individual fixes where stacking or specific ordering is required.

> There can be a balance, for example by grouping them into 3-4 smaller
> series where the patches are more closely related, and sending one
> series every few days (or even once a week) to avoid flooding people's
> inboxes. That also gives some time to fully test each series on real
> hardware in between, so maintainers can be more confident the changes
> won't break existing devices.

I thought testing is usually easier if the changes are more isolated from
each other and independent. I didn't want to imply a dependency or
ordering between patches when none existed. Like isn't it best to avoid
confounding variables?

> Humans are not LLMs and have smaller context windows and less time.

That's one reason I was trying to keep fixes more isolated.

I find more isolated fixes easier to review in general, although there are
many cases where a series makes more sense due to dependencies.

> What we can do is help maintainers review and apply patches more
> efficiently. Making their lives easier also means your patches are
> more likely to be accepted sooner, which is a win-win.

I'm just really confused why isolating independent fixes isn't the easiest
to review for maintainers. It kind of sounds to me like there's a patch
management tooling limitation for some maintainers that I'm maybe not
aware of that makes handling isolated patches more difficult?

>
> Regards,
> Fei
