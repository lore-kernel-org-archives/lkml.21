Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067707;
	b=D4Hb0mzbSUioBPHb61HQ/FFirarHFamEiGkY+uEymiZBwXGTDupI9XSv0v5VEWAUqz6t
	 d9e/V0ONxqBb9GQvxScxM2Nr19qDqn4+BtpIzUjJ8owqLU0pP2+c0w9IRPRlgauhBJCf7
	 7uXfMl5xLOVopiHhvBHtN/ttGwvoR/nkmjGSenz9qBxWhdqEGYZ1G3hTk3gbmFBqwvSmL
	 7OoYAEu8wje7TOXklevwd/apAA9TDhcholvKAtnMd2DyJRBVEbRakNM2cJxsA8bFe0aQ2
	 dhYp+91o/fnpDYSl4GC+vYeiY4HSHniyQKFp9jxU3KqwAkZM/74LLmvjBHyK1QFVHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067707;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=M6fn88J43TXAswLQHxSNUqdCfzr+7E2Q5jVvQzp/oNc=;
	b=rPosLIsu53jyEj2ZUIcetE19JPcuu1+NO6o8uTI1J8xloUdI16mPHrKhIY47L3rtIVBO
	 EGYFO/LjKvageYM11svkBufqs9Xfvi9on/yeahHgsuK6wFinCYl5ayJGpqf1sViPQUUP4
	 b7+a89iuEtztFL0HZeQHHJdE4p/D2jICztzFFvC6NbOAWBeiSisWB+RaAQB1p3ai9bySi
	 CgQ4ALB5rBl2hc2tS/VwrhPiwRUkil83n5Yodk1XnylT2IN1FVd8ZHYt9AYf8pZog3iEi
	 dZrWffZp0+mxx/8X1Iiv9XH3RoYHVLEZ85zYACs8dpKG/ocA8ONwNzOt2rUJHE+N0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=V2ZmrO1H;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D261B606A325;
	Mon, 30 Nov 2026 19:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D261B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=V2ZmrO1H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=M6fn88J43TXAswLQHxSNUqdCfzr+7E2Q5jVvQzp/oNc=; b=V2ZmrO
	1HuSwWjt8EQRqHuKYZu6haw7rJzoJoOGBcekUq3Ul0Zh47Rg3/UwjQ9rAt+qZYRYR2cM1yitaIEcR
	uGLOiSRBl5zveMojnPgDVUi4LWVewMzb+pKYKPgwGwrwuDH8arzqQHvghQlkTlpdrjmlyHaHjXmH5
	l4dLi8vtjQ1D8ZsXoZgqRneky7f4EyRBLjgschO73EmE78Q/cQZSNPIpfYg6btTCgXTBBrgLMWDh1
	C+ZRRyoxrFCcaq6QAkyhbyjY3PMRWy7OzN0/j9O6JP6+8Ze15OKx1uAhZyFR3aBY88yrJI4DWDMPM
	tkt16e3XkI72TmqQBd1s/E/+UyBA==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xY7Fr-0003Vm-1Z;
	Mon, 30 Nov 2026 20:41:39 +0100
Received: from [192.168.0.31] (helo=mail.your-server.de)
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xY7Fr-000KES-0N;
	Mon, 30 Nov 2026 20:41:39 +0100
Date: Mon, 30 Nov 2026 20:41:38 +0100
Message-ID: <20261130204138.Horde.8OBRqxXTtAAme6nkxkynmdM@mail.your-server.de>
From: martin@rfdeck.de
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Ahmet Zeren <niko3x@proton.me>, linux-wireless@vger.kernel.org, Luka
 Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
References: <20261127161943.Horde.JkGhYA0aQ3kFZkRWztLNi5H@mail.your-server.de>
 <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me>
 <20261128113304.Horde.AlVGhIssVk0T26G9XwXTpD-@mail.your-server.de>
 <VlXplLX5apZBM3LPGxqkM1o7u2AvhUYD8YHGKQVhZo2aZhE5oLqDDEAP1nheF3fmtNHE3TCLvFSMhnFddrGV7PBF2z9h_kXHMHxX0BlLyBA=@proton.me>
 <ad2dab1f2ce44ffcabf9d5e831d47d73@realtek.com>
In-Reply-To: <ad2dab1f2ce44ffcabf9d5e831d47d73@realtek.com>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28197/Mon Nov 30 07:27:54 2026)

Ping-Ke Shih <pkshih@realtek.com> wrote:
> I think so. Don't these work?
>
> 	DESC_RATEVHT1SS_MCS8	= 0x34,
> 	DESC_RATEVHT1SS_MCS9	= 0x35,
>
> 	DESC_RATEVHT2SS_MCS8	= 0x3e,
> 	DESC_RATEVHT2SS_MCS9	= 0x3f,
>
> By the way, you can try 'fix_rate' entry in debugfs to check if it works.

Thanks. I tried fix_rate on the RTL8812AU (rtw88_8812au, firmware
52.14.0, Ubuntu 7.0.0-43) as a station on a VHT80 AP on channel 36,
TCP upload, with an RTL8814AU sniffer and the AP's rx bitrate:

- 0x33 (1SS MCS7) and 0x34 (1SS MCS8) go out as requested; the sniffer
   and the AP see MCS7 and MCS8 NSS1 at 80 MHz, but most frames carry
   the retry bit and throughput is low (7 and 47 Mbit/s).
- 0x35 (1SS MCS9) puts nothing on the air. In one run the adapter
   dropped off USB ("read/write register 0x4c failed with -71",
   disconnect and re-enumeration). In another, "firmware failed to
   leave lps state" came about 10 s later, then -110 on register
   accesses of several USB devices on the host, which needed a reboot.
- 0x3d, 0x3e and 0x3f (2SS MCS7, 8 and 9) put no data frames on the
   air, not even 2SS MCS7. The link stays up and recovers as soon as
   fix_rate is set back to 255.

So 0x34 works with fix_rate, 0x35 and the 2SS rates don't on this
chip. With fix_rate the frames keep the station's VHT rate ID. The
injection patches don't set a rate ID, and there an injected VHT MCS8
frame never reached the air, so the rate ID may matter there, as Ahmet
asked.

Without fix_rate, rate adaptation mostly stays at MCS3-7 NSS1. In one
run after these tests it reached MCS8 NSS1 and a few MCS9 NSS1 frames,
which we had not seen before; I measured that only once.

Martin


