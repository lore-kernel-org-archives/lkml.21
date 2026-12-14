Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240716;
	b=iF/tYxaToq6IrGUojB9+TZLlHFffUMr4AeszlDeO2x7/gWpxf6x0eu7ZlDu0OIKUWe1k
	 +W3+M1OPbDYikg+hWinrpd/eHtvh1ltPbaeKnYi8oobCpXJrmOQGgutXOBlTLSPLl0oW5
	 cwtpRIZqSexap7Q3QPyKGiMQ2ZVcE9lyfOl1RIKOrJKODVrFWYIGehpPQI6JR+4K6KYz7
	 j9Mg0kD8NKWEHU5QVH3dtdPsBi+J4D6PDaJ9SG6DD0fPmGDl4rBOa3cavZA8cyzctO27P
	 Nc7o7DMKFnYmSDjKIAIiP23cAq0RgnozNuYdHTmnu1UISpFlfbr2h2w9Lbo+TTWY3ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j6q+F65c69Jo3EMo97Vqe7ffAaQy5UORNzMiufBgg7g=;
	b=YYqxHqoFnaA0WCBb7C3u+Ug23PMnNMOYFfn02xacfbrNQ/rGAIpK5cLJdwJ5wa5pu9F2
	 2ZUTudkLHRf6/usoRi4CWNDzsYpic/4dktfB2AnOrul4UBXZ8qUdNiRaMeG7GdpyK+wB6
	 VZykRUletczeHfhXHBuhm2rZ21vImKDse10ixIjXtyrqZLaeRwYviHhXUtAsw960/3TBY
	 eWlcbDZGxOn6v//XE6hoCfkMBfnjwld438YjVPVXuErCddqmiKwOSyeKqgyVizZTdJv4r
	 fBJaF8efpcRDHv+a0oz70aDXcpBMx0rd71bNuaCKvN+T96V6QvKQl9y28To5PrYUSLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F576606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F576606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfeb0so93657785a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:31:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240715; x=1797845515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j6q+F65c69Jo3EMo97Vqe7ffAaQy5UORNzMiufBgg7g=;
        b=x3fcnMEf6Hc7X56qxQiw/mmW85Y0gAXVP4hjMxDWQq4T5syDYjmxiCJwivWRW+JrRx
         kbrHTQwvM378RSla/u8mv33bGeXPoZesjE9U7zyWYobpoCIg1VCB4QRhDjuYVUnXMkej
         DmV11QlfFJb9ZR7UMMGXElmOPHI31GrS76G681RUvFOSl0Q1jT5dBYVRU9IHSqKFu34M
         czJPdpddibxAE37ugT2IoytwArACOSviHAvLZ9wi4aNh/bSqJFDxeKZb64ySrOWNZBKJ
         KQgIXD6wt3U8tmIFZMGp9cawnHooypGVAuLbE/mG3usXabtoZTk9P3PvEhbwzmiJokS0
         NJ1g==
X-Forwarded-Encrypted: i=1; AL+hErHduSe5XKyhHCb84y6X9aPlUt+mkTHBG9uAqJK5D4p9O9dHpIQlws0Yy319guGK1RQ6JKAu2N4pRK0HGoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Kkmctk2C1//hsDAaZ2LLdIOuD9lZFxQWWeQHL6AIzlHAsmyIQ
	jVZ4YHnZhoQGw6lvUEp5UlzpbZaFuVDnRKASO5EWyaUFs70Dky6wp3017Q8GFeDd
X-Gm-Gg: AZFdTZfdQe1BVE/DCvsif+VEf2B7YwUi3Eyq8M0p2YJ7dnt24jms5Dn0/6EM+KDICMX
	DVOTgA8w53B2L8teQiy37AU2pOLGylha1uoJYpBTZiXLpf352sVb4BXR0yQ7UKFJ3X3TH3UPIWi
	sTW1C5XBeTIP+xnJ8B2iFjWD/vdW47hcFoZ4QIIgT3NnvfK1y0pimYEfYs5E7O0UfnEUnx/ttwu
	7GjNa/qMJOLMeCtZEzMwwW1mTg7yPo/VQYA2unwR9zqEBABUhS4mLrdbKPfCMuBKEkjLhnyKI8E
	1EyUnqw6niHNtYDUAsvijgXod93Mb09ZtM5J2E5DYOR9uFo1Qg87fsrRdnrNhCR03ull52lH5MX
	Wdk6PKPwVCSEjFkPWNtraFLg3pI7h/ZPpaVmj5UNXDet0dGXUADwbOxjYGkjmEuYFjFM9aWj0AO
	FqEduPPjhXUbDu+JEtYCHGFAuUaM5kYbVF6luCBRvHrw2JxZpOg5I2VKh5Yi//wjPb1khBsfe0R
	vG9l2U2RlQckF1+M2ltxgG3Mr4AYKqUcjy+SJKvKfMTMGV5lWFx2Bu/MWP5GAG+LdcUAeRj/VU2
	J+NisROXzZShBJX2igrOBUkCpi1cs5au07WfJkKc11T/tAVNXB/mpFhXBX36PSckGMVk7GZOlMM
	m6+b4C6t1k38HU8qsFslhxletR7B06jvsqHj2XbDmqUJYmHUT0ETc7g==
X-Received: by 2002:a05:620a:4544:b0:94a:d021:420e with SMTP id af79cd13be357-94b002298b7mr1076844285a.19.1797240714613;
        Mon, 14 Dec 2026 01:31:54 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c8d42sm356384685a.33.2026.12.14.01.31.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:31:54 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Mon, 14 Dec 2026 04:31:52 -0500
Message-ID: <20261214093152.59086-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local> <20261213212818.21672-1-joseph@telaak.dev> <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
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

On Mon, Dec 14, 2026 at 11:10:24AM +0200, Andy Shevchenko wrote:
> Wait, it has ACPI tables as well as DT? Or I didn't get the last part in the
> parentheses about ACPI.

Yes, both. The firmware's DSDT describes the PCI buses but not the
UARTs, so the UARTs come from DT, where a serdev device sits on one of
them. Their interrupt is a PCI interrupt routed by the DSDT's _PRT, and
a DT node can't refer to that, so the ports have no IRQ and are polled.

--
Joseph
