Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001542;
	b=aHM45U1tfh6k1u1fjymfjNJ4rkvSrBKwN0MJwPsyt9wTWfUazxH17fOCj68cIdgzw3CA
	 egqADUX8sb8Uo5vIq4cN6K2xt9S1G79f+f30HuTgMr7a3mMNiJZL1ZYZQxrOOPPWxRvIG
	 W+5iau9d894GP4qNWf+Nc1zJu3Wdh3Infl1Ks2mQK3eahDbsrsbOF2Ib7V36nGoZEdXws
	 T90PQ2fQFDQy3HynHuoGOaaCELbp450aFJHjO4M8Ff5HPXQwH/ICITrHay4aB5ACJ5C5E
	 IozjL961826kC+ovAcqCij/7gseyKVDFJRENL1rHsIVuraCsK1UrbEEBLPPldLQGBkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
	b=RT76wxTO9AlwlVisWihB3PFPJ9zs/RaAvjCHFchk3lCOl3r47bZp4OfaVOT7ePk6mqs+
	 haaTQwFy8V8tSwSYcR/sHMG58quCLqjrAUF96HvIgXIyeEXyfHm5bnCzFQvjvVnOJTCYI
	 J5e9olk2fCHIIkRpFo+PpQSAlAZcbepG7W2RMpIo6nT4kRyHCFmiqwDJL6sIAK9xrnTg7
	 QpUY7/ni/JdMUXehHtCzak2tORpF3TQtQKDNF1MBKKQd66Yrg3N1tJUTE50jlVwySYtBt
	 I8v1MtJ3X2UWYXVQ0pibOOevAiNDKD8AfUrDi+7drZPVfwgoiLc6qK4iwEzzhcDcLKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6Y9S3Be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75697606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75697606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6Y9S3Be
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b10d24345dso9706437b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:05:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001541; cv=none;
        d=google.com; s=arc-20260327;
        b=n8pYVr01FKjD2/T4Bk8ziUP18nP8qllBcvQ/DGxqTnBQI6sDujFK305GZOu8jMMnGG
         qpkLhVKApQRdRz45JaRY4aa05PjTnq/7Gla/jKiUT9rv0KblEerrFznbqa3k7mlBM+la
         IScFatyi07koeHAEHG+I52+bu+WZWIioxCOeffv0gUwwOBeMy+BhPb49cStRA/GXMnGp
         Y9Z+ZrLSk8AXWjcyjFpdCX53KOsyVuLyx59vscxEZwo8RiYRH2GIp3p17jEVFSKdZLUw
         rwVjkVlq7QrXQtyQGdHILJ4Bjcx3+BsKhsUwCbTmxZbS/GJjXKzyVAOUNQAv4ON7eosq
         TSBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        fh=tr7uzX178GFlLRyiWz0NXTcKB3f50HAQykzdH6Z0o1s=;
        b=To1eBQJ5YuDhzgELEsA79YWpRSBp8B+FCTr83YoBgusDrkHMrjSGCEZo1UR5rWEt2/
         D7oHSReB0wYfXL8uBTCGS+8TQa1zKT715JcBslaTABPYBJJWxLTV5Ze2hs0W91iN/moC
         7I8R7CaaQkdVUl6CwvlRHOGYgna6YhV8lD1fwEwpoL83epq4meOe3UzTE17BdUftfkuu
         bJbwg0yfmvrzjQVkmo+vHMHeiOr+bp/ORhjWjPt4t6sxfQBK8rAmLRZsGBB3B6sc+WDj
         X3XK9g39pWzaeRzS3Cph5T37PN2eZXVcqTzjKKqtxAGEJP86Fm+OeRFH3ESfrkduEIpF
         6szg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001541; x=1797606341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        b=v6Y9S3Be0KXEITfAHZUo+Sjxe1N93ZS9Zm58XS6ku0Y+/0RvoY05b6rVrH2nKaEZBn
         09KofMv9kdvXwKHtmlLLVExOpM1EBgW0488h1hgk0kRvTKkmESGymaT+0b7RceuFEeRk
         +PpjsKPcbjcS7pNFX/O953H2NwJF/S7s8z2N9EwQvvUpGX80S6sEnqjWygDG6FbxOMiF
         ER36WngOYLoNARocVuEtO0Xo3gjB26ga82XMqyF+5G1/PiDiEHUj3D9NO0c+JX5QWiZd
         bpMzVF/JkVUS36LOT037NhfWppaFDrOLvm/dl/ys8YSo0Q2HnY4mYGwvezHEGUg2wncz
         iVgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001541; x=1797606341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        b=pib57ubvDWAO/swU0iDXlpA9Uv8whWBIlP7fuUfeCJQvZEYfTvC00jTsN38spWlfyb
         CHwS/EaLwsCy8MqrteSlXY0OaqTLTVkU0V4W7xZwTX1NmED6XcexcC+sGXcPYWPi+82s
         Oqnrq46ywnbyjmbIizCPRzE4TZ2+Y3ZRrCVcFwVRctJNIsrPdr2JMjHAEi2XGPFlRDeQ
         V4/OKEAoyXskdKZ6TnmzUB5KO8Mut+NQmlO5PFHnEORfwSxq/AdPnzuhq7QygGPKhnyU
         XfUjjR4kWpDwVq0ySFHcv33Real6vFi7U0mRvwGS/Jmsqu8mFYx5xnzBLp8RzxaZsTnw
         bqLQ==
X-Forwarded-Encrypted: i=1; AL+hErGrp3q+hWyKeS296OttY6pC9QBf6pXtKMxID2CdX5Z1nv/XE+TeYl+Y6hUsblUKgrHGjKGr/GT0o0Ff6vA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcEsEZzvBxKkyXNiCU/6cOeTWC8rfIrwC0OKhou5z9Diq+uM8v
	HsS+f1/xqFQGe0Huv7zOTSV/f0Y+iUW7dntztwh9uVCnP7wPlkebYRAA9n9SvSjK3YS/DOEDIE8
	Y0IZcVFaQa1oq9yscqYdJpEM7SmGbXhhezPD9vB8DSYMMzkQ=
X-Gm-Gg: AZFdTZcpjkTxowb7CzNNEB+R5N/rIeXtrF3jrOrNSmVVZ6WwUCJaQ2bUl0gqHH7uXXf
	Oit8qx/2/9w+3Qi5nTNbcuVF4SAxg9BMgIii9K+5eEFvDczhhTwv79FdlqLFUYEUdWH4Y6gY0f1
	AJO0KVfldw/RVtr7oZScA72pmS0H3gaAt8Q4AUtOl8gChAtan8YZWdqjHnVynn5Hu5fyQUAMsKl
	YFfOLk8LmBJBM9Gq4Q61KD6X5y2zKxiwPXVM0IHKzwAGdFvTHx8RYyeEI4TVkHKTJftINgNnDn1
	UM/MsIXNbA6EhO4yFyvPVlpUiiB5OIjOdv6dAO7K+pZwFgRrl3uUtRRuTkeZ0d6FS7Ossoyk/+Q
	DK50zTZnJiWesDUiAdfY2W5E7/0E8w/3XP5zUuq/PEwXte9pgCx/QUdo2HTMdKPt5URQF8LPSJ1
	HTYPh9eSOBi/2JayaA9iM=
X-Received: by 2002:a05:690c:3382:b0:8b5:6578:5c9f with SMTP id
 00721157ae682-8b75eb3cc03mr16555707b3.57.1797001541288; Fri, 11 Dec 2026
 07:05:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com> <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
 <87mrqbyiow.wl-tiwai@suse.de>
In-Reply-To: <87mrqbyiow.wl-tiwai@suse.de>
From: =?UTF-8?B?0JDQvdC00YDQtdC5INCQ0LvQtdC60YHQsNC90LTRgNC+0LI=?= <aladex@gmail.com>
Date: Fri, 11 Dec 2026 16:05:29 +0100
X-Gm-Features: Aa3M54qqr-qVJAT9ot4b9_WlQYraoCaBvE69CfD5FpA5M8CVTYZxvHYdn68Yw7I
Message-ID: <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2
 volume ring work
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026, Takashi Iwai wrote:
> If that improves the usability, it's acceptable.
> But, the lack of dB info without TLV is awful for user-space, no? How
> can user-space adjust the volume properly for a certain level?

Hi Takashi,

Thanks for looking at this. You're right about the cost: without the
TLV, user space can only set a percentage, not a given dB level.

I left it out because this device has its own volume display, which
shows the position on the Windows volume scale. Without the TLV,
PipeWire and PulseAudio map their volume linearly to the control, so
50% on the desktop is 50 on the device, as on Windows. With a correct
TLV they use their own cubic curve: 50% on the desktop becomes -18 dB,
which the device shows as 30, and turning the ring to 50 gives 67% on
the desktop. The audio level would be right, but to the user the two
would look out of sync.

For this device I think matching numbers matter more than dB info, and
they would work out of the box. Would you accept it without the TLV,
with this explained in the commit message? If you still prefer to have
it, I can add a DB_RANGE TLV for the table and try to solve the display
mismatch in PipeWire instead.

Thanks,
Andrei
