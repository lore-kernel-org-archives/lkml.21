Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554120;
	b=M1+pCmFUEGMJmpEvA8ZBQzzXvm6DjxdUwWVnBLf7o8NRJZKWBBQ9lP7vvF8ernEc/QOB
	 7AckplWrnkRdS0wUVSDJ5QDJ/eSLDzdfkGRD5rQ3dUPiZjP9SrSZlb6IEW7lhz42CgxmY
	 JFMLodhr4TH9Z9zIlebtu1QFJUhU5l3G9nRqSsF0y6qptxOTlQ/p6QlEeUmhLd7KAsb5z
	 p8clHrCXGZS6Yq8a0ElJXu0h/Ecq3R0KcpWP4Bcsgoi6YHjZjlZ4c2yZTdR2S53iApNMA
	 +JWfGP8yeKhzUiCuh+/F914pefrQuxdoxdQZ/1Qjza97/1Xthx2sllzKw2y5KOmrAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
	b=Sz2yQd1i+IX7OmfVlcxEJ0TBKy9JNy/R+PYDa+1IAUiC8nUr8dXFuDh1tcEPVzz373wL
	 yviCHMF9UjTezZK1yiq0z701oL94Kr9bdWxQv52l8O1jdWGAQYgxlhRYfUGd8ns0jQZMG
	 KpcQNzsiLNOMB0Md0lDoacH74H+LocDS5u4Od3K/PEiYDDQx+80190ifQXNhWS7X65yqR
	 9g7Vf3hWkDhbzYwSt5B3juRclhi4aiIdILSvqnnrq3j9nvxSfRlTo12A9jEOBrXo2t1iv
	 FkugNgYnPeUF3l7lCa/tA6QVb+WQQ64JvQqI97DwKpwT3uq2EvVG3e1QVZnNBhLNkJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCKJaLe9;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAA6606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAA6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCKJaLe9
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1277629f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554119; x=1799158919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
        b=sCKJaLe9poOFMS0YznguhgG4rslxMf/nOUJRH72HZpmizIE3PAbgC6yYXJ9pdlS4CG
         RvQJk/tX67J7aVSKTSbX/8hR7SLM0RidRCuzDZB0Rzr81DemL6jNRaZlhJpLYjPB6Et2
         hU+QNv7X3MNL81Jtx4XH211HVpiG7SR5459xP1v57mCSZGRMNqGZb1YMkId7EO6X8liC
         tCLjULx9h6R378M2scy896EO70J9QOMYQkALWqyFGSvK8l4RkYz3UNGmMSvVPkISiMqU
         cTNc3uKFFXBMEDd7KZBiGtjeWK+1tNu2qK3KtLL9+wf9eaSdAlsJO7Z0B425TDpN56Sy
         bR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554119; x=1799158919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
        b=Qmr1MCJE+JU+//oyuuROMTnRYLVGaoA/T+EO2SlRI9HvoUS3GpZ3lxZhE78hCZeNse
         9rjaSrCY5LOwQlfE/Umg6F6SrBrYsqq4TkT+BmOgy08xnJlrr3GaFQJMoiBKiA7+Sjtq
         WG2ANQNixBEqmgftNbKrd2FH9+gl6yCm0SXX82AwZtRMhNHCNwxSl5yweEKjbF5XaTSr
         A3vmOB1xL8MfBnlRjfY7ILsR6DO1r3E4c6ArYSYXM+hON0IzCT7qn7W7oN6QaUP2pvhP
         Rt8Rjao6kBW+YPnwZzCwHOC3FBbQpJXifRUbE9sTVsjVGlz9iZR4h+3FGSSE4LXuTzuf
         MV2Q==
X-Forwarded-Encrypted: i=1; AL+hErHpRGJHo4yKvGH/9570cce5UUPjhKX5r5j9JJX/JG4DrINFaELbRbDjJvVFTUYvyOgy8VOqoem/YmmBjWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uElwsTXMgS6HUxMMZ4DA2O3q4ue2PUZq4otvUjq3RIxRx3M8fHM
	QtKFbmg8m2GxNAlzX0CvVxEBMERyArZVZ1stTFIgMxlPo3UFi2LVwpyJ
X-Gm-Gg: AZFdTZduJ9ccbniw2WOjNLo4xojSsDBY2MCtFTV+yNPN7MNvY/59l2wTHIF6NvFcCrR
	uPDV4UNgpmgW0RBRJ7d0PT5pFVE+PAJ7mKCoLNu3xJ0L/9FaTuSnwyKew53E9qY1+u1d9U9jYwR
	ed7SkgSrG13Wu1NHmrDUN8YJhw4a75BwrlQlfS7cgcg+SMHc4t7iwxHujM92dvQUxraDNrgz5Ma
	j2UdzUwHWzDV46eelTUoL1PnNfRsHNYfz7VXwMRziuA8kBRCU7w5woPjPzufJabak2Ocy1JAmWX
	r+p1ftFmDBVSJfKhUX4dbjCk/dzijpJSEjSQH7wfSPftR80FkLAqetzd+PaQH13jskljjdfeiLD
	HcntEG2FRJ98VrrPJ/Xr63rvIJX4S8x98u4iqYI3hioD+aztXeJnaMB6BUJBNKhIswKajnZ47wP
	H8GEVkUSiMoRqM4FJ7dXJ2C3sqIRi8JmF6HO1hSVZsjTikPFcoIp2O+YboDqF2iL9HjE8LBosd+
	lzgDNsoJtI7WNXOxPg24DVQr4cQoSooiHM5BSgcdTY1DT9f7XioNsivtVcnt30gE18LOxHJ4A5X
	JMIPHzmcUdWpnsWVHjtIhGTxTa2SnzlMxOWPtE4d4fQBtrwXldF08+KJp/x53wxnfaOmFzcAuNv
	n5aSyWG8crhWb+jLNSQmXgvVEAV/69D3lKDXTauz2IxDwHgw+3NahEfGW4mWrdhttSi+b7pQuco
	NJ00LKPnzdg+/NrLC3O30twQMUkggq3L38CgAm
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr375336325e9.13.1798554118757;
        Tue, 29 Dec 2026 06:21:58 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40947614f8f.39.2026.12.29.06.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:21:57 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Michael Uray <code@uray.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:21:47 +0100
Message-Id: <20261229142147.941313-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261220212704.5dc4517e43a9@uray.io>
References: <20261208152059.1280771-1-nithibert@gmail.com> <20261220212704.5dc4517e43a9@uray.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Michael,

Thank you for testing v4 and for the detailed report.

The Sashiko review is right: serial8250_rpm_get() reads up->capabilities
without the port lock, so v4 must not change it on a live port. I have
sent a v5 that sets UART_CAP_NOTEMT in the probe, before the port is
registered, as in your variant. Instead of setting UART_CAP_FIFO for
PORT_16550A only, it starts from the defaults of the port type through a
new helper, serial8250_type_capabilities(), so other port types keep
their defaults too. You are in Cc of v5 [1]. As the code changed, I did
not carry your Tested-by: a test of v5 on your board would be very
welcome.

On the missed deadlines with a console on the UART: I could not
reproduce them with the console on ttynull. With v5, 15000 requests out
of 15000 at 9600 8N1 were answered within 180 ms, the longest write plus
tcdrain() took 31 ms, and the direction GPIO was low after every
transaction. Your 256 ms write plus tcdrain() looks like the request
itself was held back before it left the UART, rather than a late release
of the direction line.

Thanks,
Nicolas

[1] https://lore.kernel.org/r/20261229141946.941129-1-nithibert@gmail.com
