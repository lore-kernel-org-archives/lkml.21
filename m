Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960710;
	b=fJSGjpxCk6LIwQ+W8ss3Vx5BwALcTBdPQWV1otE0nIz4pGrpSUFt6DQOaXnpmEHcnL3W
	 G45wQoKI3DkTnkOjf5HxCywYveTO9u7hiskMdSbPRukVV1KMS6EREcF0d0cgqWPXMWG0m
	 LE1RlQzRttocB1W7xyKOPEDQBl7lBB94FJpuFAmnnB4bwWI+j+A1lwVHnaD2mmTnNcF2D
	 yrqrKReqKO1EqccBWbmnofd+YL4AlZibeOb1MfNdUPBjaVDfatCwk60yb5JzQiaekwRN9
	 JMqRNdYKWZRbsr0Ayu4jcXOfrshfX9HJrMWvHfflkXd2IpwhIFnZCo+wFqZHn8RYrBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
	b=mnVB/fFoNa3alNMGVb8+gus74ReDD4dBnxHPcoGuKxW8yN+0eIsX35D0jYdCGKqqCDYa
	 +umtSSr+tUsba9UcFvb2eUXBSsjkKSiSMpDKt8q2I9/tJNZPhayQZp21J0Eq0n3m8yOvS
	 4LjeL+QmjDZlpXPPfFfmvhK104c6H52tXctCAVyr0nyj2M9y92JnAYtBhhIbrmAuVz9Rp
	 n9NjopAZiZT2fPopHsA8m980ykbdWJvmWDf/i/V7GTrbvKyfTRIjwcyQ9unsbYUL/JtIc
	 0kjSpg9DMsgOfKbGJzl2JXMbo1VjpPjcK86zUQkMbv4wd7XFuz+RQag2ShI+2fHsu2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Qt1Mt00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E62606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E62606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Qt1Mt00
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67990a45e02so9638774d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:58:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960709; cv=none;
        d=google.com; s=arc-20260327;
        b=AV+EUSC1Cz06S0yO+b6Iny2vBx/vVF/XBr24HKqi09tWRXuY8rVZqa8XdKx+xLyB6J
         3VVTBnsAEZ617iBoXkguqehZLdT8IcZahiXN+/uM3DaajXkmY2JpcZPvdqnrlNBUjxG2
         p5qU9TOLZRcVO2O2T1Gdhgl0KeF6+668ZlfkJFmJTBSW0D41D9wbcwjAK+l5tijImmae
         oHqJ3rNHD6Tb1sOPvmwpT6SmV7ayUvfwAVwUuIqddSMntLJIA4tCsPBzyGrgAGP9GQyP
         pwuzceQE/aBi9mQHggwizvSOh6GZslLDZN6yj2OnHM0Zrg0/F9MG7/j0nVaCgZAjtc+e
         mtRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
        fh=5EkXDtJr+pedsN0RQkHK3OgRtH8kdCgb5ZftZJEQ5Y8=;
        b=dJZLrinoOpFbnxWiU1UtdBMe9eTkT+aJLpaFBtFrKjy1wWJkaVDFwiihU+CgdCUBMa
         GGbW3wJQbl+f2f2333FuN5Sz7AXmGwi5eTCnbmo7xg+F2VuEppuess2lQxMlXstuQK7S
         AzX7Wz/eOMI8/D6voC4XBJgR1P9Lc/gVTAG2R/yq+kknef3pw6pU2Q0novg96uQyNSLk
         Y8gFZwBUzbAQO4NKgCDJYTf4V1H1R9xPisH5PDNjEPb4DFu0kCIV4jAx2sMOXzTEYkz+
         E45YXTEIlAv4jXyDqwgmhMZsZjHPpCdxOfrt8xigIYt3LCfvnSfOKpMEXrCMNHXNLbGb
         VqFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960709; x=1796565509; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
        b=0Qt1Mt00jJnZzvmIVjDAYA9WMLxRReI6Y8XL37bhT+xTJhuctgZ/uuwzxXrn0STqyO
         l82BOI2Voa96mFHnFOfK/9eRoG3EPi4CIjrrolCLrq/MKpUQC5b3ws8CqAzNJ2uGEdOM
         x0S8IvSi6FrXhEkqoyh1g3oqdg01tzItmNCCaDa93zU2xC46cPp4CD2kVdF0eX2dKh0G
         CPKJXgPiSfrapXjcGDaqNncPlvEebT1TMtrd6kQ62i4FzO6TML8ItqKbU0axQ9j2oKz5
         f3bH6GkRRwtxknj8Hi9hp5UMw7oMaChS+3K8aVnlUJIYbhMHguk55sjie87dM+oOG9uH
         UcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960709; x=1796565509;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
        b=dh01YRxQhWlh2H9llSUcHnp17oIOFsvqxM48ijC9ftvIfqxD1819kDsxH2ExBfePq7
         nPpcIGzbk99+0JFqA6JSVPyezFqGETyabAmGdR7EloGgygvxK7IX12Z+p96jfcTFEkSb
         PUB8eGRavL4VniSQPoV/+JwBHLqCDbN2Xu4Rtn6Vos1FwG9Sl4hh1hX8EaCNBlWRWGLW
         /og0A9chPKjQXhYKpLhM8AjL0l2glTGQVZYTV4ryy522iCQXQfm8XCXkGeJF5FrwJ0Za
         qbAlSQC0X5g4+tyD9ydEMnlH/NjhCjfFApqStqqdTGcF69SDn1q64ApZpTQzsF/utLBj
         nB/g==
X-Forwarded-Encrypted: i=1; AL+hErHACYx/J3c2gFzvWFWn9LIB+C7OizrnjmHyIa6sjUar38NBu2usJTd+mGsqnQUZzHlND6FDNcLLZWbNy5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FHaVZLVQmpp2euFLpZBqCFBZPYZR7z83y76UqBuB5knX+BYRS
	QCGVsCJa4zKB8I5ivK9qNevS6nmDro/pGHCvTEHvEhyv3z7Jn+M1ISs4qMxT/Ovv39BhDPKMX7X
	f7fd9kb28rohRMPmrCZ5lsn3hi/i5uw==
X-Gm-Gg: AZFdTZfhj4ZHtt6V5WuvsRfqG75UeSlK7G/elBC9POrfURPbHOJsfW6f9PhqIILftZT
	iaXke9kyPi3z84Al94gqSL/rgEO+snQatyMSSZ4xkAygqmWqC6qYqw3SNGZtTcm+WUHuzR8G6Gx
	WnFQBotAiuph5jQxdfTCQh+mjJ3w5RZ48Uz1YpyVDgHfV99FNcXsLsrZo/xF0Z4yY9Za+In2HM2
	toCZDXOzP1eb4GQ7P/dVcR3htyOW4IAS9vNuobRzSIo3fX8Fo+HbWKzRolElSohR44KbCeeNU58
	ivIKw1Uodo8SpwSZBl65odEfGyt/BndLqCJ5iuYZ20JVNPnLdBGz+RgpYb0foXNfFvebKMjF8CO
	h1MD3lwIXhI7g5qU19Xqd+EtY3nEtV+Z5lg==
X-Received: by 2002:a05:690e:128c:b0:67d:d80e:bc7 with SMTP id
 956f58d0204a3-67df42b4ad9mr14686633d50.2.1795960709530; Sun, 29 Nov 2026
 05:58:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129134257.2722047-1-montrealtango@gmail.com> <179596010374.3305.6692821856668760770@kernel.org>
In-Reply-To: <179596010374.3305.6692821856668760770@kernel.org>
From: Vlad Banea <montrealtango@gmail.com>
Date: Sun, 29 Nov 2026 08:58:17 -0500
X-Gm-Features: Aa3M54qICTvWtjYQJ49-glerdFQrOk5_RPPWAN70pfHErsth4CGP8wgyZzzoXhQ
Message-ID: <CAODTFJTMpixr10N4Pudq8h2SV3QxeeRJaJNV3Ua9kHNOTG7bCA@mail.gmail.com>
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The issue was hit during development: while enabling RSS on the
RTL8125B with the vector-map interrupt model, bursty TCP traffic
triggered NETDEV WATCHDOG TX timeouts. Debugging showed rtl_tx()
stopping at a descriptor that still looked owned right after the TX
interrupt.

Tested on two RTL8125B (XID 641, firmware rtl8125b-2_0.0.2 07/13/20)
connected back to back, in an x86_64 KVM guest with VFIO passthrough.
Upstream uses the vector-map interrupt model only on the RTL8127A, which
I don't have, so the test kernel also had the RTL8125B RSS series from
the RFC to enable it on these chips. Without the fix, a burst test hit
19 TX timeouts in 31 bursts; with this version (ISR_VEC_MAP_REG read),
none, and sustained traffic ran at 2.36 Gbit/s with no retransmits.

Javen Xu confirmed that the RTL8127A is affected as well.

Vlad
