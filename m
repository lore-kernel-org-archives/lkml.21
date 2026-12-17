Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527023;
	b=XfPaRx12KakJ6eDUPWVWpuPYUGEkJpdFn793sRIgRCU+D52D0qKpnT+8u2xv+GTSZ03M
	 k9PAt1+6IBpL+h40I6WhGX4jBqF66A8u/7aW3P05Mje8m6LUwEYdWjLIRPP90BGhw3YT8
	 284X9hiv0wE15i3hgrpMNTjt24204W5RgFEWrZe/1lY5GSGqO4oDBhDhuBMGqXX6MQhp3
	 Cvkpq4DPjqHpbTAbUNt3wlKDAp/h8k8R/xHRHDXLPrmZEbqTCM52XbiA8bRGA7XdRUDV+
	 XPvUf0TLyE0xRIDpQtZ/KVHCDUEzpHEdB7+F5y2qPxlFDxE5eyn4D9L6gR+956+hePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527023;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Zliio8nu1bSrkiMZC+7clMHrCwSVwyVaEPGbzEECycU=;
	b=dv8rHUeOud4sBUuniGix6YsJps7HYgkB4ch/DYXcQLvPCTfTAu+M+ROWYhLVe76WWOXb
	 hZC+NoxdugSyRImjuTVCWDWd+v9SHWiKGxF0TNudfEl93QhgmyiaX6bjcA6Hfkj9ipxDY
	 YRqlTEOyBDJyDlcDHscOTqVHtcHRPr9OmzyIioJgXh9HP8mTuoPwi0Lh+GvzR6zZH7Mgm
	 YnmeeGCbHh0epmAjWw6C7jDyqjyoEtcSMVhiRWmNEhuToHdkR4aYxnCiSP+PHycju8gbL
	 Y+jkNl4T7F9GXbmSfnZc7G1ntmYE4ZCoLlNLehulAa60WVej4RMsRPbHCGFvzcCogjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AkbfFjdG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MtuC94sy;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7081606AA02
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7081606AA02
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AkbfFjdG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MtuC94sy
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 28EB11300513
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:03:42 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 12:03:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797527021;
	 x=1797530621; bh=Zliio8nu1bSrkiMZC+7clMHrCwSVwyVaEPGbzEECycU=; b=
	AkbfFjdGd10kx0hH3n8JC37vP9CgmerbuGXb+Bg/ihsWlWw6GKBvjS53i+urIYFl
	kK8eGw5mSzRms/mJSNHyCYW3S2mx+VoTY645qt+iDmgNPQM5ISC1OSZpiQQZ8BwY
	B9UNPKIYqPiqmC8HUZqIVXs9OSAohld2N6jfxQJABv5wJIm/kk22sy5MLJKb1c8e
	yRnRzQCNNGO2qENlyYsyxFQ9HkbzMm23qOg/V9o7GX3oykPYGlPucEfh+TgsrzbE
	1kGpSB3miXzp9WT9mgBd3GEvg5HFNTbCcUm8i5eMzvOYzDftxZDJRnAnAT7bg2Yo
	ItY/T4nRhxkv/vlDP0gWug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797527021; x=
	1797530621; bh=Zliio8nu1bSrkiMZC+7clMHrCwSVwyVaEPGbzEECycU=; b=M
	tuC94syLEUQeWpc3vHBjfvTFdF4v80+hw5pCv0lL5WdwxFsGrw3sIhDl31hLX0VX
	4ie5CImHMwL6+SY9J5Imco1dMbaSC5LVq7C3vTZlE19C4uZeFjNYdTcgDNSASPZV
	c0svtGAOxZhAN6O5jrNdC0DHUL/S1xBc2DCGdhIuyR/+wmkKLLgfc+1DcgzOvHdI
	e6Ol+h4R9jOG0QgxZm89xfLZDThfWkH64MIP7pJU0MpVVB41u1Tgoi+x7KSaeV+e
	wDShd4HeCLZpaYzAa1Oc2hBaRbBQlHMrDzzYzCf0puGNKqMrtyvMfZBylAhEn9oJ
	Y18CFCoQqwnMBP1GieuKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797527021; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:H5kKPhhmS9xGlv7E8YO1vYSttrIvF1c6gZcJz5hyDv+Ahvt
	L/ewBNhQq19IEEoSp3Pnbrl3q9bBlkwT8QJvLsPUs501DQiMshZ9QJsE0zSOJLs0
	G5wI+TG/K/x9RIlR0cilsRMhuEkJRgHhGnDCeYfd65qFfKnyfb7ZyPMC8OaYj7E7
	7Z3184AOmmPk3Z5jmHzc7hZCv9tOcFsmFnmytbyxL1oAU9Xv/h/CyZDVhwsestb7
	Twq0t/bGovGFVRAwp57MHoMSD91XdXNAo/IXoTtToRbik+wHTfVpjxM7hBVfMzSH
	uCxSN91JMhZ9CZNtHegLKsxuWhAg3drSzZBaa1A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VzVHnnt5G0xVJhRsbL7yGSNN3HRhjGXmuRL6WTsOZQA=:PuD+sp0CCYKoFaPoL7cEFvtVI0N/+YPBEpvl1YTZYwY=;
X-ME-Sender: <xms:7RUkaylSGrqKEjEA7ugqvd-S8jS9AyNEvBk9tWO9DWAiUIbgeiGdcA>
    <xme:7RUka0qlYAq7gNxrCdK5Fxw_fNCSQTMn_si1LBO5Ghw0Wod7_IbZg-sX8difdiZ4b
    LlhiRcQNQcYNyvRhy-0ceKUy-OfX3t8VLURhk8xuHmHxhJhPftcWA2QJA>
X-ME-Proxy-Cause: dmFkZTEzZvjTB+271LYFSvfwVjxYWK5MyFQ5GP5TIqoNLS8QDw0L+yEJq3kixz+nHRgGjm
    sPxRJMwm2k1U+uShCb98SAJ74NkQVAjf6kh7YdycAV13OW8UpjMYvcTZgLA5eWGyycuEPi
    MqkaL+EqR3UP9jFQM3wKKckbPdMJV9QKjWVjVC6yxMg3eI/kjDDjUZHrEM9uO1B7gfSJup
    7qKW1Wwi6NPketeFHYV19ywCcNedB/WuEZiIX5uaMWR6C/rP8iw5a2FNQuT/Qaj3r6/oEc
    6+T6bVUF4AMWCIOobg9Zil3qebV3NaQ3hUbJEJb8HoquC5lvZwNIxuNsD+lUx/TQu1lvgf
    HE4Pj/RsYwJkWNOEO+BMpWfzj0p+NF3QZZuKZICc1EePUt4KX2Aw4Urw/5JxHws7e3/rTl
    Zdkkmfdm/mFA2jIkqMPSiE7mWPm0dWwXPnTgrdxjv9uDrfxkLnVrIAbU5p7qq0AyUKUbxY
    weNBWMwuNLh2PosH5I+MtNKtHHuWN6f6JTAJAQ5lgmL2KCJvwg9m8i64hD0SKFzpMkvWlU
    z0DEerkSK1Tl10L5KHfyNC7bAhyAEWCSZr5GoQoCZsLOykbfsEaxL4peEDx/nQDp9VXkGD
    DQWmvQiZNv7n0HOlxcJKo7G5VKMXItZJNdtO9WSQYR+GMKwQGcQGyUscKoSg
X-ME-Proxy: <xmx:7RUka9t4ZRV7Zw3Qtic3976YCXmL5b9_TJoYNJmH0qZ6V8Y9P4udRA>
    <xmx:7RUkax6FQ-nJzg0LGuAijEqP5VZy8tXYJYDd5SOc62YbkesHqHcGAg>
    <xmx:7RUka0S16z78-G2v1iSPDdEbytxp9_eWodadoqLQAh8cwceHitsbEQ>
    <xmx:7RUka4osFL0nzBwETsU3JugEJLSLG0mwOhHaaNT7lAwv4JTpLLfmjA>
    <xmx:7RUka8XUuCjah59trND5SQp6b7Odw7y377WRGkd98lkc7pH_HhzNXySm>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4FB8FB60070; Thu, 17 Dec 2026 12:03:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc:
 io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, juanlu@fastmail.com
Subject: Re: [PATCH 07/10] io_uring/cancel: cancel and wait for all requests
 on process exit
Date: Thu, 17 Dec 2026 17:01:29 +0000
Message-ID: <1797526889.4f604f83983a97e3@bacik.io>
In-Reply-To: <be9f55f6-78ef-491f-8c5f-933269fd7f3e@kernel.dk>
References: <20260911154811.646705-1-axboe@kernel.dk>
 <20260911154811.646705-8-axboe@kernel.dk>
 <1797523181.64276328b089fe67@bacik.io>
 <be9f55f6-78ef-491f-8c5f-933269fd7f3e@kernel.dk>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 17, 2026 at 09:34:22AM -0700, Jens Axboe wrote:
> It is however a change of behavior which can always be problematic. But
> queueing writes and then exiting and expecting anything sane to happen
> is an interesting choice!

Yeah, fair.  I only saw this in a test, and I don't know of anything we
run that does it.  So don't bring it back for us.

> I'll take a look, we can pretty easily retain the old behavior of only
> canceling unbounded work.

If you do, watch out for one thing.  The exit now also waits for bounded
work that's still queued, but no new workers start once it has begun.
If none is left, it hangs.  I tried that, and four threads that write to
the same file were enough.

The hang with a shared IOPOLL ring is a separate bug, I've sent a patch
for that one.

Thanks,

Josef
