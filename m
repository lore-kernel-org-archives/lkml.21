Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797752644;
	b=mq7cjuy3nyQaLd6Rg1b/+3iuxq94lqJeQAK/TCNFzGUd8DRSpYfz2xWxu6I7Y8oVKn35
	 RQFqcNvYAI6JI6eKpb6H0Svd1Sd9D8eC1ghE+HsUriCO3NAvWNjd4TOKjLxsSp+utnAdo
	 3JIQATC94ORKJpHatXbvXvUDcNBFG4xxpt+oIh53m+I8P+hsoAdQawQgMSL28Y5nZdYDy
	 KXci7vyDkoWHjaSGrdvfHEHDIL65kr+sYeInvgkAtTZybQRrBMIGY86VNy7OU7k/CQYGq
	 YehDjgswDAsZ1VlV+k+Kp4mVfNA2cGMKIiSMlbmxWqzEEcyYVz9KJUQ5L5yOUqakTOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797752644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
	b=IhsO5t5YsF+58R33MKllp8KdEoeFBBcTUBkQpdG09Llnl884ngPv6oaXNnDOvd7Zfk/i
	 F7k8/hyjbydtyIfiNVy/kwZmc6tjBYnIt8ftgTvHrvvDC9phw2a2itSzb7nISmNwvawDN
	 52bc9RGz3lbkHUJnL5ptASWbh4qBq4bQ69Rc7CE+/mPTZn4CtFa741EXMqrsyS1yBGkgY
	 Z7ynGqmtL/+5viGFOpiVjwVrOZVrRTbXN+0/GJVsQNn8ck/3tm0+AdIo95O0CZuTVGWyq
	 kUyfBOryUGAXqJT+mIQ8W+6JXdWY3nj/l/RoIzUmu5qqEsb7eySfPRMUOTqaiDUtYoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG6ZzvrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79601606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79601606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG6ZzvrS
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-563a0462094so1814278b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797752643; cv=none;
        d=google.com; s=arc-20260327;
        b=JJ16yhmIaN7mvJJg8T4AYQmUWFvEK/6lXl2hkC2Xg7U1SUDAbxyQF3Aas/8HxvT7UP
         i/IVVzUASSuMdJi6dxTnp0iQI1Z4bWMHC+WUjUYarHfrjSArzxhoOAcc07QvQucULiF2
         3KRq/3xzDuKVmqEn5rUblIDAtfRUBsbxKEyoiGgsPHpXJHIqUkbbY5ukfqBwvavU/WJt
         YChNULr9/6RxlUAk0fYyhipCfOlP6ZDxiLgn0q1UIIApsjdBYnEqkdICabx2xEq61Q+i
         qF0bYZDVreMLqu5dWVBcIudHHA9oXnCQoRv2Otq6CUsKMZRZqbU55itgydvi7U5fYuSV
         KtxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
        fh=4OmsQAE0JALA6DuybCNCfkSJieob+lOV//ewMU0hgdk=;
        b=R0Ewv0wt6axrjSfHxlK6PqrOMlj9ohkHjIg26IrFeBZ8zFz7bmzSLhELuyZU5BCpXJ
         GnRuz7ppjsMlURY+w+tK6DRHQ/cOOJnKoe7JlnAxuNXRAoyTE5ayXQ7tSIe66Rg7U2/b
         x7j4iPlfbtpeHCGGrmWChdBwjHon9NMkkVkqgVd3PKGwSbuRdGruAOzRcnp33q5oER+Y
         NUI96Rqy1n2OE/mkDom7cgu7DRLcbZEAiCKEPA43/7apqs3drHQ3mwTrWdTMgCxDhsKq
         DDgW8X6duYyD9uozza5OtKxwr33Bd88TAOVvdNRoNwpL4E1R8PfS0nDAQUXPjsmDO9F+
         CFLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797752643; x=1798357443; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
        b=yG6ZzvrSIhy7XwqMax/krtPUu+5fsYiRAKfHNzSCluY/t2t19EOs/HzIdAVgj5Lm42
         Ln4cK8yw2j2UDmaTIA4VYTwTwpRfXgoXSnNY8hEcZ5jZe1O0SJ3lNN/cIu/fR3lqhzo6
         ZRaylyBQ/9H2x5STdS3yBj6Lew3TLZvUu4rBlSuzTreZomop553QD2wkwVZurkHd8Yvn
         cqh8zU8BOKIVLZ+SYx48Ifw7au2qpPiNxT5lm/J3JFRBWUqP0l/DgYkpLDuUZ6UV/T8V
         c8aUWmg9iBGNyAr/l4IGag1bavXdL33tuPfrYaPjJzj611whbyppz1YK7q+3dUCodgNY
         ZmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797752643; x=1798357443;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
        b=ZD/VDvVV7n9iFN741np9WeygLkg6AwpnbmCT2pS9joc0q8ZXjjPkFme2hp+F8BscDx
         sBuDhBHnB0pcHkPWj2f5StAs0N5BZNgzamqEXdYylZTx7Q+Sr9jJ/NB8KIlBcGE4uwaq
         oJ3wAbrdLrFdCP4AwYfoRPsv6g2QAqCdzkstzpbVyAuqK3wgMYEpFT5Ku6RnSgAjz784
         vZmyEAMOVoUJpTWfD2JsyH2kLJWVLBEeGkR22UDXHz6IyD6O4c7TIyMgYpRNp4gEwEKN
         x3PpExHqwl1Gu4WW6cZm5W8ZuyI679Pqjbjx1yhY2RH7q+4DFMJJCTfKtzKK0zfX/teN
         OSJw==
X-Forwarded-Encrypted: i=1; AL+hErHiaG0MjdG9zfI4VMd2/v+cf8lKIjU0YEpq6Kr5KteWQaHfLQeoHXrpPFsjZ68LL7vOB6temMWtSjchRsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uESc6hIO89BPBJhYou2+nGFF1ob4OP1+Zp3ko4+QKoU9iCk+W8j
	Ri6esZ0cZZd7L7FwxsKUBVMczIPG7gJfHMG+xk8GgnvfAk++duKNE3Ru0xRbiRlPg8djDvWN/H9
	O3BneWK9PGSk1LUces9ZUFVZFBQXx3QBaiw==
X-Gm-Gg: AZFdTZd+EPI7rm8lfVsCg3lm+BI24QKCoQ0sA67IDPOs+Cv1OHNMVopsM6ptBlWNf+R
	woGzTAoU3z+xqEtOkzR9YB0yGvqz4ojyMYL4cg69oGzT3/oVWbZ0atVL8mgScHe3X/xsQZrgHw0
	L514m42nT3W751gE4KX4hAVXzapKX49ISIRyCl7oeaQnJ4WN0yRaYsga2ruo+E8Ho/ibZGtXitO
	8Av4dLvElPOVrlG13cM7Fqhr4iE8pIDxkPv63yWY8NdCuX4VC8AfsZFFPTy4q3M0uPQ7okS62e0
	IfTnkrz99edNIjjah0PWALXDHneS2IOyU+c+CpRKMMGhDXkEOOoePAjg4VU//2fWHmQvbtXPI9n
	nnu9L04FEV44EKxED6/0k9iJQwb1S5XlLK6DGc1rpDbU5vnXo2Id8XEKZeYw4airfSGjNMniFAk
	+ELZajyd+KRvo1
X-Received: by 2002:a05:6808:c3d8:b0:573:7a6b:f33d with SMTP id
 5614622812f47-58542f1ea42mr3181530b6e.42.1797752643188; Sat, 19 Dec 2026
 23:44:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 20 Dec 2026 08:43:52 +0100
X-Gm-Features: Aa3M54qkJbtZxTaWnYkb-CXodLwepDT3fmThVNvzzxwMax2_T3EhESMv1L4cLsU
Message-ID: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
Subject: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ben Hutchings <ben@decadent.org.uk>, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

on an Intel Bay Trail machine (Celeron N2840) every reboot hangs since
v6.12, and I bisected it to 25f51b76f90f ("xhci-pci: Make
xhci-pci-renesas a proper modular driver"). The functional change on
this machine is that CONFIG_USB_XHCI_PCI goes from m to y: with
xhci-pci built as a module the reboot works, with it built-in the
machine hangs. This is still the case on v7.4-rc7.

Symptom: the system boots and runs normally. On reboot the shutdown
sequence completes (the journal ends with "Journal stopped"), then the
machine hangs forever and never resets; only a power cycle recovers
it. A kexec reboot hangs as well, and reboot=pci / reboot=kbd make no
difference. It happens on every reboot.

Hardware: mini PC, DMI "To be filled by O.E.M.", BIOS 5.6.5
(05/06/2019), legacy BIOS boot, CPU Intel Celeron N2840 (Bay Trail-M).
00:14.0 USB controller [0c03]: Intel Corporation Atom Processor
Z36xxx/Z37xxx, Celeron N2000 Series USB xHCI [8086:0f35] (rev 0e)
00:1d.0 USB controller [0c03]: Intel Corporation Atom Processor
Z36xxx/Z37xxx Series USB EHCI [8086:0f34] (rev 0e)
No device is attached to the xHCI root hub; a USB Wi-Fi card and a
Genesys hub sit on the EHCI bus.

Distribution kernels: Ubuntu 6.8.0-147 and 6.11.0-29
(CONFIG_USB_XHCI_PCI=m) reboot fine; Ubuntu 7.0.0-48 (=y) hangs.
Booting it with module_blacklist=xhci_pci did not help, as expected
for a built-in driver.

Bisection: mainline v6.11 (good) .. v6.12 (bad), with a config reduced
via localmodconfig from the Ubuntu one; each step = boot the test
kernel, then reboot from it. With the same .config, olddefconfig gives
CONFIG_USB_XHCI_PCI=m on the parent f35860242548 and =y on
25f51b76f90f: USB_XHCI_PCI has no prompt and defaults to y, while
before the commit it was capped at m by USB_XHCI_PCI_RENESAS=m.

A/B tests with the same reduced config, the only change being "default
y" -> "default m" for USB_XHCI_PCI in drivers/usb/host/Kconfig:
- v7.0, =m: 3 reboots out of 3 completed (53-61 s), xhci_pci loaded as
a module, USB working
- v7.4-rc7, =y: hangs on reboot
- v7.4-rc7, =m: 3 reboots out of 3 completed (53-60 s), xhci_pci
loaded as a module, USB working

So the trigger seems to be xhci-pci being built-in, not the Renesas
code itself. My guess is the shutdown order of the xHCI and EHCI
controllers, which share the ports on Bay Trail; there was a similar
EHCI reboot hang on Bay Trail in 2014 (linux-usb thread "About the
reboot hang issue with EHCI driver on the Baytrail platform"). This is
not verified.

I can test patches or boot parameters on this machine; it is a small
production server, so tests have to wait for evenings or weekends.

#regzbot introduced: 25f51b76f90f

git bisect log:
# bad: [adc218676eef25575469234709c2d87185ca223a] Linux 6.12
# good: [98f7e32f20d28ec452afb208f9cffc08448a2652] Linux 6.11
git bisect start 'v6.12' 'v6.11'
# good: [de848da12f752170c2ebe114804a985314fd5a6a] Merge tag
'drm-next-2024-09-19' of https://gitlab.freedesktop.org/drm/kernel
git bisect good de848da12f752170c2ebe114804a985314fd5a6a
# bad: [4965ddb166992557a25848049f1a70e56050eb7a] Merge tag
'usb-6.12-rc1' of
git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb
git bisect bad 4965ddb166992557a25848049f1a70e56050eb7a
# good: [18ba6034468e7949a9e2c2cf28e2e123b4fe7a50] Merge tag
'nfsd-6.12' of git://git.kernel.org/pub/scm/linux/kernel/git/cel/linux
git bisect good 18ba6034468e7949a9e2c2cf28e2e123b4fe7a50
# good: [abf2050f51fdca0fd146388f83cddd95a57a008d] Merge tag
'media/v6.12-1' of
git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media
git bisect good abf2050f51fdca0fd146388f83cddd95a57a008d
# good: [fa8380a06bd0523e51f826520aac1beb8c585521] Merge tag
'bpf-next-6.12-struct-fd' of
git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next
git bisect good fa8380a06bd0523e51f826520aac1beb8c585521
# good: [b2149f948c2d60880f94a68cc784eeefe1e78b77] Merge tag
'rtc-6.12' of git://git.kernel.org/pub/scm/linux/kernel/git/abelloni/linux
git bisect good b2149f948c2d60880f94a68cc784eeefe1e78b77
# bad: [7de106b768e299400798f995bd7a50b43d4bdd6b] Merge tag
'usb-serial-6.12-rc1' of
ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial
into usb-next
git bisect bad 7de106b768e299400798f995bd7a50b43d4bdd6b
# bad: [1d05c382ddb4e43ce251a50f308df5e42a2f6088] usb: typec: ucsi:
Don't truncate the reads
git bisect bad 1d05c382ddb4e43ce251a50f308df5e42a2f6088
# good: [260126159200c2724dab14dd332f79282ff9721a] usb: gadget:
u_audio: Use C99 syntax for array initializers
git bisect good 260126159200c2724dab14dd332f79282ff9721a
# bad: [c26cee817f8bd9a22bfade20f739ec2fc6f20221] usb: gadget: f_fs:
add capability for dfu functional descriptor
git bisect bad c26cee817f8bd9a22bfade20f739ec2fc6f20221
# bad: [82c7a8166ccc5762e4b8f786c3ac90c379465d3e] usb: phy: mxs: keep
USBPHY2's clk always on
git bisect bad 82c7a8166ccc5762e4b8f786c3ac90c379465d3e
# bad: [25f51b76f90f10f9bf2fbc05fc51cf685da7ccad] xhci-pci: Make
xhci-pci-renesas a proper modular driver
git bisect bad 25f51b76f90f10f9bf2fbc05fc51cf685da7ccad
# good: [f358602425486fce2eac1a9592444c9840557754] usb: dwc3: Use
of_property_read_variable_u32_array() to read "power"
git bisect good f358602425486fce2eac1a9592444c9840557754
# first bad commit: [25f51b76f90f10f9bf2fbc05fc51cf685da7ccad]
xhci-pci: Make xhci-pci-renesas a proper modular driver

Thanks,
Giovanni Aduso
