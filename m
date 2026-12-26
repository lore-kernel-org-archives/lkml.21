Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285484;
	b=i0DYFHLiXEZ88JOKTlrZHJfgpM+lcO3x9421fPWdGT58yFf7ZYfQHLt4ml1IWbKyz/3u
	 Li7HKxskypBR6rVZEzQgr61lVhlHjT3q09TXNLRX0kfT70Pwg9B7PJXeOQv4VLrCqFxkc
	 U0sj/16C2h8XrH+bOb9dZI9LKn4/zRIGGuFYeKrhrbFNYOqA3z63gAp6jS3sy19vo+zET
	 eRebB4NimAegI9L6zo4iQXfb1on5rhKPLY6qBF3KuXldZW++ucd//vVFZsZB4oG7LcdUs
	 H7mdVuuuR9bYWf+JSzSznr3Tz+odvuqAPaD4beXUaH2S8GivoztLSRyAj8yQfdhCk4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
	b=uTD5L+syMDk3HIghDF0/tRPFM6NtX+GzLwG6uyNVDD3pwQbuwddjRfjZPM8UpjuGpJje
	 tS94Fj8/hjQU94pLeTsnQvbN16rWAii6Pptg6nOfMQlcRumEtkiJpE0EqrCScw8WO2hUG
	 4eaDh0scvd18px9f3TW6IEhGTOTPKaXhku/ikeOJ6aMz54Njvbr4dERvpiOrYGEbIV8Yc
	 2c3HFX5dYKFGPLzcaGDG7wtaTHDgrjiefyXRo6rhVKtcsipR/NQtonM11Zh0fgRqC8Pwp
	 +dVvC800Xiz8/lpcWNVHLigYneMz3aGStBkY6MDsCUeNO/l+agnCx5hA2HJloEYLavg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDiXr2wG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705B606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A705B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDiXr2wG
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86672d0af34so1856048a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:44:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798285482; cv=none;
        d=google.com; s=arc-20260327;
        b=VWewExCZiQcM/YUaIGANoxsVX075Kiofc4C2tBKgTVe4pI1aSJ3frk09h9mnBLqjcp
         4p0v0MB5q/eFlJxb7YfB3mGLOZCDziduNsrP2NbUBYdhYXlHlglsL61BXq7KKDXcc0Ff
         H5ZvGtatlrjAzaPYPTW42HQnpep+fJoZdoRloZO9GJwB/ljlm6IcQmdEhrMx34YpMRTw
         AI3mW2bnw/an1dn9l5o09tTeK/proV6CdNSRsgzqro4gMkVHaCrVGLxhzKoGeV1uN3Kq
         jbcmpaTpBFTNJ/5D+u/C25MEkgUqiOTwFf/8Uk6+RPxDyNIVU5dgJCj7PJXpEV7J8cHS
         4THQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        fh=lTyA1vbgD/ipYrlyaAjCCT0M1cCjXM/rOVoCjFBpQDo=;
        b=FT2nTtrtrI7Ngyk3CD4iV/uIvnHO34pM5Tllqp6gdbNrkpqrzyjtnvuBFAj7qRKFjA
         mButhWHuwoPLPb1VzFjXZJ49MXkWRzWXk8G6ykiBmL9c/vZkfHKUp97JJRNy7Jbgmsyw
         /2VR03rsWR1I/ThFniMpFvjFNzsBSWB1Byl4fFX5r4UCxmxUS5ezak0lk56oARjUkpms
         eLmIFr7ih/V9V/j3k6FR8J7rK5q0RZhNh5h52q9/rPgZFoVec8cC/jD4CdXXRVkLpsJc
         w1nvMSJ29iRJGyAr+8uon/aO56+RHZ2Z9htiewKl7X4aGS+sk70Fv7/EkDTn011BdK7L
         9jJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285482; x=1798890282; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        b=UDiXr2wGEq1ElqqEO++JJVEOgJGR/jK5OQU+H96MgdgxnsInXksjq3OpVAl/bHWP9r
         SHfcKBCA/U4lMQAD5FPLl0kdll5ibvII+fIBgm1SfwIeIRjMlCJldFoCTskvMfUXp3ik
         Ubd+rcXehKb6fZorubfBubBp24+LZ71nNGZQ1GrCmFKKFb+WPy7RYDEEkavqK0gpoZv1
         M8sv0guKNHMmd87k1bu38Z/6hvQXfQehk3yWBYSFb3UdSmXFLK+p2WLpcNDY3/eFz2zZ
         Y004q4lG/4bbVniQsPIOSbG1yDWivCP26id/PiIBS0NkRio9QMUvL5Uxhb0kR7FGqTns
         zQiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285482; x=1798890282;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        b=fUZ+uP+4Srsryja7Q/rd9ufO/E8c1DwJNh+9yIfr+CcmOZ/IE6pGYh3EbxFQeGZ7Ap
         Yy1TWpWtpmr23s8NrN+GOUREWP6rFNTCaRHiLXzo7MErix3h/8Vqc7patYkaCfy1RDb5
         AgbseI0ofJRxyzF6N7Qu39s5FvrV0DECAjy7YIDR2a0g6IBdctvmweRIeGQ4MUJoISnZ
         bE8NFbKzKTqamV8TtUXAX+1nwFtUXPVfYc6m70HetK1cW4MRs9a7UlbhpnROO08apRN5
         6xiySR+SFQ9gS82BeLlhiHX/QpzKYMaJ4soVViK5QMHqInw/6DqsxBweYgpWE92yPixc
         UNlA==
X-Forwarded-Encrypted: i=1; AL+hErGxb0uFHq49PoJBvpgQCxXQgl1CIle5X0T0Gg1bDmquTP5IY7US+iMsbic0X9UuDNz7hhgVA6IvhcDdAx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv7oHvuxO9ECJJzKO+PIXENDiZJ0oJ6y7k+dwkQp+pI6Yu+eeb
	4isXkj5ZwFcOu5YqhGyLaUCHkCeTPz2/9D9UgiQFFD9VlMPo1dsTdp6q7C3jl0R4/CJhvq96roO
	J1sThnafCw+OwmhHZ6nOMzPGCJSDf2+E=
X-Gm-Gg: AZFdTZfDYPs4bIxakfoRYNmGCO0cxUGuZ29Yh8HBiRAhDdZSbQmuIFxLh5rgNwVy+9E
	LCTO5VNK6vx1ehRwmvaJy6FHrqVU/yNCvI3T42Y5Bk08lTHK42KnxWANeWx4TFnBJd4XTy3nkme
	99JZgv/QC7NorHcJH/8t22PWGiJuzDQ9k2m2l8zb4vnFELQVupNHJk6f9tM90ygSP8nxj7ProGJ
	Wfm9PtGs5VUiT5Nqd/9whFHtYZJ+gil22kZoOBwuZDv9XReKhEwxrVUbZZ8J+RKh1o77hKYoHa8
	zEUmyDI4HLfIM4btYl76KpopaQzNl76Yl4dBpNXnGtI6AaNDCinNOBCds42u55/nMp5804eM2ZA
	yfh2CAkld/v/Tn4gLlPmp9IoO4NtBROOToA7sFes9/qXT6zZKBtinzWjd
X-Received: by 2002:a05:6808:3c4d:b0:586:e203:66b8 with SMTP id
 5614622812f47-5899d9d1d90mr11674586b6e.37.1798285482531; Sat, 26 Dec 2026
 03:44:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?SmVzw7pzIFJvZHLDrWd1ZXogR29uesOhbGV6LUN1YWRyb3M=?= <jesus.rguezglezcuadros@gmail.com>
Date: Sat, 26 Dec 2026 12:44:31 +0100
X-Gm-Features: Aa3M54rxFCry0mi_mEUtuIMHgD7PFjEuQmOMq-Ackl0RDDaKqN5HR9LGYyaHQUo
Message-ID: <CALLhKK=PUxo4ByfM4f+C2HHdcP2qJLKZsiDPzjx0kRPSTjpGmg@mail.gmail.com>
Subject: [REGRESSION] platform/x86: lg-laptop: KEY_UNKNOWN on Caps Lock LED
 changes since native ACPI events
To: W_Armin@gmx.de, matan@svgalib.org
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Since Linux 7.3, lg-laptop reports KEY_UNKNOWN each time the Caps Lock LED
changes on LG gram laptops, which makes the LED flicker and end up off.

The firmware sends an event when the keyboard lock LEDs change. The driver
has no keymap entry for it, so userspace gets a stray KEY_UNKNOWN press
from "LG WMI hotkeys". On Hyprland this starts a loop: the compositor
switches to that "keyboard", whose Caps Lock is off, and clears the LED
again. Caps Lock stays active, but the LED says it is off. On another LG
gram the same events also break Korean input while Caps Lock is on [1].

This looks like the same root cause as the Super key problem fixed by
9e60bf3fb734 ("platform/x86: lg-laptop: Fix input of super key"). That fix
does not cover these scancodes, and mainline as of a79543c10b20 has no
entry for them.

Hardware: LG gram 14Z90P-G.AA89B (2021), BIOS T2ZF0360, x86_64
Distribution: Omarchy (Arch Linux based)
Kernel: 7.3.10-6-omarchy, gcc 16.2.1
Driver: also reproduced with lg-laptop.c from mainline a79543c10b20,
built as a module for that kernel

How to reproduce:

1. Run evtest on the "LG WMI hotkeys" device.
2. Press Caps Lock twice.

Result with the mainline driver (only the scancode and key press lines,
Num Lock was on):

Caps Lock on:
type 4 (EV_MSC), code 4 (MSC_SCAN), value d000006
type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1

Caps Lock off:
type 4 (EV_MSC), code 4 (MSC_SCAN), value d000002
type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1

Expected: no key event, because no hotkey was pressed.

The owner of an LG gram 14ZD90R (BIOS R0ZH0330) sees the same two
scancodes. According to the ACPI tables of that machine, the event is
0xd000000 plus a 3-bit LED state, so 0xd000000 to 0xd000007 are possible
[1]. Only 0xd000002 and 0xd000006 have been seen so far.

Why I think it is a regression: up to 7.2, wmi_notify() reported an event
only if the keymap had a KE_KEY entry for it, so unknown codes were
dropped. Since ad873d634095 ("platform/x86: lg-laptop: Add support for
native ACPI events") the driver calls sparse_keymap_report_event(), which
sends KEY_UNKNOWN for unknown codes. This comes from reading the code. I
have not bisected it or tested 7.2 on this machine.

Possible fix: ignore the eight codes in wmi_keymap, like the Super key
codes:

/* Lock LEDs changed, low 3 bits are the new LED state */
{ KE_IGNORE, 0xd000000, { KEY_UNKNOWN }},
... same for 0xd000001 to 0xd000007

I tested this on top of the same mainline driver: Caps Lock no longer
produces any event on "LG WMI hotkeys", and the touchpad toggle key still
sends KEY_F21.

Limits of this report: only the driver was from mainline. The kernel is a
distribution kernel, not a vanilla one, and it was tainted by the
VirtualBox modules.

I can test patches on this laptop and send dmesg or the kernel config if
they help.

I used an AI assistant (Claude Opus 5.6 in Claude Code) to analyse the
driver, prepare the possible fix and write this report. I recorded the
evtest output myself with real key presses.

[1] https://www.google.com/url?q=https://github.com/omacom/omarchy/issues/22824&source=gmail&ust=1798371771759000&sa=E

#regzbot introduced: ad873d634095

Thanks,
Jesus Rodriguez (GitHub: 5d0tal1gat0r)
