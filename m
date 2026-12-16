Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438201;
	b=DpFh2wNgp66PDY8hKGZ0QUcp1cANgfXMpe7+krQ05hg/r95Jufy+pw9i+VIf2UqiU02A
	 KrTKX+/RDJrNA69kzgrah+JIz/AXrP7PAWbxvGWOuiND1vDvh1SlLKWGZhaMR0UJwFTHk
	 lYbJoex4v8Vtv0fnekH+siA3h835jpC/HzmTggn3tJdWsX1znwjHtldb9pFyhJNxdvajU
	 RHefoV0R6i0JY0rXf6UZcx7yh7qokvL4R4WY5X+JmBhhDUMaLsDu74BYi18eJrtk8M38p
	 7VELuhrf8JnTXi9CTO8BkskBRh1l71kRWMCG2sAjAlMLsz9vYaQDat9p9tHFynZeeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
	b=gE+Q/sWtsY/ZzKRVRN9QGiPgCv9lb+zKjur0sdeRw9XxsU6Ev88XOaEHpYZ2aecUmXgw
	 Q95rNBRC5MJJoIChiduCAyFHgh7kyhsvhPYYG05Kz32xWTH+FjbGfFZdKzYm7Py+8R13b
	 8NLKDWki8VxNjvn5QqAf8L1U+k9/q4S7cexx2qdIWiEVnD/qY79gKJunJruAFf6OoROcj
	 +iulGESigYy222RiU1LmiZCIC7bfPKPEPSmfXcl3IR+t3W3EbqtKTlN9JYKj1I6mDYh3m
	 IYjRRgrBJtEj6t63noOWb+K05g+szqcQbAY9YDpZta4xajuLTnEsBad/vYECGmkSh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUki6aOa;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD43B606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD43B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUki6aOa
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so19968445e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438199; x=1798042999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
        b=UUki6aOagmbXyO2vQoBAysPFs53zm3pHYRRnKL+Pcobrmrr2eM5du3jiEwEhdBmQjJ
         DR0gXdNhZAAb4JDSBY0Au2ZpbNl25kcetklydN03KPk+2NiRiNR2rcFoly7z3voTBCsZ
         61qEVYqW8xBeAAEudqFxepWAW8NWqit+ufnTDfCvatGVwKibZnhLG+7WEkmUM+fc1zi6
         rI6pt2gO0JAcsDQbfTx4etAZgxjgYQ7pnVqGeEgULJzHfGBH4WmKpjQafmTcjgAZhSwj
         EqL8wEL9lOvDyZAp9E/X/N7rYMn7e843J88Ql+mvdopYZVPzlwdr5eUJ6H0ZwAQbUJYx
         dPJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438199; x=1798042999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
        b=M1646rwI9Jq7s6UPIDyjgxY/drudlN5DJruNkmEw8Wi9cJQ3PwOj5vQEnm9Alf0nk2
         tWg835/KQd7kpub8y0hVTQfBBSEsvkNTk5dOARIAuZfjCxnJYjkbCPYn0h+Oafd7d92S
         W2ZRRbPE+PHAd+0hA+2e9SdROkteHZy1jNqnO7FKStca9OAqdwCR226dOxK6FD0j+Ygi
         JQ5Sb67d92MM2YsuC3yEphgO9i6OwEWzjkc6zyqX7UZxf0BzVvd4P0ug78Kiq4mDBhOx
         RG1LPj2S0xTiN82AThOgaoxPWaQ5MzQVBlpso//EmFMDhXUoMzJeum1Nxv71C/H4/Euv
         OKqw==
X-Forwarded-Encrypted: i=1; AL+hErHKznhiX7yaEO+EJfW1fdv9vZWny+5AiefzkoyQUmHTTKsN9l7m5Svgec8jFlJO7RAl8yLnsGw8VhYXBZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhhoHqhrKx9B1ASJNkwdRj9S+o6kpf6N8MiWMO1Fn4FGROVVSN
	unXUFyaM9TBsyxPZ/PoSzDWsJ67xpj/2+pgFbcootOOFx9C6v5NMaELrNxMbMK6F
X-Gm-Gg: AZFdTZdJi4qHtpzZzSCiXosxK/KL0INIy3wbK7RT/N4lELmEN97YxeVrk1ZwMzvcj7N
	Qx9jRKjmVGyyrkVomsDx9u3St73/RSxhUU2C+leo2uAvtGtjRi0OabpVLsMODs2Zr/yZEQskryD
	MB+oxOWEe/gMx2Y/W4x9UZ0nbu4A6WicozBUFJ47rHdXzxDSADRwrr60ziqH8b7oQxMmxej9P6m
	nSmQJYxOhXNHKNLoccUPNDJ/dmhTW2Irikbq1Et+aR0HAWN8GT+H0CHQPjTYbM7Fq+mWNr4ROzo
	MdSWfcBnduydzfCP3Sly3lglXrTGrfSN3TAmnR1+Ppc9whAQtoIRktRQVIjLCL/stk0NOj0S66A
	m6VMR4OYDE26UffGORRw/xFwoTa1UAGnS5ftjNH25rxieBpQvWxnXzpI0/U/uxKjLKKgVQ/N1Rh
	OpiKmO5seJ/C+8aTJjODuiky05rr1xO8FAEvJpHsOQwFyrnb46ony6i00Ig2B/Ngh8KrfZtLHxK
	VEjAPWRBMpeFpTYpHH4XYiWxrrOviyuMXZJjIxGRYpL/mXgU3xgEF/Z1PTzTTlVfmXw+YRFJZ8x
	K3K+6Q3hjjjw77DCIksgAuMoHxyzNtLuWd+MS0+HKEkfUD0LcxKdPuYHABR6icaQtlZCUQKz
X-Received: by 2002:a05:600c:468f:b0:4bd:811d:5862 with SMTP id 5b1f17b1804b1-4bd936afabamr60150905e9.6.1797438199055;
        Wed, 16 Dec 2026 08:23:19 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm204730855e9.4.2026.12.16.08.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 17:23:16 +0100
Message-ID: <20261216162316.3209205-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com> <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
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

On Wed, Dec 16, 2026 at 06:15:54PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 04:35:55PM +0100, Angelo Compagnucci wrote:

...

> > +/* Set by the driver: autoconfig() keeps them */
> > +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> > +				 UART_CAP_MINI | UART_CAP_NOTEMT)
>
> Doesn't this meant those should be split from UART_CAP_* completely and be
> driver specific ones? In such a case we wouldn't need to mask/unmask/handle
> the mixture of the two.

Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
uart_8250_port, with their own prefix, that autoconfig() never touches?
Would that be the right approach?

One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
and autoconfig() can detect this type. Should NOTEMT stay in the table for
FSL64, with the em485 code testing both fields, or do you see a better
way for it?
