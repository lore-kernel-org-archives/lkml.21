Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559057;
	b=44kA8GVA9xFxeN9C6aQZcLKht7hMIOMEQnQh2+KciBMmenPBPN86deOkADMpPGRsZ2qr
	 GIS+LDrSSBMQuHLVcM4xVxR6d88+kpzPlcoDy8NvvRHOE5lxb5p4SzsScMWm4VpmDOcW0
	 4Ts6TUyVT3Yja755rsKb3eFjDcir6QV/FWLUgFd7ok2Pw+Y+glCD29ykb/E2Y9Xm1FVzl
	 XDxb39sX6XbV5tXTpRGGssSmVJddIKECddN6K35P+WQCk56lFONWOwHN8V+La7aHzq+B+
	 fVkGsbSBP6IhDWcEqYyhKbRij9w27I6K/nRYeIN+uWHO8x69vzqc0mm4jSGd+YT5JzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
	b=zlgG7KtycWTq5DChiaDmPmbjnql1PNTPXjWD1eZMwZeBMiz3N9CH8AbseJkRLIDX4Eh3
	 LtFG2pCRUvTsMpGMAEumdPgmfuXAcHGj+qgDnBjWwvK150tKAboI3karwFcBL2qjnhPJu
	 lM08ELenJ7GJT+yV0gkuvni9YJJ7UjQeRB9veoB9RX5mGUqG6HOHC3/ozH9cj3JUtKABz
	 SY+jg+AdmrQwb2c8Z1iGsMXN0mcnez3wx+YxnpjYfBKUo7wio1SjWYpTiXQOx+8OEDwtg
	 jhIvzsw1Ii/mujD0AvHkIO1GXJEjPH9YtluwtlSKXPbLXlLWO1NhW8GyCvwdP4L8XsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q04Tz+wU;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3B9606A6BF
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3B9606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q04Tz+wU
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so651583a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559055; x=1798163855; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
        b=q04Tz+wUE8yfzVVr/ObMce6j6PKaLmwfLVhg/p/NFzFjPamX/bh8xbpswdtnVVrCBo
         cyFElUBmMEwnJfbkxocLLh1Atcwt7WMXfzanadffKimCy78mUOwhmAzkPQ9mmBJxjH+R
         Pmje+BtLvw7uV9N6qg5myzti0u8rbMv1gJ1ydivfpX6Z0ksg8GqKSAhglMU2WL1trD/n
         9uuM7l5vjxbnyHxsSP/HWQr1DQHRdQmKF6jGCqxQbf8QqyBRQEybjWpWIqLRKA8/xg7+
         SHqyF/7LrhJU3MuT7/QWq7bXlW21Y7nOJwz0Ik33D+yFJSS+hsNA0Owldydil9S0/YWx
         flTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559055; x=1798163855;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
        b=AdH+XSzD/UbKF0Ypc1d/Chm6W1Wn1E5hWwwu0laIC4+ZdnhKR942yz1fqaGIkn+ugX
         M7BCIsGhQ0SbO4j/gqCztRHftdmi67TklkqmOVWUL7H8K6FPqF4UjfheYrU/XK4bGGm6
         9U895femYOY8zzBorGoqxBiAXmX4mwjVPI9dEJEYusKzm0F5QREZ1nz1k+OMvv4yVTTY
         5uwx5feZAEU1jCZJuE+XgEpjnAtCbgRxud1Hg4JzeOVJW98YqUCvcyQhmFXpEmPF43X9
         PBCqqsCKRB80bl8a58gA/qhWPFznG4YBQx3myjIhrYY20KTs8wb5T2syICDJu27LJ27U
         jN2w==
X-Forwarded-Encrypted: i=1; AL+hErGesqckPVEwB29ia+b6a/YZBR99NMBHCoBgR2q+3EjtjBrfxAD8MGddBslEt28ZyoDgDMbtRjBrLrdvEWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0WjOOZ9Aq7tQRaaXXBPfW6n9TQiYwh6YTlGGKUkHDzEMWst50
	KP/r9V8wDh9e7yhEJqnCmJEppJWo0rNCAuG7MPA6UkaXn2eZdi7/QgBH
X-Gm-Gg: AZFdTZfdXUJ7pR232OFML0cN2w5eTNOyl6wXYAdJMv4ZRzdhsie5KFHLqUsyLks1X8l
	qZRC7ersJCCtoEcGHFgR1clyOKCzqV0+/tL2RDGiSl4/IqP8a3o1TwwtgXsSA5FZITaMN0XQo+I
	ZWndHFyG5Vx2hc/ejE7COQwd3xT2C3adBmRbIf077SLMkkjl6mFVOa1L1B7a2CP3X2uw5UDdKBX
	pbj/6q0XTHP+ry80XJiWwwtCSXy0M64bZ15VtaNmlwvb2WtFJ1zea9LCxz8JllyDnxV8E+K9aDj
	PbhvrhYoIbJnv0WFRgFfT3wfHyJk6tXrDOrmD1IhuyWmMIgiJKJKEVaT064973PvwhR4BBUEYn1
	ugyGIL2hOMC33cP8Hvh13btua8pI2N3sCpOeXqUniSk45vHosLJNVBMIZcNPiqcx3PJbMWEs4Bp
	73Sq9Hf4bpcnORy3p1g8+c3RVy4kCEq9l9hMtmKUyGQCLw/+jI4PJ9aEJH9/6Zh0U+cOTvEyRHb
	FQ0KyTHMPbfawcOSfMp3ltCq10WWtJtEp8TeOXKPRUo9c8EF/6RjzoJYg7nyHtKV/Cz3p7wlZvi
	sO0MkmGr6KANXaPSS4UuFt0gXkZsHSwRmxCXS+ck7BnTQUBVzn9AAdobWRosw8zgO/FruTgga2g
	z6K4uBPVpqipTUDO2HoN5M18o4kfFNekZx8iPlvK+exCypVODpHorJT5814wPbko4Gd4=
X-Received: by 2002:a17:90b:4fc3:b0:3b9:5155:eafa with SMTP id 98e67ed59e1d1-3b96ff8d5e9mr3158019a91.36.1797559054928;
        Thu, 17 Dec 2026 17:57:34 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6076548a91.3.2026.12.17.17.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Wei Fang <wei.fang@nxp.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Fri, 18 Dec 2026 09:57:30 +0800
Message-ID: <179755905046.2804281.3946823514800413233.2804281@gmail.com>
In-Reply-To: <179752697810.3147.10758551860168725975@kernel.org>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com> <20261215050030.1809001-3-shunsheng1218@gmail.com> <179752697810.3147.10758551860168725975@kernel.org>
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

On Thu, Dec 17, 2026 at 05:02:58PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this loop spin forever with interrupts disabled?
> fec_ptp_disarm_tcsr() has no iteration limit or timeout.
> fec_ptp_clock_off() runs it with tmreg_lock held through
> spin_lock_irqsave().
>
> [...]
>
> What happens if the 1588 timer block does not handle the TCSR write
> while the stop request is asserted? The same question applies if the
> 1588 timer clock is not running when the poll executes. In either
> case, TIE and TMODE would keep reading back as set.

Thanks for the review.

You are right that fec_ptp_disarm_tcsr() has no software iteration bound
and executes with tmreg_lock held and local interrupts disabled. The
readback sequence follows the existing FEC_TCSR loops in
fec_ptp_enable_pps() and fec_pps_interrupt().

During the v3 review, Wei explained that WoL stop mode does not itself
prevent ENET register accesses, and that TMODE readback is synchronized
to the 1588 clock domain and normally settles within a few cycles.

In v4, fec_ptp_clock_off() runs before clk_disable_unprepare(fep->clk_ptp),
so the driver has not yet gated the PTP clock when the readback occurs.
The fec_suspend() ordering remains unchanged.

Our QEMU MMIO tests cannot establish progress on physical hardware if
the 1588 clock domain unexpectedly stops responding. I would not add a
timeout-and-continue path without defining how a failed disarm should be
handled, since gating clk_ptp with TIE or TMODE still active could
introduce another problem.

If there is evidence of a supported i.MX clock-off or WoL path where
this readback cannot make progress, I will revisit the disarm ordering
and bounded polling together with error propagation. Otherwise, I
propose retaining v4 rather than adding speculative timeout recovery
code.

Thanks,
Yaohan
