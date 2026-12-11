Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023793;
	b=XOXg0bb9yCg2aC8T/gT+ckbJrimiW/kkuodtRlqUVY+eJb+hrJGl1AGz7QyWMAtCx/G9
	 q/zt5Rlx047REfVCuNw6WnG4nOLjOTHgdwmOmmB4hUI/yque+YZ6X9B61xGPtVTRr5tVT
	 4Tg9MMgJEOOIGfJZKDgLDJS7v8oIIJDANWOOh++/uQdYzpHX2TYDj1jSnI6KsMb2K315v
	 /spr7MGzFQtBCFcXqQphcxxpQC1L8lKLhtG/eyNgBo8y5qZVtnTZX6/En+C7KPCPz/7OK
	 2r9z5Y7yb4rXmy6jBMoj8yU+RSPfpdTwwC/+QBsFbq/RRlkfW/blmsousSLqcz8F7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
	b=dUcWN/RUy3tWzVSu6ZUY8BVcIqpOIpypeHVgMhYsynusTsDtw4QyAis/WWmpT2pZv0Rq
	 C1+HdzY2Z8rrj2z1lnR0YfuTn3SAGemqRfpdJZm3plkTnG/XpTV3TgaGaR5dBl17TfD72
	 NB8fEH4mM7754pC3IeZ91ZijA+xb2UMs9G1rMWTpuKtRe5xNlK3jwZeTxRTXyNnDBUOeK
	 6W4MaSaBi/LhnE4HRz0PUffasHZ7WbswGZi/olukjrzn20s11XpSufpUgtxl7vpWL95nd
	 a4DmW0ss2K+nR10dCjodvttRkk7iNZa3jadRTQlCIcCDwhkh0qY0ANO9V2d9pL0diOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vueVs2ss;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F94606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F94606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vueVs2ss
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so1897774c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023792; x=1797628592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
        b=vueVs2ssiX+c274UscFsGRZJkmitqIg7x32NdH8jkpMib+3pLy/isvGA55/RlXzhcC
         KnOn2kxGooMg/mKtg4JF/VN/egqY57461Ri65jXs/4qLyKsNMFV+xWb8/dhp8nFDU4LZ
         v557K4bs2mdiXEewmhhqA4GamQte0dqq5OO/4CkTjR3RJ7Lhey1Uy7NBbiJC5IzpMdiF
         xKEUGRACS2CaBnjW3pV6+OKBbj4VzrbOx4DBq8FMmJUsvbGuuBZdajsKnNdYBqV4ACZF
         RY3oqUOevqYZ8clOg2XCT1ZS96Insiozqk+f5uNqWSyDoQ26moXk1n5HDE+xl7OMyNRn
         e4KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023792; x=1797628592;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
        b=u6+WxrsvhwowDuF5jLjGjaYX+sF10ssQhk//5tRkoATlDcqUGtlmpukK1Lqtj3n+IK
         W9uS+5LsYeOGmxIW+u4kD5wpGNkJYW+SdWZCfU6I/6OTQmhMxRZq7X24wwUCfv6jTWXg
         R27lzLCUH/lM6dhnpg+xkiEGYkmQRXTrWeDJro5/GTRHGbulDxKN/RSAHPjVpTElj/qq
         uJQj5zzC/8T5qC8N9q25xrGFMPPiKHFvIjpnMAiHqZVHqxvQ2X+HRbZgt+ks8F2VgEQH
         g9+P+XOQ8vWnJYcm0g8dtTYut4SujZdbJidxQ//hEukyI1B0zmOd/STgqyG8k9+KICPq
         kaAw==
X-Forwarded-Encrypted: i=1; AL+hErEX9iwtOoiZ6CNXeZ2cxtHMpN21upjLyxmVE/sSyM9uqVgtbuSmT2s+SIk3mGyqfI/TYO0zgc7+3H40Z+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+I/1fBIPUiZUbAg+d4y8VYQFiMnbyV6Y8xNIJ96Cl4+DLlQQOx
	CXn6wcyBt/nGHDrm/bnC3zDmhB7hsqaSL8sIaqpQKtzzXTQAaQcIXyDPZaIr0d9W4J0=
X-Gm-Gg: AZFdTZf2VAcrtLj8BUGUb88mpJ4kNPd3dzL2pjgiCYNNMa1ayEWebn408yKwHyUUXJR
	AWHBUA0OQYOcAFvp+Q9EBgAbUrpDc3WMX6wi9LynbywE81eJfFMb9yrOZ25dGDYh5yMXnDZMVps
	c+UKTibV2BlqXTtvCtKrcaeMjNGACBkAmXxKoLXOc3YhwgKO1Ag5M8hxJUaWIXFKr53gs6foBz8
	TZxHGmjiW5Qr6nuItJpPRc3aMK41uiSm8Agnv5kTk5b4Wl8j5QaFg7Q5la/H01EsJyl2KDvr1yj
	/hkKvFahTLL8JtiS6r3HuuRQAy6X2qq+9hZZ8cCK/AH9oQQgA6QSxcR4cjyyTnXS7/6LwQ+gCTa
	ft4LGtx6O4aG63hUr/bX+nyr3SNkGjRJKESj8fKJQ8t2+iCVGJ5bPQfFX2A+lVvvKOHdGofauSx
	2UFtwBUd+FKldSqp0OIpEYUShyROD2Xhq5JWvwFi2JvAllPdk2pDk0EnLcHq+w0iDsPWdBcBKFf
	U4zaVNuW5RN7KgqGsby/j84repM+neo5tmqCNN1ExozyueE60fuOXwcqYQ2ImuT79KiB6GCNZZG
	GrxvlNBtY2MhVxCiZXwGfUBDQuM/yhsMptn74A+bRv6NDQS90cezCTcLIJ8QWCme+TCCwvU4AoP
	Ub5x2h0GWwFAz7qezusTfp/N5x4U6Wweg5fxsxmu+wSdAkzmv
X-Received: by 2002:a05:7022:1716:b0:1b5:e38d:302b with SMTP id a92af1059eb24-1b614de7e0amr2650954c88.27.1797023791913;
        Fri, 11 Dec 2026 13:16:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Wang Yibo <wangyibo@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Bart Van Assche <bvanassche@acm.org>, Ming Lei <ming.lei@redhat.com>, 
 David Gow <david@davidgow.net>, Keith Teeple <keithrteeple@gmail.com>, 
 thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>, 
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210090501.241825-1-wangyibo@kylinos.cn>
References: <20261210090501.241825-1-wangyibo@kylinos.cn>
Subject: Re: (subset) [PATCH v4] lib/sbitmap: test that free() clears
 alloc_hint and ws
Message-Id: <179702378898.371922.8051517939740029856.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:28 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 10 Dec 2026 17:05:01 +0800, Wang Yibo wrote:
> sbitmap_free() and sbitmap_queue_free() clear the pointers they free,
> making repeated teardown safe.  Andrew Morton asked for the sbitmap
> KUnit suite to be updated to cover this.
> 
> Extend the suite to check that sbitmap_free() clears alloc_hint and that
> sbitmap_queue_free() clears ws, including a second free of each object.
> Also check the embedded sbitmap that sbitmap_free() is called on from
> sbitmap_queue_free(), and add a zero-depth case that poisons the struct
> before initialization to verify map and alloc_hint are cleared.
> 
> [...]

Applied, thanks!

[1/1] lib/sbitmap: test that free() clears alloc_hint and ws
      commit: c46f7ecbbd38d8d4b908b9764c8957619ba2efc6

Best regards,
-- 
Jens Axboe



