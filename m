Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103378;
	b=IiGuNO7ba6w6EJ4Gcqfr8xRAK3mM9LFLi0TRA7DkAIFlhhi16xfFT98xT558rtExgS1T
	 gB6LNWc3pAh/Lqu9BwspzzFZWC6FTFvFWtI2cuK533xnXkStC/XZ6qlTatFxEZY7QMEko
	 MIHJ37KNSVDsaCgUJp9irqpxPrcAkqHaDJCEj+uIDNfQH8iSS0mzyT/liul0eRk5eKieh
	 SvV+UGc9RNQaNy/V+d3SGl3lko9DBgoS7i0a1oZZGBgq7TxNLuHxuYxp6X0kSPwEhBueF
	 CY0MNLNgPAOSgdE8Q0fGqIUgd/sc3+nVjDK4Sl0vDhwYA9Vz/dq1sKuS7CWYANconqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ttwCdSvOR1eNiI9Pq3WT2Aa0Tw8+CXT5heJzdOm4T/k=;
	b=2kwSTHURRd2JcXljAOsR1p7b+9WY6nGLEjiaMeaVgO+GUdkjfXmAkgEow6YfjCvTZY/U
	 /gCPO/H0ErPdsQNeroWJlaVJU21P/sbIwL2yA2oI+P5ws91Ys94cGDf8/MYukwp5Qmijk
	 6razARt4wV90EaV0yHV21xMiZDg9xkGydLuR3KnunZeG5w1ALdYzkKYltfUKR5FU9fzTI
	 sxcNEvM+F5qys2z+a0vwK9OuOAMUkwyFpYwK+/1AuMS6YqFb7ePLcC6yGHmS+96gJAZF8
	 +t9X0UJqH3OeT0xJBPlN026NVB6KMw+Cv/gfFo0JRWWX87MDu2fBtpvRCzZItxDI7yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=pass header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=QB+7D2XX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=SyYdWRLE;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AAA606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AAA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm3 header.b=QB+7D2XX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=SyYdWRLE
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A2FEC1400955
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:36:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 01 Dec 2026 00:36:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:cc:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796103372;
	 x=1796189772; bh=ttwCdSvOR1eNiI9Pq3WT2Aa0Tw8+CXT5heJzdOm4T/k=; b=
	QB+7D2XXK7Q/Ng/Pv1EdnG61IEmYW73riZET54N2r1dyhoiKUx7viA3PwBI4xD1d
	EjeYx6gc6AsWQE4hIEIHg95bcGP4TVmFhWJTSrWYU3hYE53hWA79ysv+Ahs9i5IJ
	aKX5LZRte13wmfp34UOt6Ii76OUY0lCDm3KxCwxWXzhPd2mvAPXwaa+wBMY069iV
	eC9Dim+2kGuNGSadiOb+8E3KGQSmGQs4wHwSqKaFHf0KorfEwx/lFf8Y68rssEQ5
	swKzHD6sPUABg8m79yk4uNmd8lDOPmnt4rcEealWVX2G07Wgukk9aAFnJ15/gcVX
	Uyxnp44ufyL4Qpr40lsyzg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796103372; x=1796189772; bh=ttwCdSvOR1eNiI9Pq3WT2Aa0Tw8+CXT5heJ
	zdOm4T/k=; b=SyYdWRLEomJBryvwSGHBqF1TwvGL1mh76pgKTxLXPlMCi/nU5VG
	xO2VUxFb4kc2oLMFn5VkERAG0Em715hpjyYkWR2hNWdS6ZBdGfLy6XKEgaJdcHxO
	IqF17iVxiu/9oeIkx0v6PSpciKcMMt4eiH4sXUwuDwoc6KR0j5eLqyNtG/FuAqCm
	IEmWmGxzsludGyVyWXe1OJRHx7HSeL1pJATtgxZ+f3Vi3bu51Z1AXS3RqigtyPFR
	k9JOFUKhibAQQoQEFDwJO8mPns37el63NTsavA6SaEx0X1vK2Bx4yIm2x+XJ3xF8
	g0WycmOC0EpUsOVKA2k6acS38uDa93fTJwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796103372; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:3VXiKJFK/kN8JLjMc8+u23fs6/oJ1cfyurmCO88g+7Wnstt
	sWXUrEw1m00LUgaLdZL7KPrf6OyuktoowH3/NHeWmad5Asi2F4NN4QZREDMGbkbC
	AQPbZ17DTEGBUUoq/2Ma43FmSB94wW3preuB1sk4+97fh3rfMA7X5Qg5kCEj1eMA
	SVkOcO4cSuTJ13c8c61gWJXclyOLHknQp6p20QiUXA+/EJ49lTKVPUpHsyVlAkn7
	zM70LBLGtnLMvla6VmMuLgyan3xexLqUrn2Fq28hbpZ2on5MTkK1FkIZC5vjaPHd
	mk0lESDsut0TbNXWYM5ovLdeSbPxRmkLCchWG3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Mk0yjhQ5IHu5ebHfeZSTx7aivI2QB7EvM2kDUTNQOA8=:xbktFDgXUwuEfCJbqL9Vs7op6BynuZ6/NxZZ1a1qoRE=;
X-ME-Sender: <xms:y1wOayf0DZQP0D6nxUA-O6Zm8tv8a6JTg5hTYY0M-chrmrl5XewUDA>
    <xme:y1wOayl9qstkYnmh7GNimOxc0Kszk4-P4DqEHWvce5moDd2EiByf3EFczXv4LEl6G
    lBF3A7lxKeNjZJYehLirc1lArSWpbf4OAOnsTFEBMd-N8W73I_YSXxx>
X-ME-Received: <xmr:y1wOa_xBxlBx8WdXKvy-MCApFfi8nrjIxIqG0E-Pkp9ao03AOrwpNX8MJQ>
X-ME-Proxy-Cause: dmFkZTE3V7bZYa/WyrLT420ulvs9kxjzBd8XixI9Rjo1ek6oP4JqLPX8GMHe4YlAoT1Nmr
    o73P0B7dAGdlqR699ea38yhUBVoJY4JFNPW2kiXXLpGRaduJVsJANztls3JWLmpB/AmEXO
    WMvPZ0r1Wi/+3z4rEXx8uV0SH6oAotsKyx/X1bjoPpbnCnN0eI3gMIt580+C1BwU4wq5Dy
    ShcXooORKXuSMuko2k5wHx401tOWKIj1yE/+v0X8Vo+sNKWfP44HF7K7AFVA4/4P3D2esj
    xXtjsX9USdVxeOZRG9WpYR89GgxGW7cgMowgjnGNiAuzBBSH47y72B/aoR78HOO2xq+ogl
    unzCfm/UoIuhoVwyLedIAL93uqvoY/cYFjSdrjcGEm1fGzc7Cmxom91gNmfQIqghGOKWw2
    rjcQOQYrIqB1H5cXZzOVxz7J3jjvzOsXsaYM2YN4c0t3hfM9q/dVUQbmZnf2K9AC852XP3
    HvCGOwfnGXmb90yQ7Hv7rO5emknMkyJsUGmRaIP6xu5Zed/fyNkBXan+uSvNo2C5sPL3wS
    truIcnW3MuWGW/SXvLgybxGOMBs0/T3VDJflCo9MNy+VOm0PgQL2rcOTtVeIzZdA7tXgTG
    ldOCLyVXxmW3TW+l7Q20QVZAWlYQOV8pdY945LzcEgAQzY9wdazrKqoli5NA
X-ME-Proxy: <xmx:y1wOa9wfcEWNlQzkaSQ5SYr7Av0Pe7wWbUzWKFk0NlSmqiY5brpCzg>
    <xmx:y1wOa3VDFw05A5J1ej8hGRv5x-c-Zuog71DQ7P6nGEtimyCPKMi6Kg>
    <xmx:y1wOa8QiCS2MyFuIH_vlZhxkplfLBQqokXIef2CNbBjEYy796pADaQ>
    <xmx:y1wOa3TIveAQrTa0bCYesCf11LtaOp55AOn5sd3x1I-ex3vT7vssmQ>
    <xmx:zFwOa2wZIr4TnkwHz6jNqz9xzxmrVfIW4xgLuZp4HlJnXdVDAyTZ0BYx>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 00:36:10 -0500 (EST)
Date: Mon, 30 Nov 2026 21:36:09 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	x86@kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pci: Support preferring MMCONFIG for all config space
 accesses
Message-ID: <aw5cyZEiN70PeMxm@localhost>
References: <a7d2b402784a409f5564c1fdce77a41e09f29280.1793087687.git.josh@joshtriplett.org>
 <20261113052259.GEavaes_QlX4T9vD_Q@fat_crate.local>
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
In-Reply-To: <20261113052259.GEavaes_QlX4T9vD_Q@fat_crate.local>

On Thu, Nov 12, 2026 at 09:22:59PM -0800, Borislav Petkov wrote:
> On Tue, Oct 27, 2026 at 12:14:45AM -0800, Josh Triplett wrote:
> > This *should* be safe everywhere. It seems exceedingly unlikely that any
> > systems need this. Despite that, this patch makes it `default n` out of
> > an abundance of caution.
> 
> I'm no PCI guy but my gut feeling is telling me, drop the CONFIG option and
> add only a nommconf option which is an opt-out and goes back to the old
> behavior. And then we can see what breaks.

FWIW, I agree with you. I took this approach out of an abundance of
caution. I sent a v2 that takes the approach you're suggesting instead.
