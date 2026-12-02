Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182759;
	b=02Aftez0tHLTAhjGyZeVfLjJHlmzBdsMn2fOpsSaeA3FBCQsGPx8B1QQ1RjUqKKF1emH
	 U7cbHlWyn0v+TA9bbxYUZIoKWMQS3tT6SzQZv1nreKtfPr4vCQj+bgxBLcm/XAc9e46l7
	 qcHX1mJktp5iSMG1Y3XyPF1/xSHaZJ1LULOqM5BZWTPmmn119HPNUGwIN0ycQSRYf+/WZ
	 rLfA+8T+kwPoqR6qMGQkYw8nfZpaZgJNtNX/AfGj0Zgc4RSGngsjqHq7i84AqMFManbFX
	 Tl3+xV1bxDu+NweIHBUAY8shF0HOk55ATlTVr0V/ZiYYmfQp6UwZ70OQ1HV+907SJUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=FEuaRhX/LsJRwUF0D3ku0BozVx+K9pbYwjBT/FORh84=;
	b=FqMPiR/xJi0DhdrUh4czjaG0kDKe7KYy+Ee7b/UdsmarsFGHfKhWc6/PWNSKdVjXL1+J
	 icJXYU6uEYHkob/ou0EW2OrbdZYHPJzbQC+vAw7Lsv9snmLCV3FMxE3Ff96mEdTaUzHf+
	 /RJfzb6gO2Nbq1uCg0p+G1s1niUpACjipySrWbtw9hkAaqKtNqMuMlseMV8HzceiXZN/n
	 Vo1jz9t/VEL5CngzPoXGM8mKjmx1TFPvcwb5w4DJR+KaCAK2CeQ9bo0PUgYgDB6U1tS71
	 YziRDgh2uAVbkrgRp+jhwQfmtQkfwblCzVBZa1hIQwZ3T6DKHt3kJCKMd0NHYBZYaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QkAO+LQX;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1376F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1376F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QkAO+LQX
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so107898966d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796182757; x=1796787557; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEuaRhX/LsJRwUF0D3ku0BozVx+K9pbYwjBT/FORh84=;
        b=QkAO+LQX3LspaAGvs85GWDtx6Nw8q14r7EFhF89eRuGQ2UDb46hx19TwoysdOhgvA+
         E7OIaUiGXDbpo3BBrWM6YflmZIsQChuFhv9m0DeZZUyW+FatNPV5VsUFZ/7jjSUE8yjA
         xWI9TVP4wqkG24OEZG2YTtTLJsxDw2qbziogSzpcFanMwFRzzO0ytZRjDAutPzuoXLvY
         xzOF2ecfAMgAmaW0ykMEaF664YTDOKtpZo+Fn5Wuz8do70+tZ6qqiU+dMUwZDsHU85XU
         ShsCGIYeKRdxY6bCv5UvMphqq9C8lxiObAC4qgYzDS++y4kSd6Gmt56oSvgJltt12QPs
         vZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182757; x=1796787557;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEuaRhX/LsJRwUF0D3ku0BozVx+K9pbYwjBT/FORh84=;
        b=cVKu1gug955JW678gD976UUNs5UXI4hbCzqu6bv9nj8f9diUEflTb9BLFXgSfyyzt1
         c6hLv8raPu5uxbTGKzRg2HOJI0pEtcBFGrnJyiB9yM/SVWkiaxlprdYyXJ9oNyOLpHMD
         DdsLHUc2TywfLy1Ugj7NB9RNI+QKGwOaEPJISZyOGoBlhXiezeGeH0uP5euHIZUIbkAr
         Iv9gy1coGiwy5YO2oVgQTwggCWyGAzZAgHKUVP6UPmtTLNd/h96cv2K73yx/SMXGLwRF
         mNF9FbkoEjh+uJxCunLlpF47IEOSDwzbTxE+cfllXr14ZWa2XSk31k4HQJcGez2rG5ko
         0XKg==
X-Forwarded-Encrypted: i=1; AL+hErGa8/BAfQOR+oemxwzY7tWmO4Raqjg7RyIBmcRo+OIwAbXwFLXbialeZRxHT3USLOUrNsSohD+1WpPQ5Jw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kNzNG81nRQoFV1UNhSGjwsWeCjPVfi3YpELAV/6/BtIR4cxwu
	GERU+S+1H6G2zB8A/saCGn2t6fwk0KDUjG5IfhvmuXfBbNWXpX1Bfp/wWFP/NemEqg==
X-Gm-Gg: AZFdTZePMlGwfUfE3lLxMHNn5D/UQLL91KVo3Zy77bGq+plcwX/v4J2g95rkyaJ/hZ1
	kTUJssjjJ4RnZO2T55ySsOVgzVI2DLpsPzyWKmM3wybsWLjlOjA2V1CfWMTeF5e5OXf3E/CR16U
	lTEtDkyJBzKfKTq4aFPQiGF9e3n5zwtt60GLR6ANrjKPvTrhXPoGzjleI0FvgohdbT8ihupCwck
	p/GIIm8j37wgbrs3gk2cc0J1N8tCBkwn69cAABHvGjjRYGmczb9NS9Lxo+PwyOg5ETcUIpJUXmj
	+gJ3oeOgEiPTH9PRD+0LoXN6OJ0sOu/bhHAlthWdw5oo3qPPRG5nq3LZcwBsndv4fWd1GzCMxYA
	H4zk7YrxVLrcSd2RMmNzLum6/XcID3cennnaNkvptpY3pozvnS4wFqV5Mmbb0TR2MafgymdrUSc
	ere9xg/kdl2lMcrcwN9/i+S/aQ9SToGClkqbUZHj2+2KDzzeB8jY7/8TPIIuKhzCnC1gyqCb9TS
	lXbwSsXCa7oCYXENzo98U7+MvFgSw57QJh/IHAndnSPyP61y8Gmq7IFNgw74EfxJNPb5R6yfBI3
	joHPexcINsWxFCOAahPGnJb9n4ZuktoJZgvzU89fM0tUZypjfpRP+0IE8emer4XF2ozfLoInyd6
	sHSHzjYQy6NsuTlpjhlnynpab40repA==
X-Received: by 2002:a05:6214:4a83:b0:921:1336:7615 with SMTP id 6a1803df08f44-92134bc6c38mr728342986d6.58.1796182757058;
        Tue, 01 Dec 2026 19:39:17 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349cdfbasm341872996d6.17.2026.12.01.19.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:39:16 -0800 (PST)
Date: Tue, 01 Dec 2026 22:39:15 -0500
Message-ID: <4a2b9a8f9ce820ae14135acab35c6da7@paul-moore.com>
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
X-Mailer: pstg-pwork:20261201_1910/pstg-lib:20261201_1337/pstg-pwork:20261201_1910
From: Paul Moore <paul@paul-moore.com>
To: Petr Vaganov <petrvaganoff@gmail.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org, omosnacek@gmail.com, James Morris <jmorris@namei.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] selinux: fix uninit-value in  selinux_socket_connect_helper()
References: <20261130175134.88024-1-petrvaganoff@gmail.com>
In-Reply-To: <20261130175134.88024-1-petrvaganoff@gmail.com>

On Nov 30, 2026 sashiko-bot@kernel.org wrote:
> 
> During fuzz testing, the following issue was discovered:
> 
> BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
>  net/netlabel/netlabel_kapi.c:1144
>  netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
>  selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569 [inline]
>  selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597 [inline]
>  selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
>  selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
>  security_socket_connect+0x83/0x130 security/security.c:4708
>  __sys_connect_file net/socket.c:2049 [inline]
>  __sys_connect+0x19f/0x270 net/socket.c:2066
>  __x64_sys_connect+0x3e/0x50 net/socket.c:2072
> 
> Local variable address created at:
>  __sys_connect+0x94/0x270 net/socket.c:2061
> 
> selinux_socket_connect_helper() does not validate addrlen against
> sizeof(struct sockaddr_in) for UDP and RAW sockets, unlike TCP/SCTP.
> A short connect(2) with addrlen=2 causes netlbl_conn_setattr() to read
> uninitialized sin_addr from the kernel stack.
> 
> Add addrlen validation for AF_INET and AF_INET6 before the TCP/SCTP
> block, folding in the existing AF_UNSPEC early return. Drop the
> now-redundant checks from inside the TCP/SCTP block.
> 
> Found by Linux Verification Center (linuxtesting.org) with Syzkaller.
> 
> Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")

This doesn't look correct, I'm going to drop this "Fixes:" marking from
the patch when merging, but otherwise this looks good.

Merged into selinux/stable-7.4, thanks!

> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
> ---
> v2: remove redundant addrlen checks from the TCP/SCTP block (now dead
>     code after the unconditional check above); consolidate AF_UNSPEC
>     early return into the new switch. Suggested by Sashiko AI review.
> 
> Link to v1: https://lore.kernel.org/all/20261130165425.79011-1-petrvaganoff@gmail.com/
> 
>  security/selinux/hooks.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)

--
paul-moore.com
