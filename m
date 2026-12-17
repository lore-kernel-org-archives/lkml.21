Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542377;
	b=V4UDNX+njRf05pL/1dA3u/HigOrnM9ZqcDqEPfKFFY2ZUAN3ew2jzoHUsOdPo9ajkZL6
	 4vnsfk20zIvR/UShUz/OxAMvfTWXOBoxE1aXHU2vN84P/iSq9yznrYkLYMWoiGW2/0B+y
	 bAgAvmWFkC51cyJDe4SwC8IMQDClGR1N/mQR9GGVEz3ncv7Ax9Lu8W3KwrTrul+Bw1tX2
	 JLt4+W2LNAGNZsl0xKvC8Js0GMFw7/2/2FPurjzcwu4ma8lhYVnm+9Ip63qvcooHEuPQb
	 drVYMtFBpxfeB+fOwRWnbEV58vSw/1aRZtWKHKXWI53TNhJdmRlnV3brolY/7/T0Y5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=V+SfxD6HnufaGHH6EOTTePS/LsBLINFtYtkB+ePh1Aw=;
	b=KP5SX4kkaGNDhWKe1rxa8v7Pa5OpdQeoZV78O1Ri7BiPvOZQ4Q1eYg8NaSYYzFt1Tdtr
	 SeGEFreD8eYX59sBOUYKNMTITqDhANIHI9fzYZyQIU/amDrfXhTqXQC1Yf0YCfZD06rM5
	 E5W7iNgdpY/x1S/LN4Nm253BfQ0jVPeZ6mfvO3ZJOHliwDhpS3xkrB9MqaqJvOoaQ7M7Z
	 FrT1Nox942YgGiS76xMqiHBmyglXYJ1KPih6o+Qy90MB/QILTUWoxezyFkxyZ3CITj7ES
	 C54tQdvzgKketRwQIhN4cxAcINsnUfUB/XMBlRnK+zVqU52aSSrZhpe8qcgdO5Hoj/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="F1Saoq/5";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF771606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF771606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F1Saoq/5
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2041717eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542376; x=1798147176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+SfxD6HnufaGHH6EOTTePS/LsBLINFtYtkB+ePh1Aw=;
        b=F1Saoq/50PfdjaJHtGNNGFbrsgMP1YmIoKS8ho3CM+D3W+YC086tdt1ToS+ZmqfVaC
         lxSG3XCQp58SxChmVo5IqZbzMOQglBjkVJs5WUeUeLhU1qYknn361nCo0KSm1si4CVry
         nTD3WZEfdUVNDVPizgWNK1M32V9QT2cAWUJvncAqBh/wootYpoinN/UqOckG7jr6uqQX
         1AcrBY2y5pN1NZWKZHfF9PfqZsW9ahX77WCGniT3U1YN6wr/gS1tvHgOPP03vJPmvm0D
         VdTLF1hI/pqbx3qv0jmoyIVkM0m+koqTsidcnw6umEswBcpX1sQ7nw5KX9zCW6xmSpda
         6xBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542376; x=1798147176;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+SfxD6HnufaGHH6EOTTePS/LsBLINFtYtkB+ePh1Aw=;
        b=pdq3YABVgo4eJDBfnfex3FI+ZwWU+pp2KX5OaP02s2L0vj6odU5B6D5PMGj+3RyAGF
         qkGgsPseuXRtjSCg6IL2o/+IeQE3MJYZCEw2v6wFjkwex5qsB0kfFSw/7VktWQ5vMA+a
         jdtp6PJF4TVubynTWA9Mifqmg+P85X6hmpBPYNTG1AWgo9dkVhckIST+NuSJO08QCiDq
         BKPW/7Z//756tGUuDn3UejLTTIq0h1Qiz0AB2xR5dMgjzaKC2SuU9LD260z+0co6jD4g
         9+9QqoivKHu0iDYNTfIyrP8lsuHDkUJpG3guB/aTjzQtp87CjzuGgpRXAPgkpxZQWjir
         Sceg==
X-Forwarded-Encrypted: i=1; AL+hErH+AlNaP/tG8BT/kqtTSd0WIEHRFYt2XsVrkHTben1vEdIv27bEeM3sYauaMCPq5CzJWgEQ5QyYKzYHifI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2hJ2HIbQ0DZbUM47IwNV/fdijOdlOKE1B91wXIvUydDOTBKX0
	OmlZimAiL7LZL4aVuENh4/sXmJCcRXNkYImjmCRbui+HgN35sjEqpnRMD0OpiQ0twfs=
X-Gm-Gg: AZFdTZcmA7CpEDsYcQJS1ERkg52AmgDs8XZv2Tr62cPberpVSYF7bHdBvwshpo/Vv3H
	GCku55K4TLa5Juv/xPy2sFESYlQ87GAd9PCAYhdJRwxUmMcVlKiWh1sBLua4X/PEnXJiWni2oe+
	UxWFabL4Pw7thkilcUvCh9fUbGRafqZPFDCqkcE4xRMrVfETvVUA1qHOQX8jwRou4mGQvl7pFCF
	uQtpf9DcfUq51OeCX3kYqj13dvwj8w11HPvOp4oHlxeIdU/LhJWTxtdqFYypoyOVPrhueycVXsT
	4H7tDjpAUjB7DFqYMvEUvDWEEBPm3XJiiOKW2DZp9BveEmqupN3HCWO5tsb/62VTVqNw7hZiALn
	QzLYrCHtSLOAH555G9F0s5zlaAc5Ov9hrHWXS0SZcq5+KXdaD6e4/hx9NnTVvUgodonv/xITPXI
	eHdMpcLB9UVYkwMJAKtQ+in0KSosfavz7r6kpPvGi5ZncHW9Ae0I/kjZiWqPJfdSg95IVEx15vB
	CIXfg599YhLOzmSiT2cNQ4Z/uWrRwfN6FlzChfptmqlTtN5kFoupF6V133+hayA+VYUIEOHdmwz
	VZYM7/NMw0YkBgGUahmIA/Pq/onPeI4hqe75rGNwknc4FqxB+dxv8gCjss+aRZD7KAhPPZ7jMB2
	tQ2rHGQpTDHDp45G0f/FsSwngqipxR+yzTP+Z1Pvt4EV1K8Fw/s5EweJgsHWd4AJHNdb5WQ==
X-Received: by 2002:a05:7301:9c87:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38a7221a1b5mr4241426eec.1.1797542375822;
        Thu, 17 Dec 2026 13:19:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm21455958eec.20.2026.12.17.13.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>, 
 Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: mchristi@redhat.com, linux-block@vger.kernel.org, nbd@other.debian.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+90895f5bfaa7243c2d20@syzkaller.appspotmail.com
In-Reply-To: <20261011033739.18434-1-ngocthang2710.1999@gmail.com>
References: <20261011033739.18434-1-ngocthang2710.1999@gmail.com>
Subject: Re: [PATCH] nbd: fail requests stuck on a dead socket when timeout
 is 0
Message-Id: <179754237495.554748.6062204109029283495.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:34 -0700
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

On Sun, 11 Oct 2026 10:37:39 +0700, Nguyen Ngoc Thang wrote:
> With a zero command timeout, nbd_xmit_timeout() only logs a "possible
> stuck request" message and resets the timer. A request already sent on
> a socket that has since died is never completed this way, because
> nothing will ever answer it.
> 
> That blocks nbd_set_size(), which freezes the queue while holding
> nbd->config_lock and genl_mutex. The freeze waits for the stuck request
> forever, and reconnecting a socket (which would change the cookie and
> get the request requeued) can't happen as it is handled later by the
> same reconfigure call. Everything touching the device then hangs,
> including partition scanning in udev:
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: fail requests stuck on a dead socket when timeout is 0
      commit: 33ca60b48c94425c1bdb407134dac78b223c964a

Best regards,
-- 
Jens Axboe



