Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798362564;
	b=oAr/yx3V7evhR7iu7gA46eKVsDMnTV58YsRVKdH7fhdtZsZ8zSnLei2tnbwAYglVuM83
	 6xPlnN0Ygptz+QaRPsfBgBQ17UWzElqgkH8MkEnGkwBy9Bd1E0+xON96BI757Hmx/fivg
	 qIoCgp27uMdsFUeYIuKBpdjUdwZxopDNAk7d6d4qEkd5VYLaJ5XOR8cE+D/pm2tM793TO
	 bhEi9UpH+96TRwiWLsCZ/Y5OhrOEjED+iaifgt55WrBMBQolr+9ebVq3ImNJl/xsA4NKw
	 WXWyXkU5zlxWtzlICP802uduLspv6jVHbuwousFc8txmuT1Yal2GvYWffi3R4YheJ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
	b=2iACGCIJR1kNoyl3mJg6NzyUf3kDbssS0kGBlCPuxXGbMyb7+wy5XMhTE8WXwftaz6UJ
	 Debyj88+HRr8Od/GcqhO2EODSe9cscjvG1IUlcWuDRUjOZe2sYUxyeeDP8J8Erjq6Z65w
	 LzI+Lw8Gtzl5+rtp3fVuQ1ytmA7LrO1Tk88rObW8n7qpwP1XIXRknB60Mr1bFGbV4P687
	 RXjpcT1UvUvLJgNr3kBNvrRmDuQn27QpSR0fPuEaRRVOds1uGTo2kg40jRu5mvI/RDv1V
	 YaRBx0Mng1yGG/mCyPnvy1+GxBCV46vq0syh2KJKfDXBlj7MxJhkEeWXIPeOLxwamGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5ZarmaT;
	arc=fail smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B10F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B10F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5ZarmaT
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-865799869e1so3171322a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:09:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798362562; cv=none;
        d=google.com; s=arc-20260327;
        b=eSHQWL4CVuoVLDN6pHCdjALMLArxwb99eJTmAqnPFnhA3xjDrREk8ZWygi6/aR7qny
         xiLY28QTXD//dntuvT/WaEMvEJK3z6PkTpsqE630t0gx/CGXGDSV2b+4pFBCUz6HBiiB
         FlBmpYR7BRCyMrgao5C9v/pHSxAZlP/RuxUjTC8vxZSY6slLSDmc4qROTr0n/WN/USlp
         io4FfYUk5YBlTMO+EB4+8QY4upUmHNb4cFoCmqrslatHcoXm9Xcc8zubC6eFvQ86sdEP
         2XiUojWUGqK9kqDqT3Z0xh4OrwRxUyXEtyZAsW3ogCAdC6jZMfpThrACz6Nu6ODreYhA
         17qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        fh=mDan02WgZTPgMzJGpLri4VxdPzGNt27wl8f92H0MLgg=;
        b=m9GKSAbZFXN88NI5JysLLxYvuuiHeIxHjiP16TzG3FdCL6wfv7njmCDFqwg9OgFK4T
         lb+R2D8NHbaBhUFSXgYvHxcpBKNV5+5+3HpHmJ2hYs6Q4nwTpDA7OiEhsxO0AkRngJPR
         qbHAuTod429gp5ZKOoiZNX8skU9yv/i4qqUU8cvHiyDcUjrTeZLxEaBdqD/2cysNiHUK
         mFtoPItvDmRALFvkjTKkCnjt7vVZ5DkWSW3b0Hr6Qk7Hz2zi4S1FL+QxZ5P0f56JsFtW
         pz8Mm51suX824Qq98HDrlhMbdh7AqQJq+P8HkOeRUQOa8WWYwI9Y2PmNOld2hLNBdzjM
         kIMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798362562; x=1798967362; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        b=Z5ZarmaTf8v/jw3R3WST9DbFXRcJSWcDPlAV1VvLqRnVG4o439OIo/IP+0rC726zAY
         bPzKjfB+1BU273owLwUwsc7RMGMO2afaJJOmc3FGuscGQFhNBGuLkAuP+C2bWAc2ZkL5
         88Nc0z6+c9LaQex9gcuRjqhSZjM5AhHs4kjD8n/bgt1o2TZiJsfW8Pt7GUsoNZllG+Ra
         mBsHquWwDB+McFOafvYdSDftXi2rktZ+9jDK/yBXtRD5CCtzEbNJ9qIP6evuCnVCwJpP
         +jPdLo/LZs4lSiKUeb8Dwk7Yg1rRShdajywBua8B8m0YI0Cm7drmqniXRe11v+TBY0YX
         3xLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798362562; x=1798967362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        b=KItSxXpLGymxQqPDAqQNR5UTR35+l3mARNBBqHtsM2bYFm6yZr7pTTgrO6P+GoqZJS
         ffNNnahc2WVKRKyXZypxjoiTi6gCohaPVGzPFauxwfmGLPWu3+l9pxJZqcupvIolE6K6
         XCzF4utkQwqXz9Mr0Ss8/DkQR4uetFtdk3y72nx5Yu4Nkp6NN04YyKX7wccT5d9C46p0
         tSpvE2inLM9xmQyTcdtgZvW03begEqTC47/2CVKcLVfsdQvyXO3iDQzt8lPHLfazbPt1
         S9UFZVny0HIpkjWCYhR3OCBvRAA3ZbTFvgbNO9FqhsQA80WGvTDMuknExBQNmIOcjY+J
         QXRw==
X-Forwarded-Encrypted: i=1; AL+hErHKwGdUWptu+ChAN1TBdsYTzoz6hRP1/n72q883t3BOQ9YsSRUwIeWZ5EGLUijxZNort/v06ytJNlVlhw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl9iVEWe4HtQKbNfcyoTpbsUeKcFVRQUtxE2pd5uCXO1+6PUYf
	zpAEDKlWi8BXM+VbV8i9suqlo/oyuHP9s0vyM4h6xVE+hrWb//5vrahpEsombtnrHFblp4BkkBp
	JqfY9zU2vD97/iUlgE8fanre+FxUu++Q=
X-Gm-Gg: AZFdTZcVtpeThihNkht7qbXMqfc7Vj1F1bzI2hQy1D08zf8lz3zgOG1OWA+n/+m5p/B
	LgX9lnNieXeLEyqQkg+/pv8Rg6MTVD3sSlipncteyxbr6Pc9x1UQlagelMww9A7+tAnZaXGC71t
	R0yupXQiiQXQqzkjW1kHRIV3gRhIVHzg2cfOeiPofbWn7m8UMeCI8TSyeAA0wKTRhohIIguR7Ct
	NFSNfzrkPThvkVI0/ZZfI6vuN4zxJYPPZuOySQX+jw5a7P3Dzr2pkwrxU1J963cSXegvMxBbudu
	mUyoGpbbnK7fEmWHpXh4b1eFCj5gjuPQDp0QzcfrB/uKW6PuLGdPPq51OxHiqAQW5eHgiK6SyUn
	Ep0QFwOCBC78zgqbxAKkvQ+1uhdn93sRcNrTd9YfFT5+XiIUztv5KZVmVgpDGEarJNsxJ4VziNL
	epG3nc5wwI3yA=
X-Received: by 2002:a05:6808:1902:b0:4d6:90d3:e189 with SMTP id
 5614622812f47-5899d3b462fmr14028965b6e.50.1798362562517; Sun, 27 Dec 2026
 01:09:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk> <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
In-Reply-To: <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 27 Dec 2026 10:09:11 +0100
X-Gm-Features: Aa3M54qlOTEWeKg8lZ62acfimGyvxajMQPrwfi8oTFm4cZ17rNrlo8BUJMApBbQ
Message-ID: <CAJ9Dr-ROp9Dpy44==wvMUgaAOkBRSthNWpr7Q8UuHCNpFAP-Ow@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: mathias.nyman@intel.com
Cc: gregkh@linuxfoundation.org, ben@decadent.org.uk, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

one new data point, which partly corrects my report: the machine has
now hung on reboot with xhci-pci built as a module too.

It was running Ubuntu 6.8.0-147 (CONFIG_USB_XHCI_PCI=m), the kernel I
had described as good. On the scheduled weekly reboot this morning
(Dec 27) the journal ends with "Journal stopped" as in the other
cases, and the machine did not come back until an external watchdog
cut the power 30 minutes later. Nothing was logged after that point,
so I cannot prove that it is the same hang, but the symptom looks
identical.

For comparison, between Dec 17 and Dec 20 the same kernel completed 27
reboots out of 27, each within about 35 seconds. The visible
difference is the uptime: about 161 hours this time, at most 31 hours
in all the successful cases. Some user space packages (glibc among
them) had also been upgraded half an hour before the reboot. I have
not verified whether either of these matters.

So with xhci-pci built-in the hang happens on every reboot, while with
xhci-pci as a module it is rare but apparently still possible. This
suggests that 25f51b76f90f exposes an older problem rather than
introducing it, which is in line with Ben's comment.

Mathias, I can still test a debug patch or boot parameters on this
machine. If there is a way to get more information out of the last
phase of the shutdown, I am happy to try that as well.

Thanks,
Giovanni Aduso
