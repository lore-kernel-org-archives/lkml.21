Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474239;
	b=11pvYXvsI+NiOQgp5S2eCGQIwDBa30HMg+dQ+GNq/hEehEhSySF/X8A61tQXDDvWKXob
	 CYcOxMqNt6Aoi9efSEbK7tO+eRhtZNA+9dEbuJY+me6EVaepd5f/pXHf7JmRsqGwTwwRY
	 N2w4ExdkjQjMlvcMcTF3Vf2+1lFDrn3acMAKngmST39f8MftBoY5JAvDWFMLKZqbnfWIQ
	 L+EGMFu6ZsUwj/6ON/EpD2ZyWGgChfDXxSLaa7s4c+uAsw8QAWiRAYg+YDJ/t8j+ZgoNW
	 iVa0gLFEJ68frly6VvmMYEpg/0vWseEZ4UPgc3ST0kBCtR7Ll/K39H6E6e+Ul6TcXvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474239;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:CC:Date:Message-ID:In-Reply-To:
	 References:User-Agent:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
	b=Ws3P6Vxbd3EbX09fGYy4bx1pE1yQu4T2Xv/9/+oZ7fT7++huPHiRKLA8U+N6pVrtwCH1
	 hMcNHOZxwNus3O0rFO5tRqk9S6ECskV+tE8Lg0Bt1JGXeQ49n9XDE5gv1Q02TfYQz+Ptu
	 UyfGkNIMm10RYI7MbIgC6WWnduAXBwS17eV4jMYMvs0hSTmh5LyU4eEM4wIut8yUwvUiF
	 W7locSni7kEtbmsWUsOKYTEDMWMu8Lemxn/L3EFdHM+Etsp66FLsSQQd3yrZWNW0qe4Vd
	 8qimVCCxPrXi11abTW9l2fAoplyJtZ3wZQ6vQ7U6KgnjcU7NhK9z0Q7pDrjkqw84Meg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XrjvIlcy;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2BB606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XrjvIlcy
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso2520412a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:10:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474238; x=1799079038;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:cc:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
        b=JPhRw+4gcrAd+Xp4rFWGMRCxKs6Yq3GDSK4l73QenHQjwqIC/pEfZ/mXsYBjGWr+Bb
         CYbNIaH9N7l4GEFhD54j4LeGcp6hdHr5wRBLybHao+FBtQnLSNT4hVjgVMrB9hjU+II7
         cBR8qwTpzk4qRpZ6XbbOdjQuQk4ezFrt5x5dTLlZFtXOLiGEC+zhf8yyBwoNE+TGLNJz
         t5m2IzZkQOsN3fSvM6C6sKyX40QxuShmA8c11UjHE27mKQdKd05RIsyThkxZ4l+WDQzY
         R9xL58m105lbzSd6ip2Gdckm3sB1Di/zOaHQkc+L3L/iYRPOt4enQ4jBxnreaj/b00XF
         cRWg==
X-Forwarded-Encrypted: i=1; AL+hErGcu9PzGxwbFzqIbu+nDD60wCM99J1aJvtlJeUSOhHCmwmz9R/3FUUJ4a9dbwsifEhO42hiWKOGGu6CuuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ9poz2R4vBY4hTr9TgPAwcXCRaASW8mL96+5/Nm387IqLT09E
	eHEv4wGuGCOWZGM1pZRsJEz7meVy8eQGxkQyFe18XeQhD3sMoJzhji4UnoHW2FwzyeCESnA5Fr2
	f13j30feDKwBpweGuh2cn1tUDjsahDN/QUGTkhfobVLfGXVINLIEF5XgzRlffS6yqHRSov3gDPK
	0yb56d7qnhXEDfJaK9dLEc/1BKGEbbanm+z1PU4RxPLD2RfKCqZxTQT6P/O1KlJFTs3ULKrZzRp
	ffxbM/WPKyVakVZ484PWkiVgw==
X-Gm-Gg: AZFdTZcJdu8Gos7w7dOtjQMhv/YMY7o8o2E17UCm37K10QrRbQME/+8dEpIgMitYpfu
	LHGrRbXcuIdD0hO7jUbGz/4XT9Es1CSvM7qimvmYXfHwib2H811GtQexcnTOEOwDDBHf3LEtE8X
	UOMyyap9rYwLalrKEmvWx9l3/ZB8Hbpz2+6vcJNUF2tWBgwrd/ZcZFb8a4MqwTPLif8M22w3/W9
	WzmzPZNzO2PQ6VY0QkxyGGW0shmfttbGFS5S/UaujnIKalUNI2uBInJYB2KUzVzTV329UVuMH8l
	515b1HlJGY+7t1YZpoc5mglB09Kvt3PVk8H7fe0Pze9aD7gBf4R+NvRely5ZwWcD9/Fk+gKvHfm
	mo/Ma8gKwsV00tHp7gVwobuh517j9Hdd/YjoMbFYdR07JEnthrl/nrPA9YO6XVZ0Nxeo2c1w36s
	C93kY2ntS+cglpCDVjUKAQ0gnDZDT4/PyYR62HE2koFDhkalJPDyWc
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr15642438a91.11.1798474238492;
        Mon, 28 Dec 2026 08:10:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc9e768417sm828264a91.1.2026.12.28.08.10.37
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 08:10:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c56be381570so530452166b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798474236; x=1799079036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
        b=XrjvIlcyzEruTb0JZ0dvRKGeaeojnyh99XRAOiY/OdIK/X1d/LpbI7HOpf3k2uNTia
         w055jL7NDXN+JsWwwsJF5slE2KKWm/4zY428nQpciUYPTMUZtljz2oHC583Z6vofn58V
         ESXEdftB8lYqZICjiGFa7F+kucIQbaLXyzq8c=
X-Forwarded-Encrypted: i=1; AL+hErHREbnrhDDOkrq1lzt2xROr2K62GhtOlGSkvPYxTjUy9rBL1ISAI7TB/NoEAkYt8nphrnc1OdnqtutcduM=@vger.kernel.org
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1161451966b.33.1798474236693;
        Mon, 28 Dec 2026 08:10:36 -0800 (PST)
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1161451066b.33.1798474236302;
        Mon, 28 Dec 2026 08:10:36 -0800 (PST)
Received: from [192.168.178.59] (f215227.upc-f.chello.nl. [80.56.215.227])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm789080766b.6.2026.12.28.08.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 08:10:35 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Johannes Berg <johannes@sipsolutions.net>, Yogesh Gaur <yogeshgaur.83@gmail.com>
CC: <linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>, <linux-kernel@vger.kernel.org>, <brcm80211-dev-list.pdl@broadcom.com>
Date: Mon, 28 Dec 2026 17:10:33 +0100
Message-ID: <1a2bd6af4a8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
In-Reply-To: <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
 <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
 <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
 (sfid-20261221_050122_600170_D3BFA0F5)
 <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
User-Agent: AquaMail/2.8.4 (build: 200804039)
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Op 28 december 2026 14:14:48 schreef Johannes Berg <johannes@sipsolutions.net>:

> Hi Arend,
>
>>> This long-standing issue should target wireless-next rather than wireless.
>
>> Johannes, could you please take this via wireless-next. Thanks.
>
> Until we decide that it's OK to let LLMs apply patches unsupervised,
> this really doesn't work any more, it still means I have to read and
> review every patch thread related to the Broadcom drivers.

Right. So do I.

> I think there are two choices:

[...]

> I'd really like you to have a git tree, I'm not convinced option (2)
> would be very long-lived either given the amount of activity.

I guess that could be arranged. Does it matter where my git tree resides. 
We used to have a Broadcom group account on github. Would that be ok? What 
are the requirements for sending pull requests?

Regards,
Arend



