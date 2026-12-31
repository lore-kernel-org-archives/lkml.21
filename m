Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691703;
	b=D7xlD28QuQr5Kgu2L7ejdjJu9qwftapptnyvEJCBvYM4UVyFNSQpwdHFrl3AJNHndHE0
	 TzC3aBIchRnc1tswgJoh2oOj6eYWip1UrU1haOOloQxM4Lo7EYpPGdmE5uVJgJ1mevxJ+
	 JjLya3jWvPAUrBUytbWgXhcmQqEtMulU48YxJ780rhNGmdoyEjt9VmN7Hv37EaVAvzik/
	 igimK5Ybg47VgQbovVR95sgYoaka2nO0CtZzjBwNbBcyvoIjqiHFtnV8obbgKZkCZYgFI
	 6i8pF8K6wtlh7jEY/xSqqI2AUZWP8sJGZXYP3HOzxozJ/NRxHv/0RPzK/TXFY+CiEaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
	b=pktpgeJrhKqVO0tmsOT/IgWcrBbxs5pVm1B1cjXPogeXNAzWEYD/RlPRaPD2SICPtVoJ
	 /W6xpWdNP2U3KcfsCK8kXpNYlBNX1TH3dje0uwI5ARXzfvs7kawu65Obg/+eGlGIXB6Ol
	 rnwPlWNmfVaNT0relimZsXgZcMsll3bDhCas2A/boSDORo81dhVJe7hA4+wO/2nGOu2dL
	 s94dNVgnSmgMhes7bYVlQioCcuFcvYV1wMaZXP1yTsOelrGPrI2nwJAEDV09sCHK3y2lP
	 nK7Yhf7PXjXPpg1Ikyzj9USr5/IzNzPeXQudhdkYW+gmiN227m5qWa7Kc0ngDqziJkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWYztIlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EBD606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30EBD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWYztIlw
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c2e8ed67acso54824241fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:35:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691701; cv=none;
        d=google.com; s=arc-20260327;
        b=dc3C2XURec0s8TWTtMln0qSMpFZw+6yMqA89PiuyLYP9v74Te0QjOotu7hWRr0Hpqv
         gvRLH1ATidX/l/J6cKF0mjZqq3unwX/Nj1OI1P64VauFsBvbSX3f2TOnHqAcjMEwB0j9
         MPQuKZd3MSBPDICmlTC4af1GmGh3+cc43BK7wAeKlU2XQKlEaD0gXM15RmWQmrprm0rS
         n2RU4W1TqN/1wzKduMcdnG/RC9Hd2GbhHF1H7f0QeYkxMjv8eQuXEM2mtgeZLqXznpx7
         tOc3OEH31sRFLl5fE26t+MAlQ/i2wvYthCtEVr3kVBrUAVdqY8qCWVa95IeHF/xXaimb
         XsWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        fh=5apabuoPoHhBe2aEqj25qd8jIfPxpk3ojPyuZY1hu0w=;
        b=DF2lJSwKi3R0wzHxBw4K1XCcpJSLBbMu6Md40+RHFZdVrDrHsAD7Db18B+fCQyY1Uo
         1ASkmOrBlkOmFjcuqSlOYQp0Af3J+zuaq/uCk0C+zAaP/47E9m5rWXYZvAxbljBSrZb0
         1l4f2LIWRHUn5A19w0wL8DTmZ7u4Y32OtE8Wbg73rapwln4v+5eO1ON9bFWohpO1dPnz
         n1BtRu5mN/pYngse8Ot5VkE4KRbW9I2ZxGWoMCUvzUafAvqV9P8CcxWpU9jpHh6mHe3y
         fqX2+J2gWivMGfhEFTHq6ZY5YoNKdq2BRIVtVFibWKmH+NhWaNAE9MVc3LE+lqyxB1iP
         oqFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691701; x=1799296501; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        b=iWYztIlwxcF6LNq4hw5ta6BM21/86ctZVK5zEmUpmcxn45mr/Ce3tBm3DUYWGCQvVk
         /vrHmTP05gV7F7tir+ZzarmTKRV9K9LKeAkgQR5j0qSFDMFruf8dYlyrau2VD/2TFi9/
         uJvnRgV7biK80db98ek097pokXiXGkrZdncwsIqJjnkl9Mt1VaCiHmEhw8cH68d/GicS
         4h476Wb2Bd7nDoQ72pdDQrBiJvlR+MyPkBxP1lEa5BMmz8Pw0x+k780A9UC8EVZX7kBx
         +vQG6U/3QYVBwQlVETyw0qOe2yyziL51FBWW9Xxb3PBviMzj/3FaN3nqGVCW69FKYVg0
         rDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691701; x=1799296501;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFKoiXOh0GDU9KhAXakJkpkRrUyBDWxRffHgU11Jq+g=;
        b=wrA60jXD/dd73US6cFhgyklOYWF2zf5X6PDMEZkwBBvo4gx+ZgUBBNhwyBTf4DWwze
         6SwzryFIh9oVRYkS+8mNH68kSmTNkVzdbRhKsRx4rjN+cPgYtfCdcPxg2upQbppFnI1t
         dUUrUniLj4XmIiR5Bpm/7xMGlL3Q1perc8RRe8EltmNBP4NahXTVVnUwtpOLK6GchJqd
         ps5Ywcci2PTSZt5E2V8RR6Lwb4sgKE0SKgQI7YViyN3YROmbCrHNIaomEx7kBKylF3nt
         B5mbgl/+360t2yUGjxRjwoPFJkSkE4SMvCpe+7YKpXgG43OKy+IK+ZOHOIi/3hubvPVK
         mGdw==
X-Forwarded-Encrypted: i=1; AL+hErEKEaY0WDQdxf+jHefLItfLHqDFBQ9a8wA+fzxcCjYz3ilLFK7h3Xbvf7J4IsRDg3L2WFanO6+5dVPbUm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEajoQQK36d2lRCjF/OyYG13vdDNIbEOEU750vvy4qmACazpoMs
	eeM4npTeL/DnJhSAue5EtXG5vrajRwTRFZ6mUgWUv65Qcz2vciVVynPtokX1+9r/dY+G4rn7qlq
	LYn1u6vspoYdRRo/8wCeScl0HzAYzd28=
X-Gm-Gg: AZFdTZcqtfeJtiDNXVtlBLudfAE8KgSUJ9T73+dB1N1FX/9MQlAUgG4a7pqalqLK14S
	9Fc4QjLOxQ2Xft7sZFMSbnjnyhxZSlniBvlSMizWEdOvfefDU8wI3BW1y/neVp9GENdDH5gXYzl
	qqB1yizK1ORMCd6Fp3clNT7lN1LobWm4EGCGQd2NRBI9uiqJgcjBgS8hpVO2VTPjpXzetszjQlG
	VTfSPH30SUyuDTvF0vo05M5WRXLqPQFkbT8yaPFIvk1lAO6pB6VInSoaArMmY0fl9AnXv4/sN6w
	DWZNynpP/YL9UGjPN8IN3w9bDjTiJohRXTMVbIwuVc/iM/ByXGcFS4SWtiHo+B1q/VYKQEg50Me
	uklI3G/DqMB586JJHRi22h55tgOPgg0wxkJ34WBeNXuHukqNYpbrx/JloCT6hyQyko2DK4SDptn
	0+a0wbYKsyEIhoSjU+AB+MUEl5oJwJwCMqN8evuHMZBKbT8fpUmA==
X-Received: by 2002:a05:6512:1309:b0:5c5:c4c4:c131 with SMTP id
 2adb3069b0e04-5c5c4c4c37dmr5269669e87.29.1798691700879; Wed, 30 Dec 2026
 20:35:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:35:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:33:27 -0500
From: Yaohan Li <shunsheng1218@gmail.com>
In-Reply-To: <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
 <20261222084816.1993819-3-shunsheng1218@gmail.com> <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:35:00 -0500
X-Gm-Features: Aa3M54rs0VVyhPmjg5QLWpX9v8myQD7PxLUAPUOi9jXd3SjNxC5WlLkzPXGysuM
Message-ID: <CAGTEBTYmM_9gkYE=QALkb64eE2boT-Z3W6u+nkhGFSRrbiKvOQ@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
To: Oliver Neukum <oneukum@suse.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 11:02:27AM +0100, Oliver Neukum wrote:
> On 22.12.26 09:48, Yaohan Li wrote:
>
> > In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
> > usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
> > before submitting or anchoring a TX URB, intr_complete() does not check
> > usbnet_going_away() before invoking ->status() or resubmitting
> > dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
> > well as the rx_submit() error-retry branch) can arm dev->delay or queue
> > bh_work while the interface is closing or unplugging.
> Hi,
>
> thank you for checking this.
> usbnet is written under the assumption that unregister_netdev()
> would make further calls to open() impossible.
>
> I am sorry, but is this assumption wrong, or are we talking
> only about drivers like acq111?
> I am afraid that is a basic distinction we have to be clear
> about and also mention in the commit log.
>
> 	Regards
> 		Oliver

Hi Oliver,

Thank you for the review.  That assumption is right for the normal
netdev ndo_open() path: unregister_netdev() unlinks the device under
RTNL, and I have not found a FLAG_AVOID_UNLINK_URBS-specific exception
that would allow ndo_open() after unregister_netdev() returns.

The usbnet_going_away() check I added to usbnet_open() was only looking
at the pre-unregister window between usbnet_mark_going_away() and
unregister_netdev() taking RTNL.  Bundling that check (along with the
extra checks in usbnet_start_xmit(), intr_complete(), rx_submit(), and
rx_complete()/tx_complete()) into v3 2/3 made the patch much broader
than preserving EVENT_UNPLUG across usbnet_stop() and blurred the
distinction you pointed out.

For v4, I plan to strip those bundled checks out of patch 2 so it only
preserves EVENT_UNPLUG in usbnet_stop() via set_mask_bits(&dev->flags,
~BIT(EVENT_UNPLUG), 0), and to state clearly in each commit log whether
a change applies to generic usbnet lifecycle state or specifically to
FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the AX88179A-family driver in
ax88179a_devices.c):

- Generic usbnet state:
  1. usbnet_stop() clearing EVENT_UNPLUG via dev->flags = 0 when called
     from unregister_netdev() on an up interface.
  2. Terminal shutdown of usbnet's own timer and work items
     (dev->delay, dev->kevent, dev->bh_work) in usbnet_disconnect()
     before freeing the netdev (for example using one-way shutdown/
     disable APIs on final disconnect rather than open/stop-time
     cancellation loops, while keeping unregister_netdev(net) as-is).

- FLAG_AVOID_UNLINK_URBS-specific behavior (and its interaction with
  shared queue-draining helpers):
  1. Skipping netdev_reset_queue() in usbnet_stop() and usbnet_open()
     when URBs are intentionally kept alive across normal ifdown (v3
     1/3), avoiding the dql_completed() BUG_ON when those TX URBs later
     complete.
  2. Handling skbs left on dev->done after a normal usbnet_stop()
     cancels dev->bh_work without unlinking URBs, while documenting any
     effect on shared helpers such as usbnet_terminate_urbs() (also
     used by usbnet_suspend()) separately from driver-specific stop
     behavior.

Before I finalize the v4 split and re-run verification, does separating
the generic flag/disconnect teardown changes from the
FLAG_AVOID_UNLINK_URBS queue-accounting and drain changes along these
lines match what you would like to see?

Best regards,
Yaohan Li
