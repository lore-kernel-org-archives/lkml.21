Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197302;
	b=Yvxq1o1Crou+wpC6BItVKq9mQJl7h4V3iMFElzZRX20JMyb9M/39dHLn1+nQFrRDqIAT
	 11eIhAb4Be2wfp/iH6vU10e+4+rQWo3dJcY+Ami1pF+1/Cdif2KRw5O7cSQdz+BTQ1j1O
	 lmgzba/2CsURNuKz4jZJCcpiG7cvMsiJJ7IVyZh8edGhCPnqjKgXnJZhk7yHVCnI7vbLY
	 MMl2MeohI/AUKBABANq6lejb0e/4EUrQJRO/oWUkgJO8Gz6S5RzFtI7QBAADYCYwSml+I
	 tliKIjlcxLQlycxwh3X0netuShLrztwRoOgdFjb68q5mCq6StVFqFEN4lGvKXidicAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197302;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5qbZCf+nUX4k/eU+bme8Fe3z+yB91yLYsH40Ix7SEsc=;
	b=lsNoNnozaVzqF/n5peDNrBBmPwLiYrYXFO7jsVLXq/HRA2qiwP018sD4BKlZtgivGavb
	 G0P2BKq4XElspgkYApPPCUyKKIBm6BiDe1d2gL9uIJSNEWnfOI6fMMtPUMTZcgHFRMGXX
	 C0/hn6FRPSiJtGwQRp/iVwidB4o1l6QYuVH6qG7V5LXHFENf1HpPDzK/dr7ZvrJH8MdKA
	 4Bixjap8iWmiiErgIG2YeyeNfn9/+Z4HVwS/wsKUETrmSpFV772XEpEWrYvrnQfn1orSg
	 h7UekWFhfWwhF9r0fEbGvuOM6tF2ypAWHVNpPUsGKtrMK21TaUe8HgURgz+wk4rNGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4586A606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4586A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55fd7f75ff2so6596611cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:28:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197301; x=1797802101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5qbZCf+nUX4k/eU+bme8Fe3z+yB91yLYsH40Ix7SEsc=;
        b=sA7qhzmxWu97Si/WeVdbYuQEtOORzYlOPn9suNzRFz1s1JiQBBtuobzUpjLWLuI0Zo
         K6z0zY3mP23bORw3sR7Ai0fJraX7TXiWWqU+XWWKAtZnta+X1DXoRlZgrDFZaaZaP95F
         3eC9NXC2Z6TDuJKOTtY5rRL5sFyYQ7hCT6iDdtyC/Cclb9sJnw9yktjLx1BBTtZNHpJ2
         ZW8wJcrC/zuq9TrNB52jSbAV3DpDx6UiipIRXBIz6CYJJ+UoBxwTDZm2cGEEcLO96WyH
         Q//TADEBfe+HXVTVu34duIQVshpZi9+XoENaFtY59jRDF8mJddr9iN9raQyJvPOZfiTA
         osAw==
X-Forwarded-Encrypted: i=1; AL+hErHfxayzJv3YnknEVDKYXpYJYIyj93GTGL2xvJphetMJa6OS5YNVhv43xSvzipyhpaN7xJc/QgeKpjiqbfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wfkUlApO6NagbJSAQAZF3MUbKjGX+S7x7iWtzyBAlMfsNgo58
	1MSnaSntFcxbvUYUKKPhtilpaFHQMWTfjKAoxPsGRbpHG0WJjhP+WAz/ef4M6rNq
X-Gm-Gg: AZFdTZdwClQh4Yls7yy1n5xRGajGYlTyNjuNTHKu4kUGEZIs0UB/qHLyfLdXUKqoGHG
	0E8b9cNCyrgiVzRGJ7rGyQ5CF48X6NkRsbljZQByMRSI0/h5TWdczXmEAw9xQpe5iJ3Xbe+ebc5
	YsCMmWey0QekPvBIV7OB+/fE/35H9YihFe0KXhXNi/XKcwXIvVGu7Ia2OYYxlCzR0x2lDtbQ3jt
	/ZDYfDhbvE0X5XvXljV/1gwbAkr9kIOb77sv//UznML9oHqnOQ68sb1nszyS7fgmPZtHrowNYce
	K8OKSzlNSNhRyQhqlbPuodk8iyALXb16rxK+nbzmd+HXkcchA+9umK296yu/OotToC9zaj05twk
	QI2SlVHpvsUpy86T1oHOCsDx8J9D/zxPb82sUCAoodmBr3AGQawW9ros6lCxcnN72mW/Y4xdhN0
	QM036qaGMAgqkV7C9TpBU95nSBlgB3qJ2IclaFboy84cu7l85Nah/5l0mT9RPNnoHv73JSttapd
	/AOgtm72DKNw5ja5XROSEeHk8lFVt3FkmyK7poCrDskr6ixl064bCsZGr3RBGGYvCxiBF1hYl6e
	tiHoUBXDo/lcelyf+uqkBTiLWbk+C3xTM8VUkEBTobtY0LxkC8o0oEfC4YPX6MZLAR2CES611C9
	DUPqD4l8H7StjtpZ41DUmlzNSysqfzkX+VZwFdBSDZCLcvrQIOFWnHgqGm234YDzuBxBiELpvbr
	s=
X-Received: by 2002:ac8:5a14:0:b0:55d:33e9:59c with SMTP id d75a77b69052e-55eab58c6ccmr85996421cf.15.1797197301240;
        Sun, 13 Dec 2026 13:28:21 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd57e42sm24373541cf.14.2026.12.13.13.28.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:28:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Sun, 13 Dec 2026 16:28:18 -0500
Message-ID: <20261213212818.21672-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ax0FbCZrYomZaZlt@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local>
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

On Sat, Dec 12, 2026 at 10:27:24AM +0200, Andy Shevchenko wrote:
> Wow, which variant of quirks does this use? I mean if it from CE4100 family?

Yes, it's the same XScale UART as on the CE4100, but none of the CE4100
quirks apply here. The IIR workaround in 8250_ce4100.c is installed by
sdv_serial_fixup() from the CE4100 subarch setup, and X86_INTEL_CE
depends on X86_32. This runs a 64-bit kernel, and the UARTs are
described in DT as "intel,xscale-uart" on the legacy I/O ports, so they
go through 8250_of as plain PORT_XSCALE with no interrupt (the IRQ is
routed through ACPI, which DT can't name).

--
Joseph
