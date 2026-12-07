Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796646606;
	b=QcwFYVVGDFDp8zLtxlXZ/bKtTxaGWywDI9DTg2OcpRncLLB+z3mnTaPxcfGKHgPw7udL
	 dCKSwxjvWzLEFWKPIEcQMt22l8CfxH55fVzdKdbfvofnnZCI8bYJGsvrn+Qs6d4Ab0qCz
	 DAYsz/AtFLhxsFR9r5k0Xcyx72YbUmD+95JKcyRZE25pmBDQoCg97qeH48AZxBC11U1zv
	 Dss47LaIqYL9K32mMKExGTZ0nvRcNuDvoUhjxFELclxlTUy6eKAT2Sob2+8EBLpVmiaZR
	 Q0HQZb0UFqYoNtr2slA7whdJK4iQTLPUCIpAbAiD4LO51gf+DnXxonbcX9gDDr5Mbww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
	b=j8wKf/FOdTBcyvqzl7FtT1Bf7B7/l830i7fkuxxThsVfdy+ADD7KztvZeTUMuM1rXlOQ
	 cVnq4AEF0gujeJ00RmoTJcRIgiNHzuQFl8lu6rSVpswvGJ6BVCBQChGSXna7o1vNAaw2l
	 LpOo+YGNPYaF7xsEBPsYkmv1Ui7w9RI8CBx9GLUJeVWhIap5gANxhWa/iaC5Oy6l1w7zo
	 Uz1nhdNe61yzzG/UiBOOD5i/dGm4hdt1i2ZgNdDl7umOSjuF3yeiwhPFb6sjPYe0Z0wai
	 ZYmrZa9DXYWunao4ITZb+n3iK5hUS+LJA6oYbLqwDqtOlwfBwmKuVW7S+NCtCslUVVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Mpl9lG;
	arc=fail smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60CB606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Mpl9lG
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b03333f826so1789121fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:30:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796646604; cv=none;
        d=google.com; s=arc-20260327;
        b=KCAlaf8X7vMzu02o6IxAu8JFJuoM88PBPdyMrs+apS78/lbCH8VxKLpv+h9S5m5Td/
         VlF9k3ybkzK6m+i4X3aRaBuCmO0rag9UeYFJd8Pj9klurFTTWXU4lEWgK/S9xGntUw2E
         KVICMros+3QZRv3PoXWbczJ7I58xvakl3Tar86tKSZ5jKIhbw7GFZ2UMjLrZMwcJcA//
         R4hjKwATa8gUVnPwZ6FluHobsutPJO4mmsa9hJM7TMekzp8fFy3rM7UiOfYCf0mP8vR1
         0zd866GHgvJexZTFBaTfkYRQ3yfUMIlQKKm00t/9I2/BNwBE3tgxD1RYkhLS0AVYX3Yl
         LopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
        fh=YPzhjur4qv0uIm4I9rlGygeZY58Dds5owKT2ERYyzJ4=;
        b=d/3rVeMqh+GMPbcm/ZmoFBBgbA7lamvlBARGmMAlW/LG6N9lFLKNM4casM9384iyMJ
         SJK6UVyJDpTV/2T0y8O4GorwfFCyr3C7k7LSZYZc0ezlvemnruI4MgYrg9BCKPlWikxN
         N7RY+vqwvT34KYIuJV4fvNb6wtizsb8fQ8e2NkFEDcrUsghwMfzULFWwg6WkgOyQtoob
         WJCi8eozYg0dm+EUMoWSJNZuR/T5qoMbXPwxSYyjC1MSA8cC0Xbahp0GgAL4uUE+hM3G
         lajq6rknDNN1QgjGXUkmWvFaSDYJN3HRW39FE+I26SDvVBi8D8Rl5/4Tb0CnwqsOZ15B
         GRRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646604; x=1797251404; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
        b=S9Mpl9lGpnaJOBWljTsnb93eKaAuwWPBtB6su5ISVOiRkFjkcO789dBpJ3yWM5tnLY
         rHS6vbdh1cNqeU9dK54p59G26Sdwq80kTQM37mnB+mfQBkwdwjay04rHlzCfSoVscuXT
         CgV4prsd5VfuYpxLE090TlblSWuKtrJNqdzHEv29KcDoSCloYaz9HMRU8ikTeQkGh7yd
         oD+ed/xbcwfwClvXeg94ZLjLJgz9lT1gsPdKqRpmo0JMKKviTflBzGMzxI5OXnKyMjnN
         Dx6fqwU6JSGpMWTvzOP9uZqXbUi16v561axK5ws/1QZNHcmo8L5SGR3KWtm0TUrnquai
         2qNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646604; x=1797251404;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OrgVth9I03E1Yaw2bKOOv9i3PWHGnWZe1OsRHrZ/yqA=;
        b=dynVRECEgAAKBfEG1CwGeR5EyGdn11mQZ2xKwO9YAKkQpnjFlJp0Y5cXzqJTIXFmOm
         PuZuegaE7RCPxlQ3QTdH7SUKdgZHSNalL4szUsce2RAGYlabNHTKISttvNdceO9RyyvQ
         IodSnhMdug/0GVBj1AW4AVCChTYYCR+frsIHrDU1cKxjMESadJfmvAoDNQYMZX+H655B
         T0MZwxiy3aOJAIFmGFvSxl51D3B5Nu7AIOJ97zmLhWdePNQvC8FVjBk8zywjpNRWI+GW
         P8jAwy9ZsIpQkYMWmrmJHv/jDsdGkXPmIL7pjiu6nc8qHXLniP8uPP4fCcak21iMWkg5
         Arqw==
X-Forwarded-Encrypted: i=1; AL+hErGT+L+pXD5qe+sUMYn7i2ZrrY0AMlm+HS33Ibh9gdQGnOIilRrQKhUcL8E8XkUsP2lMnv11Hig/+fYwQHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqe3yE14FQkeFParJuYgj2/3ODCoz8r7NEPji3M9nglCaWbRDS
	KD3T5qVKs2FQV6jKqH98f8HgW9d7u2rcXKgKzr43IXlqwpErxDBMtdYMjpq+EhHt1aiqDigaskJ
	OMYDUbg81/0fPoQQi+3udRz71/hO5ZPGqXfS3rawAMeIr
X-Gm-Gg: AZFdTZd4hQug2poWnwDHo/rD7NxQBiXyCdM5bMWCABj4DXLc2/iTRfbBKw1ewDIFUz+
	Ks5QYIOV+dQy4gihmsW25lFjbLGFEStZ0L0nCMMKCgd1oX90+yvSi3eYXlLCBHYvoVzbtymc7QB
	68AIY1DyDONelK677gGrZT4mMsNECP2yaSsrRbLI4NPwaZgGwHW0Z46DmMWmY/Ykf3siNWoYUAN
	oCZ12MxC4msZPGFxpYmlVhJCMLUNbEv+avQsllQM5pqnf+b8E9Rvbk6qXvV/hQKLBRTMDlb4xqh
	1qYjc8rl/lCUmBxj/BThKuvbEHiojdqv6vjr4LFOL9HvO+tmyBDKEKu/cP5AS2CVAJPkEJl0+d+
	424RNFBd4QOJl+NTNjevCMffKjk3+exXz70glGQYImlgImGX1GT6KysmTWzmH/6L6IBe2RAZOpN
	d6PK1bJVKs5eaH/N9gtkDAzFaAbPzD2YScrylI9/dEQErQD3iaZrEvw5d17tubao1sMcIGXSiNb
	ATqKEu6tKj7gP+D3NA+Tw==
X-Received: by 2002:a05:651c:e0cc:10b0:3b0:10d3:25f9 with SMTP id
 38308e7fff4ca-3b010d32c78mr9495991fa.26.1796646603583; Mon, 07 Dec 2026
 04:30:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060647.476-1-luob87709@gmail.com> <20261204060647.476-3-luob87709@gmail.com>
 <axZnjS9WbQ_JSZM_@wp.pl>
In-Reply-To: <axZnjS9WbQ_JSZM_@wp.pl>
From: bin luo <luob87709@gmail.com>
Date: Mon, 7 Dec 2026 20:29:51 +0800
X-Gm-Features: Aa3M54qbTK8V0a5033YrwpAMLAonppIe2N9QZkPfaiufgBO97heIpOA1WPYVjqA
Message-ID: <CALa7h7HR_3ZgoNDZut1xQDENpVA0ex_OC5EUBkU8hv7ArETRNQ@mail.gmail.com>
Subject: Re: [PATCH wireless v3 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB
 resubmission on error and teardown
To: stf_xl@wp.pl
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 09:00:13AM +0100, Stanislaw Gruszka wrote:
> FWICT all this is not true, because either
> rt2800_txstatus_pending(rt2x00dev) is false or we get error from USB
> layer (or device itself after disabling TX/RX).
>
> At this point, I would only consider the patches as valid/needed, if
> I get reproducer for the problem. I understand race conditions could
> be not easy reproducible, but I guess you can ask AI for places where
> artificial delays can be put to trigger the issue.

Here is the reproducer and the results on unpatched v7.4-rc4.

Both conditions happen on driver unbind (not physical USB unplug):
if a TX frame does not get a valid TX_STA_FIFO status before flush
times out ("Queue 0 failed to flush"), rt2800_txstatus_pending() stays
true; and because the USB device is still attached during sysfs unbind,
USB submissions after usb_kill_anchored_urbs() still succeed.

Test setup (QEMU KVM, v7.4-rc4):
- Kernel config: CONFIG_RT2800USB=y, CONFIG_USB_DUMMY_HCD=y,
  CONFIG_USB_RAW_GADGET=y, CONFIG_KASAN=y, CONFIG_KPROBES=y.
- Userspace harness binds /dev/raw-gadget to dummy_udc / dummy_udc.0
  (high speed), emulating an RT2870 USB device (07b8:2870) with bulk
  IN 0x81, bulk OUT 0x02, a minimal 512-byte EEPROM (MAC
  02:11:22:33:44:55, EEPROM_NIC_CONF0=0x0112), and a dummy
  /lib/firmware/rt2870.bin.
- The EP0 handler answers USB_MULTI_READ on TX_STA_FIFO (0x1718) with
  0x00000000 (TX_STA_FIFO_VALID=0) after sleeping fifo_delay_ms.
- Trigger steps:
  1) Wait for wlan0, set NL80211_IFTYPE_MONITOR, set IFF_UP.
  2) Send one 48-byte radiotap + 802.11 Probe Request via AF_PACKET.
  3) Wait for 1 bulk OUT TX URB and at least 1 TX_STA_FIFO EP0 read.
  4) Write the USB interface ID (e.g. 1-1:1.0) to
     /sys/bus/usb/drivers/rt2800usb/unbind.

1) Issue 1 without any artificial kernel delays (fifo_delay_ms=8):

Kprobes on rt2x00usb_uninitialize, usb_kill_anchored_urbs,
rt2800usb_tx_sta_fifo_read_completed (entry/ret), and
rt2800_txstatus_pending (ret) trace on unpatched v7.4-rc4:

  4.211904: rt2x00usb_uninitialize() enter
  4.211914: usb_kill_anchored_urbs() enter
  4.211992: rt2800usb_tx_sta_fifo_read_completed(
              urb_status=-2 (-ENOENT), tx_status=0x0)
  4.212024: rt2800_txstatus_pending() -> 1
  4.212025: rt2800usb_tx_sta_fifo_read_completed() -> 1 (true)
  4.212138: usb_kill_anchored_urbs() return

On -ENOENT from usb_kill_anchored_urbs(), the callback jumps to
stop_reading:, sees rt2800_txstatus_pending() == 1, sets
TX_STATUS_READING again, and returns true to resubmit the killed URB;
usb_submit_urb() then fails with -EPERM.

2) Issue 2 with two artificial delays (fifo_delay_ms=120):

Only two delays are added on unpatched v7.4-rc4 (no logic changes):

  a) In drivers/net/wireless/ralink/rt2x00/rt2x00dev.c
     (rt2x00lib_remove_dev(), right after
     hrtimer_cancel(&rt2x00dev->txstatus_timer);):

     for (i = 0; i < 500 && !hrtimer_active(&rt2x00dev->txstatus_timer);
          i++)
             udelay(500);

     This waits for the in-flight TX_STA_FIFO URB to complete and rearm
     txstatus_timer.

  b) In drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
     (rt2x00usb_uninitialize(), right between
     usb_kill_anchored_urbs(rt2x00dev->anchor); and
     hrtimer_cancel(&rt2x00dev->txstatus_timer);):

     msleep(5);

     This lets txstatus_timer fire after usb_kill_anchored_urbs() and
     submit a fresh async TX_STA_FIFO URB.

On unpatched v7.4-rc4 this deterministically triggers "Queue 0 failed
to flush", followed by 21 KASAN use-after-free reports, a GPF, and a
panic in interrupt once ieee80211_free_hw() frees rt2x00dev and the
post-kill URB completes:

  rt2x00queue_flush_queue: Warning - Queue 0 failed to flush
  BUG: KASAN: use-after-free in usb_anchor_suspend_wakeups+0x1e/0x30
  Write of size 4 at addr ffff88800d2345a8 by task swapper/3/0
   usb_anchor_suspend_wakeups+0x1e/0x30
   __usb_hcd_giveback_urb+0x1dd/0x3f0
  ...
  BUG: KASAN: use-after-free in rt2800_txstatus_timeout+0x2fe/0x320
  Read of size 8 at addr ffff88800d234310 by task swapper/3/0
   rt2800_txstatus_timeout+0x2fe/0x320
   rt2800usb_tx_sta_fifo_read_completed+0x135/0x440
   __usb_hcd_giveback_urb+0x23f/0x3f0
  Oops: general protection fault ...
  Kernel panic - not syncing: Fatal exception in interrupt

A/B results with the exact same two delays and test:
- Unpatched v7.4-rc4:
  Queue 0 failed to flush, 21x KASAN UAF, GPF, Kernel panic.
- Patch 2/2 alone:
  "Queue 0 failed to flush" still appears, 0 KASAN, 0 oops, 0 panic.
- Patch 1/2 + Patch 2/2:
  0 "Queue 0 failed to flush", 0 KASAN, 0 oops, 0 panic.

I can share the standalone C raw_gadget reproducer if you would like to
run it locally. If this looks good, I will send a cleaned-up v4 next.

Regards,
Bin
