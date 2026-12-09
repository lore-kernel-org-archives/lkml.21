Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853910;
	b=rHZbSPcY/NA+cD8LJKm/gRRBrjKmz0k/aEXjW17qvesTT7nVzABVIwD87e9amvLF340W
	 bG0BZH3OlsoSv1FpJZdw6gBVHGWfxFQ3eIBH8v5QSHyI3Ut728EwMlL1WlQBYcdtzpEuH
	 GEXqzaczReEWftXCzof4ULaOIkiG0THs1XwL5KxlGh2gFHNgaQhwgMmCp8eTW/RJ/nzW/
	 cslt28nzBGHxE9iX37eUapxipqSb875ePkERkOAorQsJMpqIO0sBBZngUCoJN+zFgAXTA
	 L/VBFWP30S0Y7s83rrJpY9PN/MTfWYHxbBMAklGVF653aQEqfWaQ4XnYPvNrzRgu91w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
	b=JjGOTpk0ptQ1v6w8G08J8wvM3WRC9foEIh5ESy6zv+X50DHtAsEuDgh678wMiBmJPrc+
	 1DvfTJ0yidp/iftL1uk4BQyvznl+cBwIRYJrg8ckmO7cJBFi0++ousuk43wxjThd7CYpC
	 nsvoDjuoJorGOgW0e9aPaDA0IvS7JEU3pQ0027U/reT6Jms3hIQafI5Qh4orXntSPqZkl
	 Ht5kSlzDplNV331SKDg6O9v9VOxTqHb5bLL59JN+P+PR/HkJbs8max8rySxEIMigiOiAU
	 XGGHgJ9Y1DmlagD/7zWZSlWyNE59AoUmkStmDNYDIofoj78ZnDGMs9AX6D3xswfuF0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv9W6FPF;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F76A606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F76A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv9W6FPF
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2052531a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853908; x=1797458708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=kv9W6FPF88cWY2T3H5mA37UWVI7+SKHnoVhhViEEyI03p+UCaXdExLpWmyMz+LU4Y4
         rjDp9dzEmyRjSrYLO8XrM1ZqmAthcIOK7bHkZYxkMHFhGQ8HsQMw8W2D83YVsOOwnO8i
         AbdFzNKCW6kgzOKY08GecGY3W5fVcnf+pNgNxcB0UfZtT5WqARyD8lMZErSCQQb5rgdG
         YMRRAaDWGqa5Q+aZGO2KzOkqeeqtKFVhV/Nso/KlrzueHkQUox1xZRbYbI1NSL+l+y+P
         H5JVQwfIefiJfxk892cV2AzwuhSh+c7gtZtb8nqyTVjYJBMbQW8MWFl2Z4vZY90kn3br
         u9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853908; x=1797458708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=Adru7LGa153yryN92qWgCnzzbVoqcT+H/h3Z4EOQTm3ok4EWz1jBr7tFzgAiBo8C6p
         B+zEHohMVcduaoR47ScLlqYoRt2VtEv5TeaCOW27jK+GtsBx82zJPJvuKj1y6bjqaayW
         KzKiiaTYDKoruWPueY6ABpxR1fRNzJ0QXQhafd4de66geDBuWGUrmzHQo4+WwhfX0N5R
         PNWBK82mPCr7ow0krvvF81K5RnIcCH1IIj9Dk6+8VveMpwp4uIT1MHvHvgVIQfuDdXyl
         X4F1NdwXOs6xQ72YiKbPlZbifdMt3gFcBeZYS1TyzO8HPSEyEPOylNB4/8kXo8Ikiz/D
         ojHQ==
X-Forwarded-Encrypted: i=1; AL+hErFlt0a4j8phj4YkTNZZEzqap0xr/qjgwm8PiCnfoFtlEbQKVXMFpBEjdB/B5508OXzmyhYcOdj2XM8s/Kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH53Tn8PgW2/CL+jZFAsHSSMnGN4KLXYj86ezDc8/9fAbtVe8DE
	wLsFzrmikiCOj2Q+es+Vnc63dwHXVwulMXb+P1ZK5y9Ynk0cgfvNKu5Q
X-Gm-Gg: AZFdTZcK7meNeWJA3w5+2rVjQuuXugMHoZqR7FTG1npmPC0A6xdN0YW3SyNd82CAWrP
	tAGi+QNXzwUBAaIsWRNHEJChRDeTeJx7O/SH2nJWcjAxyuc0C6H7cjJOQor9YW9+RdS9v4tYN4v
	A1HCEMSvR19ErDgtdNrAhG6mYt5zE5F0N0JASU2eigX2RgB12ONq6XnvGMWvT93CEXWAKHyJZJX
	MjcDCUqjChpl4Tvf4K5CFe9wxIS3dlLe3e6bM92AiFLRGy81MJqcrzP3+oJQPXTqO53l+xZG/jl
	6I7PRRdSpAC23fsxsVKBOA4S5lGLkoZJpOHBOkAN2wLiWognyAxCn9KEA3kyp1u3YzBJ13np/B0
	3Snt9A2GgDFuzwu+MyGd0wfFzs+eo9eFOi6il+R/iO0RDxbGTyi1jhZKbtsbXZhCKWO0tfGTX0r
	I5m13aFCPFa8RL1XIVeGwvbbs1BXRvG/SoISloyxP7gcy1mirHNyp4eTd17B8Nb9jG7NyTUc7o2
	F2symoGlLef0LqkK+g5l4LTn9gsy+qqNa9TkQpXdP08WXOibWkFI9lBtQhV6FPLs2KPp1qE9aN2
	wcczejDZmKmDGeyiDEukKxdpNLXvN4N6I+SAL0SxOpPEPcsoGjturQQizULjIE2ud6NB2RXeGb4
	=
X-Received: by 2002:a05:6402:f:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6be65e5a7b3mr1817986a12.37.1796853908516;
        Wed, 09 Dec 2026 14:05:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6cafc0ebsm1118259a12.21.2026.12.09.14.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:05:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 23:04:57 +0100
Message-ID: <20261209220501.433663-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-4-wafgo01@gmail.com> <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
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

Hi William,

On Wed, Dec 9, 2026 at 08:51:57AM -0800, William Zhang wrote:
> Sorry for the late response but 6755 is the same chip family as 47622,
>  I suggest we don't create new entry for 6755 separately.
> Can we update the existing 47622 entry and would the following work?
>           - enum:
>               - asus,rt-ax56u
>               - brcm,bcm947622
>           - enum:
>               - brcm,bcm6755
>               - brcm,bcm47622
>           - const: brcm,bcmbca

Yes, this works. I will do it like this in v4. The board compatible
becomes "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca". I checked that
nothing in the kernel matches on the "brcm,bcm47622" root compatible.

dt_binding_check and dtbs_check are clean with it. Because the binding
changes, I will drop Conor's Ack on this patch.

Thanks,
Wadim
