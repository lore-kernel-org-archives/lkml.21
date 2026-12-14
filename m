Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251663;
	b=eWM4DRHpaKWBriXoAH7EFeL9NXsjcwzgCyqkMit6x/vgZ/nowfJRWvHCSjzXuSCVaiFA
	 ZY90y0sJ236u1BSUl+18IynIKKQgH7ULpVzOud8XAfyds/BfLf1RVfnsQ0sNiFjHeRulb
	 0Cwc5xk92XGsXiJEShCo3OFg8dLijHxZSH7jxGbVqRLemWWGTttmAav24HIONsLy2BeQD
	 1dAgIdDUnH6TBO9JgaUgyHGqAoX0FOl4cxFLdO9FKY/RM3pHpz1qrqpUzeikFsDB+z/Z5
	 2Wvo4TGJnCFjtNxhRuQiEpS3D9TqQcKZkxGzX8qZjSR7UNIKlnu6YI3kT+HyQ9fOn9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251663;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=b3qIp7iYrRfIt1auNefUwlFbajrHdxz6ZzXf0GuoXn0=;
	b=R6ClW8ZqEKwHBXwOvhyhOOAEI9ooazrWS1bMPg9gk0ulJdgT/8HA85GODXj3fHVoqpgT
	 I+B4GGzCQZQ3/C1FV9ev65jymkJxaDq9zuKtMCYvNB1SloS8OYtXsGFrTl6FTgQc8nT1B
	 1WrBedC/gdr/54KCV0J1nIJidwjaH78M4SYm7S4XmIzMgtXldXf5i2sGyMbIFIy4baD7b
	 G05y4lPKkYEJnIgYXwu284eNl/df2gQUd9QibhDOIco2JtauRofd1es689VOjUEMZnRz0
	 pk4jBuSY1ywVigJXHSpr0R+49m1Wye5E3vf3HAPY8IW4HIM3ZSc1SWxev055GArPxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpwUFJ0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B539606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpwUFJ0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5785F1F01565
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251662;
	bh=b3qIp7iYrRfIt1auNefUwlFbajrHdxz6ZzXf0GuoXn0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=QpwUFJ0YmGEPkZiU+PEljqBBfYSgnKyub8osDyWh0Lgh2mkwOYo/UDIh6jcvpavYk
	 fiQAh+mRN9c7yXttdwcOYczK3VxEA6yJ8BHNfjR2aWk0NH552QTQ7OWUjg4aiOsAvy
	 N0BB96SGYmhZyRD2n+yubzJ9BOMLzEFF6buaiZOfPpiMasZDbzxcCsXzBN3eJoFguH
	 4nNF5h6MFZhXq28Mhg3LKM8w2b+3ILF5glPC3iOOBB3psJBt4erSDoRNM9BRlB6JbQ
	 Iyhec29AR3YNFpvyaTIX4yv7FqOpcV8KlJCEAibYxpoJ14RwBSrY1yuhpZv9OdX0r/
	 FK0UAuI47aAxA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 9DCFD198003A;
	Mon, 14 Dec 2026 07:34:20 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 07:34:20 -0500
X-ME-Sender: <xms:S-Ifa_-QYhhQxl1UGYoIQQp32aMBesCLuVvys0dONQPEcvV0VOaLuQ>
    <xme:S-Ifa2iq35iD9SMH3EHxmcYAihG9n-YQDRRXYPaiGRjIyBqkoXKU5dSJ4zTboJkmm
    BmRR-I301ISAvfXhjdLWVaAVx96vFJKq4l-mmYHCVSWDz9bEBmf_gLmsg>
X-ME-Proxy-Cause: dmFkZTFLwELxQnqpwwVA4WqRp1yneqQAHI90+ZD1EH8xiwM3/0AjnAqTuuer1YBq107aOj
    wjGj6g17mu07qVW7XwWYZrWRMZy9aaG9fC7UaP1kN4zGr6RyZ6QEUF1XRW536DLnM4Adwp
    AsR5vQG9LrZtSpzSIl1DA1RCTgok1ho5HP7uwUIohCUXwiihBm/SO7Kh5yIc/wDxpk7yBu
    HaSdlW9iCfVDed9U6NmRF4DoeqP7fSFo3yjQAlU8wYGfj8LJMdP6LZnQG6QAmX48vt/wtW
    xSufwlBYZXoQ5JZ8LG/Zhh5CMffX62ZHRZ5puKhXWsKI4TeXsoJ6jWHpcb4Jah5pmt0yPJ
    tLqZHBe8SS1xLT8wYWIWe5FsBXjmQoIma9qs6o4Qym+wfplrbhwd1Wq3/rxq0pxK1R1Nps
    VeSG9qTj/Z/fzA+CXhbTOih2Dzch2/vh/q/59dENqZ+sHNpvtFAIDbPxAO9FQ+5fTc+N6w
    Ch3eBKcGHudg0aC9S3ErDXt8BYW7AzxrNwjQqA2vTlBZs1ELEZfbX8tpQUAuSVnZ4iHoZn
    PiDzD7vTSyz9TGdcldv3Ur7OJkPdFjD+VC9R7WqihHI7PRYp11Kh6T0VAPU4m45BZRQp+7
    2VOWwSxqQKMlzOV3WBN0NlVzFblpnc8gZZZsMMxHuPEoI+vfddZG/S4HJNTw
X-ME-Proxy: <xmx:TOIfa0FV3uRVsApv8g24sMVCKfa3sQxIvw9ZR9mEfYsQmFYBjXZWIw>
    <xmx:TOIfa4wAxXelrEHWeDSw5mF0bw5-M7KtHTEuzD-D8zEVPVVa92ET3g>
    <xmx:TOIfaxoXWm4NtmrOFWEvoSUIZOYUJqC5EenYN8_uYOtX6LLPc89MeQ>
    <xmx:TOIfa6gYQuC6v5tP42pOB225Ez5WdDG3POug7VblpzSPDVbMGJyXVA>
    <xmx:TOIfa2gCPuxAnxNzDQBEwIDRl8-eyugAk84Sg8ryIBBEo0hfNTHpxgAw>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 59AA3F80093; Mon, 14 Dec 2026 07:34:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:33:59 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Liu Chao" <liuc63@xiaopeng.com>
Message-Id: <b0c6eb25-4f85-4d79-9cde-5cc5bf52e5e2@app.fastmail.com>
In-Reply-To: <20261214082224.52484-1-zhugl3@xiaopeng.com>
References: <20261211090611.1807226-1-zhugl3@xiaopeng.com>
 <20261214082224.52484-1-zhugl3@xiaopeng.com>
Subject: Re: [PATCH] efi: memmap: refuse a memory map without a descriptor size
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Mon, 14 Dec 2026, at 09:22, Guanglei Zhu wrote:
> On Fri, 11 Dec 2026, at 10:06, Guanglei Zhu wrote:
>> You forgot to explain why this is needed. Surely, if the memory map
>> is corrupted, EFI boot is going to be broken anyway?
>
> You are right that the commit message does not say what goes wrong, and
> the answer is not a crash.  It is what happens on an architecture that
> does not trap on a division by zero.
>
>   - On x86 the division raises #DE and the kernel dies inside
>     __efi_memmap_init(), before anything can be printed.
>
>   - On arm64, UDIV by zero yields 0.  This is an architecture rule; I did
>     not measure it on hardware.  nr_map becomes 0 and desc_size stays 0,
>     but the map is accepted and efi_memmap_init_early() returns success,
>     so the existing panic("Unable to map EFI memory map") in efi_init()
>     is never reached.  The first walk over the map, which is
>     for_each_efi_memory_desc() in reserve_regions(), steps its cursor by
>     efi.memmap.desc_size, and with a step of 0 it never leaves the first
>     descriptor.
>
> I replayed the two statements and the loop of
> for_each_efi_memory_desc_in_map() in a userspace program: on this x86-64
> host the division kills the process with SIGFPE, and with the result of
> 0 for the division the loop made a million iterations without moving.
>
> With the check both cases take the path that already exists: the arm64
> kernel panics with "Unable to map EFI memory map", and on x86
> efi_memmap_init() returns an error and efi_init() returns early, so the
> kernel boots with EFI disabled.
>
> I have no firmware that writes a zero descriptor size.  On x86 the value
> comes from the setup data of the boot loader and on arm64 from a DT
> property written by the stub, so this is a hardening of an early boot
> path and not a fix for a reported failure.  If you think it is not worth
> carrying, I will drop the patch.

Yes let's drop it.
