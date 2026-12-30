Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641924;
	b=Rpt54mfbVaDZAVJ5Wgk4M0hi1dpgQZhiPot889qRHg7WlJWkyPyTiqndR22Ytj0x5Gey
	 hQ5R0JCQEFekEUrYzU1vQ2H/PmeyxCFnZvfxS4oeNXwqPxCsXotLf2H/CaMW5zgjKX3zu
	 ZgoM5klgxfK0OEfDiSbZd1b/PoWVkQCK7rEyV1w4bk10Hhbca85r5KAmMwgjy+/5RI2oC
	 O3U3bk2HSuQCvltb68FGgZLC37OAipEnHNd9bxFnVEq3e4ilrynBnHqah+es7VRjm7drf
	 wkrGJJKtkJ/Y8/7asn7ZEKgNcqB0s0ur/vo1SNT4T7LwVrLExnHhCdCZ0ZLVqVFc5tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641924;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Pn40ie6MyNmEyy70/SUPKc1SXU/16yIveCTe/VAC6aQ=;
	b=THRfT1PvqQKUTIHhvME0I3M0n1r84SADpCMGoAYbvai78e7yHPCpcKg1xSjMC9KUUgQj
	 +1k1sTApl4nGlkSIQNTf5lBtBx0gL1vCvniPLhAq5C2ofdCj0jrvk2irPdWayxXW1ZvQC
	 u9m56JhCi3KKV//iLaLoqsopfMkGw850z2GDGN8Mn7yqRuTYoLW9t1W/Fbk1miu+gkof3
	 10kDM6iy+PmtS8tdNX2hkzyj57kMxcmb02igThzx/8e4aDCz3ODLTojesi6dTF62r3E6J
	 rjRcgOJ3SfACY+TAxvHLmrkipCDPOiDqkrofdnlINc64vsdKcntbB2oFMqrRw4WgNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F643606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F643606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4db3db8687fso7755684b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641923; x=1799246723;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Pn40ie6MyNmEyy70/SUPKc1SXU/16yIveCTe/VAC6aQ=;
        b=C3QcH42szZf8+NYZO7JV8wzv67mWKgYXZweIK7ZWs4gNw/fMGbQj1VxR9Kj9IVgfQU
         iLoS4unsKsrIIxF784X+QmCOz3dX3qW7BWt0eErKww87uYTLeDSIbDxNBb94e47M4suV
         Ywkr2vbB7SlOLv30TQ7idCjsbKxcUv2Pj84EMa0edXXybijaplHMMLqbIcoDqOrFnp5s
         ODXUqg+P1ottIVTXM+tRJfbFXX+LBlbREvrQpdqz2Ba2eO0OFKDiDI1f2wSv3WqMlwst
         DS+aVC4IOUECdlG0U/i25s/BBdC9cbtEriGly3L1b4wjx68mZrqkWbbUlnBRR91aKtL0
         5sfw==
X-Forwarded-Encrypted: i=1; AL+hErHfY19YI4p4BSu5dm8nykVnDEVRwcxonNvyuQOU/dmQbTmW5PYDF75zQbZmRfh/5mJlKXPoMako+Dpm2D8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhIC7nI1r0otw3/KaoPCYnIujUFNe6bmJaxKx0khoNiyX+NTIi
	qmGkWh8clggRmFAB/hmwIk8pQcuWwHqJvqTdVYqrStjZVZCZkqYFHPOpGJAZ34dLLOhoxpgbB0q
	dAw8EjXG/JPlb5TEjLbcZSvlu6kV7a+HeXbUwDqvv7LYPoV6o/+I7LFFMuXk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c47:b0:587:d5d3:bab6 with SMTP id
 5614622812f47-589a04969b3mr21899807b6e.6.1798641923462; Wed, 30 Dec 2026
 06:45:23 -0800 (PST)
Date: Wed, 30 Dec 2026 06:45:23 -0800
In-Reply-To: <20261230144517.19278-1-yuanye.ma20@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b351903.2d87765f.1a89df.001a.GAE@google.com>
Subject: Re: #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
 master
From: syzbot <syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com>
To: yuanye.ma20@gmail.com
Cc: yuanye.ma20@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> From 66642b95dfeba6e82a61c4039cbe98c4d3d88483 Mon Sep 17 00:00:00 2001
> From: Yuanye Ma <yuanye.ma20@gmail.com>
> Date: Wed, 30 Dec 2026 22:39:44 +0800
> Subject: [PATCH] USB: idmouse: skip image validation after failed readout
>
> idmouse_create_image() breaks out of its bulk read loop when a transfer
> fails or a signal is pending, leaving most of bulk_in_buffer
> uninitialized. The image validation that follows runs regardless and
> reads the border bytes of the incomplete buffer, which is a use of
> uninitialized memory.
>
> Only validate the image when the readout completed, and otherwise fall
> through to the device reset with the error preserved. This also gives
> userspace the proper errno instead of a possibly bogus -EAGAIN.
>
> Reported-by: syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=eb269880649b099d5a49
> Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
> ---
>  drivers/usb/misc/idmouse.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/usb/misc/idmouse.c b/drivers/usb/misc/idmouse.c
> index 3e37adf2bb57..19934b678229 100644
> --- a/drivers/usb/misc/idmouse.c
> +++ b/drivers/usb/misc/idmouse.c
> @@ -178,6 +178,11 @@ static int idmouse_create_image(struct usb_idmouse *dev)
>  		bytes_read += bulk_read;
>  	}
>  
> +	/* bail out unless the readout completed; validating a partially
> +	 * read buffer would access uninitialized memory */
> +	if (result < 0)
> +		goto reset;
> +
>  	/* check for valid image */
>  	/* right border should be black (0x00) */
>  	for (bytes_read = sizeof(HEADER)-1 + WIDTH-1; bytes_read < IMGSIZE; bytes_read += WIDTH)
> -- 
> 2.98.0
>

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

