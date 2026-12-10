Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907561;
	b=rmo/A1XStyujPx7hs48JXvtgnsj1s9s7h20d/fH4TW3fLPZ3hVP+34YFlVX9SvOSg24M
	 rnUhElVLIQf0qc5OAwmQqXKoTotc8c2R+kafmOYJ7IYk/wKeTqD/2yMUpl1ZYnTe5eoqi
	 E6Q0ER1dVp6hCQ4KcDNcItBUPpATsSs5vEuEkK7ZRywdCQ8nXGjjCRp6rryhLoOwZUcoP
	 X8QIYSH0UHS5khIDSdcqxxlzFxmdGXSGd6oAI36r3MAQg3zXZoGYda5bO2cHZmRAkxNTK
	 uhU1BmbCx842da4rwsOH3ZY2aW8o6UkH0p+GKKrOTVsqzdXvGwFeae5xk6WM4J/xITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907561;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vJv2mhP+++EjOt3YbXQ778yVdbzxWmlMMtymaASUwXk=;
	b=nwQHJcHlzRrR+StSW7o1pLJ6jTSWJc//baiOtr9Ul9xKq/doHooIwQ+cLF8v1PnR7aps
	 awmdJAVL2GEbzI/3uwbRP1kt7JeEY39cZ7x2kg8r3fUXhh4RjOousnyi4fz1daiKk2A22
	 75TYGtqYPnlvELYG4TIoU3fnHfm2WCm2Z5XfbvCsyO98/smhhs08WFGQLPkBRrUTv5ySS
	 P84lAiItr0v9aCn6AdYJU2F9nVPfHbiSEHXd6KQ01qyqioSPoGfGpS+/Jfi7kSZt7Jrgu
	 T4wglxlBMmqDpNTnYzUAgCCAeaEl6DDDhQUJGRnZE3UiYcP0y0ucbynbmJDhspMI3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gTgPzrbn;
	arc=none smtp.remote-ip=91.218.175.58
Received: from mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093E5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gTgPzrbn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=njziA01SBjSI90ltvLnCdlzMEFk3nDh8Bzy6Wiy7h4g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907558; v=1; x=1797512358;
 b=gTgPzrbnWb37gnXV59IimHWZoJmXITM7xffDs6XSs9N54lnnWbqnjwKXf3p2SmlX4TlXJdfE
 2tY7HdItIb3xqRXT8xETTSiz/IOezC5sBXEasjxqXW1N2JvAK5yFOVZ9w5YZRNruC06JZh4EUWA
 xMwEOYGVuHc6aqPkmNNjufAQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12d585fc436c0421;
	Thu, 10 Dec 2026 12:59:18 +0000
X-Mizu-Trace-ID: 12d585fc436c0421
X-Migadu-Flow: FLOW_OUT
Message-ID: <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
Date: Thu, 10 Dec 2026 12:59:16 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Zxyan Zhu <zxyan0222@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 12:34, Zxyan Zhu wrote:
> Reading a physical PTP hardware clock (PHC) today needs a system call:
> the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
> packet, that syscall dominates the cost; on an arm64 board we measure
> ~576 ns per read, ~1.68M reads/s.
> 
> This series adds a generic PTP-core facility that publishes the PHC
> time on a read-only shared page.  A process maps /dev/ptp_mmapN once
> and reads the time with no system call, interpolating the last
> kernel-refreshed counter/time pair via the system counter (cntvct_el0
> on arm64, TSC on x86) under the same seqlock scheme the in-kernel
> vmclock device already uses for virtual clocks.  Measured ~21 ns per
> read, ~47.5M reads/s, i.e. ~27x lower latency.
Why do we have to put this ABI into kernel? Why user-space application
cannot run a thread reading the PTP_SYS_OFFSET_PRECISE ioctl data every
~10ms and full fill the same structure for other threads?

system_device_crosststamp structure already has sys_monoraw field which
is backed by TSC or cntvct_el0 counters, and can be used to extrapolate
PHC value. We have to have strong reason to have another ABI exposed
from kernel.
