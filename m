Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798734341;
	b=DGgmymQ88h7jk1F4Py6IccwUqhz0HWINMyK0piBgVmdvx9MZfzzzjeIRa7LMGUUo++Fb
	 C1kFXNbjFGXWbA4rKwCJZy8V1PkZIeVM6oJW0rgFalyxHvAgMxZchWJNodSp51eFbHKGm
	 6al4ZWC/z3UOBqSXAdPyFOEapm7Bs8Nt+Nxc7b1u+59DiJg1n322AC7J7h+IHblKZ8l20
	 TQNAto9MfILtoE9faFFwggdBwljY3E1jWdw3ypoHp+44/IQtOp4duwbymsULK9HhcwMta
	 ywZEWcVc+7huo9gq7izXLySuZVuRUOyRQNZgzw4vdxPEtw0yO6235f9U9ihTrRLLsJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
	b=iKKSlZhRckNqvFE/VA4LrGjuvqnGP2/+q11NALQHyxAGf0VVmQl+OTkooOI/CZSiZhV5
	 aC87IHDiPJsHiBm1XqSdZL7RYSFo3bRbSS9N3EGoQVQb3VPxsI3Uo0XFnh32pi3czxn0L
	 /r1IM2aGYwNromgJuqnABOLa9ETG1ALxa8nAQkYpwUuOfcUNRNf8fJzK4+8r9ij8KadAn
	 SqyiXQRgTUqB/OHSBxFFxBG5TYf7PbHbprMUC9q1CaEz2GLkDJ9Z7k95JvvhpdAgu9w4d
	 YkiIstn/XC2HpfNQoDwTzxyKiDlG4ffhWoEahD1bFdqtS5DADLYXSPO9wWj9xel++kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDlG2rnD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245D5606A689
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245D5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDlG2rnD
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-5848dfa446cso4621389b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798734340; cv=none;
        d=google.com; s=arc-20260327;
        b=Zfu3ORAyYgkDFOYcWTz0vhBWCJt/kDLXrSjLVIyNl8YMGJmF1mQXzmMEJcEUNyk5oc
         DDiwv2GS2pTWwnKpO8s1kiQd8fpx9nObWtquZFk6zsvgPk/yg7WkmKwWj6CHcl3rt4eY
         2KScXBLeWndNmJXm5T1dwlu/Js19/UBcgWCglYjTaqUFJLTn+U+Qg7WBikaeJV9sDChN
         /UU9WeJ1dyM0NYVAr1PFcuLihyTgy9DZ7RBMXw9r9x2D0VNX1xrPjpNXIm7DR0pk4WuU
         nQ0I370LnSoq7OvPxz8xUPwO6ZmXgHNR+BbhbMGsW4zyXjzv392V5PPpDntCG6nVPgpY
         aX/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        fh=fvD4EhqrDxDBQb37kPl2Cq9cjbfeRzrbpww8uB4Rn9U=;
        b=oKkzSB9IAVga4a58BWToyqynoWt7oAEJnQnrr49VmNT4L19k0e9RIwMtGxd/hl4cX+
         ouKHIxqcNK8oSf97HvkjeQl6A2isOi3Nl0PfYZbWpyv9bRQdRs2DDg3slpU7Xszhfwlv
         k0j7zxnqoNkQbO6jc7VLddl85F8WHAbalc8hLTyhSFNA2LdjJQSTObcv4CJoi5MiaOQq
         q+TxBRbcg8OZP6GjpmkYWwnrgXa7tl/pOJtW9S+a9UKWsWtbHGCNO8hIc+hiKdLpQNVe
         1g9SnJKsWffh4LNWghu/kPLivoImNJAmQmgEs4fhPd7vl0As1ErebOmaXLpYaN0I/f7F
         eDlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734340; x=1799339140; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        b=kDlG2rnDJxLfTp+cjymR9lc1rNAQcFc6APV8wNavmyeGjwGrm5/ntmAAWg2ywbSeW9
         0xOfugGrqVdBi58pWc8UvC0JT/EY1laq8c0gN7cBsz1htWbTOSqmcbuXokgNfuyvMZTV
         DPknEu7ZfnvY7I9jd7RtVZAkBX56TbNwKaQS3/QRnm9KEBOtz0UqrcBGTudE3SZ1VSuv
         KoKv403TkpF7cG81sUbcHMNGWWsF6os9vllU1urxmhp0T8fxdfaRMud90NPNq49yZrSH
         j4rBviK9LwRqK0y5x8Cv1OOtKHXAeuWp6bnBcqPO76tnjYG6t5QeNXJgCeGMN9Zq0KFw
         SMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734340; x=1799339140;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        b=lT9t7alMVUpo8GdBG+BZZXf6zg7ALEL+QUzKt+fIKZWDLJMd/aB2wkaNsUHsD4IPce
         V6hR7H04Tn1RmHxaO0ARi8MIMQ+inyE8PK/IR7+WkWbhGEKiPIPFMDqU9HGF9CP91p6f
         OGLPKi5+atEO/pBWoNeixY63ZBbSEX5FkXOMRqQPzSmxhMObQsgF349yIB5Yf4pk0Qhj
         mr6KUtGz4Mk9RG9t5Ruph0TaITiZ0fFurFX0l/QIH0MfaV8BPxnR4rfyWtAzxEgrX6qU
         qIrx+VIBV1uvTwUN4lEH2jKKqmE0DscNBBqJv6zebWcqRUKudTFWJIw/izZj4lgn2rlX
         C4lQ==
X-Forwarded-Encrypted: i=1; AL+hErG3+SjVPOskCGeTsmfGYxnBV/U6UOa9iEuu0czaGn10m1bJgidx6noSAEXX4YcJnwfaTtgU4nWTujZe1Xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcxQj0xuXf8hdTOVS92SKohb6HDNFPtNjjLHr/B5ILMe0u2fVQ
	J4WmH+hQTAWcMUbOwt82+0WDUTY1TCUY2k4mq0oeuyIUp3NIbx+1YSaakQetjIGonjlHds0Uymq
	Iw+EWcGeDSGfFV9xXYQPEOk643wCA/qk=
X-Gm-Gg: AZFdTZfVDm0cuUuK4cMttpOcOrsOl61Dfth5jAlbTq37e7fd9Vtt7M6oFXs5qhAGfr9
	flv58z5bAlpClSin66u/1NBnxBI1S0RlDQJ+Rcmfuc5Hpi6Zkif0y98ab/25ZKrDEyZaRbtzwA8
	QCjH1Ogmr7+SThA7huWjp7NG1vBg9dBwWsVFes9KIr1+EtD+rlDSiDmvZ/qYWQW6W8HoluzGxwA
	xAkDFPmO0zfw4aZ1jJNnXhlovGUgAl651M60Tlz/VXEQk6BpFPov0YdGOBfyxCn2uLAKvWnn6OW
	hFqRbF/g7Jfx+EJPvQJhOQ7wT6himezMjItn6V/S9ZYq5bNycKXQJ+kEh2C5HOnnN3qPkpOLq6o
	6aEdzO77RzhmYEUPIj8pwMOXO4+sT5UJx/biuM+u5WsDX5/hlPf3HJfrvM47P/rq2Ym+ubxFJwt
	Z1aE7FfoD7vnY=
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id
 5614622812f47-5899c7baec9mr27604953b6e.15.1798734339889; Thu, 31 Dec 2026
 08:25:39 -0800 (PST)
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
 <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
 <CAJ9Dr-ROp9Dpy44==wvMUgaAOkBRSthNWpr7Q8UuHCNpFAP-Ow@mail.gmail.com> <d765801d-6872-4f86-bfc4-cedab297164f@linux.intel.com>
In-Reply-To: <d765801d-6872-4f86-bfc4-cedab297164f@linux.intel.com>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Thu, 31 Dec 2026 17:25:28 +0100
X-Gm-Features: Aa3M54pcLg7xNfvpkiQv-Rb8EKxo8MdD14YKN26fpOez_9Lqb9fc-gJlgeNjYOM
Message-ID: <CAJ9Dr-SEvjwG_Jym4b_5_G5hd8AQBdie9tiW2hBmiXtdarDR8w@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: mathias.nyman@linux.intel.com
Cc: gregkh@linuxfoundation.org, ben@decadent.org.uk, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mathias,

thanks, your questions led to a much clearer picture. In short: the
hang follows the internal Intel hub (8087:07e6) on the EHCI
controller. When that hub is enumerated the machine hangs on reboot,
when it is not enumerated it reboots fine. The quirk does not help.
Not registering the ehci-pci driver does.

Bus numbers change between boots here, so below I use the PCI
addresses: xHCI is 00:14.0, EHCI is 00:1d.0.

1) lsusb -t in the two cases

Ubuntu 6.8.0-147, CONFIG_USB_XHCI_PCI=m (reboots fine):

/: Bus 001.Port 001: Dev 001, Class=root_hub, Driver=ehci-pci/8p, 480M
/: Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/6p, 480M
|__ Port 002: Dev 002, If 0, Class=Vendor Specific Class, Driver=rt2800usb, 480M
|__ Port 004: Dev 003, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 003.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 5000M

Ubuntu 7.0.0-48, CONFIG_USB_XHCI_PCI=y (hangs):

/: Bus 001.Port 001: Dev 001, Class=root_hub, Driver=ehci-pci/8p, 480M
|__ Port 001: Dev 002, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/6p, 480M
|__ Port 002: Dev 002, If 0, Class=Vendor Specific Class, Driver=rt2800usb, 480M
|__ Port 004: Dev 003, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 003.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 5000M

The Wi-Fi card and the Genesys hub are on xHCI in both cases. The
difference is the hub on EHCI port 1, which is 8087:07e6. On 6.8 it is
missing, and the log shows this instead:

ehci-pci 0000:00:1d.0: port 1 reset error -110

EHCI is always bus 1 on 6.8. On 7.0.0-48 it varies: I have seen it as
bus 1, 2 and 3 with the same kernel. I have seen hangs with all three
(with bus 2 on this kernel, only one of the runtime hangs described in
point 4), so the bus order alone does not explain it.

2) xhci_hcd.quirks=0x2000

It does not help: 2 reboots out of 2 from 7.0.0-48 hung. The parameter
was active, the quirks value in the log changed from 0x9810 to 0xb810.

3) initcall_debug

I booted 7.0.0-48 with initcall_debug and ignore_loglevel and the
reboot hung as usual, but I have no serial console on this machine at
the moment, so I could not capture the last messages. For that reboot
I had also loaded a crash kernel and set hardlockup_panic and
softlockup_panic, but I saw no sign that it started.

4) The hub

I went through all the boots since Dec 17 that still have kernel logs
(64, several kernels, including the ones from the bisection), and
checked whether 8087:07e6 was enumerated:

not enumerated: 45 boots, 45 rebooted fine
enumerated: 19 boots, 19 ended in a hang (16 on reboot, 3 at runtime)

The 45 include the 3 boots without the EHCI driver from point 5.

The three hangs at runtime were all on 7.0.0-48, and each one froze
the machine immediately:
- unbinding ehci-pci from 00:1d.0 (the test of Dec 20)
- writing 1 to the "disable" attribute of the EHCI root hub port 1
- writing 1 to the "remove" attribute of the 8087:07e6 device

So a reboot is not needed to trigger it. Before the "remove" test both
the hub and the EHCI root hub were runtime suspended, so I cannot tell
whether it is the resume, the disconnect or the port disable that
hangs.

This also explains the hang of Dec 27 on 6.8, and I have to correct
what I wrote about the uptime. On Dec 20 I had unbound and rebound
ehci-pci on that boot as a test. After the rebind the hub was
enumerated, and it stayed there until the reboot that hung. Today the
same kernel rebooted fine after 105 hours, without the hub. It also
explains why the unbind itself worked on 6.8: the hub was not
enumerated at that point.

5) Without the EHCI driver

With initcall_blacklist=ehci_pci_init on the same 7.0.0-48 kernel, 3
reboots out of 3 worked, each in less than a minute. The Wi-Fi card
and the Genesys hub are still enumerated, as they are on xHCI.

One more detail from the logs: on 6.8 the failed resets of EHCI port 1
come before the xHCI controller is registered, while in the 7.0.0-48
boots I checked the hub is enumerated after that. So my guess is that
the port 1 reset fails when it runs before xhci-pci has started the
xHCI controller, and succeeds afterwards. I have not verified this.

Is there a debug patch you would like me to try, for example around
the port handling in ehci-hcd? I can test it on this machine.

Thanks,
Giovanni
