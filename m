Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054477;
	b=OAOYyx3bYeBFND/Ke5exwGtJeUPdPWOGPufEoN124zGKwjSb922WWdNjM72tEhONHl/X
	 /KFr6mJLhZJEVb/2wvLprhOx6QVlNWiXG7uzHsRD2fauaBdOZklFKTWw9id6KGkQqw7wP
	 51COFNz0GNfr6HIweQzf57FdGf1+y1HCD9e8HvHVXUz4BWUkS7uIrJtBUZ0H6GepzvWV+
	 SUJ8KQxre+2iznagQ5oIeGeNqdzu6ypgPt4kLA6MwleuKoAqeCRDZF/HikUBDYujc6Y36
	 h9QMXnXPQ651trFutgTMn2wxwPXplpwP/LH+mvvkifDljQpKRtXwG95BCFaTrdU+46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=eJ9CwrLX0Xu01fyCiaMURxv6Oqmwl24lj6Doo0EDgpA=;
	b=4xPFAhQHhub2RyzGbVMPt1RgwD2GOEBS+9ea+1auC+WdmlOc5xptWoaH5WC8m9xLUfcY
	 nJ3jRorHhP2L/bXs9cE5qofxlorErCUITMRAtmk/SfRRJwNDFMmz7eTyV201gUEUtUJXc
	 xjUKu+cfypyuMK/LOQ1zT6qGMyQ0tI1UDC5nXxB+Xu06tg9CdjooAx35IYw5vMf8vTi7s
	 PfO+PNI5Adl7xFWX3SeDX/BjTq30/9bMQHOsq85VuIFHjuZ7z2FM2sg4/1q/TL/PqzbPv
	 fM6fgkh+65VtWUZ2hmAZp9leZjnFrnic6H/MAOSqvBt4kY5yjQI87NPSelM3S4JJCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pq/pMsk/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053D9606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq/pMsk/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7282C1F00897;
	Mon, 30 Nov 2026 16:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054476;
	bh=eJ9CwrLX0Xu01fyCiaMURxv6Oqmwl24lj6Doo0EDgpA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pq/pMsk/YyTRwmrsfd13E8mx+wt+IQHQLQY7p4K6Jn2CNf8py70jJo0Bo7sqXwuFn
	 hZLD5qvuEyr1a8wJsn5TFY3v9GB5q6UkDRQQzYR1+2IC0AGIaGvZ4c20K4guZYfcDC
	 OjbmFH0CcKsY2H4t/Ci1rkGdDnLMfFxugiuebCVSPuEHISyMNrmNUFiLCITrflL+Up
	 dbdmbIXerJRXYK3IaxI/I4N09uiCg2lWryxiCL7qtbw5hNQgodSOu1EnpUdpd2LnWI
	 VgWyZG0+E7PWIID93+ktuw3N1px3zWpdUsZNb8rqndtUi92N247xoNhAcedxz6VN3z
	 FawKBsGfmOBxg==
Date: Mon, 30 Nov 2026 09:01:15 -0700
From: Keith Busch <kbusch@kernel.org>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: Erwan Velu <e.velu@criteo.com>, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme: honor the volatile write cache enable state
Message-ID: <aw2dy_pU3Hybg1Nf@kbusch-mbp>
References: <CAL2Jzuz1qFwLSA=iivp5qLCTL6-4rvKmvFzJbOQzjPu6j_7Y2A@mail.gmail.com>
 <atJeazM_rJ0uj3vt@kbusch-mbp>
 <CAL2Jzux8v6zCxfcdd=MY5n0zQMVSa-_8Lki9z-fz7bFShNf7vw@mail.gmail.com>
 <atJk_2FmzjUZYO_Z@kbusch-mbp>
 <f665dc3e-fc5c-4352-8e41-a46b7ae97946@criteo.com>
 <CAL2JzuwuZp0gg1D7wSn7cdgpnhotnuLP6YpPd-SrdVyqhkeiJw@mail.gmail.com>
 <atqZmctbU0siYmVX@kbusch-mbp>
 <7fec6534-9e57-4041-8699-72c5950c7e2a@criteo.com>
 <auId5RuBhMFGirJ1@kbusch-mbp>
 <CAL2JzuyZ9C0pGoBR6kBD1p7Hn8DOBVL_XEkENtNqNmad_GdTGg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL2JzuyZ9C0pGoBR6kBD1p7Hn8DOBVL_XEkENtNqNmad_GdTGg@mail.gmail.com>

On Thu, Nov 26, 2026 at 11:07:41AM +0100, Erwan Velu wrote:
> Le mer. 28 oct. 2026 à 17:08, Keith Busch <kbusch@kernel.org> a écrit :
> [...]
> > > This patch is really about matching the spec and it would be probably a
> > > great positive impact for many stable users to benefit from this patch.
> >
> > There's just a gap with the multipath head: if you start up with WCE
> > cleared, then turn it on, the head isn't updated to indicate flush
> > limits. Let's get that fixed, then I'll queue this up.
> 
> Hey Keith,
> Any update on this additional patch you mentioned and status on mine ?
> Erwan,

Sorry for the confusion here. I was suggesting you spin up a new version
that doesn't have that gap rather than volunteer to write a separate
patch on top of it.
