Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796962427;
	b=g9JCUzUKB2ZsSrzQ9ld045PVnIuNBajl2pkWxUMeZCfcoCv6MbJ1reHYeNjXdA3p19bI
	 Wy8q12d2BNcO0MU9XTip0H/1FnbmLFPALlTW9NyJBJm3rP0K3Igh7i8wF6GCIAEitGQ7W
	 HszE6aBNERVHH/9WgGq+UjD6Q6Tp1zsDk5dsJ2l4SI0RDLeaFByIXnhPUGIiyB6++UfVy
	 rRoPrTAESMO/WJZywGilCjjJWhM4unqnYiI2wLwtrL4tz00YV74RAvu5ZGXO//vzDJa2g
	 +WCwvSt2hh0C5ZdrVuDWpo6v1Tj6k1j9fVvS75GBllFY668DpcuD4L5oEHY6s+WHIbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
	b=isAHvQOaHUZ16p9ljQ1b5Jb5ywBg3CInT3DMYxcuCJtz1aDJPHwBb01HkF1O4I14wKPW
	 6h616evSwZy2J1ZlwVfQR3xa1zx8pmxtKSgNQFSVUWyxqkvXZ/70x5vwPhWRYJY+zU1sH
	 7XsYUUiMd6ApE9TYoCovvek3KTXGJ6/JDDia/OH6Rhu1dJu8tAqX+/HzyxDlWHbPanVd6
	 tOiudwuj/93NCYHf17FkRmPP1gTq2FaFzVyV1LIrJcUlybx3dKrJ/DeEQyWgx2pwVmk3t
	 f/km+Qg8+A+DYMStI1nec7E0XNu1p88hVRopryp+8pJrroTu6pz9UawVtjyQXIUoynw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC+L20zI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4137606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4137606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC+L20zI
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e6cf94434so5138251cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:13:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796962426; cv=none;
        d=google.com; s=arc-20260327;
        b=oi0QR7XpHbfU5u2hZnFUxpmf7Cxaap1RbppwSBUIZQk3Jhksx0H0JfGPiyA1Meq26e
         +Lq729RAACkRihHfzcCungxBJXiS3N2A94wz3Brcto45nJRcfzKntrdDuYO/H/02ELxG
         OVg+67gb4imjoi/j7pKqXGboJeW1Rv/2/GOJEPII5I3P4Mt0tusuVUlNQCcBWPCfmsaP
         Svi73B5lOCzMjNwegZQYmymzEsy0ITmxyY3NTbcAsUIcOut5KCYpsgF0ZBqSfY/rc3fi
         dnyIo6mNsqXjSX3KUQ8UlNDBa2JBwLCkTJWDXllr/cb7vh2IzPaLa2zWSec9/EwU/j0n
         9x8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
        fh=1vnasIRg6JWIVH4R22MYCMDGwfd70aReO1jnn6QW0aE=;
        b=p39fJ8bVvwJSezBc07DLMqY/a6B71ieeU8asgfABhfy4jZSSNxxE5sPv6/BP/v6BgV
         EeOlokR4vg7/1FBHS7ObOo3L5MRtnnAOjYxbMMyhvrtsg3KdDpPdjVTLvAbpSVes8tPM
         PqBNgbAt8siMXPBUCkO0AMvqyAOXcaLwB2UgaA4mumLqVd8NJWTJKRBmIeamkEijx19o
         5633sjeP3MDDSS7sozdkwg0PhEN25oty3354lqKttxJ/J8mhpe7DyzcK+7ZQhiAjoRR1
         quU/qnhzjRxNJJk9M7Ce5bktv/SpjRYN+BeVTnuDkSSw7R05GpWQwJ5ughDOWTsq3bpW
         bagA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962426; x=1797567226; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
        b=JC+L20zINj0/8MKZcnpkeEqNJiQ9eh3zS40nJYpk7YWV9X0o6QMmyuF2hk5nV9OXpm
         nck5SqNUoEVKu83HiwNW9BSiwjHA4qrQgNXyJhzpAMEYc+pojh5kDcA2lugwyB9pOfQQ
         a8kJq45QzvBBFoX6YDar6oVMVlbJM6jmDuy3VBXVzsxOuOOz4JTGJE1pKd7ri6JqQIMW
         GfCUNPrpZNihUIjWwhdgWFmybtY1fErycUQpnpggVdzmkvwbjVIiAzbH7ei0qWDffNZS
         DmqVyYzQ5+lkFVh/OJnAd3ZjjP5ymVhvf7IlpaJyDO0SLEnPTv2IqzLurCMsci/ugKxS
         x/aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962426; x=1797567226;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
        b=lKWWnFjoDiPqkjZQgFvbe8NwXh8KeDsMQL4mh9kpL4R544M4l2hAFdlKWBkz7QY0Oe
         vmG9LbJS8Q089IzLlNPrLHrmMYOWySXoGMyNJmt4e6S5bFPLLwm7X5NXP9YS2L8WEmGg
         uEvm6zdnkyXQ+8wgOU0uWVkhb7Sg66YrXqvu6SR0j44Vy7VnOLga9xfuzjStDmuCimlK
         n2sCmF1bZ9OQTnNFNnSIPHc4WJLymmD4EeB29UWuA7t1uXnX9ud/UAy8ItOGuWbG2Zcl
         KmXCTZEw2SvGm82FD43OH4TE/Bjbc3/886GgavmiWZY26HE1FLiCxx60LvbcU5yqNXEx
         Mcbw==
X-Forwarded-Encrypted: i=1; AL+hErEIba7dDCTpvmU6wOzGVi8DnpQeBtbQE9UPrNGbyYnsTP/t/XbQkkPHLdiXFzBmEZYc2aAfcwajvsZ3M0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zw8Zhsw9/5fMHoSEPe2+9ZQj4KOFiYkSb2JbSbIiUAk1Arvok
	KR2Onc/6CwepVxxoA5ws6b5K42G8qHNEAR/4AkZ9L9O+NQLQ0o8tD8Iot+1sXsVeGJbq7mnwygw
	oz1Fm95aNh0Kn3uERy0inLIPHEDj5wJw=
X-Gm-Gg: AZFdTZcvuW9kUjWVFFLl0lTlT5qpF7t8A2NOUJX2Ox65ZcyfqZ2yURSnBu7+BkyPKux
	e/AmQGdNw2vPDu4CxVexziNuSvzQhkEKt1QRnTdpNcXWvqlQNySUUqn5Ugb6XZSL704O2OrJkBp
	ajxeNOHy3yk+dV5Se4Wh56KOYZM2Yf6zgKzPSk/gb273qGTGbRZCoLmZTVEgvbB5BSveZQ9WjKq
	5SrPLiCcXPeM66wmnrYW3muKW5flgLfUJEdBFYIEv9JDVzyzJFm6IaoB1VPg7iXFGduMXt4UrYp
	LlyRrtvzDNdb8HxyBntJwoCOBnjQ9Lo4XLu9S64/mn+ba2q3WoGxRZkB2bcznFNwUY6ElzneL2C
	6zbELNQpatX7hhERYl1RI+AMIQDm5QTaZe+t0i3lJAwSxwcjm2SYM+JqzB0LoydKt0dVb
X-Received: by 2002:ac8:5f06:0:b0:55d:5168:bdfb with SMTP id
 d75a77b69052e-55e991c114dmr32180121cf.15.1796962425939; Thu, 10 Dec 2026
 20:13:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179682504540.1751088.2207882516178221625@gmail.com> <179682525332.3307.7838914655527127855@kernel.org>
In-Reply-To: <179682525332.3307.7838914655527127855@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Fri, 11 Dec 2026 12:13:34 +0800
X-Gm-Features: Aa3M54rSoIP3omp3ROGdCTE_A1FoLWlXu25_1APimHSja49WYjNvucPAYuTXrOw
Message-ID: <CAAi4Z-f41xyQe55mk10r=r11_RJp1uPeaJTUFMAroDUG3ehh2g@mail.gmail.com>
Subject: Re: [PATCH iwl-net] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
To: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>, 
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>, 
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>, 
	"pabeni@redhat.com" <pabeni@redhat.com>
Cc: "jbrandeb@kernel.org" <jbrandeb@kernel.org>, 
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

Some missing information for reviewers:

- How it was found: by our LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
i40e_get_settings_link_up() handles I40E_PHY_TYPE_1000BASE_T_OPTICAL as
1000baseT, but i40e_get_media_type() has no case for it and returns
I40E_MEDIA_TYPE_UNKNOWN, so the port is reported as PORT_OTHER.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. Hitting it needs firmware
that reports the 1000BASE_T_OPTICAL PHY type.

- Testing: compile-tested only. It was not tested on real hardware.

Thanks,
Alex

On Wed, Dec 09, 2026 10:07 PM, netdev-bot+sinfo@kernel.org wrote:

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
--
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
