Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552625;
	b=tExeOP6+U2QJkQaKwyX6lHogzhlyQEUnGqee1/OMF8Nl98UALUXuyowgMdy9xP4TTbAA
	 VOHcKSsdmm/4aArsHjIH7ThCvWKRG45Y0ki1/3Z+WxMhvoU2tfsAheFVAXj+nQY61gIGa
	 G4eCNq2EW4AK3MqZ6ETT08By6klrXgdnNmh7cBGV0y0xbHe6OgmmtCgvdZJWIwfXT/i25
	 fKir651tWbIISNOJHXzGasJ/kKRVsPMIMnF0PGft0lVLsZvNZJpYtFyc6RWTGmFSv3xYF
	 j60wVIUIVnAJFtjwOoIB0SLOvEHcE/XjG/hurZTgkOnjv5OaB6VT9Di+XkQ23zRju6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
	b=bt8rVjvdqzs/2fl8VY6KrmMCNSMQEVxVbhpkCGqoeyU31lU9ZiN30K9pMW+cJ0RBiGuR
	 jrXVPHZ/kIVayv6d0JajdEFyFI0gSe80PWLP+3Njr+9vK8N07+N221jSq1yyq6rO4A8TI
	 /ynR++mwjQuPOp91h3Sgk4e9Ctbh615lpCS6FoN2j6jS/kUJAseLUCH5toZpIGbf9z8B7
	 1LWY7ZNVMmW1rNqH8jqLtJc8ZB7jP5Tn3w+w6cq2Mm/km5nGFD9Por32gQFv5qIabAQ+4
	 wN93SnYSgsOZDX2em1xy1owvjr0enZM/ma4j72lqJ8QwF+o/AS2kpo6zqJCkDz6nKCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGlMiD6Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE179606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE179606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGlMiD6Y
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91c847584b8so27452756d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796552624; cv=none;
        d=google.com; s=arc-20260327;
        b=K9Hm1EkfS3kjsNKNIR1/BIqI7qlsPH/DtxsdlnYfzs/QyGdGD8WS1t4UxTA/WBUThY
         O45A/u2VnlHzW5lrEontXl5Ad4CJAW1cHoTWukoIGIqe2nKTf870/uvdTkOvJBms7m7L
         9y0HgX8tVkbdm5kGt63/EytFOoJxT1FQBXQTqTnS8uJ4kB2bvrQAU3D+iXGeVgT8g5mT
         Sn7ZGgXhmJ4vDcveoBMA2yMIq5kWAqIkpZdCdpbqesDfZL8X+DqGqTc1GLkEd6QtkI6P
         QbltHI2jvzMlPxGYAwRlN33EvMqQJlp7iHNQGgRoWaYMShVpTn3cBwDJPt9faMFacM3V
         9MgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        fh=85Y2W1xounUt62SCRZC3NQmzMliUYKptZOwChiTWAh0=;
        b=DFGfXJ9mqqO6kvyndorhyMyVwQUhxNqhvSxj1+Isw/x2jZX9mvbjfA36jiWRL7D5OU
         6X91WbdEfPOG6hdL/owdCnGEdxBvnRDlbxuFz8MmHH2GmMp7y2ptWEXWVoQyDq9zwO8A
         gvk6odghwJR9O6a6jmP6C3+s3gx2QSU2EbX5aRbQ+oIY5q/m93beid+EBpzJxDMcJaFl
         o+Tz2sdjjYOHkZLQQl9j0zxV69Ug7ws8cOjsgt0ZKcyVb9pM2fa3T/ohiVaY8wgfHrDJ
         fNaguMBsbB/gZ7H2/7gvgRQLEK30SxBrqrQQVsZj1f2I26LmPV1znQOC3BUGEsgaf3hF
         G8qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552624; x=1797157424; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        b=HGlMiD6YngmKkyFJ8NxhDw7wLURJVAkwhex9CSm9LlnEeBau0K/HsFhUzB1u7mjVqR
         9U+kbyjqpI5rzlEZFmOADGXlh+pUr+Pzr5u2kfa/l3KHbZxprnSrgyxbHlhIbqiCXnRM
         gWvtNwDgG6NDCZB54TE4vhGPUdamabRj3QLBOMMAx11mlZDZfJMK0O3XS2h35nnBe6ch
         BbCOhs7Jxat6p8i4435uJFDu8v3qcier3JmpXqQcl+kQZrrhorh8oAM0OWgUJaJmWHQw
         virJ/SXjVSS78PEMLanHANTja4K7tZK2D8w0KmR8/o8/xRztwmc/fxGbgHPn5bAtdGxl
         lDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552624; x=1797157424;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        b=rXnAhMVBjvqP2WcxoIOi8uYFQ+nVwamtKU2PXgwa7V6CV1CwvSE8Qux7/rnn3nF32b
         6G/Ri5YlDaHah0BF2Upj5mHmsUqzFroiUdQFKMQ/EeAZ/Gax0RP6LV2IkrB9C5z1IkeP
         dKyUbve7AtHB6n4wpoX2M8UfJsyAtKNgkXPwAsaVyq7CIymMyXy8sBbSXNArduf9TIsI
         cGqb6WOoDJZEKstGE1WNWHafcZOqeV6qm5SZ3jtR8bCHCJS+/S8n6xWPy24FFRjOwnWc
         0vJ3dKUP08nPNGRGksJBgB/4Ei4oX7B99CFnMrTaENGyMlmOaheUKB/4iU3+o887FVwb
         44+w==
X-Forwarded-Encrypted: i=1; AL+hErHfLBMo27aVjTZtgZFLPTLTrJqE+IDqib+XbtHnr33OndWqU9pCxwfjhd1LehkdC8SmzDmxncWq+H50Gr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9gZNcR2cOMOFJFnA2IdiE9KjyZ6hRbebjPrZk3qJ6DS5TSeuK
	HFOC+IAg2LRp/L7ljK11ElUZgpVrmrpIxgm0Iij+DG+rzqtvsO/YMK5Xe2Zzccj86/tblr+idCf
	SwUcf0bBGjlqXnuiLCIKAn+dY3j4XZHO4STFJgbltEw==
X-Gm-Gg: AZFdTZcPSzaqS5tKPNotLfwYTiw7vAOgYfsGBQ69UjjYbea3SsIuSPGVdO1rkESeAmA
	J8FB+JF0Jux/NsrQYLOh6kzCDhe8CrIDdCjH33Q6DgBwCd2h4hy9U6FAarQhhlUbafXEPbL2rtQ
	Kx/vnJ5oHaUVVkVVWyN514eWovyVULxZXEnhjf54FdVUj9eDFy9jFD4CboP92IsOGOL/GtWPpvr
	ehoU5LhxyoqGlJqRcNg2N5c1aYhZmGd0vHrkJFINS8OaWd+tfcOmBUUwv2jvlW1XM40UFvaMRdE
	XgOZzvGp4efy9R/qp5xYdc2QB5f46BaXKofd02c4SJGOAjRpyG+ZQDiIXvWVgOmd9dA1WGB0j2e
	EZuQ4H5x+NOqGhmPStayu/SHivW5leTBIQidx/GNJ00U9Hh2jjKv18e/bedfmCTiattRuODPMh+
	9i3fkHi6bSt1m/zy+ta7XObCdejwZxnXJWqdjrcG4Gi5OTHssVmVncILVthawT3F+RizBjjPS0i
	ptIgn4yR+rTeMzIQ7/ZYTFWObg+pfT4A0DmM/A=
X-Received: by 2002:ad4:5cc5:0:b0:921:ded1:2bb0 with SMTP id
 6a1803df08f44-921e247e70bmr109900016d6.21.1796552623755; Sun, 06 Dec 2026
 02:23:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org>
In-Reply-To: <sashiko-outbox-252017@kernel.org>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Sun, 6 Dec 2026 11:23:33 +0100
X-Gm-Features: Aa3M54rmHTvvTyDQiDgQ_bdQ0b7zdNHOqcv6-kB9sD5LUxRmQQ1Qw5EMo-YcWUI
Message-ID: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 01:32, sashiko-bot@kernel.org wrote:
> Does queuing 32 read URBs introduce a close and suspend latency regression?

It does make close slower. I measured usb_serial_generic_close() with
ftrace on the x86 laptop from the cover letter (Intel xHCI), 30 open and
close cycles each:

                                 median     max
  stock, 2 urbs                  0.46 ms    0.61 ms
  32 urbs                        4.7 ms     7.1 ms
  32 urbs, all unlinked first    1.1 ms     1.7 ms

I haven't measured EHCI or OHCI yet. I'll see if I can get an older
board with both running and check the 64 ms estimate there. cdc-acm
poisons its 16 read urbs one at a time in the same way on close and
suspend.

The last row is usb_serial_generic_close() calling usb_unlink_urb() on
every read urb before the usb_kill_urb() loop. If you think it's worth
it, I can add that as a separate patch in v2 and do the same before
the usb_poison_urb() loop used on suspend.


Mateusz
