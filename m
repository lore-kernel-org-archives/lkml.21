Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322496;
	b=5VQ69oX4tluEITGNEd0L5nUuk4erZCJ8z80CZGaPr6iEfxj8+WSnD8emQDRtUbHJ6cvM
	 20FlVLbgdzJYmq224XMrgve9agdVUbGFFe1RVN3afNQ0nArT6UxdFYMFr/TUFARgDwKV4
	 AY7AN0RvDgDGmFb9LGuk6oTzq8dCJNbvJ6V94Wl521sTtplVyP6B54WICIny7WqrkbQKy
	 BP4tytyo+spZ5FOii3w44vYEMoBoGzN3201BuTIP7xay18NuYBmEE5Lh90iZIwTt4mBrV
	 jWUD4sxFR5WJg9vktssSKAtejNr29UWaU/XSXXP9QhHISJzpCYAj2vnG+arRwQWmarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
	b=IomZqVgSqjxCGhZ+apLDhakgNtmK5VeO8M0FKXAu4TxKbV3sYJtZYRX16yB6Jahe8BiB
	 lig52QyOxxWELwbqrqqB7YyIrv9DZDfv/Y/Dff3drXnn9z/Xvhz5uvy2arrPEzQ6Tb4R3
	 hByBZsSbTdIOrPve4MsuTdL/F/3m0t+y2olNcrmQ9mZquqlaGliMEkO9kNo8uuoFGBWIh
	 oskWOJKxl+6nYs8D65bYHsiA54ZViR4ZzuM0BeTGAPsfLNGSDyL46rSJxiSj9Q9xLIKPH
	 DM1G+mXDYF1/9EWsfqhh3W6heK7odtR83cbvyVgCwf/hUtoU6ZUPHIQWeN2RNH5o4Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YnWh/2cv";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FCE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnWh/2cv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso536950a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322495; x=1797927295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=YnWh/2cv0USewe4o8WntsBQKMeozO0rXGc5g5Q5jOGWKPZ8lQ3Pm4Y41dCydxPV8Ep
         wV97YGLvxtpjr9Dj2UeTpSOS0WrtA++DNUTBmwL6OyccKhv6P2MI4AXURt9M7AI4VyH8
         cFyQTpu8I7ev1Y2JewBce4aJMrLfATRG8DQwgTX3ZATBYIDMbpl9f694njWL5im3OO5D
         jGsdmrqUTKOuG7uW7AHeNP/hubboKj+fRMeMnlKWnQlf4Ra/i8Dnp+CP/+5U7Pp+pV9t
         xQUNYYltJeFlnQmYkEefoiLe2gb+6gRkqTghldzEsQkhODMsDKmPAST21Aruxg1cuphO
         FNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322495; x=1797927295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=YGhPHqp5RVIDGXwJ2FNGH0C31vHUMJ0oulLjt31Wp5pblVmwDa+XxG71Rldi58bNuG
         KxNljwmJNzmZZsNS85NIk5b/r+Pi1rNTybftGwyxensrzmAbN97Em/20ZOzmYcEEaPxN
         ndQSGWiCHXRSgBFWHOr/KBvWJJFDaSRD4aTr8QHVJBqAb/3MPPXPmfcb9w/rH+565Dz+
         mdwgbcdXp1zbi7ojk2o2MvSgxN7geXmgEcdOkT7QUirFgXBsbNviNQ4WqBloIKeVHAFa
         1yrQfPCsXPcs8u/vwkkr7+yHVdwLpoRGIYYoAw9JxTkCmQ16hd386zFBw9BGdGkALg57
         FBwg==
X-Forwarded-Encrypted: i=1; AL+hErGhzmvrxCGWZfC7rz3ZDWMsTjQxDVm8Wfq88HY1ou4J1ZagIK8lYz9JFDYp+Zu6cOLiWJdUq8kX8ZAvJ+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1rItjuBzE9R/s8AQsXwb+xrcYrIdWsg9//AmbVMa1qaJ/5LDW
	1gYpzxQEr6PrO2NmU8P7u68r/dkBGo4tf7UNnS6PoOhQa/4zvRjrGi3d
X-Gm-Gg: AZFdTZdus1EVxwEarU2+OK4SCrE7wfQ/yYU6rsknQH+BgNg3Kk/4urtyG2k4NAFQKY2
	5m5yt0Ln1EMQw2waxqluUqO2D3zMbam9KuoxdiAPDXA23T+E8aPQFtesWgdA7Lg8yl20n1/dr/G
	tovUqDZuRp+wudQMIJk4qnONVISBbsVZ9Kc4uLuLgo/U2EEhI35ArGye+vYwsqom2W2ushJeRoV
	dSsG4uHfnqfhHvehETxqr+1is/zPmV0HEWD2gY8qIe7ye2hhQGylFyuHQnEJ3YsSiuft04T/SbY
	1MQ49R/5ymGHqqRNNK6leRU0ZkE4hE3sV+foN0fXYbAOUCb4H5lttHGwmk86zkhIvcBOGQMWAo8
	4tx9oBlIQW8sqNRatzHuJChdVylK7IcgMg6upW5AtZcWopitI3joPhgE/YdagOmLoCd/AO07vzb
	KTaUVOvVMHqYo37mUrpf7no+s2706uUH4fGISLRyKDPQhlfcz0PkxYn4QXO3qKJrdbIDy8RhQCr
	o2pNB3AN34eQf0bPFCJIoDbmQ/dr6F7YQEAlbcK6wfFu21+rpUFvHdTILMfgbW9awewz+LbceBM
	hBWu8yD8XzFZl1jscMrexIIy8qH3c+Qf+zYskyXB+AJFnV1DPbo26ZUS0OsvttuXEWZlmqHOWdC
	ga5uRYCwKYn7zzpV8WixSmV+VHSp+6xsgetuT8tohs/Z3/DSFpO7yRjHQkhAAECVPPRG5bjenUb
	ClNSM7Z5lkXRswSaWp
X-Received: by 2002:a05:6402:ce49:20b0:6c7:18ee:18ad with SMTP id 4fb4d7f45d1cf-6c7fa4b858cmr480843a12.25.1797322494481;
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm2720951f8f.52.2026.12.15.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 08:14:50 +0000
Message-ID: <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

I repeated the timer2 tests today with the same v7.4-rc1 console-only
RAM image and added bit 0.

Stefan Dösinger wrote:
> For clarity: What happens when you set bit 3 again? Does it stay at
> 0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

It stays at the cleared values. After bit 3 was set again, control
read 0 and load 0xffffffff. While bit 3 was low, all timer2 registers
read 0 and a write to load was dropped.

> I guess you mean when you set bit 4 it started counting down from
> 0xffffffff? Rather than revert to the pre-reset value?

Yes. While bit 4 was low the counter read 0xffffffff. About 16 ms
after bit 4 was set again it read 0xfff9f9da and kept counting down at
25 MHz. The last sample before the reset was 0xfe71d3d8, so it did not
go back to that value. Control, load and enable kept their values.

> What does bit 0 do?

It looks like the register clock. With bits 0 and 1 low, the timer2
registers read 0 and a write to load was dropped. After bit 0 was set
again, control and load still had their values from before (0x22 and
0x12345678), so bit 0 does not reset anything. With bit 1 low and bit
0 set, the registers can be read but the counter stops. The boot value
of the word is 0x218, so timer2 starts with both clocks off.

One warning. Clearing bit 0 while bit 1 was still set locked up the
board, twice: once with the timer running and once with it stopped.
The console on the same LSP bus stopped too, and only a power cycle
helped. Clearing bit 1 first and then bit 0 was fine. I do not know if
the zx297520v3 does the same, but a driver that can turn off the
register clock while the work clock is still on could run into it.

> In my reset bindings and driver I expose only one reset. The driver
> then clears / sets both bits when that reset is asserted / deasserted.

That makes sense to me, and it keeps the bindings in line with yours.
I will do the same for the zx279128s LSP blocks: one reset per device,
and the driver sets and clears both bits.

Best regards,
Navid
