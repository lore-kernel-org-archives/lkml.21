Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348061;
	b=GcxBLdfZvGfyH2+O20lYj4bDCELELav5FdGeM1v9GfZOUbvzpUy3r+DxBo7KDq268YNd
	 R8zkPRSZmVUmwZRU0Tg1bZunb2uTlTSkSNv3K8ZVzkyK79y/DvymRAkvtKUv2GKs69NsX
	 Itotr75fm0wSfeBcf81W5cfJAv+8Pmc9cqRHuYrZDind6naxmujqYMyBeIUU8v+sSA5qF
	 +2u7Tic/bYJyZ0gVYGslVkGCHseFFDYDi+VIWMcK3nK265I1/NdEqWH2DvKkutp0Rhjui
	 9DlPDB6W+9gjQINFanXlMioW9zVf2qIA52XRZHfjgw99rhRO7VEBs8GOhWgLF65uo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348061;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DKvdYcA4SkN+QTbpOmBLCJhdln5w4d++CA1W4/eWRI4=;
	b=a+bHWC5Q5ndMtFrRWcEmh/KTdS+DUcRMZmYyUp7XJL/R9dwLrDxCIVdy/55P1kKfT4pD
	 Pup4qdqe/9QHqUiP9+KvNs88QIrrySdMcSh7nJSK9IjsYM5Q46nBcxbKIHrzjQrDsnP5f
	 qlxEZuVJ2lqiikP/xBPloL/Y0ApUWprz1ZJvRc05F5ShDiwKMsV+tvvxqMQkkBS3SZJXi
	 422BOtSrk3+rknSXNOkXsnfcuks5euxrmrmM6N6JKrhmiZ4G1vzYkAuDFbGeI6JC2tl5S
	 UJn1DgsAEOwZp4eZfWeUF3UsiSjA7gEBY6jAj7wlK47sPbGt0tLNpdt/9w6onEy5qzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=A3lbJZx+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GAnDfI8m;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEAE606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEAE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=A3lbJZx+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GAnDfI8m
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 165CC1D0006B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:21:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 10:21:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797348059; x=
	1797434459; bh=DKvdYcA4SkN+QTbpOmBLCJhdln5w4d++CA1W4/eWRI4=; b=A
	3lbJZx+NlpUA5h+YGPgC/ddZ1HDpEQBaxz6Qw5E9o1i5y1L1zVqfqLtHpwXp+xnH
	z+LmyOMJC/Ra5gSa/1qiKP3d+1OuoZvj5xWZtR25b2m+fpy+dQlpeKS833olQGyy
	nrLM9hHgvsvNe05F/WUk47CS92Y4yZoyLnZZU1ilagb9WM1nlEpKXW3jq9HydC3y
	TCJEg+Fy6lpCSbr+HhxJvvsS/tWhvwpWgQCeZvH7BorJViea0BrbohRvwzQ5724L
	3UoNQpzWjGIAb0fe1g3xG5dynPEMwz0HKoB9c5xEESfEhcl2ZshM2C5gy+HX4sWB
	EP7hrVX/7oUtrxx/D8I4A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797348059; x=1797434459; bh=DKvdYcA4SkN+QTbpOmBLCJhdln5w4d++CA1
	W4/eWRI4=; b=GAnDfI8m+pa1IXj3wg4yvWvNZT166+7Y/DCN73G0cYSpewDytBA
	iF1xs0hwyh8XICbN84fyNe1vN2tTCDknz1gNSoQQjKc2f42HtU9GQdEkjdetnq5P
	9SnEyVW+4W3TvqQWInk1qk+tlxfMoWOkfaWtTgk+ptfh9rMoEagYkHdv5iUETS80
	bwwi4tHTDdv6wRRQ5aQXxBHXZ3apDioJdHFMaLFILgyK1JIrOCXXsp4EoLIRE1c3
	cGo7GSg6722XkpMOBU+eMDpO75NHRGpUmebo5lW8uXqZHDARhJ4xNHHH6sAnzueD
	r0K1YSt2LF6uFx9ooR5016xsMSBhmRlzI2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797348059; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PSkDJEJ0yRUirRerdZanBAVXWIRRgLKrNAeu4ZH3UJ8LMe2
	UjYuHWbIc7HUklRnwrH+HqGmdQ6QuSom5oQNDCgYj6+UebQj1nDEhQRn50OjU4BM
	0TT9ixVxo40dy00OuhA8mscKnT2WY4QxPuJmaHRCYfQLOkq1GPz7F66M/uT6fLg8
	PrhzbplIaGrsPjfTb7NOrzSpkS8ejfqKqn+2I/LgRcbkLGA0ubRUJTANEibPvS+f
	prnJmbDJ8Gs9OxJJsWVJYBg8oFbCV1VDwSsJOpZ4NGczhWihrMiU4uidkgSckc1j
	14A0HvFgybhVveD/ZOLBI0s1Aeg61WGOGpB6p9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:PC6XSFSoFCBneeyMyIYWSgV3cNWLo/xbIgxwXjL+e1g=:HNUp07QfphuT77G058XiYJr0zYl6BeBGgVmOOHkxZvU=;
X-ME-Sender: <xms:21ohaxXIx1CHQUYhSCjDurf-uS1hJGSN9egfBXBMcYvKh0YpGsTfJQ>
    <xme:21ohaxuQwJYgasQTvINj3v_Ghp_drAd5qj0xhttYL9iVsejl1HnuFrMvXTUywKX-i
    o9QWBKdMIMETMO1neoYvslnQkEHXl5BnNUIVJCAhlAVP6UzmCR9dEIB>
X-ME-Received: <xmr:21oha1WnLOIwbZgmy69ePR3owaoZeh9s2dI6JvVsC4KvMQcq2tzGfs4V8zHdgjeWzF6Pgv70hWpw0QwBhjaCLEi1CcX8H4Y>
X-ME-Proxy-Cause: dmFkZTGm5n11AQkAbP79yza702RGLv2dTvn6qm+0hrRKsMfSvBQB4s/khzSPfnqN4LHPu9
    P6ERndoO8QjwFeo9ILs4pJzbEYpyTmb911PM5CROl28msH4IYdFt42/EFXElVg38rlhx+B
    5adCOCONgFVsUhUuL53CSGnWzj1Z/niT62RYGX0nROuyFtoOf3Kvv6WqG1VeXkzo7Z93Zh
    qPHGSQj9Ba704xPIRJCB0cvWPqNz0wp9vMn9W1X8HqbQbIJv+HPgX+Onl7IVbhCiUfAiEG
    umqFuNUHdfNmLzjjopQIycxCiTxMBMbBCS1FPVO4MCF+vGk3RUhpxwgN/so6KEGbFD4iW2
    s5mAYOsuyqZgr9XDmhmFKm+wvu7aQsti4T6fHQOCiz4NpvkxJEy/BoqgXNiaXcY3khFNlM
    u6w4g0rAvQn61/8fZmEaUS5T6EMqnmHzPFyDof6fkKJw0kUQalteRMeT1+b8W/h1LcdrPN
    zlwR2GUux0l+IgVf3rgB+lG9+sC5c6wmbXb+cQCQK3Ml5jg+qve0hjPVBZ5JIPsJXxrVjI
    S4uzOAaCMhe3y1xpYIjAasA6dbSNiMqBDTVjwMJBNxH35tpYDhkfmIBUq0b3Nc8h4JbEvT
    8T4asUI1BnZdh2+wMpRHvr+jVyNS/WdAkkXmp+QidJkKWeiLF37NC163aVYQ
X-ME-Proxy: <xmx:21oha8ld5MaHRMJwYYj64WJ01o0zFCxyD9H0K242WQNnn9De0jdM_w>
    <xmx:21oha2aStAyVhbddP-aWVS_9erm8x64jlxYfEKOWhUAFPHcbT1ZtnA>
    <xmx:21oha3MHkueFXJDlUawrVgfpZo4Q2gxwK9c60EUfaWUNZEvUf8yp2g>
    <xmx:21oha7azIxEf4wWzmnlC3yLkeVXj-8FGFxpInH5QZZuHV3ZmDTP_rw>
    <xmx:21oha9JGRLxG_ESwggglZjrmm6TYk3xzNbCp1WQGOOtdiXtTgcuG8hfW>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 10:20:58 -0500 (EST)
Date: Wed, 16 Dec 2026 00:20:55 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Subject: Re: [PATCH 0/3] update linux1394 mailing list address
Message-ID: <20261215152055.GA90295@sakamocchi.jp>
Mail-Followup-To: linux1394@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
References: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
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
In-Reply-To: <20261214093100.13389-1-o-takashi@sakamocchi.jp>

On Mon, Dec 14, 2026 at 06:30:57PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> A new mailing list for the Linux IEEE 1394 (FireWire) subsystem has been
> set up on lists.linux.dev[1], with support from the Linux Foundation
> infrastructure team.
> 
> This series updates the mailing list address throughout the kernel tree.
> If there are no objections, I'll send this as part of the v7.4-final
> fixes.
> 
> [1] https://lore.kernel.org/linux1394/0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastmail.com/
> 
> 
> Regards
> 
> 
> Takashi Sakamoto (3):
>   Documentation: ABI: update linux1394 mailing list address
>   MAINTAINERS: update linux1394 mailing list address
>   firewire: sbp2: update linux1394 mailing list address
> 
>  Documentation/ABI/removed/dv1394            |  2 +-
>  Documentation/ABI/removed/raw1394           |  2 +-
>  Documentation/ABI/removed/video1394         |  2 +-
>  Documentation/ABI/stable/firewire-cdev      |  2 +-
>  Documentation/ABI/stable/sysfs-bus-firewire | 12 ++++++------
>  MAINTAINERS                                 |  6 +++---
>  drivers/firewire/sbp2.c                     |  2 +-
>  7 files changed, 14 insertions(+), 14 deletions(-)
 
Applied to for-linus branch.
 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.55.0
 
Regards

Takashi Sakamoto 
