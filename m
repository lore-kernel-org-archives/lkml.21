Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564507;
	b=x/YEcGTCiynHE4HKMf7EjLK73wVa9qxxD/5A1CHwOhMTPLuLP5QLw3oSpIcQ7ipab2nS
	 K8tBlJOimtakhfOATnJ/cilTA3DtuH+PsMCK1QeeWHTRDXgICRkOx75NARxVDNghDullc
	 7/1KqZUedrhPvMTSLBnOY5q2Ks6DuFU8Ck95zJcv9/6iE3HtpGuJroyhgQEUdwjx/huDH
	 S8gLFip5egocnnr/IWrX+jycuXaAFPPomg7/cTFrAHc7FBPa3xLJJfIiel1HwPnqwLWLc
	 0yBKPL7TNNZzg0vO64k8o9t8hBQaNRqnEYKaYJGl5gWv6JtHUN8FMmTJJphZ9NYZPwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
	b=hkCKpxF3Kd8RwlDJ9iUzoZ+ciHTpUmAWH3GxFaZeY2U/w52zPQpKIkC/lz1Ys41kAny1
	 7VetDLvvWbQKdVab7j/w1C+JLVz/HCE+R82NmegeBRvrH071qUh17si39dUfApcLZ7cd9
	 S1UKCYGzz/Y5q97k+ExKSKbRHQwNbkNX8OJ2+0w1eZ2TlQZcG5s375b6ZrU5KiUZvq4y4
	 bfLVcrk9Yd86/jPn8V88p7rC9k1m1zKjNJQoOUpmlYyup0usdyZRWDEfCFqATlcoLF4XN
	 ksCpvPjNllu/7QtQXQFwCbrLvVX1Lp2DOtemMEq3/KRWfMLC1v1Oo0Z4/kp+tmDR2KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlmqLwBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C1D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlmqLwBt
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4f14642adb4so751127b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564506; cv=none;
        d=google.com; s=arc-20260327;
        b=VUA0I61tMGOrZtkkcdbYHrM3Ke2GBsNjnMaAwXLgnurOEyuOa+RWhtQj9819r9vuQX
         zVi7lNsACbGwunMUmxE1a7sSWGND8+x6FqfcNl9OwdXFCmoV1tOjdg5CR9nceD9so40N
         MMWPcvu6B0Pp8MHQxEAT342jrEfkptJ3shkxN23n0osuHQdI9zFS08MCwhHZgH2NzDKw
         lG9PjveImpJlXIeDjngRgHTQxF7a6he3uo4OdlxBxaEZyzRpp/OxReScRSCA/w7fV3aK
         2prvYN0XYtW+hMPitbN6jbFa6YtdHvXx8I7hWw+R9QCHUfGQ28hXzpUctfy0t3+29rBI
         Ps3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        fh=/n+sX58He76+SmSIrZEoSqW0QNNqiR/wA3brd0Bt/Dg=;
        b=XKAV4astb5KnyMJmpPmO0GsjVoZOeed8IqiIquvb4QgFND3k7tFnrGtqF5843wa0rN
         pxmMvD77BSRb4BaEdsAh9dRXtA7G137PggN2ohXjqyOuAvuVTaUMZIctoFtYvMLhrwhU
         XTqTaiOcHl4hi+jikUi1QIYNqWYSnbc6AyRtQIw13DH3abVrbxnIm0IcrmjCGOlNeBuX
         Ek5GPOZ643i37kKy2RGhijsv6KOJLNuZsVNOkuZk3IgHCi4ejEJ7pqu0Pe09J+yU+OSZ
         JwCM3cmYsj+EFjtLPi9Ht/oGHL0lt7w49Bo9qYu1L+tOnl4WPtrO+DKE+yGNhdcCf70t
         5dcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564506; x=1798169306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        b=HlmqLwBtrwrpp5aHIqBm+RUa4Ke4aoK8HD+V44N0EsUkNX/BOnO6JkZzWY8W9+YKpn
         7TTg91zJCXaXSIRLt21Kmr8g/f5+fQfcaldVctGkAFsU3O/XRfoKG0FAVG0ud2Zzd2W2
         33mawKEP3QIAsJcArPmIxe0cm51Xs7FVfZZGDHy890usZ42oNFSrMfhm97LX9VbL3tN1
         DRTQoVeX/hS5ADejEoOv9X/5uzxdL8mF8js9Uv4zujpwvOQ6K0BCBaio0AG5IDLBH/sG
         IwK9VqMF5mu0+BTIF+J48KN7Y4EA9F3E/9FT+zIT/AL2YQXQn4+E1XYUo252mMZv+ETc
         M1ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564506; x=1798169306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        b=hqoQBwMDX4lCuTjLm2UP3MQW9pNzzeQLxtOua+WIELHaynp0GzGAoviz4I/jXKD0I6
         7lhN95GonX9UCmkkwZ9SXuxUIbE5wO1po3+jqPz13pe8ngOdZeY+tocWmggPPTij6XeI
         ot224m+mvFkLLoRMrXqHWidcagWBtT6Rcfb6i9FeFcMVPBmpYzOi06uHGb74m0R9xhzV
         lVfETtIzzSvk/ylprUwNAyp72UfO8DUruMPZddAf3IjwI+FMlhjhkr2mvw3lJRDnK9rC
         jb96waxkkJP2EItZ0I9mIbI7x06NCJq777uiz2cjiDnX1CH7iYhgAeJFN3w1K/44OElG
         iwag==
X-Forwarded-Encrypted: i=1; AL+hErHoLw92vVtaTxZKcHNFo0cn8bwsi+u6knAZpV6F8cfxxiwNlR2yLO8om9DVLFdQT+UyoiT7N8qHJ3k7nt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uESPKs6ppCH4gCsqOKHbQJq4MQsWidbq1CZBVun1bgZ5yeO5q7x
	MAWRQdcJiGUrtR2B/IfEB6n1b7Lng2zN4ql12YsZhRAsJW9MFdjMOkJXa5odm8xpFnfyl+X+XY5
	8v2KcY2pivPOe8BU2FEtVf055mOsSVgi804fRJJrb
X-Gm-Gg: AZFdTZfH2KSzBWYmNRy1GdXMpFrV/dZCJNVzCmzAUeA++6LEoT1z7UAliHvv/Zv0QQM
	2kLmdqrSNBArok2Q/Os+jbtPmOiwp3eLuQ7T4xASu6k3U3L+d2GrPkMbO4ZJi8zoBPqFSoeDtgi
	4mGjV2qk2TC0F1yq45POO5mmp77O/N+6eBHmhsnZC1d85lKAdU1cuAxkWti4SNiZu/gU/b5ZKcm
	Uf3+jwS07y0qiCRd6kUIcj4g4qaRgTTSFHuxKgk3OdxzUkDjuhyq/Cb5COqNv0kwehgnceOS8SS
	01LetBPtKJkKXI23mxpTl+9tYPPv566FroKhma8sCT7keNicB/glUEqFuzOdPZ/HIbw/Nvdr1fe
	NPBGWydB48sYahiguiIfB7OUpTs5eFV/dw3wu/z93ZEsynkDyq4zz3xiIWTSgg+BuRv6+u/GjxB
	mG6K0DMY4+yxat
X-Received: by 2002:a05:6808:301e:b0:567:caf2:9540 with SMTP id
 5614622812f47-583bcc3fd04mr743818b6e.1.1797564505589; Thu, 17 Dec 2026
 19:28:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215005556.1027675-2-rdbabiera@google.com> <ayJmmix8z5syh3DH@black.igk.intel.com>
In-Reply-To: <ayJmmix8z5syh3DH@black.igk.intel.com>
From: RD Babiera <rdbabiera@google.com>
Date: Thu, 17 Dec 2026 19:28:14 -0800
X-Gm-Features: Aa3M54qlinE7HnG_gzoRgkOLcmgQHI2ld5y3sh6ujcPWYnm8n_rwnHRefNmG6_k
Message-ID: <CALzBnUGgRe_Txx2kF7+ZnUYHLTR5FOt7ywmadvjbLUEE9kJLZg@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: badhri@google.com, gregkh@linuxfoundation.org, kyletso@google.com, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heikki,

On Wed, Dec 16, 2026 at 2:23=E2=80=AFAM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> Hi RD,
>
> I noticed that sashiko-bot found some issues (I hate that I have to
> always dig out the sashiko report separately), so I'll nitpick a
> little about the commit message :)
>
> Okey, so if I understood that correctly, there is a race condition
> where the VDM state machine timer is left running after a port detach
> or a hard reset, right?
>
> The fix is to introduce that helper where you cancel the timer and
> reset the state machine.
>
> I don't think all those details are necessary in the commit message,
> so please consider making it a bit more shorter. I think it's easier
> to get the details by looking at the code, at least for me.

Yeah, that was my intention with the patch. I agree that the commit
message is too verbose, I'll send out a new version with a simpler
one.

As for the Sachiko review, the stale tx_sop_type affecting
Soft Reset should be covered by Alexey's patch with message id:

20261118-tcpm-soft-reset-sop-v2-1-b6decdc95e66@flipper.net

So I think the fix can remain targeted here. I'll send out a v2
soon, thanks for the feedback!

Best,
RD
