Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873469;
	b=VyQ+TwOQVhAUlsd0KZ8w3V78+MqQLmERwx3umTUFYAaVVTNxPjMFrgYITWY226kf8dt9
	 sLdeEXKhQKDDJmHyg1RzRCeyGVjAG/P9qT3rJnmKXUJXUB6XW5vYCUvigxP5ZXqYI/lD5
	 NytPc/729xtjlaC6XogtSCSULx3kYYFdVsIm1uTXJqtzh3fWoQYSbVufDaC6zh7W1SPRG
	 tTs72Cf5rJkzqbFzsl5pYkMILtWKljIcEjSXGOGGfGJqiD2qaNvZ1jiSZMvZ2yOqsT2/f
	 mWD7154TayXBprqGshEOy0s3B599Q5qX5l2cTn4VTyuGaeWpMjVC27omwFvlE13FeEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
	b=SdU4Y3J9hsk/bRwPRtXhV7nInmIdQmsziQI/GiokVMRdnhiWuWZUkZPn3mO7yr3qf5zj
	 Ea6sq4u7ArXd+wEIR7133eZCDceRNEOyXeLaS+q9rzVgJWd1/LkxfM+ALjaCT/VKVj6LS
	 RdfWPH6wI0z50Oue7Q8+CjdZ4Z7dyfIrfMP3HnCB+b0EzOpuNzAmlaYlmmpHuDMM6qaSa
	 pu2IHCllJUu1QfZ46sV3NYy/Wr9XLHSLa7bOA8qE387n1NFT5nKiUkyym5mDh5rrJVU1N
	 I2O78gUPMWz/meWLF5VVsmmWaBvByrViMix99maUD5UcffVJcxnF0uFaZMpovFSnchA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruIvRIou;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A8E6072071
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A8E6072071
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruIvRIou
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1305789f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873467; x=1798478267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
        b=ruIvRIouuWTYLDy95zSMDJBXv3ipPlfR3v7xLJPH5fv0OaptPPz1lCOreDRGPbE172
         hc68V5PZJvrMHth3ewmhxKWnvq/FgY8YIIdtXhI+YVCIaI41cg0rOGQlUwRp/MnK7kH5
         ZIL+lZeOsdSA7qzo1qbcQQVEjiTvbByoUuYO37m5e57plhvvGu1XuPSQQirrO3U1AshM
         x1g5483/H+00tKvaB9arcT2lSUs5C8dFfh+y5vu8xBCN9Wh1NZhNFzhQH0f1JkswC1b2
         c4shGWvvhYI37tU1Avl6QuPPJLCOG58vAKJC7x4azRk+B31IqdyE5XWSP9LPtyWgmdCw
         SsTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873467; x=1798478267;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
        b=L+V48I/j96tZZvwrpjtJXtDZOKcY8j8/+G2+MdM64eP3B5fm/eGHpvVJ7+qnPpsQRC
         KxC/rC89nQmSjxuC1ngLDbwY2tGnLxoilJXZT6fJdEfNybYMArdcCNYsthMIWVkGRaLU
         ysskFAG0FFbQuuOJpqkaUsEYVWd+jLAz9nBmpZ27ZCbhUQuBo1qV45HT/wqPrNg0Y8v1
         WAzDbiGVM6XXxS2Cc+THnmpTpS7U2bXUEhtaaygmP6UN4jxQA2469F4qBo9bPKSLlQVV
         AnDIWerqAR1w8aE7L7qv2tnGQRmV8WV+R07gsIPukFrbQRDawikLz87HZ2VwvA+wjz+B
         R87Q==
X-Forwarded-Encrypted: i=1; AL+hErGs9SlsO5yR56MKmg+TxHprKzALKiKxi+74x8VjaTZ3jjIOs5vm6bB2PH7yV5h4QlLkFQJhet6KEQdeEUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqApM0/trxRYI5aIQFdtjT9XkaF52ZUIWGTpF8O9A2c1ergVLh
	yKFT4KkoJUITOFb7uaHD5eiIKFTvmi/NgmbQcTyx+AaN9LjpnQtlPzsV
X-Gm-Gg: AZFdTZfdhxOka/qazvKZ5kvoqHwIMGeMA3WMESeujawtx+rNWCmN0Z9uxj0BBKtPDjF
	3kwFdEvsogtO4zY+87JGpSI9nnVw6AHXUkod0L/wl6ji5LDdl/Vpo4d7Ndx9KON9UhM7mU25i+f
	s5Xk+9lOuc2lq8ohZMAof1pU14/oOyF6xsevmCJreRlFmuKuVRghn+KdzSE0AcIaWSDYwhePILm
	dCGdRKRv9Em8U0iSFsQLjWtz3CeGkO4iYDXr6v117Wsg/Db85RmChSguMcmMfoL+NIqH8Susctj
	H9sQ2Lgw6BH10MAemiWnH3Otdu+BjmKwGCBsjV7WRYfovQR6Ii9ZE2YGadP1jj0WLadC0/bScj9
	+KKq3YDWpIsPA/OyK5e1cLP8weKFy29pCyKSMp6QYH01c2mzBBfMD1slU1CK3OaklgbcqPv/ZLG
	XMPf97N7diziCxW05Z2dWZhtvzG/fj4dsyFlKq5tYspw1yv+rJTEmdfe9sKfleUIg1xjfDjG+H5
	pcuonzAdrjrAibFBQQAyK9Abx/uwxDI6Dr2+C5GFBqWekf9gz3fejUEEXwJazx9Z88YJasJZMnV
	iTav4VL++KD9VFZotJw8mU5lZZxFpwsbPf9KQTBiPw==
X-Received: by 2002:a05:6000:310d:b0:4ee:be89:3419 with SMTP id ffacd0b85a97d-4eef68e2520mr11039814f8f.24.1797873467001;
        Mon, 21 Dec 2026 09:17:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm18570821f8f.16.2026.12.21.09.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:17:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Dawid Wrobel <me@dawidwrobel.com>
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Mon, 21 Dec 2026 18:17:23 +0100
Message-ID: <20261221171725.165203-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208122902.176043-1-dev@deq.rocks>
References: <20261208122902.176043-1-dev@deq.rocks>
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

Hi Andre,

I tested v4 on a MacBookPro16,1 (BCM4364 B3, firmware 9.30.514.0.32.5.94).
It is the same out-of-tree build as in my replies to the S3 and deep
sleep series: brcm80211 from wireless-next built for 7.3.6, with that v3
series applied (host ready moved as in my reply to 2/5) and this one on
top. All six patches applied cleanly and built without changes.

AirDrop works here in both directions with t2-drop and an iPhone, while
the station interface stays associated on 5 GHz (channel 149):

- Receiving: a 5.8 MB Live Photo, three times, in 26 to 31 s each.
- Sending: a 2.2 MB file, once, in 6 s.

Receiving needed a change in t2-drop, which I'll report in your
repository as it is not a driver problem. This iPhone delivers the whole
upload and then waits for the HTTP reply before it sends the terminating
chunk, while t2-drop waits for that chunk before it replies.

On the restart problem Dawid reported on the BCM4378: I don't see it on
the BCM4364. AWDL_STOP followed by AWDL_START within the same module
load worked 3 out of 3 times.

With the deep sleep patch (5/5 of the other series) and power save on,
one complete receive and the send went through. Over that 400 s run,
with AWDL up for about 100 s of it, there were 17 deep sleep requests
and 17 exits, none during the transfers, and no "no deep sleep exit". An
earlier run with AWDL up for most of the time had 107 requests and 107
exits.

Two things I noticed:

1. "AWDL awdl_opmode failed: -52" shows up in the kernel log a lot.
   Per 400 s run I counted 207, 120, 106, 0, 7, 9 and 39. t2-drop logs
   the same as "AWDL sync: Invalid exchange" and tries again until it
   is accepted. The transfers completed regardless, with a third Apple
   device nearby as the AWDL master as well. Is the rejection expected?
   If it is, could the message be a debug print, or rate limited?

2. About 10 to 13 % of the incoming TCP segments of an upload were
   retransmissions (413, 471 and 570 out of about 4280), and ping over
   awdl0 to the iPhone had round trip times from 3 ms to 1 s. I have
   nothing to compare that with, so I can't tell whether it is normal
   for AWDL sharing the radio with the station interface.

One receive stopped at 2.9 MB of 5.8 MB and I did not find out why. That
was before the t2-drop change, with power save off, and it did not
happen again in the four receives after it.

Not tested: 2.4 GHz, suspend with AWDL up, long runs, other chips.

For the series, if it is useful:

Tested-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com> # BCM4364 B3

Thanks,
Ignacio
