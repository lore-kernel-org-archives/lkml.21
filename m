Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677989;
	b=hG4dC+oeRc79Ut3xeXecx/CYdUkBH9Ep/TtU5tBi7ZVjlKZtMyYL1aItF0QHbSYjnv58
	 J1rFImeNgOcJLuvMOaPakLaSpp02iRBMnHxtxpznGVz7JZDUSOBWb/GboKeVe7GKvFuLf
	 Q05ST/llejOOaP1R/MCzlUQ6N/zGu3UB19EBJIG1bZmT5SC43HFW63mR08vexnSyHF2mI
	 6Qd6Jk3VL3HHmQ5WgkRfBVKOdlzqVkaBiXh3aQJkScjALP/dr7o+ID1GoQLH0fM6cQYas
	 YAUZ8NXbD4B6bLoSusdwsMaa9RqWzkUUC8b5WztFiiPwXQ4laJ9bI0HY5tvjte7unpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677989;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XVud3irW58y5skojF+Gr9RDdZARoXnI3W9gZ+Ky/+Wc=;
	b=fY1nzJH9bUgLofm4qql9cb1BW3SYixd8mMgyPf1tVtP46BhPJqjKJf29tMVJxxzEcBlr
	 Vu7O+hiw5m9WfrNvPAnTO2PudJkG/4hAX7TgOQ7QKfbnmfO5xxfjwKxiuJ4KmVeAc7HmV
	 +InrsL50KfCmSrtAvyJ4lKHb7VVMop3h9YeEJ+xGRS20Ofx48ap429KgGQyT6lq4EyyLE
	 wiNIVx6crkVD9uhXblh1ADd6yjaAsawGhVWvHJQZf2tZOLY8vvJi/4KSzBdl3eo2eqwEU
	 vSDUO1qihvkwr84lOUbSWK8J8soBEdBqOsb39aMLCzjq3fBT/SB8uy489O9qfmMYUhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=idkmanager.com;
	spf=pass smtp.mailfrom=idkmanager.com;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C528A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C528A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=idkmanager.com
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9908c849564so876658241.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:13:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677988; x=1797282788;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVud3irW58y5skojF+Gr9RDdZARoXnI3W9gZ+Ky/+Wc=;
        b=mB1DitXtFWB6LLaEfwxFwWaJ1tjBqbTFz9v/F30kieeV7vBfWuo1e5fCyPNM9BbAVb
         01+IUejEDBfBdfpWHD7uRMqY9h9hyv1UmtuYoBocc2eicXniuQ/L3gf0/T+JMWw81aqb
         07SYvq45lFn3n5m+VlDbmRSlk7IFwSwKDInAxD5dIXPSB6eTq957dnatQJo3J0DBg1pl
         AZt0zIHitmQFzxzzBAMjf26apWGZj1MLoIUCjsbk57fK1qLKqJHSVQkfFhJMh5UBiIR/
         Ix9w6WXLOS6CmKLDaySGCjZk2G+jSb1pNE60HHZvdN3BwPwpYw/f/n7OOBG0iCKGYpX8
         WIpQ==
X-Forwarded-Encrypted: i=1; AL+hErF294chkLzIzq7AmQREB4sXdKA9AnxWTPThRhcgisV4S/uNlUF4UPhqM2gubk7jdRxiEeioB+4SZ2AA/44=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4TqKaRLi5IIVumuEVPs8oFvd2TA7AQ1jgOeq2SX9X4Dhv2qVZ
	GMYRilf304W+3ljL8lnMQ7lj1uBcZI5FDtTkoMYjnJuPAqWBHbdXqLsgmff7S+RKXDk=
X-Gm-Gg: AZFdTZerKER6dxjgtgX/zDnkux3w8xwSEbWdU1VNiv+6K7pTRYIYWu8RNH+a/tgCFx3
	x1O30+LWPkpd3giibrgJuaYVSVb2KkMZIHGwK3Eo9QH4Y4MN7nTayc0quKNq6H6Myua4/37xqau
	vL2roa3vDrc7qHiv4v3Ujms0DMAK01E1YrklsQZV1Q/2/RN1rfCt8+AwxiNh6jUWBxX/gv7UV8K
	szLlGtm7vuK+sEoMNJbMrg/qlQgBs0Ttw4VxOlxjOyxhbyUHXKaICL669lwqQGNI0JySETdKemq
	IlGXUXDNiwMfV/N//nYawaEAqC9Q05iA5VyCqwy9LZzYRLJGXx2C7PwYOPbt/hEI6yMmZe6/tfo
	tc7BVYW4wN/SymA/ep7Zv9zzagd6221FE/oDegD4nidKJrAqDzUJlfQK3WcuKJapJRTp4YpxWnq
	IntX0NtCFymgk/jjOwQzrKmWkEhyLeqTtBFHBYfRXYyxaFExAiMtndyxxQ6Q4OwU6PF+ycTjx5W
	L0ZJrC//IXYQghz8l0W0gZskk1uy+wcJWai0eCZfiz0bBaOYzJkti9RjA491wrqoWBEdF25RUlk
	HuefnbrvcCcvbvE6/XglvovcAtgj0O813o1hbVzD1VoB3drjJ2gchXYKQ62815Xb93gQ++Y+5jb
	i42vhmibl
X-Received: by 2002:a67:f744:0:b0:7db:e27:8a72 with SMTP id ada2fe7eead31-7db0e278e3cmr3836499137.1.1796677987686;
        Mon, 07 Dec 2026 13:13:07 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a0ca311063sm4804862241.1.2026.12.07.13.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:13:07 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH v2 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Mon, 07 Dec 2026 16:13:03 -0500
Message-ID: <179667798311.11076.9677961671772748297@idkmanager.com>
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.

Thanks for carrying this. SZ_4M == 0x400000, so the limit and its users
are unchanged, and including <linux/sizes.h> directly keeps the backport
self-contained.

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
