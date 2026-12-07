Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614523;
	b=3wIS2KUu9NkxxZaEw5fq6NaSR2f8JLFTspQqKAmag/YABM5LXYGDpvcptNDaGxSLdM4F
	 Ay+4OuTsN1RVSIPx3rryfqSMlRjzYCfyedmLowtY+yOyrddD+NgXfwlJLN7Qlat1AIIzA
	 D3fRDwR73ugzDGq3fE8b13xmjz3NQJ6ato0YQZqpv6ZPfqDs2KDyfTErnURBfX8aI943F
	 +A0CgE8+gJMd3gntMn4C4rblnpzu9MpeYLEAD7MKxezt7zBrWmSDQMCZegAYgZjL46g6N
	 uNGYdg8E/zZld9/R3Gh1kzpioWQLUEgMH4/QTtzyJgn1CSWs7aNcyPweB35pKXj3dDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
	b=ZKZDUXKmpmAouuqkGuMxZqxivms45gsjQK/RSpNVNnNQUyP6HOIBWJGkzPfZ7ithNCin
	 szrHX23FgfGANT2iKKzDpM6TedJQrohYnhjdQj0peDVS9k1BJ4XC9UVzcoPCdUV43K4qG
	 +8B65gH0ETvrgV845GOqie7Fa0RUJ8QGv3JNqdxVu0FG0pHw1pTxakZR2zTG3vkyZtyUS
	 J5QhyXoU2QsM5vKavLG5M2WMqCtI2SyTpIlC9pswRbxYRXuMcrkerco1VjNywvqHV5mTc
	 Uu5zxWchydQnSz34oDVl18XEwlKOMSY9av0FhBSyTDPT11/G7gcoVeN9XylTdIQ44Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hsOI8y7x;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A83606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hsOI8y7x
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2994404c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614523; x=1797219323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
        b=hsOI8y7x3wJ+PVuW791KilruIyOPQdsDuxQBalLGFtdHaFaCHKuYhcumMXpX+S5ct2
         s3Id9xW/4g4LQ7yBxPKe3y7XTS26NsDtnNZ+Sm26BkYbwDOwBGWEqB22YYzt+OVGSpqd
         gJBx6ISy3GDYj9bbdjanoLCsBnr87D5/9bv1SoeJlX7Jej3CRw/+K0vodyHGNEixDs+a
         P4Uh8H61kbL21aFyc5EEUfND+6vJWABNmpFZYU2XG4Y00nhzDqZSuuk1+69BF0wxH6eF
         Ve9cntN4Hx0oDRkx2hj79RydDsjYmZnGtnnZx8I5vw+ICrqcyJ/VdvJANNntL3KJvBnY
         oyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614523; x=1797219323;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
        b=0JWYJRKiK3xCs9hdWSnf5iUioUgUMH/jJSz+9EtWzr3/LfmaLtoP5+CzAzAIsCNkdo
         jXFMz1ftLHPTuUjF1m4ZBYvYI0vYNXAx9TX5LC0ks4Zf1M1Qi2WJLShrfPKbtaIDEOj9
         elJUdYjUeOr3QBKSAr1shHw52eV8OOH4pGXjOOt4M10Ahfst1q6X9nMlnjY83qjwwks/
         3S5l6zGzu7bVZRnbix9zHmH3GXyD7zJvGtpR06aIdKWvmnhyelWgh5faqlCF7Ohc68u8
         m6frM24k45B2ChE4rXS796ktPUYGMgiTUT1wda6Hvcu1F86BL0kdL4tU4Yqik+PqySxH
         3XjQ==
X-Forwarded-Encrypted: i=1; AL+hErEUcNxnnGZYywaxL3mZUftHvsA4EneGhpMIE+GcvlUXygFjiUIz7SKQC2x/xy6s24GYtcc5CsSp0/OiIcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9uSeKHmndOOuoVZOwgwZMfLdaAOA7h7h1nJmEBId2PY1oxN9S
	bz6jVrgkir0PhWPTd87To3thCPryMLDxv5Sqz/9vn21bGJKbILHhd/w11N2EI/iVm2ZO26JjXLG
	avJM3UZQ=
X-Gm-Gg: AZFdTZfvjCVK0sz464R6zN+ARMS+KWwnqgKjVF7Uae7+PNhRWAzARKBs0Bud2kwEOyn
	1brvs065lQn22PrRH4XGY6A7p4qxPknQDd7lBAJVMvUUV0AoNauEE2ZMQ8aiaQTOSHHrRNiQn96
	zDy87EexkoFoc7Afl7rjxxaW9jYg5tVOgf4aNZx53qoD/0lbrQa+hmpHspem78FIGc7SDd09VuJ
	DetgW9hyq0WkRHUctTO7cz65chYhOasyR3CPaxHPrLA/BV0j7TiHk3jtFjhKqVdQ3QKjGrN1eBR
	ERnDqXR076RTOBV26tnl8lRVMjwUm0+97M3ZWnsyKopVlUlfDlNz+tSYYlFN1d7VYxZYTXJm7oh
	g/oJuuMGSQmaMn8UHK82cbnrs1rVz36DFlR/pMvLSoiCn9iviKmc44/WAcejX5w6E3tGpGHtWWE
	mmP2KfG8ceMR+bfNEP5lFkpzdidPFavyFRjGTkPuqS8XdUtsmO5WH1x1X6kT2c3r3SOrjyfsK0B
	D3JCyHozgFsZpL8wnUF7aNfDBUkN5B8WntAQrWL3nF9ADo4hXve3pwwPevL5tCDA7RKjJgmPNQB
	atkVFON1R7PeDhehL3dm0LOBOYa1YeX26UEsn7euVlGJ8o3gCnNW215tyig0ffIG2c5BbZfYkPa
	WC0Wf+3e2MKJZ7NIEwL4wyitIQIGTh/jpXf/luj2FigQdbTAx
X-Received: by 2002:a05:7301:1a83:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38752153968mr9911648eec.31.1796614522694;
        Sun, 06 Dec 2026 19:35:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andres Berbescu <aberbescu@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
References: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/kbuf: keep ring buffer selection length
 within MAX_RW_COUNT
Message-Id: <179661452197.271878.6862471997266687604.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:21 -0700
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


On Sun, 06 Dec 2026 09:35:02 +0000, Hang Zhengyang wrote:
> io_ring_buffer_select() can select a length of 2G or more: ring entries
> have a 32-bit length, and a request length of 0 takes the whole entry.
> When the buffer is committed right away, for a file that can't be polled
> or from io-wq, io_kbuf_commit() takes that length as a negative int. It
> then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
> next selection hands out the same buffer again. With one 0x80000000-byte
> buffer in the ring, two reads of a tmpfs file with a length of 0 both
> get the same buffer ID.
> 
> [...]

Applied, thanks!

[1/1] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
      commit: fcbb9cc2a2a69b28f2769618e633c949348be563

Best regards,
-- 
Jens Axboe



