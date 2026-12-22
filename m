Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954242;
	b=s2SPicSasYYQZLD0LSbbPwO8ZRbArPPAQFtRLpIQ2Mh3e0rKgIOHkEjpQdHruotUPFLE
	 jgU9tiGc/l6luJlPAB8ZDEy6BOirgDIJxRSHDK5V1C+MsD4/ls6G9xQ59sp5n7dJxdlyz
	 FyZWsMKQbk7xu5AI64qY1decvbH2Z78NQP85L6xSCttaYHsH7kP1dciXSZJZFHO7oRk6C
	 cRBxAGH0DRu0I+GD7P/4Q2lnmPnt3omXz4EcFLCSzenmZYMhTlxU48jsUA8KDSFIaK1aX
	 /EX3YKigPZvROOLZ5Il12E6AIyP/gmE0gv/pHHhG/JyRPiwI8yhEdkhEK2IX5ikSBiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
	b=NpGUbJP4gBOQ/waWnQBDTFe0WZJaEEa2OPjdW2fMAc/g2rFiBw02k1/+YDa3Xp88Ho9g
	 8KzxY5Vc0gnO0RYYXKEBTl5vsAAfpw2dNAIznnk37LTjw3gSwCOj71kdnTfwubgDHKsq6
	 rH3WSn8+xIJfx76RisO2deEWDDY+y8d7HSr9CEEFLhuIKXbcSL9ZOfsDPwQTr/mimsiWK
	 xldIlfdF0POeBnEaAS72mxtqQUdGGNxpxQIvqyo9nj57y84BMEWi6IEN9CyiJ5PSJbIX5
	 8gYuis+wTsEDiPRVhPOVfsrU0uJKEu6pY6zmTEd4GyxM50DtR886XyVAZ2cUtmgQf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkWfBi7z;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17255606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17255606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkWfBi7z
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso551828a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954241; x=1798559041; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
        b=tkWfBi7zNSxEi++F4xaPLOx7gGYpzrSlPDWZ8orsFX/Y7ASyISQdP1nJoX4gB8AFx7
         o+VTnJuOeJXpVB6g8XR1p3L6vK+eZVfuzsReES8kGAKWYKlIVAVX66rqD7pAR65K/rYB
         4fvOzivcxEa8V/pyzEtZ7IKsoJKlDlbvNp2VPMyrejBoG2Lnfms41Xmz5WUvK8U+vEz0
         e4WPsfrw4WjUXQLJmjbMMKdteVFA9Macj0JOROY122LAsaWxVAm9Htx+T2s+4urx1O+a
         TaBSSjcK/chjQ4LFVjeYoXizFsbcc5wEXnQHn8T31l+GLA6btNavISAIY8pSqsppTI2R
         kMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954241; x=1798559041;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
        b=M97uatC0fFdkPP8iKg0uAKqE0Wvge+ouml6hUEd6LCFQNS2rYHtUorXVHlKEixMYYj
         MvD00e1M+0YRpy+7vTV3KRQQoPUMyw0YSyABZ7Fx+w8dOAH4foOxeQpQbCWWT5p98A+p
         9Njd8HaSDyiFMeugLtU4ei59aTvIwuMDPSpbX+IZ2nnTDXQvAiMU0X/tf+dgn5/eh4lF
         u2mCWy4Ojn/ESFnvWp2otTm9kOGw2tB28i8K2g5Th8KMeMe0vVrltKVkdJAdRiLt5AL0
         YpdrLwoMIzjU4P4OFxirjuEKI2whtgf1vurxEbxBgAQVKrC5F3OuX6jPZj2jDVW12s6l
         GMFQ==
X-Forwarded-Encrypted: i=1; AL+hErFSBUyC8vmWIl4qBtbWJaqVIDLpAXrPUphVYtDSKSrgHsO18J70QAI+VrbJnQ1bVhIheu2FD9b2yVHxvxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0b4kc/irdaXgya3/TlBPzWl8VoWGY43dtm9Whyy4rVShxl0Lb
	DtI7omTd7H9gaq6tIhHEL98jfgO0OPmSZErfGj2KNvYzzoLJSBPB5xsG
X-Gm-Gg: AZFdTZcYNyLzfxIPsEcSwamLAf+KasrwUbhtGlxLUgheyGI2XIZk2W42IVQK4l2fl/1
	+3MO2d6xH8zu+jsIY2eBpvXeBk2rC+xpRFGoQG6yB2XrMYzHQ5hacXJqP3fjqNQTQPb/yTyHIKl
	4anY6mYu8fryHQwx8y5a3+d0Hd7qzpqw7ltdYU47ckBG8yrhhSkrWD15OKFtunnN5AmUpOrR/Bn
	p3BY5kxYfNeHjjLCG+JlY4fu6o8Kl3GFbKArim1IX9u0rAiqE1Nd6z7cMZB1FXRq86ZcarUuDCH
	DCkC3EAj2DA2JV3t9/hsqumJP2Yotu8M0Qs3sWjS2utxEQTd613qW51tQRj1Cn2l7vsrZeUydS6
	1f4pusSAoVqrMsB8IfvOWQEqpnxQdrEg8HPCe7CAodNYgaA7UbHUoNlqw2jYeCEamRh+3cf5cMH
	2BmonwBsj7YAr9CFOuSvBGRc0roZ2Jf00mPRYWqewm/lKRx42NMTQfGRLCkj9QAIrFi2f6Z5m/3
	iYJXlWYFAsIi/7pTJsWn5Niwg3pjMnXzYBz6o+MEqeYMiUo/kJChxKpXB/J0bfBJDskASJDltsU
	s3sPeCAmwQuBlsiacXU9nvq0QwLZ32/rt8ol1vmNQoQv3Zz+RaxzmDx3YZy0hqWbKXjOyevOcb1
	WI7NcYkQ11rw4so8Nz7EMk+3kEdAC936SCCyYWus=
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3bbbb7c652fmr2659622a91.38.1797954241164;
        Tue, 22 Dec 2026 07:44:01 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8696489b3a.52.2026.12.22.07.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:44:00 -0800 (PST)
Date: Tue, 22 Dec 2026 22:43:55 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261222154355.dE-Fo%mhudan21@gmail.com>
In-Reply-To: <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
 <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Steve,

Answering your question about October, and closing out the AT suggestion,
because this board turns out not to be able to run it.

On what changed. I can rule out two things and I have to admit one.

The kernel is not it: both periods ran 6.18 (6.18.44 and 6.18.54 behaved
identically back then, which is why I had already crossed the kernel off).
Receive steering is not it either, which is the one I had money on, since
the wedge-era runs and the recent ones differ there: rps_cpus=2 carried
2.7 GB and 1.5M packets clean, far past the old 30-43k-packet wedge point,
and rps_cpus=0 carried the rest.

The modem firmware is not it either, and I can say that with more
confidence than I expected to: ATI reported RG520NEBDFR03A04M4G on 10
October, AT+QGMR had reported the same build a month before that, and QMI
reports the same string today. So the same firmware was running on both
sides of the behaviour change, and both of the two things you suggested
might have moved - the kernel and the modem firmware - did not.

What did move is the userspace connection manager, including a send-path
fix for the kernel's qrtr_tx_wait blocking qsend. Before that fix the
manager could hang in sendto() on QRTR, and my notes from late October
record it doing exactly that on this board - though during a different
failure, one where the modem had dropped off PCIe entirely, so I cannot
claim it was also happening during the downlink wedges. If it was, part of
why they looked unrecoverable would have been the manager being stuck
rather than the modem, and "needed a modem reset" could have become "clears
itself" without the modem's behaviour changing at all. I offer that as the
leading candidate, not as something I have shown.

One correction before it misleads anyone, including me. I nearly reported
AT-over-DUN going mute as another thing that changed since October. It is
not: my own notes already had it measured at essentially 100% timeout on
2026-10-15, for exactly AT+QENG="servingcell" and AT+QCAINFO. It was
already broken then, so it is no evidence of a change.

On getting AT across a stall. I cannot, and the reasons are structural
rather than bad luck, so they are worth recording for anyone with this
hardware:

  - AT over the MHI DUN channel is dead, as above. Today it is worse than
    in October: the uplink TREs are not even consumed. At rest the channel
    shows rp pinned at base with ~13 queued transfers and db covering wp.
    The connection manager's own AT path times out identically, so it is
    not two readers fighting over the port.

  - The modem's own packet counters are structurally unavailable on this
    datapath. The hardware channels run rmnet/QMAP, and with IPA
    accelerating that path the WDS per-call counters stay at zero forever,
    so the manager falls back to the kernel netdev and labels the figures
    as such. A raw WDS Get Packet Statistics is refused outright with
    InvalidOperation. Whatever this board can tell me about downlink, it
    is telling me from the host side of MHI, which is the side your
    question is trying to look past.

  - adb into the modem is impossible while the modem is running. The
    IPQ5018 has a single combo PCIe/USB3 PHY shared between the pcie1
    controller and USB SuperSpeed, selected by a TCSR mux. This board's DT
    disables USB so the PHY stays with pcie1; enabling USB flips the mux
    and the modem never trains. So the one bus that would carry the
    modem's own AT and DIAG ports can only be brought up by taking the
    modem off PCIe first.

What I can still read over QMI is the serving-cell half of what you
suggested: band, EARFCN, PCI, TAC, bandwidth, timing advance, neighbours,
the carrier-aggregation layout and the data-service RAT. That covers
AT+QENG="servingcell" and AT+QCAINFO in substance, just not through AT.

I did try the one instrument that was left, DIAG over MHI, since it still
enumerates with USB disabled. It opens and then goes the same way as AT.

The host side is fine: open() returns at once, both DIAG channels go from
disabled to enabled with rings allocated, and the device acknowledges the
channel start, so the modem accepts the channel. But a DIAG request queued
on the uplink channel is never consumed - the write pointer advances by the
one descriptor, the doorbell covers it, and the read pointer stays at base
through more than ten seconds. Nothing comes back on the downlink channel
either, with fifteen buffers posted and its read pointer never moving.
Frame correctness is not the issue here: consumption happens in the MHI
transport before anything parses a DIAG frame, so an unconsumed descriptor
means the device-side client never read it at all.

That makes three channels with the same signature - DUN uplink, DIAG
uplink, and the hardware downlink channel at a stall. All enabled on both
sides, all with the host's descriptors queued and the doorbell rung, and
the device consuming none of them, while QMI over QRTR on its own channels
works perfectly throughout. My guess, and it is only that, is that the
modem's own userspace bridges the non-QMI pipes to its USB side rather than
to MHI - in October I found an AT bridge on the modem wired that way - so
with this board's USB host disabled there is nothing attached to the far
end of either pipe. Checking that needs a shell inside the modem, which
needs USB, which needs the modem off PCIe. It closes on itself.

You are right about M3, for the record: the endpoint here autosuspends two
seconds after the downlink goes quiet, so every probe I ran was on a device
that had already been through M3 and back.

The practical limit is quota. This board is a test unit rather than a
household router, on a personal SIM, and at four events per ~65 GB a stall
costs roughly 16 GB to catch. I am not going to buy that without a reason,
so unless the serving-cell data alone would tell you something I am
treating your thread as closed from my side. If it would, say so and I will
find the quota. Your patch stands on the D50's
evidence and mine stands on ring size matching Qualcomm's own driver;
neither is waiting on the other.

Thanks for the careful reading throughout. The self-recovery warning cost
me a day and your confirmation that the D50 never self-recovers is what
told me it was mine alone.

Thanks,
Muhammad Huda Nugroho
