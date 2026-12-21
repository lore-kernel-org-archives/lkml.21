Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846721;
	b=tlcCALBqfx4ehv5iTYhG6zzkYEjfBN58VLSL+FKrsaPf0Ec34dDHCXrQTyDUkBhYZSBx
	 G9iP1CDGZsHJZ3YrNEzIkt33i0pRjvGioCkUQ24efI7iRl53yzrkPIVFyXsgexl3biZ0F
	 OCwi/a/L4ejbNbBJkANUkcvoDeqHS96uX//daLTVImih9qNFPTULMiMl3olfHrMW5O/zW
	 puHjc0T1FaqrUffo6tgGipmTh+8V5u7ImZRR6Pi+WGpyc8dzrwPtoR8JMHx3iZMTJeDcb
	 KwOdgpZn1U3iaCZcV4uCGWohFB57RYeGBZFUTvXwoQOEDgcpwOJQIdV5OezFMWrhrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846721;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=fsDN70rFcvImoDz8rb137c4XkJvvSDjPl8l1pTlhwKU=;
	b=fFBnl9XfN/eNeLf8d13dEWvoZ45j/mSD4ISj3Jgm48acxeOZ1QVV8+IMbXPEDLVLDdcJ
	 d4nrF0CL1Y563RZ9hTislrkW0TQQ2ZGVFLsxzgT5OOjFxHYUGbN3KYTacKQP4TE3SMu2d
	 f2WvXuniSgSH8iP9DKi6ikFk9vWB1LrrulHenvpsJmNFfTTFnY1HJW9O4Yri/ybvFzlal
	 U5+ReNNgcqGzkavJXa46AdXmhQA5CUj0ICrjO/STm+Skhmsflr/nLX607E4AG5vsom/zN
	 LF0pI6Bfk080ZfxtP/FJQ6x4Ukrf5iq6BkbyCsEG132hIXtvdzJZWbz2fznBXD/S5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Qxk06TP7;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A93606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Qxk06TP7
DKIM2-Signature:  i=1; m=1; t=1797846717;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:HZV1kJxecaBQ3besBrm/CQBbtve0
   /AxXdBOg/EQwSulnnS/2+zT/us7EAq2Kk9ZbR5dyfhOBWb6yIPQg36HUO3ekdVTbs2VCqnBzi7E
   SIYOyDunMouhVNRpWHwUV71GnIiT90jdb5PZCScYKRe3pSVF9fDWTlvzJDAimDcmA5VKdRJvxYD
   Iwzbh5KgJo2xVO8egt0u6qoQa3uU2AhL4PyRqrxL/0HbSGaRUkh3p+nD4lNapBAp9+rrFR+VJPI
   em/9Yl1TavmeCq1PKHUVKnsPOt7B+EeevEDOjW6MKPuu0+qLe7j7X26Xh0rVWV6Q8BYm+kxYQ4x
   /Q1wFxhiSyL8Wg==;
Message-Instance:  m=1;
 h=sha256:
   VLMVQweZ3ic46UUzafdOYL0d6va2JP3XbeN8CqGlDjY=:
   LqDRqdIYj1n1/OZYsf6Rx2reqVkq9lOBXHDTq9lu550=,
  sha512:
   p0innEdRQNh+59BxlJ4DqeqjwEgE9PzmCnsL8AeVw+uWAVMvnkksSOBFfAerHhLY9B7CiReXjB4DeWXFUtFfxA==:
   t16g2bAY6Us7Vx44HL1NhnDrvr0zNtvrLhz1wlN9Qm0JMtApgeaWj7CqDSY1o7HAxT4M2HwBJW+5+ky1ahWuqg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797846705; x=1798451505; i=wahrenst@gmx.net;
	bh=fsDN70rFcvImoDz8rb137c4XkJvvSDjPl8l1pTlhwKU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Qxk06TP7PSQNRyz0ol32cnEQN/Iu4ih5qdkzVj9NDjPdnMf00Ij3jKJByaguMvzP
	 sVABYMwHZ2yx0afOKH4svznmWHrMDo8H/q6+sDN1Hjal60pjhdlBtZ6YN0LO85gT3
	 bEo+Y8nGzWY54HxowWa1pEasmZEpGOYJGKyBxEz50Sc8kAUzWBNslHtij0hy7vjrp
	 j0TQQ3QCQJdCOYYY03tRJdIX1iCoS1Tl/jAwzGfuLc1z55Qag+/wWgwGi0MplgNgP
	 0o/rz2ynvwcdkyQKicYgYYdXYe72Ya6+oL61LBK0OLqU/tmnVPvo++ZdrOVR9q09+
	 ZVYMZ1nW43osQgtoKQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N3siA-1yNKwD27WK-012gAI; Mon, 21
 Dec 2026 10:51:45 +0100
Message-ID: <268d152b-b0a1-4522-a387-b13da7d4c2b2@gmx.net>
Date: Mon, 21 Dec 2026 10:51:44 +0100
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
Subject: Re: [PATCH v2] platform/raspberrypi: vchiq: Stop kthreads on
 vchiq_platform_init() failure
To: Tomasz Unger <tomasz.unger@yahoo.pl>,
 Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Umang Jain <uajain@igalia.com>, Jai Luthra <jai.luthra@ideasonboard.com>,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731.ref@yahoo.pl>
 <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731@yahoo.pl>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731@yahoo.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:cZ0tDi15BE2nTXg02oSUCFJABYWQKL5tPNIx7634mXWLupDl2bM
 Ibo2fUEa0wNrhryDedvo3j4gBKFIairJ5QkqClcnv1V1czTjec5bKExhLKfwdL5Ywk9umyP
 PEUZ0UDw/UQr5xzbHdZIf1VUBIYCSIJip21501o6399zQQ42/T36ZN/0PHT1zyMY3EQ7Xwi
 l7N8MhX2rE1ywKrM6PXPA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:41X/rjZln8Q=;37cAsezm6iuUUvFuUP64yNF7y/w
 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

Hi Tomasz,

I'm sorry, that slipped my mind while I was sick.

Am 14.11.26 um 15:04 schrieb Tomasz Unger:
> vchiq_init_state() creates and wakes the slot handler, recycle and sync
> kthreads. If a later step in vchiq_platform_init() fails, the function
> returns without stopping them and vchiq_probe() only propagates the
> error. devres then frees what probe allocated, including the driver
> data and the slot memory the kthreads operate on.
>
> Forcing the devm_request_irq() error path on a Raspberry Pi 4 Model B
> makes all three kthreads fault right after the failed probe:
>
>   bcm2835_vchiq fe00b840.mailbox: failed to register irq=3D34
>   bcm2835_vchiq fe00b840.mailbox: arm: Could not initialize vchiq platfo=
rm
>   Unable to handle kernel paging request at virtual address ffff800080ba=
402c
>   Internal error: Oops: 0000000096000007 [#1]  SMP
>   CPU: 1 UID: 0 PID: 370 Comm: vchiq-sync/0 Not tainted 7.4.0-rc1-trace =
#1
>   pc : sync_func+0x44/0x3a8 [vchiq]
>   Call trace:
>    sync_func+0x44/0x3a8 [vchiq] (P)
>    kthread+0x128/0x150
>    ret_from_fork+0x10/0x20
>
> If the kthreads are asleep at that point they are left behind instead,
> three per failed probe, still pointing at the freed memory.
>
> Map the registers and look up the interrupt before vchiq_init_state().
> Neither depends on the VCHIQ state, so these two failures need no
> unwinding. On the remaining failures stop the kthreads with
> vchiq_platform_uninit(), as is already done when registering the
> character device fails. Add a forward declaration of
> vchiq_platform_uninit() for that.
>
> The missing unwind is older than the commit named below, but the
> kthreads could not be stopped before it, so it is the earliest point
> this fix applies to.
>
> The bug was found and the fix drafted with the help of an AI coding
> assistant (Claude).
In case you need to resend please drop this line, because you already=20
have a "Assisted-by"
> Fixes: 863a756aaf49 ("staging: vc04_services: vchiq_core: Stop kthreads =
on vchiq module unload")
> Assisted-by: Claude:claude-fable-5-2
> Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

Thanks
