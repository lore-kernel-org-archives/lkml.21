Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014360;
	b=HpNhVWzXL8QJ20uzMJZBfef4fcsUE8ETmpgOCx9qA745JiJ2YiMrtmqYbcZYtLPqrawf
	 R8o1zz3vdjfsK+J0egK6UIhgqA5073sXlFOx+yB1qZVSfDEfoXKzMxBes6aGdObQzGdbz
	 tUWOZlnhiODvQaYMp/mzuQtJ0nxiA9OzxPSmmreKhjYao+ieByJYJ2+UjnGL1WijEUOQi
	 PF+VjPCD+hMPXGXwxojgRelth+KrmEDuBPUu79smUop5ApBBD6abAA/klLUrH6mA6seZl
	 pPc2sEAl5j/cQnaA8BQANUpVb9KWa5MJB35MGrOV7YRKcqcSlZnDYlPGzYnuWim96rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
	b=SlLARYjYjmxmxvkZRkgiABvncC8H/1k1eVNztbEnjqWeuVQIJqFlIV5W/RBq9KwCmnyb
	 dDP0I/uVwjgXFe87IPdpuBxUP7xGh+2wAJ1pViH3wrqDK93C7U7Izl1d4ITRm74i2qe9/
	 2Qk9qsCHNAYZQc1O6kMAhv8DB/6kJ32exgPuOrf4RaiXkYUL+aNetobNTatF9PawFGHlb
	 FcD34cd1wj8Op4Nze3AE2Kqde08/1MA6kBkbu9cgacSPLkX2kDHMmz2uMRbVs4tClkC7X
	 vq0SSk3jPwcQVNYca9wWxRMNlRaVZmhqbesH7RC+C+qG3bZnFS/MiKMw2Kq4XpFWMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6b2ZIRx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D62606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6b2ZIRx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so12857675e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014358; x=1798619158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
        b=j6b2ZIRxGN/oJoBNru1LEhVeszTTALIhKMdPVVZhtfqC/mlvsrHheJXxIv7zuZlB0U
         wRUzAqdirz859Be3JCV+YMUh1x9WelHEKxQOUXIHMOq5CXWAPSSBm3EUs/fQUBD0OUht
         DfiCg0ncKxARxCZr6kQFCRZztorSCMyfNOwZayZ3DXbtN0fPYGWM79p1yRrvn8hhHWXJ
         0AgEVzcljEyDgQmhBsboQLZRBDt53N6OUnRf4tAxcgskIxhJN8ZDnovm/pihyb74tzBq
         P7UbQrz2xD5vV7k/0yUk8IA75xkzfdgu6HceDplolMoK5VbVp8uhmTt7HERdNPANVfss
         66EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014358; x=1798619158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
        b=T6TZm0UV2fAFGyB9fIfbTqzTWZaGLlFc+nBGoKB37IuLkdbSfw/TGHfetIyQbjohNl
         EHv//QCfYf98KWQ9EmeRrQsEnisw5ZEC4kkvE5O83BVUENEtc6MC4YIWdId3rJy/LFsa
         g5Y7YZCGiJBi9uMKOJXWziaoOqeYR/Pmc23TQQGFswnIA0h335PH8UnmG+1SxMlKQejo
         SDCr8dU9Ze+R8jplg1LSUx9QrYjAOAVXfPWmBfDlNVJNvl1Otey8ImBYFLZoErm5CY2G
         rwghQQI19TRItpHUcgmvrDJTllVlTa17BOyfNvKv1AteDVzjxNvSuKq/GyUK5Dojbsu8
         JooQ==
X-Forwarded-Encrypted: i=1; AL+hErFtASb1gbwayhm30hohhWa7xtyVI98oesxjRJ0Jm5UTWIZlvrQ5ZS4vd3EiyiQou9vHu56mq39TLytWG30=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFIG2NQ+PmLVHKcl2FU8db7KQYnDJz9Leley+2F8abluXeoYaN
	7VvhxPsjqzLuiyXSW+GvGHtp6W/V13Z9FTHEHj0Sm+ckyy5i254dT3Xu
X-Gm-Gg: AZFdTZcqi8o1n7OTtSr4L3seqzJrMxbzpLwP5P/yjw8QX4aYBWrc0ZLgRMlIFbe05Pu
	zLGzH8HgY7bm4b0DnLYh02X36LdvnB/uBB4quI64JvTs1q05VNmnnMapDn6BZYUymTfp4BWKFds
	SFiEwfKAjFGp9caMPmrBYjJWJL13e7/+hy3XE3no0mhoJEjkBPG/hyRbOgCEupPftyh9q4t40Ni
	/kSy6+1LPsp8BE5fouBGASFJgqravYQRCa5NOgc8B3Ila6EppyisIKoTIuL0gSgnCJ0GTxYton9
	8YSbYuEKIFEokSdr0irEetiPty6bK1BSz4+7W5hsD8l46SxcM/aEmM/hck8EOy7UHgDPFSVr+Ss
	oiCKvgV1yC4xmkk4x6hVzyX+wqpgSv0Tkmm/bAQVlltf+P2/5DYgTvulMeFB4oa360W6oQUA+x9
	Vctyr5SN4G8AWJpWxHl0z42ayNojfvnEdOkaoX5GVsgPtYZmnMWbJ0TZX4d89BfYSmSqOSvgWSB
	D1HjPD6lIHNKAunQeMervbdP9vWd8Fs9S4cPDQ8WVayj7IAlWam/S6xuerHmDAWV+IXQDNVo9r0
	ocev+3XpD7yOGyU4k7GllgN4+/1S0e314C+oX/d+naQ=
X-Received: by 2002:a05:600c:e554:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdcf85c832mr69144725e9.4.1798014358315;
        Wed, 23 Dec 2026 00:25:58 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm7804998f8f.55.2026.12.23.00.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:25:57 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: dev@deq.rocks,
	arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	k@chaosmail.tech,
	sven@kernel.org,
	j@jannau.net,
	aditya.garg@linux.dev,
	me@dawidwrobel.com
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Wed, 23 Dec 2026 09:25:34 +0100
Message-ID: <20261223082534.17271-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com> <20261222132556.118349-1-igallaecus@gmail.com> <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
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

On 22/12/2026 15:02, DeQ wrote:
> So I would be grateful if you could hold back until this settles as
> long you don't see any severe bugs that break your WiFi/BT
> functionality. Also please remember we don't disassemble Apple's
> kexts for copyright reasons.
> I will refuse upstreaming bits and pieces of which I can't prove
> clean origin.

Hi André,

Understood, I'll hold back until the series settles. I haven't seen any
problem that breaks Wi-Fi or Bluetooth.

About the origin: I'm aware of the problem with disassembling, and I
agree. The rejections and the error code come from my own tests. For the
awdl_advertisers part I did look at how the macOS driver does it, only
to see which calls it makes, what it sends with them and how it picks
the peer to follow. The proof of concept I mentioned was written from
scratch. In any case, I'll keep this in mind from now on.

Thanks for all the work on this. AirDrop from my iPhone works here with
v4.

Regards,
Ignacio
