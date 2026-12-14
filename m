Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247223;
	b=IzdT6A2XBecH47Qt/b2IRr7GSgoMFTsmOAfl6vhffHKrCtl8ccILwupnHmhn1ekhPwXq
	 pemm6udAoAsxUVhuYs0U5RqwZBG2EEY2dEFajb+uIX2Y6lZhe4cSBik4mJQV1vdWiuhhk
	 nSep0eQktciR7pN73LDftXNk4e9fSOGcCcVIbTa5cP/PkAxJmGHTBFfdbupynjC9SkhN8
	 xzNTA2ab97u2MKxBdTC4hm/4RRBVbf9mbR8Z7Sy3mwRRcC91fHWVepTvxVBaEoVteNwC1
	 cY9CPtIG9kDA4fBUFzkMacxWzg//Wkr358WxAtRwheVji1eNb2kwL5Dpwy9rQUNniqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
	b=JveK7Grc4xrPVoNrP8Wm7uAsa1k8ppPETBWnwSGOQPz7N5ACd+HyCpOf6pDfKZUZfio6
	 9fsUrZGpwDetsgEEM27ot6MvE5oXA3mkiLVhhzGeaGkQm5+RrnR2ohVq6qu+reCWNxmaF
	 26KfbmGaxtcDN7IcFylimyu7UEhhzSjHK4KWOLh4feXHInmFyH+PuucPiaLQkBgri+558
	 9/02gMXmidDxUgo1uZ9WObpXi92ab3AO29XToRpIf8kHLBxaigGPy+Z30nbvVNrRwDqEu
	 Dfy2Ay9UBLbBEaQSS2/Bw8fYohkHjghZNDi1VxeNuGJBOp3x1f/eLF9uCkWEln3gGBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNMKlX1n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56268606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56268606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNMKlX1n
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dabd38cdfso2811949d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247222; cv=none;
        d=google.com; s=arc-20260327;
        b=gscqvNAD1RK55vLj3u9Ziigus487RdMSyk/J3y8nlEx/CFvpybmpY3Hch8f/Y1hxT9
         QEwDl7dS2YFMkY4mrSaCPbF437fIn+3I0uXxMgw9MIs0ydgkuYhw5u3vwC60MXsw8VhV
         KcXADszq4EClUnkXSlj3I11g7TI5whg8c8yRy1HqIor/y/csuv5uFByhuJ/0QaWB4BnP
         JM0ZIMWkY7iv9+PUFr71JfrC1OCvaCOXT/Fv/o5WPbTTQHQ4sqftNwnqUu4q6XUsKwL7
         9e6i17TI+huw5jInn65a0A3TZE1hBt2lEjV4L8TEWmMezz7/81tZ/k0fLmDr+l8Jubd6
         Vb2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        fh=iM6Y0anKLPfLdxK1A1+ccMRhAH4rzNPvO0I8zp7W+Y8=;
        b=EGNIWxl8OWs31HtBsUO1UeX2/rc3bjgSOILO64qhbLwpZJLKuQuEKplTQIsgkK3tWO
         TXF+7dGGdRRxM4642X+7Ok5GfSBdFDYJstDUXDZTayNsQqUtQeLZS1btcu2A2zhKQmdK
         d1iD9qgQ4AVbeM5CCgkvXpCPcilekKHRIVymTGdpjvOoUnKl6DwZfvqAE8eZ9ouXf3yP
         lWylQIs+bkOuz7ORWXtfPBA5Q20Y18EhANz+KlPoQfx8EjJ1cI0Sgomn7mLGlnTkhGMB
         8P9mTcaeZuHiw9xm6SS49MpgxiCso5qkjDBcmRTmbSlXW1Ktew4f7cwsCksQ20rmv7nB
         QIWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247222; x=1797852022; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        b=iNMKlX1nZrPrT4qVkouqxYtwm3LsWep4+82AKHcYl7bgJkzR1eXVFMKZjL+x0Xl6HS
         MVvjkpK2zbg8NnWoh1rW7b3mXGAP9aEp6fV3h6NPLRdteC9jocRZKG9EHzMYcV554605
         n7tZ/J6LztGGmjKHBcYgPD5WnHeW2PRIPqSobM/8Ep3ojB56YouEJwF2FCFOEH+JkIxW
         Uih6sRaiOLWgBVP2GgucQMyuIbcMdo7tNpuNskWWj1FIkQUVO+XajO+8fhLns2C+JjmY
         oyEzW0YzrORurHeXEvPRZZDO1E+PPvcDvrOLNSeljBPp8MLig/OsEKT7oqQtpTJtLsOj
         gUEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247222; x=1797852022;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        b=aOXen3Bzwl4cmh0Yv5yF5sb5trW7nLPlCB5MoXKbT4RM6z3mokqgu6wZRvdeTzoB1C
         POhwz7CjqZjZgHs1NDnboSjzC3c3wVGn+dsynWTlbtfBTs5NFAQXMTpWF45FD9vi51E9
         FNCxeJYgke4b5j0C6uyLqB/lSBPsYc4GkcHqt2mm+vkJR16F4FpOdvyYLtUgPz7jQp/V
         rd95n8Vxr5KoVgRs+gDhM6xxbC/3jxPCK0blRlf5d0f6Mg0wSen6N+EM8skKiQlG372l
         yja23CVno5oangOIKX/oT8LstFWMq3CVoZ//iR29+KGobmxYxSynHnwAmRmj7IVAD14E
         2d8Q==
X-Forwarded-Encrypted: i=1; AL+hErEYBxqKCRYUjwW81f0dAjw/2x810Ah5/Exw7ukveDrL0sw6gGNKwQhKaTB1RuNVYj9TJb4emXs1jrHirqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy6MQAhTL9wT7TCo6nLxB0r38i2nNpxRPKuoCXMvWeXuwF3O30
	jdLALSQglHlQR1uJTrdKaZGcuFN2qml66Vm2n+rOqUTa3kcv24PpR439u8DnkDlvFQGggZ6uYAB
	aq/58oKmxIv91I3Z6Rz5bG5OIi/PoSeg=
X-Gm-Gg: AZFdTZes7pYCFa2NaAVeMQeRxpL59RvSy61ytMq32x63B0zsgzXaRsviO692OrE66cz
	6vbhSzs2ytuJTWQpYGsbJokeycrVawz5saYluHChDyUgrFui2jeN2phbU2z583BLc3SnFtZ4z4J
	0Kabh/V3banfwC9WD2s1Lpog4CHm1CELcCn8qXvDzgLwphK/UAV2QjuG4C75ecqUFEaYwJbnIRx
	LlREFbrPSgKTIIG6l3Zt0AWiEUGvxqF66dWMinHye1aqyREcLF95i1N+OgugWXyxBaiN64rKSeJ
	d7MTheFRRAdv1Bw1y6GfsdFCGlDh+AinqLcq6kl/c+U5DKYd8Lwz28pLb/zltwS1uRrLNRZYUoh
	1bdaoUewACK/0HkRNwz1lC+zBVxv5LAnyd2q1xiUjOREa3n7wlOmWF3Dg
X-Received: by 2002:a05:690e:4007:b0:67d:ba3f:a9a6 with SMTP id
 956f58d0204a3-680644a6098mr2764387d50.21.1797247222072; Mon, 14 Dec 2026
 03:20:22 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 03:20:21 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261213232210.DWr8d%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com> <20261213232210.DWr8d%mhudan21@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:20:21 -0800
X-Gm-Features: Aa3M54rmkVJ7jvyBTLpzsrQ_uCMgaiUaUjwOJ5Pa1ocwZI5kxhamJlPIWVoN2jQ
Message-ID: <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

Thanks for running both of those, and for the self-recovery warning in
particular.

I think your board has a different failure from the D50's. Your captures
are the opposite of mine: db covers wp on both hardware channels, the DL
event ring is empty with its doorbell already at that value, and neither
doorbell restarts it. On the D50 the last doorbell on channel 101
covered a single buffer with db_mode cleared, and writing that doorbell
by hand brought the downlink back immediately, every time. Your device
has stopped on its own side. Mine had not.

On the coincidence window: the D50 never self-recovers, not once during
testing. Left alone it stayed dead until a reboot, through waits far
longer than 40s, and a manual doorbell brought it back in under a
second. There is no self-clearing window on this board for the write to
have landed in. Your point stands for anyone testing a board that
recovers on its own.

The thing I am most curious about yours is what changed between October
and now. A wedge that needed a modem reset after 30-43k packets and a
freeze that clears itself after about 40s do not sound like the same
bug. If the modem firmware or the kernel moved in between, the 512-entry
ring was measured against the October failure, and what you are catching
this week may have nothing to do with ring depth. Potentially worth
pinning down before anyone reads the ring change as a fix for these
captures.

Two differences between the boards that may matter. The D50 runs MBIM
over the two hardware channels rather than rmnet/QMAP, and I tested with
PCIe port PM disabled, which keeps any M3 cycle out of my picture
entirely. Your endpoint has been through M3 and back before any probe
runs. That mhi_pm_m0_transition() rings every event ring doorbell on
that resume and still does not restart your downlink fits everything
else in your captures: the device is simply not waiting on a doorbell.

Given that, I would stop looking at the host. Around 40s with nothing in
dmesg and nothing wrong in the rings, to me, suggests something on the
modem's own side recovering on a timer. If you can get AT access while
it is frozen, AT+QENG="servingcell" and AT+QCAINFO across a stall would
say whether it lines up with a reselection or an RLF recovery on the air
interface, and the modem's own packet counters would say whether the
device still thinks it is receiving. If it is counting downlinks that
never reach the host, the fault occurs between the modem's data path and
MHI rather than in either.

I would agree on the soak. Four events per 65 GB would not settle
anything either way. On the evidence available, I would not push burst
mode off into modem_qcom_v1. Whatever is stalling your board is not the
lost doorbell handshake, therefore turning burst mode off there would be
a change with no mechanism behind it.

Thanks,
Steve
