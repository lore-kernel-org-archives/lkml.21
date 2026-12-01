Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123393;
	b=cOOPl/N8x8CLxuCyyYQKS5l9dOcAx5iHiNac3WDzI171CEMlWPfFYpQbK+WjDYNIN/jr
	 bRN08x8iJctA8Lt2Ik8V63MwpVzQZKJXSXceUej4vfUKXvpop/nigX+YYLdW0+sSXgSyv
	 vR8gdopBkvE0qNTDx0yOKCB2M2rSMwtF+z6gQbhYbSy/mjMSso8xUBxHRzffc61FSapVZ
	 MHjLnmREnMBF7uWGvt1ts0FihNRw7to1G1LRbl+qTtH8ZwmzGiw442q0N0TpRkCVSoIYu
	 sTN5lbS79Wd4SgabdyNIyORRWk6+MuV/XMbNkGL+pThcGEIa2P+eBwbMyee3nsiCCMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XLyRhZnoOqU0RsRZb8SHB7T9/TFRCGjiSJm3/w4Ek/0=;
	b=1Kzvua0FJOtmebiLPfPuLXCvaD5KseUuAo/xCxrUeyDQ1kQtqcUKTOqZ/j1bmNV6S5FX
	 yovJ9WJjHoHLOoJOrihC3RwXpQNwdj6Cbea9qhALlLwKfj+srowIsseoaQCVlaFECwWo0
	 y1jjq3S3QNMCH3LiqbtsglsQVMq3Iqm3O5n52ZW83eK3NeiQBN6+/JjZX51aYa7gaqGw9
	 vGKEAB3pB2ChRjSnN0a5O1mmk4UuBXkDAF4rWhgS8JwAzWtE+m1sGAP7RWeA2d2QxYsqA
	 Qpjo6MJU+fiOOKRZ8d6fbqg6sOmFbOojkZmDmx0DUUa+gRI642oa01XSNucJpq/po9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie1+RcsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE23606A325;
	Tue,  1 Dec 2026 11:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie1+RcsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A2C1F00893;
	Tue,  1 Dec 2026 11:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123392;
	bh=XLyRhZnoOqU0RsRZb8SHB7T9/TFRCGjiSJm3/w4Ek/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ie1+RcsHUZGFTz/Tsr0juo6g1HSFpvSxhHdqcYNByIV0QhHfSteuxQJUnpdIu/zXI
	 Kbm4DYURdqu2IA9AatHYtoeZDS11JPjnqOwSBZbIK8gdP3IIFd7Db+jWo6h0+GEuhL
	 nP6Nw1tRq422hext64+U7GKzc3NLeFOvd1bGzt/Pn6UoUF+lmrFqlwGw5ApZm9Iv3E
	 8yTP+cgU2+kQ3roitpEUfp8D0Oy1PANDT2XvVrOsrW7MNsXRuNqPjDLJQWiEi8KEhu
	 t26MNrp49WphPwGNnMJ9WuGPd2D9zpER5wZnlna19DyZjtZBDEF7ZAT5kuJcn2ud0q
	 KPkstiWDAnEiw==
Date: Tue, 1 Dec 2026 11:09:48 +0000
From: Lee Jones <lee@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Mark Brown <broonie@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the mfd tree
Message-ID: <20261201110948.GK90630@joneslee-mac.roam.internal>
References: <aw2slK54CQgbSUcL@sirena.org.uk>
 <aw2uWq9dmiJoIb+x@opensource.cirrus.com>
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
In-Reply-To: <aw2uWq9dmiJoIb+x@opensource.cirrus.com>

On Mon, 30 Nov 2026, Charles Keepax wrote:

> On Mon, Nov 30, 2026 at 05:04:20PM +0000, Mark Brown wrote:
> > Hi all,
> > 
> > After merging the mfd tree, today's linux-next build (x86_64 allmodconfig)
> > failed like this:
> > 
> > /tmp/next/build/drivers/mfd/cs42l43.c:546:2: error: call to undeclared function 'sdw_slave_signal_unattach'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> >   546 |         sdw_slave_signal_unattach(cs42l43->sdw);
> >       |         ^
> > 1 error generated.
> > 
> > Caused by commit
> > 
> >    54b3632c8ec08 (mfd: cs42l43: Move to core detach helper)
> > 
> > I have used the tree from next-20261127 instead.
> 
> Apologies for this, the problem is these patches the second was
> has accidentally been applied without the first one:
> 
> https://lore.kernel.org/linux-sound/awmzK+KuE84o7IPJ@opensource.cirrus.com/
> 
> Hopefully Lee can apply the first one soon, it has the appropriate
> ACKs so it should be fine to apply.

My inbox is full of build failures for this one.

I have removed it for now, and will follow-up with a PR later in the week.


-- 
Lee Jones
