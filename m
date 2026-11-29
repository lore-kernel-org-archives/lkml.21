Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795978234;
	b=uxgpEWCNCRcCZd/PZO9nSjd8EwM6ihHdezfqoB3rAbZqX41I8E89jvNweQxoPS6lw6qd
	 WhYxsoy8PPA4ieH/Qw3WIzbV2KHiKUQ6zGTz3sqz2HpfMEskqpOnHMvSl+V5URrqFBO/m
	 JpC9io4Hyto9c+zmk8WK2adLmPwJXY/PcdsFzRYuVzZZjvC7jOfsAUX9XfwsEmqrIRep1
	 tpWMQmicHYSRGd3+KioxZySwO6HRfCYudCbMOzLoTBPaIwm/Nqb6DgAMzOvrGcGpeG3wE
	 KyrJp5SDUpc2JbHRmea3zz4Kfn4hZcnIc3xrNfVRCORDJw8ProNHCjSLQP999mfsFYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
	b=ZCCio8G+7ti15KBiZJ1/qR7ApOtwZxybNyDhRbzXdzb32ZDVL7Aa79ztUp+t0vWaOZ9B
	 jtXMKoqvka99HA4JL1hYoUqkEI1eWCnLsQOqryhmWLXSlgIkwePBX3rHq44XxQRW8qpXv
	 JyIa1gcfj9LH5aT9A9N5kIMShmJELNqjN46TZS3LzXhDgMuzEswnJqoZ2pDVhukyDrQSP
	 hwxbu4l/pISP8ko6RyM6doUX9yDzviHhDiZF65vsEvV8R0avtlAZugRIyyGJYJSG97c6U
	 6ZaUl45b79+vCJwjzsk+emk5Fq5aYRwQjO6TzmCzcnC+70rZrZoQS8t+y3ieCgxVAdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHJmcMhY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C775606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C775606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHJmcMhY
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4fb5d96b3so146978777b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:50:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795978233; cv=none;
        d=google.com; s=arc-20260327;
        b=HPdw8q8m0m3CAwfJCZQvsKb6C9FdgJ55ojZt4s8JIMZ5ts7/EthjCkT1mbxroxCMqV
         PXTqT7KrPqN6ERTz2mF1/RHxDVV3QBqL2X/+xTgtl9c66w6UXcxG3I/cPne88CvFe5g/
         Uf0VtupWMsCS+OEXwd8Tum2H37qoaH0S0ztH6SFj+s6JLY4gID9uphGjDrh8T+er7tlP
         dqknqtxx8aiTpYvaVkzc+D+BJDxktctbls4ejJtlh394eSyMHev0NIefCkSrwjIGKwA9
         YRmIaCXxoykiRrHcBDiMgPk+WDApbuFdvf/RgmEXKTwS9PqVQOWqD9el5kszRE/tNThO
         vIKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
        fh=VGabfP/QacW8kI7bLq4qHN1A6ocMkuwAQa3bbc5qX/o=;
        b=fdxB3AFT/MrZrEiBy5xKuiDRKmuOzFZvOsgbaAkbQsX7UIV6EOxxTdVRXKc8p6/n9V
         ut7W22WkWBsNXimQf1PiKqlAzqmJDLMns+vBtwWbOquYu9csZ8vYuf5PlTszK7EXACUe
         r/S73AHs0Osx9a+5jg9OXgaEvXbB0v1UfIWuBcL9JMwc7kICiHPldph4TMqcAo6X55SY
         QD1hJA5lyCGeldEZZDvALDNxW27p7C2n7ABVS/U3DqtLa56q2wO5GsaEkeWpXboyiPqP
         z2q3Yo7Ub38d4Ou7sIdskBRaLrEG6XX+MWAE9PuAjKYH6l2h4xKcYHd78nyBdCwVqUpT
         pBNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795978233; x=1796583033; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
        b=HHJmcMhYyPtJwIL2Xaf9yY7MVAkfksyGcqYw0diDJh66jk8zXtoTbhgTNbtPYs9blq
         DS7yr5EH9bxKFSrtZvtPe71OKJJedJbPr71tj1qQ5qZcXe14ArOz5L7ABumNa70fXp29
         eIYLbzkkNPcJRDZBIAawlHVON9xTWSOo3lrqEikt8JwbIV7Z/UlhXot9ceiwwOzLHAZU
         ois8/B2e9G24ojT5qh1AzhyWN9fh6hXDPHz6r9Fx/3Q/SdFplcK2c/M6wc/tH8PWHyIa
         eemcrMTdLVkv0TmI44LIkF0MVUgsr1ETvO9DfVqonRZBBIMPLsTQ86IxQBsi7k5aGMeK
         69aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795978233; x=1796583033;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
        b=wjm1q8rbQTCZI2SW8xJK6EH2ukeA2yPjTiqYn9qLg8cK4xwnTpK0xgJl6YzDjsIuhv
         uwoCTJ8tFJllmkUYupluFqTP3ff7QUqwxvpQvpFRuFIi65xgTfpy3eWgK6U25Jx2P+ay
         PvgBCaVC3o/xWaMI8kLeq0dqkOs4xPDeC2HcMRwOk41NP89CNl7YIi76BjV5jCfqvMco
         HzIC99VZWw35rca3crA0sWpI+ZE3ErvQ1NyXP3yq9+h3LJJDL0LP7aRyrBQO86+j41fx
         lvNjdt8zAsubHeMwuJTzHRh57F0HbGLfcgAjORr/kjO7PHJwg1lp0oGgoYU9tlqXeIu0
         WdgQ==
X-Forwarded-Encrypted: i=1; AL+hErFB4Yq3ppTr+CLN9XS5DHJmL58RWftthUaLWZhNP63AzfGOILOo+oJ0KLWikMpqIFzQyRR4eAnXCzvbVLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Imp2DghHAUkK7h20IHcuDULEBbrJO5sK5UZNeKeLFwtYVAbAl
	0KWMqmYHyX2ghS6vxuQMiCGkPmIoWVDe8mwQ2OeChdOAryiMfLNARAtnbFTeF/ULidHTCqOBef2
	d2xUkoD8jMUF36usEOZ/o4P3RmkMrgFQ=
X-Gm-Gg: AZFdTZfzFRLi6+svt/EGrePaTRHZe2UVqMRRp3Jwwsu5J4X+V+s15d9cPkK4I2w/xZU
	sbN61/i8j+ElV3iuOzjMh9e0bZr7JFn5y3zIzyeyyVrzkwJbcCXAq4loyuOijIAVdyyt2a2ak0a
	kMLaXi5S2sMA266ceC5xlOOcH4uAhu3N2P8d7UFCMzOihxVbvcNQTfefdoYColhTYWTIIZ0IpoD
	aSUOROoMc1t/GhpLddsLYtZrLHmRDjI35zMUR9QPeDvL59mMwur9VXXPlh7+x1vdCHFeUN2Fn1q
	vzN3jrDxg624Iu45B3oqxITAOUVr0NLSb2yR1KUIFvObJFk7wR/bLNMzl1QI7AzDN5Tb9Swe9OP
	LAYCkFkMInftTnKfLLlyhBoueyGnMuLJupH+uccuMsgZkEq8plikraycFX7rxopf6C7f8MP0Xqt
	gZuIohskJHzQYx8PFvya6E6DQdZT4l+a5X3AHRDlWHwJLD06tK6l4vg4kqhaU/IbaTJJYYlMSOj
	FnefDQ=
X-Received: by 2002:a05:690c:290:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b5201eff64mr124689927b3.0.1795978233069; Sun, 29 Nov 2026
 10:50:33 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 10:50:32 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 12:50:17 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sun, 29 Nov 2026 10:49:40 -0800
In-Reply-To: <20261129132136.1489927-1-aliceryhl@google.com>
References: <20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com> <20261129132136.1489927-1-aliceryhl@google.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Sun, 29 Nov 2026 10:50:32 -0800
X-Gm-Features: Aa3M54pZlARsgMsLDjOSig8ebM2IvnFy5yrEDMNsAJQccBEawzmscLs82MIRk-I
Message-ID: <CAKHwh-GRv-UmSETgfgByx0xrahsA4b1TnNq6K+U5Ndtzbcdayw@mail.gmail.com>
Subject: Re: [PATCH] rust_binder: Reuse the free-index node in the range allocator
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alice,

Thanks for reviewing the patch and for the cursor suggestion!

> Please run `rustfmt` on drivers/android/binder/range_alloc/tree.rs.

I've run rustfmt on the file for v2.

> ... use `self.free_tree.cursor_lower_bound_mut()`
> and `cursor.remove_current().1.into_reservation()` ...

I used that approach in v2. I keep the cursor while I look up the
descriptor, then use it to remove the selected node and save its
reservation for release. That drops the second lookup and the
unreachable EINVAL path. In my local comparison, the cursor was
generally faster with several free ranges and roughly even with one.

Thanks,
Peder
