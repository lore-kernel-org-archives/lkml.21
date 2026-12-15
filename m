Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346423;
	b=nOXtlacYeGTdHJFNZOtU9o5G1pMeE11VmDT9jJbEivsO5th+HVeqT0aWSxTW1esRALnv
	 AVqpuP/rTs6+AjYBJ9XQm2gMJQUXWgQVMyXPOLG8K5N8WITu+fxh77Hd8xl+ny4blmZhZ
	 gCsF4jvxQQtlWPMWJiSfiE3HSzUbbZU+Q0Q5gFFLCxIlKYPByQS5A0FgVxdaLWxQKX2Gd
	 97fVbmcfzubSCz3rgZjen2jJIEj6dedsdEUkDz58So4VxQLnWAJkYbDIIQ5VMHMXWZvC1
	 VMAkNqb8GGvkiUcJ/nWFmmHXLv0cmhcWu7so4cRMPBiZ2XL1GV7peHID0cpSxD4wJ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
	b=vxqR+yTeTe7QVo6kyo5//dBggl2GabX9bpPnFpEH/NOTAVW+VMJ5bSCn6GbT6BJ3h/8B
	 EE6G+UfZnz+KOVJv00wNRPE1dJeJ7BqvUnzbTKzdZz06xIgiLMnUoUsCPJPKaZ9TD1zo7
	 LLHqDkU8DxEjtorJNHe8fNHHe0vqq5vTGFzaBlK9h5DJ7KZiDN2bWZ6A7n1PcGYJdF5pK
	 IT6Mg4D6jgMHaY4RtYAfqQeEbEz/FY+zcO7tph5KIMENkSm6l8kULezWLQb5VIfnwUfqI
	 0QupMzMKziQ14cfcML5gQgKUOXw6FQLdu+5PzwMqm7j69rFLgQJnJXK0PbeyetKDeuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=O8sEwUbp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D966B606A689
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D966B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=O8sEwUbp
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03abeb440so6649711fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:53:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346421; cv=none;
        d=google.com; s=arc-20260327;
        b=G6SNoXh7nN8zdYLYhysUjiYgP1uxDVjLB34/P8dMlew7l+01ZNv5PhdV++uOK6bXf4
         9UavtfuucX+mog/hKUY+wlCZX/FYUiUwF/NQaQ60UI2kJMexbP/xAZp4pGdFAT6L6SyJ
         DE4ZLhijbRZimVIfNkictQipvNjJt6KSEUGYeKx3qy5H29D6qLgAYrSyfWfSGz6fjz6C
         F8fx0hsw3BZN+W6B+d1G+KecKGb1gkzFC0Em6K/gHlsuxJnZimfoTUOY0fWcStCSVTx0
         TCQXTig4WjytKQWTwPAcwu/2c8btz/mNOlt0daIOt+g3xxdatnd5Aao3rXSH9p3urXrE
         Pr9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        fh=6JgvdaFFkvgO9EN3NCR/m1lCA7F/Fuy5gn8ypOBf/HE=;
        b=fIVe/4XKnNT4iAnyEBbq6hD4Qii0xzKTqH3Cmlt8ePW1AIXm0Me0AFMiC8PXYWs8EG
         AKSgvzaOVnUoJDbs0lonRHsS7sp/t6XEuG1c8P9WiKD/Ksj0NfCnxheIhOHY6ER28T2a
         mJF6mO+ET1aOugzPs3XZ5cQi85WHDzsdxIcqlPMN3iLc9dhtrVhMV7rMJg+WGacb9Ymj
         8nU0tHsGT9zGlcd7G1H/+qkFdrM5QM7Z+FrtZhF/0ykQ1XamB1HRblyoyk1Si0kcaavE
         w+xoWcQGx3WOB73s0CC9EbBqf+y/BhE230mLt5LMokdxQZGIHMf82A0xiR/XDAQppd98
         c6sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797346421; x=1797951221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        b=O8sEwUbphvk4/2OIz2V3m3JQXdD4wWlSUzo+LUqRhTuZeOeo6HxeIZj111byYttelo
         FI/N0i5zlYoD96fPNEUAo7xsVgo5BRUSo1dHRpynz+384ARSZDGmF7nphjjy0FCMFz+U
         e2Tpa7Xe+1IzNSXMFGHesYw95PRe1x50Sv7SN9tN9IXAUXM3Z+Eq4PH6qZvLmpz/3dAp
         /z48SivXryPhJ78j9pVzlgqlrOmaRBcSu81w8M4rP29DnuVORbdlSSd+JT5h9QD+K8KK
         UYT4RUNC0E/Cydf+qXrIGQrQ8VotyXFj+lxVwHj0CFpr5VcFRby/dfbPCLcjC4kqojrn
         bxLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346421; x=1797951221;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        b=w4RRPIJbG23/IeNuaFtchSh3ViGpx5e/RfWtDp02O1z8q7MhfTlKCINirxFfBvt36E
         g94VN6yDOcgl/YrJ9LghnVSH5YY75e7K2Ck1uMACnj+FfWsKcEsZwCqACKGuG4rgzXYa
         WvwUQzvHi5LEbgiG1wZohrR3vNd5ZFlNALVCLgGA861Qjfw6WTuj3QfROO1gEvbxjiWl
         TD/Eoew9LA7R3sky2c/Gys8s1z8MLOF9jAe0vV18xsv0yaPM04xlrGq/CBPhx07PO/GD
         3tWuv+OGJeOq15YF++MBm3bZjD26mFCHW9DjIRm81t5IwU1T5ibDoCtWeQJ26X9ISM/N
         TipQ==
X-Forwarded-Encrypted: i=1; AL+hErGIjo5FjVTfCBvwruJf4F3HE7ui4ZRWJZJn/dcPstT1l7rKr/ByIMnL18UpXwcPlUNUqtj8FQ58i6H2yrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUpjWeiU3KTLnmK5jPf3/5EKPQGh6Z6JMKCcUkOfXb5wgGZW4L
	VVfRvlmLxDJ+Ls3ns9RMM3ZGn9h6EJxsDSSbx5w4nYfsFPSfxrBQPQGp04gPV8Np9AFqIc1pPse
	s9DcqSDmF5JTYadbQveYyRnolB5REv8acwNHclx7BeYmMSKu/wodcuGskfWqB
X-Gm-Gg: AZFdTZc/1KOXEw4f1n3SggrtaqmjcFLyrZXnH04I3MtkowS8UGi9v+Q0AI2trZnQQME
	twSjMfiEv5AixBzw1MMnulx6lHxsTfVuesdr8VzANgMRMseTXBPTMkFM/YJR2ij1kaLpyiFKbTM
	4U1Ftpk7nwRLUsHsp71/D/Sd6kJRyYOcBrKkk7TlXNxls83CGgZofN/wECHPbd1qP/AJBtSKicM
	B7jr/kBL1kQEqqT8RMD5RgnTeSacSRMgAySVzha9dlhJXeYDnTRk0AQBmqFQpSt9ohlmI/fDZew
	9LlU2wr9YnsArY/frL+Wzpiyks+VgLC2mjQhqdpSJf0uiYgzKjyXOEOW3nsWUV/DO5ceStkUlj9
	iYmGCGNLt/g8ux461BB4W/uFUbCiUUZrXHAlAP21ZiWJv8smHX3wNQjnckCMnE4CNBLP6cupvy3
	aXsmQ=
X-Received: by 2002:a05:651c:1594:b0:3ac:fe79:5a6f with SMTP id
 38308e7fff4ca-3b871de8f8fmr9365591fa.3.1797346420427; Tue, 15 Dec 2026
 06:53:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zixun LI <admin@hifiphile.com>
Date: Tue, 15 Dec 2026 15:53:29 +0100
X-Gm-Features: Aa3M54qvjaFDBknjeAnRlWGu0iAmoIdY90I_Oi6Dvvndwj1eKR_VfCmjTTkpxzU
Message-ID: <CA+GyqeZdUb0DVrXG5EA_A7kEK49f2jf8emX3tv4oyR6SPF3RPQ@mail.gmail.com>
Subject: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS enabled, kbd_start()
sets the lock LEDs of every keyboard to the lock state of the
foreground VT, not only the LEDs of the keyboard it is called for. The
input core calls it when a keyboard is opened, when it is uninhibited,
and when a process that grabbed it (EVIOCGRAB) releases it. So
connecting any keyboard, or ending a grab on any keyboard, rewrites the
LEDs of all the others.

This breaks the LEDs under a Wayland compositor. The compositor owns
the VT and drives the LEDs itself from its own keyboard state, which
usually differs from the VT's: NumLock is OFF on the VT by default but
often ON in the session. When kbd_start() runs, the other keyboards'
LEDs switch to the VT state, and the compositor does not write them
again because its own state has not changed. Those keyboards then show
NumLock OFF while NumLock is ON. Users press NumLock to "fix" the LED,
and that turns NumLock OFF. This happens often in practice: remote desktop
tools create a uinput keyboard per connection, and barcode scanner
applications grab and release their scanner.

Reproduced on Debian 13, kernel 6.12.121+deb13-amd64
(CONFIG_INPUT_LEDS=y, CONFIG_LEDS_TRIGGERS=y; every input*::numlock LED
has [kbd-numlock] as its active trigger), with KDE Plasma 6.3 (KWin,
Wayland). I have not run mainline; I read the code involved in
mainline 741be8d29b7e (after v7.4-rc7), and it is unchanged.

Reproduction 1: grab release, no compositor needed
--------------------------------------------------

Needs read/write access to two keyboards' event nodes (root or the
input group), python3-evdev, and the VT holding NumLock on:

  import evdev, fcntl, os, struct
  EVIOCGRAB = 0x40044590
  a, b = "/dev/input/eventA", "/dev/input/eventB"   # two keyboards
  def numl(p):
      return evdev.ecodes.LED_NUML in evdev.InputDevice(p).leds()
  def ev(t, c, v):
      return struct.pack("llHHi", 0, 0, t, c, v)
  fd = os.open(a, os.O_WRONLY)       # switch A's NumLock LED off
  os.write(fd, ev(17, 0, 0) + ev(0, 0, 0))   # EV_LED/LED_NUML, SYN
  print("A after writing off:", numl(a))
  d = evdev.InputDevice(b)           # grab and release B
  fcntl.ioctl(d.fd, EVIOCGRAB, 1)
  fcntl.ioctl(d.fd, EVIOCGRAB, 0)
  print("A after a grab release on B:", numl(a))

Output, with A a USB keyboard and B a uinput keyboard: A's LED stays
off (it stayed off for a second in another run) until B's grab is
released, and then follows the VT state:

  A after writing off: False
  A after a grab release on B: True

Same result with B a USB barcode scanner (HID keyboard), the case that
applications grabbing a scanner hit. Taking the grab leaves A's LED
alone; releasing it resets A's LED.

Reproduction 2: connecting a keyboard, under Wayland
----------------------------------------------------

1. Log in to a Wayland session whose compositor sets the keyboard LEDs
   (KWin here), with NumLock on in the session. The session's VT keeps
   the default NumLock off.

2. Connect another keyboard, or re-authorize one:

     # echo 0 > /sys/bus/usb/devices/<port>/authorized
     # echo 1 > /sys/bus/usb/devices/<port>/authorized

3. Read the LEDs:

     # grep . /sys/class/leds/input*::numlock/brightness

   The keyboard that appeared has NumLock lit (the compositor sets it).
   Every other keyboard's NumLock LED is off, while NumLock is on.

4. Switch NumLock on in the VTs (setleds -D +num < /dev/ttyN) and
   repeat step 2: every LED stays lit.

Output. The scanner is a USB HID keyboard and the RustDesk keyboard a
uinput device. The Logitech LED was already off from an earlier event:

  VT NumLock off, before:
    Newland Auto-ID DM13 USB KBW: 0
    Logitech USB Keyboard: 0
    RustDesk UInput Keyboard: 1
  after re-authorizing the scanner:
    Logitech USB Keyboard: 0
    RustDesk UInput Keyboard: 0
    Newland Auto-ID DM13 USB KBW: 1
  VT NumLock on (setleds -D +num), after re-authorizing the scanner:
    Logitech USB Keyboard: 1
    RustDesk UInput Keyboard: 1
    Newland Auto-ID DM13 USB KBW: 1

Analysis
--------

kbd_start() is the kbd handler's ->start(), which include/linux/input.h
describes as called "when device is open and ready to process events,
and also when device is uninhibited or when a process that "grabbed" a
device releases it". Its own comment speaks of one keyboard:

  /*
   * Start keyboard handler on the new keyboard by refreshing LED state to
   * match the rest of the system.
   */
  static void kbd_start(struct input_handle *handle)
  {
          tasklet_disable(&keyboard_tasklet);

          if (ledstate != -1U)
                  kbd_update_leds_helper(handle, &ledstate);

          tasklet_enable(&keyboard_tasklet);
  }

Without LED triggers, kbd_update_leds_helper() injects EV_LED into that
one handle. With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS, since
commit 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED
states"), it ignores the handle and fires the triggers:

  static int kbd_update_leds_helper(struct input_handle *handle, void *data)
  {
          unsigned int led_state = *(unsigned int *)data;

          if (test_bit(EV_LED, handle->dev->evbit))
                  kbd_propagate_led_state(~led_state, led_state);

          return 0;
  }

kbd_propagate_led_state(~state, state) treats every LED as changed and
calls led_trigger_event() on each kbd-* trigger. input-leds binds those
triggers to the LEDs of every keyboard by default, so the refresh meant
for one keyboard reaches all of them.

The compositor cannot easily correct it either: KWin, for one, writes
the LED state to a keyboard that appears and leaves the others alone,
since its own state has not changed.

Possible directions
-------------------

The refresh is still needed for the one keyboard: after a grab is
released, its LEDs may have missed trigger updates made during the
grab. Two ways to keep it to that keyboard:

- Inject EV_LED into the handle only, as the build without triggers
  does. Simple, but it also overrides an LED that the user has moved to
  another trigger, or to none, through sysfs.

- Refresh only those LEDs of the handle's device that are still
  attached to a kbd-* trigger. This respects sysfs choices, but
  kbd_start() would need to reach the device's LED class devices.

Workarounds until then:

- Give the VTs the session's lock state: setleds -D +num < /dev/ttyN
  for each VT. Tested here; every LED stays in step.

- Detach the triggers: echo none > /sys/class/leds/inputN::numlock/trigger.
  Not tested. From led-triggers.c, removing a trigger also switches the
  LED off, so it stays off until the compositor next writes it.

Thanks,
Zixun LI
