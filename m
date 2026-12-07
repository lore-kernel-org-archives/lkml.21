Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796678834;
	b=p9ywpsYBu6DNf5LApSvGMU4xmsV0Wg5uqaa+y8rTL8Ln+7ZI2CNDjVQRBtAKcOBatct6
	 BwwYhFXVIHr6izs/4f6ypAKNAkp33nbrRngqJzyZcSfH8R269KNRgGkoBaZ6zCJZzGcWN
	 a4XqwxlUcfppD+nEQcRT0CmPNRmGTY/V/YiYXNR7ueRRk8dQN9LN26q5FPkc0CUWqItZ4
	 r2Kkoa+WqBIVX3deq0nYxE9JNbgZBLDwfgl4Pb3AROe4MA//506sUtijCyUIxOHemgYds
	 5heQxzsFjPnXjSkn0MNTiFHREuhBYpFRvdvWJUGX0X8HBBQBTSR9l5NHewydj9GPqOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
	b=n5KBXmTlhmHKBZ9UriUNxjdNWii5ECd/D1vh7lAncz8I/5Ifq6W7xYK2ZkQSSjLxYcp9
	 9QXEqeXdjTWCBpDE6MhvKvRhAkYeEX+jpmME8a+884A7NIPsfJRN/hBCx0tIo2SLVsBEY
	 8brKwtApdXgyprO2T6cD2m37TgA6yK5cZpqCvCQu5yviKqpEUqvDqKc0ZGvjV7ETLhGzF
	 il5OBwESK53OaQBbKSgdlMlcGd0HiCX3A6CPVaMlV741D3jVbO0VkxVJM1PNzE8ukF4C2
	 K00UPjrupK6N/l/vOygGacFChqezaui3v8wBDs7pPBG7P7CfxouClKFUerFoCsh7ErA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX8oiDLW;
	arc=fail smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64A1606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64A1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX8oiDLW
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92110499585so35622416d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678833; cv=none;
        d=google.com; s=arc-20260327;
        b=IH/hcgBdDPPX2k1PqQMo/yJ4imQwRyzTnC3hpiy92K/zZ/Bf7kJLCp5v3C/J1xnve6
         T3XNQ4qLxtOb1p/R094SD1ob/vEtAV8X7lrfXvos1SyWrUHJuLeuZWpyJ7yQAFt6sH2T
         ZsoJ0QMXfz6QYOPe89uOyIIsndGeRhwz+oU+pd4EKcMI4odxy4oQMccG676fkusrXIh2
         qHGgvhPGtWNHbxKRflBgnSyMnEF1h64XAh91jWt7Li39YI6LczXmF9U2mCwmIbwvEQPL
         Mmjk4ho2c+oAyFhXbp99tBZ1M1KzWVWarj61I9aKza64rA9ZSKkvW+qhTs/za5gu+4uF
         JBkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        fh=+sKWfzKraHTaxV1uUSNK8eJTntCz613R97RKLd6341s=;
        b=D38XKrTmwSx5gSgmV4KwBbE6XczUzRmJZ/8ebyXHKwel1vnROb0NHDetW4bSw9Fj1o
         dC8ky+QIcTn24hN+tBWhDNH6vd8B/OUKbChZjZbS+RWTOMjaG54Z0F79aRWV5O/ibun2
         LwxKITf0JShxLsSeJxDOA38Z6KmDGZK8QQ4u6ySfqXF7O6fMZEvQ5g4wCUm4BXi71yRV
         8evhG2BYFfSI+pT/V/B3S79QXkaaewYQ5gGu4HzTlpDk3HTjhcC+0rMGqPy58/hqlorR
         bd5MhH75eqfxvEobLk3kbH98KuxKE9FzHmFFdhac3A6KUd4qadFbmso9bjLbGou83Yrj
         D4jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678833; x=1797283633; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        b=vX8oiDLWMoqsihI5ZXXYOXLytHEUz/I3lplFdrIUyO2dOCzGu5K1dEzEOsLLdLsRyK
         HNtkNscwrptfhgcnK4bt3tVKW9rD2creVUWDmGHd5ayfRWDwGph/rYttKhkoKCCsfZHI
         MDq3tdU2aVLE2mmWAz+FH0W2KsouvwDOfJ7njisqeDWdXgAzVitgoUXNQzBw83iQEqO2
         EaZuQ1LYh41CCEARsiQo/I5GkN9V3H9uEPHCF7l3EdaBdpfifi3cwAfaAh5uzUXqZ0bg
         /4uA8NcpbiNKICjov1HrhcTWiJAsxBlxQZBbSQ4GferjnBKqCF84xtAEp9CZXF9bncO3
         ThTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678833; x=1797283633;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        b=e6834i66g7UCnT8LZma9E4TNm6+lJOyclaM0t/f7IlKr4Ko4P9c6I9OSN5LNRN7ioU
         DmIje/5elYLc9SXD/coG23geLRm/oue7DAXegF+pDcoSK8lJrbqnlypTrkx+HE1fSbee
         FU2PjUbaH156GlT4CSldjFC6qkn5RFRoa3D+mG6e184cyERJY4LCIek/9Ct6M5JMU2Xo
         Iq/agwOaX8i61pFLltyNZlT4lwKz2X3ECIHba9zbr2sQKGNo2dnhZNcTUomhks8Cn1qG
         3yW/jioqLMXIZ3SZGfJkv06a06N7356oKQKvGRMUhq7NVNz/3JZxL23jrh5XSQZLspqm
         3QgA==
X-Forwarded-Encrypted: i=1; AL+hErFu0BY/+aSYxBw9JjfUB/PfOu3O1D5PHA+UlOp0Ugu0AXOl7oLCclHfck0xVHgCRBUkLq2euMhOR/Rn4kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRG/JknWmmYRm0sjG4XUg4r8A5io5vDutK8mHy7+29cO0y/DJx
	stjWdf6KsDSDNKDFzXxLZOUnD4PGCBNQYJ6OVR9tXpy0C/sKJNUViZF0Ndxd4wFFrL8I52zi6JN
	1LfPs71hf7elb4v77SHfEqKrLC3am2SM=
X-Gm-Gg: AZFdTZedolJEuLpVIFIG6MMUnTfuA0bJt1WV0m7lKxNlyePfM7fJO+xrYWSWcL5UTlU
	U39YaPh6vJ79VVzA//1M0q8hE7kvdX6G7MzbIphryyCAtwEi6LctSUYK0xTTAHX9tk/zgb9SiMQ
	0kYpvgLm5DfwOftN0VO369X3/6eAE0j+i1p5uTYAHxLaNL9keU0rKM/FgV9a42vvb0OKSJKWGXD
	NXzRTc6aaEccfAsiLcvOUHe3RZXwTERcKIv+hRwgjsYSRU/ef3WwFfchO9YwWlWJXZqXLSpvGTX
	YQbnClUgbRJvO5Na6cAbmV450mj3rvy+o5hiDLRrFwAtqOmjnatMg2LSskaabuPR+PZwnoSmKfc
	6yh2rhU13M+OpQl2xjlusMtMssSYzlWo9mwZWrJDlkK7Fujk/TgnTrtxh7Tm1X4ZILcTrH7Imdt
	qCcylKYC5vaScSDVj4KwU5YzzGTGKLrm6AjUTNW0gL5dYZ7xJkyJNhxDYCycbqvdWP2LDZB8qsk
	4fqTo8c8AZYxsD4HLKfoZuidRbrBUSpwovZIGBfuVfdbQa6vCyPCVJFYA==
X-Received: by 2002:a05:6214:5905:b0:921:a6be:8f56 with SMTP id
 6a1803df08f44-921e26a431cmr159267586d6.57.1796678832701; Mon, 07 Dec 2026
 13:27:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207194052.24897-1-ms1qaz@gmail.com> <20261207194052.24897-3-ms1qaz@gmail.com>
 <sashiko-outbox-255057@kernel.org>
In-Reply-To: <sashiko-outbox-255057@kernel.org>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 7 Dec 2026 22:27:01 +0100
X-Gm-Features: Aa3M54rhJpVgBHA7D7TrJhPDjdWqkhF2KOGjkmQF4GD3z_Exn5889TCTxba_Ce8
Message-ID: <CAJVRaEVvRbZX-KJdwN6QBA6GbzLsxyLduNe4aAFk6se72BnGcw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] USB: serial: unlink read urbs before killing them
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> Can already-completed read urbs be resubmitted during the usb_unlink_urb()
> loop in usb_serial_generic_close() and usb_serial_port_poison_urbs(),
> forcing usb_kill_urb() or usb_poison_urb() to cancel them serially?

They can, but I couldn't make it happen. With a CH340 receiving
continuously at 921600 baud and the port read until it was closed,
usb_serial_generic_close() took 1.0 ms (1.05 ms max) over 60 closes on
OHCI, where a single urb cancelled on its own would add a 1 ms frame,
and 0.5 ms (1.2 ms max) on xHCI. Blocking the urbs first gave the same
times.

I'll still block the read urbs before the unlink loop in v3, as
usb_sg_cancel() does, so that none can be resubmitted in between.

Mateusz
