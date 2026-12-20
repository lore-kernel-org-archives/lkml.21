Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766471;
	b=T1U5o9C0suLMJPZSHFgYRcP5XpQ1NNZIMkXgINFTYbQDRaG+rlCJQgnU2MyYXrh+4xmf
	 CPnaD1oIIL5mq3chEpxIuDc7dQqrO2ol8y+6Ccz1eSPNIR3U7FYriEBT98YEOC+nHrne8
	 OT3v2nEYMu9QLIH3+mtX9qgUtEORIScNUz5V50tccKUl6zIaoeCvjwFkw9TqKeOrQDVB5
	 eKUMwOM052rB0b5OMZlIL8t6pOTNJTXiYZBwjUQZolyYt6KQNOhgox3M8OvxQZa0baXAo
	 xizKkwfQ9Jc0AevgffZCJtkwFNquy/2PP6RRNKXeJOOz5eXiEGNuN1wNipLLVJSfWOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
	b=0ePI9kxkQWH3HE/+ujrEUjX9k2gNLSAP7h4/0xU1EjnP0cajK8S26WN1LKL3tXd3rGfM
	 BOKfJ6mrRKSMdLao8qskePn4x5ylRwHaVke+XCWtJOTgoP0jqvP7oLVwJqGpTMj2SK2zm
	 SAiKrz4VLkp9CL9J4Z4/1UyeAJg2G3IOSHkIttalMmFSARfhvRFLpoBkNCpGcZsCSOIRR
	 JcPhRYl37lLgqmKv4UblDoctxb2LK24NsWpNZ6pzHRE232Zp7O9xnsqMcrQ+8uZS1u2fB
	 VMf01//NLvZc7P9sUjNTeNromiYcYPNI9KU6gr571ctcJaCJBLUu/XQcn5VzmGLh69g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsC3wh9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D6606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsC3wh9Q
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4e4a4d77e5bso1308249b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:34:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797766470; cv=none;
        d=google.com; s=arc-20260327;
        b=L6L0L29dQogsj31gz31ajymCk2ESv+Q/Uqb/I3vdBDnlawGArDcwWJAOaBQpYkKUFR
         BJjP3bDXhKkKRmIvMv4BP2RERSAb6VQ7xjTQKHkeGseRn9NUQAIBO5wnJHMSDnm1zCFs
         dVWEJypcDtazfx63ojS8Ne1C+0JGkaSxnIeQ/x85XNKPIq6M+DVyorUEdmmNY4xqiOrM
         DTlKgOfoQVGSaTY+7BXJIpB5HXNqCNMPgQ2VQ3bzNAsrUgUm9Kmbsk0jXl/SLS9/JCxa
         /O4Zin5oLC/bVA0W707H4KPCyuiKqUNZWwY2xZK9uSkxCk67cWXGnpZPulhZbCnShBOv
         AR5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        fh=8aK3BM+ec+cIsf1YDZakCq+keB2+kSITD7Pl37UtkLQ=;
        b=INKL5G4RUaDWkmMGu2VMJBWmX0KTGsAJ7vA20Zf1/i86TZ6ehb411r6WgLSXHpDp9M
         jHUfRdlP9Chx3am/pnjPfpfA/DRwgqcBNdBKEs+QVLmnZExZxv/n7TCjKZHH9W+Rg+0E
         k68lE9ztXlChG042YXcJETKAN60ndLM1Qbiznbf/hv31HHV2fCjYQsR76grazryLo+vf
         3bDQGXmAxelfDet9FOnh+qRdotEfej7GtaDLRrGcdQDOeQebCp2yp56hoOlGG+rz9ObC
         hqlFAeugBSUMswdUVQplvsbOXgOYyP5e5weMGm+VAkZA6LGgoVEnSvXe7Kg0e2/4X3wx
         WPQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797766470; x=1798371270; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        b=hsC3wh9QxX6N75TnybHygpV0iSmm5cvqNsE+Esg2Oksf65Ocd2isvDJDN5vA7nD4DW
         NYoaKTxLOcsWlEGEGx2DYiLshuqxboA+Qn/yuh6avfYHmbtRiG9BuJHF3C50RLMdmvRZ
         nM1N/r3B+ecRxbYZiTAlxrbx+7BhlpwkEXAeyn0BO0eaf2o5kxjC+qm3DPvq7dNFR01f
         7dDOWoR5H3rS1jicJpKmjJnq66LjEvYv100c0vmU4hzF2IIGp2Inrm3YUcl2SRqJjULc
         fjbJGnPe/ZEHopwEbad6PLEeKmQFwgGx4OqV4qhEW8QwZOKNfYFCQJKqFFxiV87Ftjc2
         PO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797766470; x=1798371270;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        b=o7CitNY7l2eJaRTSrw3jqiwl72ASbqttvAAhAUn3l0Imb37a9BM9x4S0QNs3MO3Dai
         TK6k6BXS1y5GeZS28AgeZZ5sTx39RO03GUp2KNqJFGYfITMqpNWphmzOU1GaFgJGZ0Pw
         4xG8y66ch1xYPG2lXg4qPFfaofFVWGCsljAVRHQeSQIocBbS2rfmmU3asnmF0klHy0cV
         dJhD/mtO8HWwGC6QJO6XReeV0boYSOw38HhNbNLvIcWOaT8q6iIYiHoO+U8+EOzaQr0F
         swRSmT5bE2J3oIvVrw+k5Er1/9dxb7gVtXLMh+a2NTuQHTZqiX+3kkhKlO40ApYKrd4e
         K5Iw==
X-Forwarded-Encrypted: i=1; AL+hErFFGbKDYnt8FjakVFNxVRrBQNNxegfrBMJCtU5t0QqtmesN7psbeR1pG8wCnj8R+RyKhYvVu+h33pFAWcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxccRY8MxUePG5dl3oNx5E55K0HihQ+cN8r7UO/4unSLEpdCiN
	+fwOwvx9v5rFXosedVPBhz0cPcaFI5UDqjUZ7wuSQsJ6OrqtwNsqSqOQF+JTxJWE1y8imfHoK0q
	MteB40yaaFLvIWZjrGW1LUFLWx8sNnBk=
X-Gm-Gg: AZFdTZfYWDaihh8RDWggEieLhENdUmNw5EC+gM/J8xnEPX5V90jnv9pNkhHBprCx/tl
	WLTetL2c6+24h9gGvOIj58oe1xmPtkX6NViFJs0XL6yWKvy40CnYbKoozgnEGi4diZi8/338DFa
	c1oIMoayVinXBWFjP5m7GmMgS1KEy/35TkhnG51sEQMSXuucC9nfcQz3kC04tZyy4f3pXiKIvdm
	D7DvvN9yE1qSLn21s129UMTt4h6GrAmZPxeFNo+4HEhKLfK+BiFTKmgoTaHkFY3hKNsD9apTHeH
	a6GxL/ZGlHMRF6hmySLHQdST7ROSt3wbal+q0mQikZAdJD4FyhkaupVF992tpQNyiZcFAVW5bk6
	8lvqT5HbHCqw4xDSF7apBz+xc0akOHRhrWSmYf73vNNIKCq5OKN4CSXWOny+hq3OWrViUQ1wbfT
	ucZX0PS7Aryv8=
X-Received: by 2002:a05:6808:4f06:b0:579:f56d:2c9b with SMTP id
 5614622812f47-584cc74b040mr2925064b6e.15.1797766470427; Sun, 20 Dec 2026
 03:34:30 -0800 (PST)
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
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
In-Reply-To: <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 20 Dec 2026 12:34:19 +0100
X-Gm-Features: Aa3M54rnttKyfeBeJod3n11GqApmsjZ7Bd4hSYVNLk6348lojtg4qvLq-weFpNg
Message-ID: <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: Ben Hutchings <ben@decadent.org.uk>
Cc: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending in plain text: the lists rejected my previous copy because
it had an HTML part. Sorry for the duplicate.)

Hi Ben,

thanks for the quick answer. I agree that the underlying bug is not in
the Kconfig logic itself; I only reported it as a regression because a
kernel configured with "make olddefconfig" from a working 6.11 config
hangs, as described in
Documentation/admin-guide/reporting-regressions.rst. I'll leave the
classification to the regression tracking.

First, a correction to my report: the USB Wi-Fi card and the Genesys
hub are on the USB 2 root hub of the xHCI controller (bus 2, 00:14.0),
not on EHCI. The EHCI controller (bus 1, 00:1d.0) only has the
internal Intel rate matching hub (8087:07e6). Sorry for the confusion.

I ran a few more tests today with the Ubuntu 7.0.0-48 kernel (xhci-pci
built-in):

1. Unbinding xhci_hcd from 0000:00:14.0 just before rebooting does not
help: the reboot still hangs.
2. Unbinding ehci-pci from 0000:00:1d.0 at runtime (echo 0000:00:1d.0
> /sys/bus/pci/drivers/ehci-pci/unbind) freezes the whole machine
immediately: no network, nothing written to the journal, only a power
cycle recovers it.
3. The same EHCI unbind on Ubuntu 6.8.0-147 (xhci-pci as a module)
works fine, and binding it again works too.

So the hang seems to happen when the EHCI controller is halted or
removed, and only in the configuration where xhci-pci is built-in,
i.e. probed earlier during boot. Maybe the order of the EHCI/xHCI port
routing setup on Bay Trail matters, but that is only a guess.

Mathias, is there anything you would like me to try next, such as a
debug patch or specific boot parameters?

Thanks,
Giovanni Aduso
