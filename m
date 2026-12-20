Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786846;
	b=to5Z0pK444zKF7465J6l3YN/boZAzm/I7zLEtv/qAuFED9ZvbUZmHTscnCS9rQbp8Djm
	 LWVaSK6XcsZUojVkXKxPUqK/bJCQ7vKiyimFpie7NRxLE9e2Spm5D7fpe2302ZIkQdJTg
	 R/Lsx3lf02TQKSkPMDXbS4gdwLcr97HnuQY5YejtMs/gCPIyjFCQtAnl3Gie7bP0iljgb
	 siyfZ7FqI7cI0lGW8fIGSvcTGjj6ZY16Zz1znbv2Mp7ZxaZbMjiRY0AOP+qaGCc2Ng9nk
	 DnQNdezFjvGDrgbQOnBdb0x1L5nYQP6WzqRD7yJY86tUmZ7owxhFsI5CI9MCpEwbZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=q92n9UjlN58IoGQOuktxJrSXgzaO0tCSmqNSjuguxHQ=;
	b=EQb10722w0C58uTN/Bjk2MMIftPCF9bIaLIduWGiinR2X+i6K4OjV16Wph6xLyyQWzxU
	 XGbaptdITDiXEakk3hmiOFRvKFe7OeXaUt+3Zk8iHpj6rhKIjDIirPgsV9Cul9Gu1UIBf
	 tCvZJpxJSs3vFXYMM8ErJdIboVz+ld+DtKfmOrkYvEy2Frg+MFVWYNU5zfC5DqpjqUKGX
	 t4USGsT3+6z7eW9bZhBxYIKGLaIDYeINfyN6oeaQ9aNFVOdQ0N7OhSM+kWA/heSvcCxI3
	 i6CRbOA8On1AXKxZuRq62LrrwLUJ2X7VchhsFhYU1mtJjJ3YjSZxSAum40y2h6yAYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+kDv1JY;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCEA606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+kDv1JY
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso30260125e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786844; x=1798391644; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q92n9UjlN58IoGQOuktxJrSXgzaO0tCSmqNSjuguxHQ=;
        b=c+kDv1JYsMXaXE8vZpStubW8QvxxYWguERDBkw+DP7viamcvXu25SgL1rl7dlC1Cr2
         A1/3mDScRf1OQQcFE3PtNQ9tKVdcLcDS8PVPfPa4pClQRTgiRImgaACgUE+f7ynQjLVG
         J2qT9oJvwVHrPyolaNghWhVPWNt83Eyf3VCxBa5pf6Ir4sLulGir1x+CVX7ipfuXBIhj
         clE29of5nc2eto32Ci5TgSgiWgA4y2z1ZWElrQoDxwDtg86FYE/0kA099zVr80e3CmQV
         FYQcaFWkGPWAPa7WRIjbgKKQ1J4ToFDYbPWan7w7x50WskD1qJRePTUPWEahEfnXvtAY
         PMkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786844; x=1798391644;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q92n9UjlN58IoGQOuktxJrSXgzaO0tCSmqNSjuguxHQ=;
        b=J6DZVNf55twZn5B66htEkc5/n6YjcDHYvvU8mk82AQBU59zbzlXgE0xb5hCqdXBnfo
         NseyMr8xkit8gLp4g1DdUdzpwe1OK6zi9VD4ommCLnRd4IHajELIWJ19N4x9YKdEn1Ti
         tq5W8AiOIXFmQ8v3U9X3kHl+RugvUOC4syFwPljcLUj5unxBinzi6vqssBiT2yOCbvdF
         OOt5zCVgUeuJ5QL21t+wxQgNfIpHTT+ff4PffD8kO55j8DmIVMLeYp1tWbdq0/kwdUnx
         wnRjzvMrI53vkvHmiIAFK+gXYI4rSBWGuJ/WPDeTnNaL5/InIDdjxxlPE0NR6JvMajS1
         yJ+A==
X-Forwarded-Encrypted: i=1; AL+hErFhV3SJih6qXJ03CKc/ntQX02GmKchJzX14CfwmlU8HbsnoUqxYOiCOkWJiPDE9UenHM5yt//MrRPYG38k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiNZEoXEQA+8VuyHBcUoPaj3YO0j8uDcHk77hnfxOB4bC9LX/e
	s5/pdWu+bfe/BMM61kuE01s4DWrwPuZyMZ9IcUTfaCoqBOyVCd3tlbK9KfSEPLqr
X-Gm-Gg: AZFdTZdI+Q/UcR3sGlhx1d8BKj8depHTjqFIW1kgD6J2v2fCWn+iPiGDqslmfwrGs6B
	ZlRe48MRNdZ/2O6+bztm/14nOYkQL1ZL2SqQXS7FHC8KfJyxGeznB/66I17riNkeSIPOmGdScTT
	ERwq8qux4HNtQgy9n+LEFZdDXdrsdmHolup9IjLKlcFRaHB1kAgmSyZ3fGHmL3vpF9+HZJgqGJy
	0L7Uhg/ICPuOrDQaoExDsXaTiXQDb6uSWzbqzO+0/tI4B5wH43Npq3umn4swP2o8jkSs9+k0yIN
	xZtFUwv7bh8YSVvQW8e2YATJqbstM95H4zNRZllBp3U4uHbBEm3ogqvpO5nmrjvM9Pdi1K1Lszj
	aQW5S+76AtxCd5AGLmsgFNdLu4v8xFiYdadgjO3CbZCxTGOeFThdpYVM7QBtGNEFPMbsTvtfBkW
	lYR3KnYWZ10GXaQLkSklQoeUkYNt3TmmjcNQpJtu/cToQag0KGZB+1i/7HTBryaEXmXnDOm0Tv7
	r9hiF2CTBC5wcBBDMPmdFFrLqRAYldC4wb5r8GqL0W9X6W8UiIM/9+FjOwXPldUnYv7i3vg0Ghb
	jPxl5OZBDPAQw9/5ymfSDm1/Q0jIrYfPkfSIiyRm+IDTTpTFzGTqmtVK6pAp3PujI69UpZbNlbu
	fHcE+rAYiEnryzAzmBbr0Xl2a2MCtLXrv4Qz6chZJ7Uac
X-Received: by 2002:a05:600c:4e12:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdc3543c00mr3261405e9.34.1797786843938;
        Sun, 20 Dec 2026 09:14:03 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460ecsm11630642f8f.14.2026.12.20.09.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:14:03 -0800 (PST)
Message-ID: <76561475b84a2791eceb2bc7110f674f28a5ec8f.camel@gmail.com>
Subject: Re: [PATCH v6] Bluetooth: btusb: support larger LE packets on
 TP-Link UB500
From: Andrea Mastellone <artu72@gmail.com>
To: Kyle Pepper <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org
Cc: luiz.von.dentz@intel.com, marcel@holtmann.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 18:14:01 +0100
In-Reply-To: <20261220002447.835582-1-cochcoder@proton.me>
References: <20261013032742.497402-1-cochcoder@proton.me>
	 <20261029023235.1280321-1-cochcoder@proton.me>
	 <20261029023235.1280321-2-cochcoder@proton.me>
	 <7136cfd8f427b90d6d931a836e93dad5ea6164a0.1793296023.git.cochcoder@proton.me>
	 <5a7311d6f4cc94931fd753e5fe0d54a2a65f631a.1793315289.git.cochcoder@proton.me>
	 <20261220002447.835582-1-cochcoder@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-20 at 00:25 +0000, Kyle Pepper wrote:
> The TP-Link UB500 (2357:0604) reports a 27-byte LE ACL MTU with eight
> packet credits on firmware 0xdfc6d922 and 0x09a98a6b. This fragments
> 167-byte HCI packets carrying ASHA audio. Both firmware versions
> carried whole 167-byte packets with the larger host MTU. A direct HCI
> test on 0xdfc6d922 also delivered 251-byte packets intact, with one
> packet outstanding at a time.

Hi Kyle,

I retested v6 on my UB500 (fw 0xdfc6d922). Short answer: no, the
Nucleus 7 is not metallic any more. Alone it sounds clean. With both
processors on the UB500 there are frequent dropouts, and they look
like slow completions rather than the patch.

Setup: Fedora 45, Linux 7.3.9 with btusb rebuilt with v6 (plus my
bluetooth.ko with the ident-0 fix and a 3.75 ms CE length), BlueZ
5.88 with the ASHA code of master, PipeWire 1.6.12 with the ASHA code
of master and !3234, !3249, !3254, !3281 and the combine-stream part
of !3279. UB500 on a USB extension cable next to the monitor, AX210
powered off.

1. A pitfall first. My first run was silent: after the patch had set
the MTU, my test script sent LE Read Buffer Size from user space
(hcitool cmd 0x08 0x0002) to show the chip values. The kernel handles
that Command Complete too (hci_cc_le_read_buffer_size), so le_mtu
went back to 27, and it stays there until the adapter is powered off
and on again. The CoC came up with our MPS 23, the device accepted
START, and PipeWire never managed to send the first packet: silence,
like your MTU 27 runs. Any tool that reads the buffer size undoes the
override without a message (my asha-check.py does the same). Maybe
worth a note in the commit message, or an override that survives a
later read.

2. Nucleus 7 alone (1M), about 4 minutes of speech and music, with
the MTU at 251 (our MPS 247):
- 50 packets/s sent, completed and credited every second (worst
  full second 48);
- every audio packet went out as one 167-byte ACL fragment;
- completions: median 9 ms, 95th percentile 29 ms;
- no expired packets in PipeWire;
- the G.722 decoded from the capture matches the source file (SNR
  25 dB, no seqnum gaps);
- one link loss (0x08) between two streams, while idle;
- RSSI -66..-77 dBm, average -70.

To my ear: clean, no noise, no hesitation.

I cannot reproduce the metallic result of v5. The host-side numbers
of that run were the same as now. A correction to my v5 report: the
connection RSSI in that capture was -70..-78 dBm (median -74), not
-50..-56. That run also came right after a failed two-device run,
without a controller reset, and it used an older PipeWire. So I would
not read it as a difference between v5 and v6.

3. Nucleus 7 + Nucleus 8 on the UB500. On v5 the second connection
never came up; now it does. I put the N8 on 2M by hand (LE Set PHY,
success at once, 2M/2M for the whole run). Our BlueZ asks for 2M only
after the CoC is open, and on 1M the N8 drops at the stream-start
parameter update. The N7 stays on 1M.

Generally clean, but frequent dropouts, worse when I move my head.
PipeWire dropped about 10% of the N8 packets and 3% of the N7 packets
as "staged packet expired". When a new packet was handed over, the N8
link already had 3 packets awaiting completion 99% of the time, and
the N7 link 38% of the time (7% when alone). 3 is the limit in
PipeWire master (ASHA_MAX_IN_FLIGHT). Beyond it the next packet
waits, and it is dropped after 100 ms. In the first seconds
the N8 lost exactly one packet in nine (every 180 ms), which looks
like scheduling between the two links. RSSI was N8 -64 and N7 -72
dBm on average, so the N8 had the better signal and the more losses.

You saw up to eight packets outstanding with clean audio on two N8s.
Which PipeWire did you use? If it allows more than three frames in
flight, slow completions become extra delay on your side and drops
on mine. That would explain most of the difference.

Thanks,

Andrea
