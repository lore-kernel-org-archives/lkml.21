Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580674;
	b=TXmbscz/DKEA+KEEWxMThWopnMftgl+m2NujhEim1tPIRxBqC8GRZe3uMLYJ3fkuzQuv
	 GL1nlKJe3dZfM9Cfw1thrEtBA1jcvSZ8EuvrI3uRiUQ1FgyB86LM53HBknFo3nOYuXUAT
	 e4eJShP1lJStvl1ibsG4kx8gCNuTfM0ArsOoAKa1uMVY3sthKN7ByEw4xid1lzX6/voZI
	 +Urjiyf8/rd/RRCVgwkzLqHMifGiCndlGcLSlbqu4tDONf9bhoEYItOyL/a4WGGBzSHlv
	 Uin4WSKVobJTfCMAAfwJT9bjQSPUc3CNOPYSqXP/Hyi2AZbEY5Z2KaFUQ8ZbpMH5J7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
	b=NADIDuGxPzEfFZ9fVVaOzlyEzhaaMz60KCDwo4hFEnS2WO60DhjiPOVOEABsYse9+Qaj
	 w3Z5lnStTza2kfjhtZOS4/MoYLVHjSDau5bFjq9usOSPe+CGQb7Xsx59KwyKHCBQAzKSz
	 y2sl6hMlU9fIi008zq4/aC1FaE4IEX6JMveePGkDSLRsTWRFL0P0VebfhIDqQrT1/p2gc
	 1E5Q3nOIMikLq0xdDUH9CigK+LY6rf/FJPw0thmY8bCzYeXLMbGaqthsR4f7bNyLiRzl1
	 WPKtP/qQW7UuvowFRGLo7eO3wmKBkVe//fC4+eFC+pu64FX2zdZqLwCTE5PFLiz6XNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eSYQf9Jw;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEB1606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEB1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eSYQf9Jw
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso13086565c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798580672; x=1799185472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
        b=eSYQf9Jwpm77IAcYvOaYyukROXPsHLYwo3OkwtlPOatYu1ojtU6PjeEqkS2MoLNdvc
         oP+N/WvGDBvAksCjJfJGQ31vDZpA8xsOoZG1YkdDQrNS+/TMl4yIbz4IqkZoyXoUe5kr
         Gr43gX3IwrUG6hrjaWsxzPqvu6+zrF3CrsFDwn1hhFPEMarAHX8KlKrlCzh3HBOA2Y8o
         nWp1Ap3TxPbNoGaPCOz/uxF0AeVpyuEeyPdp++8le1XR3eEzVVijhe5k6C1fvI6xU0z+
         I3wQnN3V/H8BlZBrtDmJSQejnboe2NTwUMCECSw5R5SWov48SorbhC5ciShtnn3x2kyi
         MAcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580672; x=1799185472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
        b=m7T3f3oRITBMjhCmsXO2Q31YZOEeumew6Qr6PQP5pGSvmTXCOZ7VzTREiEHWuWmy4Y
         LHa8DH36KsCR/FCYCOOsB1xo2BOKRyglzZKRvEW9kHf0ta8q9qP/E6oJ035iJ9WSV8K5
         VZ89a4jEPvEmFE+lqJMrSE2MfJGnzRen9vJX+2/BWtsphklUH1hODq3ju9Tu3pHg5zBv
         gds3evGoevvNQicXWpDb6Is6Yys6oexmp2lp7p3YumRcuIdp2WxrM04kWU494Zm/sQ8n
         9g6j3B2tC1S25QEmRNT17SDA0L1GOdRUl22mch/sjueCtKHrv6D8PX+8fyEdTYwFwu06
         qoyQ==
X-Forwarded-Encrypted: i=1; AL+hErFPZlAMK7tpnTR8wxmAfVDdiNOiFxqiz7CDUi0+xQ3Cfxek8DIxD5tqa87eGpXvyAJFqyqSA1Yl9L/L0x0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6mMCV83EKiDG+fPfH4DVwowdc3a6U7pGZZPeXQVUisbxOviOp
	c/J8Ghsl70sbUuhABmzJhe6j5jNcxTXLqVb/rjw9S31iqRwY/cEuJC10glqfuazCqdM=
X-Gm-Gg: AZFdTZdb7XjUpZ1vVYRcDO3vK2Y/dLUal9WZKdz9Qgf6HqzNZHlgMabTKjSp3GYtkPY
	gAPdDJBhDhQ+0O2ruuFWXaAAyh0feWbZwPHDBLh7ckJIShrTAD3fgZ+xFQuiNWp7n6Tfzy0mBEI
	iIAk4vcn5cv5hnudWYvTOJWeB5+yWdC3s6gcPzybsj5uvtKswsauqxtnEyd2+3jpEZobiqgzRht
	tD60wWLrz0xcNz5rYcAIWq3u3DzTD8fEl8wqZGGAZO4JkRmb5oDHHJKemVeWayO7da8UXKc1KA7
	2Eh5Utdizv3Xqc8oKlGSo1qC9DzABdQ7cVbrxTlOY3eDNkEkHnPN9MZKQu0RB+QItJZEYxl4Zxm
	R/VpwoiUwFpVQH9YalyioEjqlzf44LxYTc31go5pNp8A5c8JtfzdmVbNU/mT+JtAvTTxHlauva8
	IU+cK9P+xqZpFlszLm80fOnxEINuKCWS+jJu7YKsGk4e/A6QpfVFFiCz88zu5aLdgqH5s/OOt6G
	Q5lvEDIIeQSmvkfjEnZSuBWyyAc8tNFC3SCTvuz08gSaRuUUN4zVYwe0p3AgKphI9KkgVVEmgv4
	Y+iHkNHAwCgUOs873e9chl/O8xW7J81Cx+bughx/3PXGksmTKxovL+u1U72IH8sdGYY4o+xDthO
	doOPzXF2kaJ97yM06AGZ9SblbUqdowAfJ+05PspvnEVoLKcfllyCLHWOHEru4UDPip+lGrjA8Iw
	==
X-Received: by 2002:a05:701a:cb91:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1c9b669b4dcmr23136929c88.7.1798580672231;
        Tue, 29 Dec 2026 13:44:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm90841462c88.12.2026.12.29.13.44.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:44:31 -0800 (PST)
Message-ID: <837d65eb-a93b-4a34-9d48-818909a496d6@kernel.dk>
Date: Tue, 29 Dec 2026 14:44:30 -0700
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
Subject: Re: [syzbot] [io-uring?] general protection fault in sock_from_file
 (2)
To: syzbot <syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com>,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 io-uring@vger.kernel.org, kuba@kernel.org, kuniyu@google.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 syzkaller-bugs@googlegroups.com, willemb@google.com
References: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 2:18 PM, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    7fb701e686ca Add linux-next specific files for 20261229
> git tree:       linux-next
> console+strace: https://syzkaller.appspot.com/x/log.txt?x=15c298f3580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=63a20815b6d17cb3
> dashboard link: https://syzkaller.appspot.com/bug?extid=55a5a97d1dfcca64c9d9
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16fb2f83580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1319585b580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/d43eb1c3332b/disk-7fb701e6.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/7316fc74252e/vmlinux-7fb701e6.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/cad9938f4918/bzImage-7fb701e6.xz
> 
> The issue was bisected by AI to:
> 
> commit e53149d853859d3c3ca9d0b1a12e1c7a6aa923ab
> Author: Jens Axboe <axboe@kernel.dk>
> Date:   Tue Dec 22 20:06:10 2026 +0000
> 
>     io_uring/net: pass on the wakeup when a polled accept fails

This should fix it:


diff --git a/io_uring/net.c b/io_uring/net.c
index f154fb18b36f..e3115ff462af 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1777,6 +1777,8 @@ void io_accept_fail(struct io_kiocb *req)
 	struct poll_table_struct pt = { ._key = EPOLLIN };
 	struct socket *sock;
 
+	if (!req->file)
+		return;
 	if (!(req->flags & REQ_F_POLLED))
 		return;
 	sock = sock_from_file(req->file);

-- 
Jens Axboe
