Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988613;
	b=wqX7DxvSihIS4UkIMYsN5LgBkDNYea7AxbS1eD2pLTxNyThZC18dHhP2NWTu6mu8T/+5
	 Pkrk2tCsOglBwm3opAQIdYp9AvqYDb6ZNOsivHtOHa0HdLtB8FdHdZ6ndYJlp++GtuhUC
	 ZpXlWM9Oo8AHmilZQutmt0xMiZo/zIVFeQN4XFlSK2Te99WrkHDyzW1RLLjZDb81SocW8
	 OZAo525Tzw4KnCPw5C7xII7BZpOlihbOK4uYLKspR78aVD/E24kjJjk/ppdjOhRUoj7yU
	 +sZU4MDtswlslLxQ7fIAeXQx7YEc9lKvwEYVJKwF9iD5IosQ37+ehSRoJpqcbgr4H2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
	b=b7WkQM0OaJvR1nwRbnwghl5FhDugcrIDKLUlkxqouTl1jaxgS2PUEnGP9Hfl4CleTbxu
	 f3tSnjGIc4lQyjE+xcjl1xt+o55zVDuUbNSUQogR0Yad+vBfNJmjVq8WK9VeAB08seKBv
	 VqFxH1UjyGIS0jsmPqjJ/LY1Tvk36OT5Vc/CEc0ve9otwAUkrhQfLE38xnR3oa8IylyYd
	 Of88KgzVgXLaLkXEFzH4wwnu5CeGaMIVUSbo0rh/gkojvp1dFRlbp1RzB2CevV2Sus3+0
	 0/BJNwLoIiIrPPs6rscODZO1V0HhkzXJwEd9tje8g74EwUr/uin8hsoqw53dcpOGZlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tg61j8p/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A4A606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A4A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg61j8p/
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b7aac1211so310992eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:30:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988612; cv=none;
        d=google.com; s=arc-20260327;
        b=KbIBBrc2E19AVHIayA8GBQRun3nwJ8qclPIrThX4m71mXZMtp3xzh/b73IK8pdy8u0
         zjTmcDOADo6UOr0jxLJfZvxq2SVSqrNgpWo0uyMtY9Rm1CqR0nHt6yOWsaXrK2JD31bH
         QRSasamNASvBTVuT9Qn1uzZxFduOnJxqnmHk37gOJQvPUuXNkEPmkM1n0zU1cSxYz5nF
         JElnCxOwcNhyPSkPpQ2Q4+ddFb82y83O72n5DG3LhjCrssl4xXa0YDEQU7jhAMvDdN7A
         s+XV+Zat5h8XJHiSYkRMLPUqCv6c9PoL7KCHsUIF9hn80+fgM1FAQoGbpOgj3s+oQaX+
         X7wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
        fh=rBS9ntRpxoxWPHFKjXPc2+q9FX/7QakQQQGshXFhyds=;
        b=GdsW4IG7b3PYGkOmrclaELZCdJwWcH0fe2241O3kOo7IWtlE8Cf6IFX9KGDjuSfTyu
         KRgCT6Ij5X/ecpwd57z1eW+eJgm7/6aC8lJirOecMLlqIq4WrXaikpYdQyDysLdOYBzD
         Ru2fkE4jIR+Kmf+1B75UYTJHh2q8lsBLwaqQ3uqFcW5MuWKpAmsctutb6GfBhe4tVcF5
         DUlpfsn9q1vl6CX8ZJ9t1FxsHumR6OUx6lvEjtk8NakNlzqD+2trIPPIJK6k2Al4Lsxd
         P6QxXKPFAQaDxKMzjONCz4Ug7K+MrEKjJ0gFXA94m3PuWM2nKGo6hJdZQ3XCeM4bWju6
         rBuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988612; x=1797593412; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
        b=Tg61j8p/IidON7D543LMglQtiH/bFuF09l8hYzc88llnQzfrbflCgkfVabzBbzigu+
         Ze3tTCT4LjYH78J5+Ce3I530IAuG0PHYYHgYLNXvyD+71VAlSYhsia/48vJxIAR7J0p8
         8552brqrmbcnnKFex/CHr0xM4OxERmvALY6hrvn5S8epGhOQzKoEq7zPFUNHBPO6FCby
         Ar2It7rwvsgOQGI1LisQLDLFdp8FraU6MiFqgtscq3003oaj2kEQ5jzDUYMoJRzjGfUI
         hXD9nmUYOYuI3xrbH+yVlQBbrBGR16hT2UDhidatnsj6dEezlbxVmfWcZPfD7pmTNpTa
         8wNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988612; x=1797593412;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
        b=rWNhvTMV/CO6gxjKhOJ2Wek0leA591zWbP8lDR5EKJzJ4jRL5LM3nlHk6XO0eyI19o
         o5/iwvWg5bONNYecnJqvZMWpF3aycuy8hSO8/a/NswSORVhqJKgRavFWgAm3uDKM/OPv
         tFBebZryJ6aFe1O1ombEKp0DPq15kfaSzzDq8ua5kQTTFgN45znWaPpfYohZ16k7bAn/
         ehW9pSTnV05yPyQ1+oG0FNrYleHQyewj0yXJzfil8MJXlaRrggNhBt8LzYHUC43CVqZn
         TzUYf0/8a2idhVLkmiwnMXjtdnhsdDpLUnJSorHDIfGMrp7KcjaUMu38iVP1oCBN7tzh
         BtYA==
X-Forwarded-Encrypted: i=1; AL+hErFlGLYUozV4IsduMhCpvg0efErJewIWFd7U5ZkKSftL0t9Zyj6FvIMssjL1IgMs4vUfC6uLXChDpFKtBOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NAb+OmhG+4vZz5qDshf8DcDQlT6Vlx3mlWJ3pseMrPYQrTRAt
	gSq/AfibvQlgNtMOmM5flPJnaxd5lvf/WGyND0yA3vd2CAkvGMojmtLMxQdFU8way+y23RcfOHR
	5hg35B6BG3nQU2tBfxjMBgEkbv/MR7W90CSPmqZ28zA==
X-Gm-Gg: AZFdTZcvzT5Khy94TxSvoL3lYnch8cbFLif5ql0qIh5SGkSub+/J1+/eVkYMWqE/OUS
	VGEfZMRT07NVBwq6kxZcnyDHUf/JKvTT/9dbdgnoXHksPkkvX3XayxDvBZtvZqFxBkLm7OhUgea
	AQCFt7mPWZGl0jzSwBv+suCAJxItIAl+BjuVh+RhW+krvzPVfoBzAk82UH+xMwjwYIGj5Hjw/v0
	y+FV/ceIHesfox3aoldEOP0PnWr+/ovTmR01AQI2eKpQL6fllbUrUtmdVfJFdvEqxamKtk3CgwM
	hMh1Lh6WEk38sy5ACXIZFVJW7vmafg91MdHA1E7eRgBcgur4vJ+nftqrWOlGvUCcdsXw8PiPhpA
	4Ht214bfZ8r0nePLPbPH3KWvRLMUHhIyW95Wg4kVkbNKa+TE6eiFsdDhcJ3QTpol+LDdLyefLzq
	4ckEEXUap2wtvuP9CFDxrPSvsyTFv+OWbGFkyFWOBjOarYF6PM15GbbPeGST+6Y5pwg/mfb+8yG
	A==
X-Received: by 2002:a05:6820:1388:b0:71a:e645:ddc3 with SMTP id
 006d021491bc7-71c4cf27001mr1617505eaf.34.1796988611240; Fri, 11 Dec 2026
 03:30:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 03:30:00 -0800
X-Gm-Features: Aa3M54rmI9IVD1KO21eUj-jTaDWcBN0XZ1LF40eUUg697xC4yDcBe8fRN_vQpKo
Message-ID: <CAGEkeHfZ7EoR2OthXHDk73Y-stduXgpwW6w_6J-xRzNh4dFCxg@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: configfs: treat UNICODE_MULTI properties as Unicode
To: piyus@iiitd.ac.in
Cc: nkapron@google.com, gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kapil@presceralabs.ai, andrzejtp2010@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 08 Dec 2026 12:53:52 +0530, Piyus Kedia <piyus@iiitd.ac.in> wrote:
> ext_prop_data_store() keeps the data_len of a Unicode extended property
> (types 1, 2 and 6) in UTF-16 bytes, twice the stored string plus a NUL,
> and ext_prop_type_store() doubles or halves data_len when the type
> changes between those and the binary types 3, 4 and 5.  Type 7,
> USB_EXT_PROP_UNICODE_MULTI, is accepted but is in neither group: after
> type 1 -> 7 the doubled length stays, and ext_prop_data_show() copies
> that many bytes from a buffer about half that size.  Writing type 3,
> 64 bytes of data, type 1 and type 7, then reading data:
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>

Thanks,
Hungyu
