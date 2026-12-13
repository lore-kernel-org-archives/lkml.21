Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204139;
	b=SXpCK/df9ID7OsSLbE+//alKjDnJE7GBZICymmoVEzBtPdZdJAaSInxdxxF5KIo1B+BU
	 3JkO0+kMDl/zg56dhXW3t7a1B7p+yD57f+qu0MY1Lmlyly2L5fbQth2Iso15GfU2FS7YG
	 k+424sr4ZwXuD8ndM+gdvAQGtOedb98f6h+LHOEAgr7eee5V6a95N11kz2gM7tc0dfb0M
	 xpeyW554nDIjT7wPG1EekZrN2q96azlKpU+pRF/f3hgbOOmJ7bBeG5wHKR6+6Im+yZd3/
	 vq+ghv+e+l0buv5oAdPg9ZvxlgeGtXHJEYKKGnLaZoAuMju550q8f3katVLQX8kn36Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
	b=oDsd9foAl9/lUWrZf5W1u8SpX5LDappCQd4Q0b3K/X7ZDRVQHDFM2PaH1y827I4f6TEa
	 TX+ZyHDrIKl8r1qj82hKR2C62dKP5D+qbvlALwcB7cUO4j0PXCt4DqsA2bRhSUEWbYpsn
	 dao4gXVF2r+W6j0cEyy/vU0gVzFUMELJIOy5stzqLP0S6rik6L5MjVETEcNwPH306iZXC
	 FdmJ8p8Urdu/maEaQCBnIcpW/Ur4k9m9l6sXokDhygWGag3CNpJMBSB1d5dgzVubFWcs0
	 RwAiYzIquG70uWZnLk1L2DZFMvMCucNe7VOqPGrd1Y/Ek4QY00wsUB5J32jpD9gDA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfhCPIH0;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C1A606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C1A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfhCPIH0
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce12248de51so1018350a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204139; x=1797808939; darn=vger.kernel.org;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
        b=bfhCPIH03qZlH/7+LjUKBhAKn2hCjY7hrQ4s71NmnHS7fDXSu90az7hwmZ3Cu+C9nz
         nQmtZ4J+GVePG92zUsL67hXQzFXpr46OIqLl/q63pq2hYJeDAjaCuV/KLFXVv4sr70R6
         W3V8LLl8vGl6B/AQ6hUlwYuL0nCuk8XaU9uMntpcJONN85Bj1et6R0ttd6URbmTL6MdD
         lH+VaLZDuFPxU0lZ6XhOFxM4H3hozPd0Hma4+EGhq86ITNg0dQV0In9IcyXohd6Ps2cg
         +/neuXEsh57mNV8jVyhZgUVlg9Tm0wLOnvA8PuQnEl/6xfwdznsFBST5BYKyISHKrMkV
         410w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204139; x=1797808939;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
        b=lz5nuxlGvKUtldmczYbUy20OjRqDAv/8X0BjhnnLvIt3DFh4u5bXy5AIBzRVFq0Pls
         vM9XpqHfh3O/mup4ZINIoIxZzdc7HEceqxUGpyS/oczqxfEgN8+cfgQ/bzoUbdU2f30e
         WXWJficfxaIQnKk4c362JN6M49l/181jewBgmsTOTcEtb/d4hL2K/iU6VxKblTNx1SZa
         mLyrkS1KCFNkT+gvQzGliaZKvNgJ4FoQ1SOj01UyqQLBQJjivjAPVN81Pr1AWMxIKR+G
         xbbevAFw/chcSceTsWLScZQPRe6TRBaCjo3KneFvzADGiT/aBHkJO2jiIXxhZDbLm3r9
         vH0Q==
X-Forwarded-Encrypted: i=1; AL+hErHut53wZz5BtPUfuVBk7OKYx39Jl9f+XeJCgHLReR4cKaj44FHo5VokDI0V393G9Qqol2HauNGLGeAhCSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ue17UukZ5VeoS3BYYTFFTHc+PlhxN+DhiJqqPUWisB+pffMIp
	BQaYfXXXr3z+wmeoJM9mebojYgw4Vegp+xp+Yjx8OPSfHB+heaIPThcc
X-Gm-Gg: AZFdTZdPUfSFF1gKj3PW0WtDr11RS+YhB7b7KN/+aojBvuq/1+sLDGSnDJY74ZjNSUH
	9Z3n0AXu1pjwSDaoVkjwH1bfc2G++bYX1BcL+ABoURJNeWBA04/xSobUpxCnW2Y1Tsh+Jyi0wOh
	/s3K34ejKytJjoBFBtxInynX5nY2gujDCVADmndfLpE1eAkuxYFd7/xNzsL8qXv0nExDbhVjz7I
	684HcIQchu/JjbLxQjzHAj6J+cXmqo/jD/ThSRpjQI3RL4HitMRSTL6es6hXbINDEZ6EH6+Rm5w
	7+9iWj2TFUmeQ3jl5K7+5bzG22T9iHG41HxeYxGJVN2BvUgc4ePDxjlnH6HRUplfllz0y9/gu3g
	2ohG45hsFwqkvzDUl5hjAky1ZZhB2S7ei4H+t/KTcgjnfNQU0ZiCr1dT9LGHjKu5oOaliE1YzHU
	a82kzylA2DU60vLN78lbVIddWHPp6cbiBF/d08NmGqHfRvPgxHtNg+NxOqGUvyQfOEcx+mjWYSw
	9mCG5l3MTuszSJbm9f4T0PvAOMPTYMrAZ8HtHfylNlpmZ8eF/JR8l1YNasg4xGD8A8pnRXZwt0i
	O3cHjuq8r815JRvaFO2THsRD3aCWV/kvmAl28F5nFO1zvVKlOzYUpznTHlqJjkvCOAfY1KPuprR
	XHTKW13R2wskPZfYE20M=
X-Received: by 2002:a05:6a21:e10f:b0:3fa:f6c0:3304 with SMTP id adf61e73a8af0-42340b2cb49mr3783333637.16.1797204138520;
        Sun, 13 Dec 2026 15:22:18 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:158:7bfb:5e53:be36:4fe4:d14d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e769sm1767772a12.4.2026.12.13.15.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:22:18 -0800 (PST)
Date: Mon, 14 Dec 2026 06:22:10 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261213232210.DWr8d%mhudan21@gmail.com>
In-Reply-To: <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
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

I ran both of the doorbell probes you asked for on the IPQ5018 /
RG520N-EB board, on a 128-entry IP_HW0 ring with burst mode on. Short
answer: the stall reproduces, and neither doorbell brings the downlink
back. It is not the db_mode wedge you found on the RM500Q-AE.

Numbers first, because the stall has become rare here: roughly 65 GB of
sustained single-stream downlink across two days produced four stall
events, every one of which cleared on its own after about 40 s. In
October the same configuration wedged after 30-43k packets and needed a
modem reset. Rate is not a simple trigger either - the cleanest runs
were also the fastest.

State at the stall, consistent across the three instrumented captures.
These registers are from the last one:

  IP_HW0(101)   rp 0x100424135f0  wp 0x424131d0  db 0x42413260
  event ring 5  rp 0x42475ae0     wp 0x42475ad0  db 0x42475ad0
  M0 / Device Active / MISSION MODE
  nothing in dmesg - no AER, no SSR, no SYSERR

db covers wp on the uplink hardware channel too (in an earlier capture
IP_HW0(100) had db exactly equal to wp).

db covers wp on both hardware channels, so the host had rung the
doorbell for everything it had posted. The DL event ring is empty - host
rp one element past device wp - and its doorbell already holds that same
value, so the device was not short of room to post completions either.
That is the opposite of the D50 picture, where the last doorbell covered
a single buffer with db_mode cleared.

Probe 1, the channel doorbell. Written by hand with the context wp,
upper word first then lower: nothing in 15 s, and zero DL event-ring
interrupts in 18 s (IRQ 45 normally runs at ~140/s here). A trickle of
94 packets arrived at second 11 of the following window, which is the
freeze starting to clear, not the doorbell working.

Probe 2, the DL event ring doorbell. Nothing in 15 s either, with the
link verified still frozen immediately before and after the write.

So no host-side doorbell restarts this. The device stops on its own and
comes back on its own.

One methodological note, because it nearly cost me the right answer and
it would bite anyone repeating this. My first event-ring capture looked
like a cure: the downlink came back 3 s after the write, and DL event
interrupts went from +0 over 18 s to +197 over 3 s, with the event ring
advancing by exactly those 197 events. Very convincing - except the
write had landed about 50 s into a freeze that self-clears at about 40
s. When I re-ran with the event-ring doorbell poked 3 s after detection
instead, far from that window, the same register did nothing at all for
15 s. The revival was the self-recovery landing inside my poke window.
If you test this on the D50, it is worth poking early and keeping an
untouched control, because at 40 s the coincidence is easy to collect
and hard to see.

Two details worth passing on. The channel doorbell registers read back
zero on this device even when everything is healthy - with traffic
flowing, CHDB(101) read 0x00000000 while the host's own db_val was
0x431797f0 - so a zero read at a stall is not evidence that the write
was lost. And the MHI endpoint here runtime-suspends 2 s after the
downlink goes quiet (autosuspend_delay_ms=2000), so by the time any
probe runs, the device has already been through M3 and back to M0.
mhi_pm_m0_transition() rings every event ring doorbell on that resume,
and it did not restart the downlink either, which I cannot explain yet.

I have not run the 128-entry ring with burst mode off. With four events
per ~65 GB a clean soak would not mean much on its own, and I would
rather not report it than report it thin.

Thanks,
Muhammad Huda Nugroho
