Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847036;
	b=Pu5lIq/r3aoutLNs7AEzuS1qJZfKlhYQgSn7HUB6t/f9mhq/kySLiNqQ28rICU9EhI6V
	 PktryUNMlmRuprmWpqtosD1VoF4pAEfW+2ZkBgED7GnhuFZoVNA1UTQCkWUa4hdg9W7jB
	 WHL58j1ukTrxcKOyXRb/Ge4aDhWLaDPnzDsSEm8NdCepo7O7HJ7tdjj0XW4hrELEV9/A0
	 bBSUSFYdehtwT4ea31bDPrA5Yzba0fYYbp/XxSJij9E31xqYugs8+FJEmDljkUgecgvxo
	 ja4iy7wcfA5uz1Bnk9ldSGDdByJV2buHHWtITZyb2jTEslf84cUEft4e8tPHDmRb/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQsHDvDx5KAur65dCfdoQXu7Y1t0SyCZzJUA7qzz428=;
	b=jdBZgVKCs0mJj8PY7IM+8J9a0TGx1/IfwlDL9bp2BKopL+5ASx3lz/ZLikc3aeVjRxUO
	 zofuNnHnDqnryHiTi2yss9PAD4XsmxJO2/PK8oW5+lF0drdODUOesJB7EpVFEKW4Knmea
	 XU9Rsgm/qPV4Bs0BmSnhAm1Skfcy1tp8/pzDL/y4M+qs1E89Od26I/Yk5Cl5urcgivoDy
	 iaV+HfMAhLHL26Dtv45MV4fwUfyxWLkXR5f4YmqkUw4/Z5d1VMI3BRbskU/iF6x2h3FvA
	 C2X1FKjX97qdmx4zFUWBzTLPrnHkCf1LCtg7ILZgcgHKPzZhdDQY3EgHs1Hg7diZbBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8GusbkA;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C91F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C91F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8GusbkA
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so744773a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847035; x=1798451835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQsHDvDx5KAur65dCfdoQXu7Y1t0SyCZzJUA7qzz428=;
        b=D8GusbkAoVcgoxKof0QywqIFBqr1XB/tRxNgMTegSRQ8RTB6r0eIoD4WWCWU3414pY
         QZshJg6iQ7DHe8qZQaCOGAQcvvaWgfh2eJPq4AC/tGhDgArfiDS3ZPsSKX3RXNvmXS0S
         Qk994FAk2N3hB0hsg5E/wmDliep71TXFXNifTeYdgROgaS3JW0nRSQtuK99R+Z1hJ00n
         L2We30NeN/sZxxNeDKdN8fRyTKZ6ST8pNrZBS2bT18eH4tK2LrtQe4eLNMY5FeepkqGC
         coCPzGcGvT/XqlKRAEmuySL73gHn+EFRpRANGo1yBA4mIyHOtf9yrdK42g+RbrclIIjr
         iXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847035; x=1798451835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQsHDvDx5KAur65dCfdoQXu7Y1t0SyCZzJUA7qzz428=;
        b=hPvsV4NlwrzSzOEcB3V68o0ouvOefZONS84HBetV651pRdIsYOr9CmAzztk3TImG7/
         hDzBcSgqqoBzHT7knImZ/pgrw2D7rO36Mmhvz6rSIFNzC77kbyUwkBsaKPGt3Amqhz6Q
         JCWlohrxDMiC1XaHukkt7RNXg5POCv1LaLLF9Gcqq3Z4W49mW+Nqivw1G7x3v/hSNCZx
         7Zs32M30r6+7xT55P/YNWYxD6VjY823/H1m9aVNK1uYBiDPrPGOBk6QRZBzZosjHqEa4
         M9cn4GgDE0v80sqxHRaiC5lFP0RAaWDcsrP1nZU5+Z6TFvO0eiIoWUZ3khJ/MQg+guPW
         fuXQ==
X-Forwarded-Encrypted: i=1; AL+hErFEhcWKxoRglgjNhTFBzjQL5g7Dz9z9570A0JxSjwpilU7w+skFuzsqb8gK7cf3gUe/AprauzY7mZDxWxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvDhPli522YR4w1LL0NiQRxltzA3NRIh/duEcqFNAhelXRPIr+
	mDTedx2/RhgGUjBex+bLEelI4OpSHi0DQja7FA4QVx3QcgqLB1wGo6dJ
X-Gm-Gg: AZFdTZcHDijMJLtLbNqsN7s+xw88YHVUn6H5LAXvLk1j+/EBcofJsna/Wrl813N5K1a
	/BKlClKLVrymu+zzJjS5TLg6r9lBc8oRBknQdAKPXYVIlnNE9qyJzYPxfjqk7nqrUoXqnbQSh5d
	nErj2rC3By2DN2jO1H1x5NAvdz9YzR8bPlaB6qS4CFZ2/S1cfU7GhksKC0wR1uFTzRhQAR11Q8B
	zFrcSUR3Y9vJ3rCB2LsXzNzdKAecVw9Ylt7Tqh/8t3+4SlckqSSV0I3qV9aktJQBt3gWs1D8TaL
	NUyr0Rnv2qpKt5/nf4+eQB3LG4LChVFWOMpsF0b+hcZKvehgctJMR8b1R/PhZfn01tcMkd+twxv
	DHE2PRI3pXiUcz0JatB7xI+K2UJWXXkSwSa9IxdMQmjWQsck6CKl74+siub/Znl+D9Ggk3l2YrF
	PujaLIVeq4YiVA5GSxh4Wbx9DyZdxS2zG6lGXYOQAg+RtetnO7ivGJ5sohKeA4rYSJwjB2GhcsD
	oGrY5Pdvz2InO+Z/kCmuyXsGfAX9jQTg0er9zGXH5jUQK1sErgdcfHKTc/2Imhuzj2geOqkOoBB
	un/sJS82Jm5+S80hewcSiofi84gug+yQhoTI3tsjy1R34GTP/QH6BcXFE47btYWv
X-Received: by 2002:a05:6a21:1bc7:b0:42e:8e41:387f with SMTP id adf61e73a8af0-42e8e4147dbmr1856116637.28.1797847035527;
        Mon, 21 Dec 2026 01:57:15 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm5446900a12.9.2026.12.21.01.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:57:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: Greg KH <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v4 0/2] usb: gadget: protect configfs strings across bind and teardown
Date: Mon, 21 Dec 2026 09:49:03 +0000
Message-ID: <20261221094903.73682-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217160056.402407-1-26031212468@stu.xidian.edu.cn>
References: <20261217160056.402407-1-26031212468@stu.xidian.edu.cn>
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

Hi Haoli,

Thank you, and sorry for the late reply. For patch 2/2, please add:

Co-developed-by: Vineet Thakran <vineet789thakran@gmail.com>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

with the Co-developed-by line directly above my Signed-off-by, as
Documentation/process/submitting-patches.rst asks.

The two Fixes tags and Cc: stable@vger.kernel.org on 2/2 are as in my
earlier mail. Note that the address is stable@vger.kernel.org, with a
single dot before "org".

Thanks,
Vineet
