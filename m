Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283229;
	b=XcdqV5rjrMbT7D0y+9/LdQ8XgCLUU2pRxWz3ocQ4PUkT1R9IIIgbE7UOEm6dWRqOFl8v
	 34hGzKrSEhMKD7HbQjTutUQM4KTdXv3LDM7lps+uL5OqlnxSJtFZUoVJbC/gKY9MeKp95
	 w2/B5P/477+M77EApyfUM5GtgwVut33bttLY0vF5B2NmKyx5/B6L3BGzwtcYya0iL0nNm
	 n5XW5wo79E0PKB6Oy+sP3czNeCIH/btHiK8s+2mPDNai5Zwb8CTO/cM8M0k/bujHLOlEP
	 gRFGcjrHcRB+y8JZkoXb1Szxz1UXNThKO5KYW9fDQszSnFwUoBv23anmpfQPEPlWnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
	b=zfX1jNq7R+Javk1ScHxmcCSE3cCSwJWsUwErFLqGH66EJUzTHGW6vj7OYeDpA30MLIfE
	 bqXLHuXL7pMIEWLlxgX7bHH6X7jwnusv6CyaCbOjArcJtOJAHFz8DRGq+i5sh6YLTdJzW
	 BpjwGuRP4pfNTGZzLjYacgvjO3UeDVw+ihqrBnHz2yfg+LHclwCUB9b6BQTyrJkErBGah
	 +q3rBoR/WZv45lOLCrZSo7CsW9nWEKXj1CMg/gXNB2ngB5N128n70AFthjJsh+K4sP9l3
	 g7HKLcI+frRYQZKmQWHltXo0RmH346v/PIPbcsF0Qn3dLOHCairZjGM4TRhOc9xFoOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p34jhqpg;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF57F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF57F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p34jhqpg
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so1608814eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283227; x=1797888027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
        b=p34jhqpgV/UcEA8wbS5dnq2uzrcNB4qbbA4kSwLUBfAdOhVf9qD5dv3EP7BaV3SwtG
         p4ki6PWM3Xpqqlmzs/AsYUrcMzXAySLTlj+L4SGKU20gLJehcUxEwMw5ScGxjBIknl2r
         F294QrN+BIv21OgeMjNHuADDcje+t0KY0Ph2sRLiP5AwFa9mp2UOswwkM3EH7ej8Uk6w
         /iwpNT5NqERTokZvIsvapkq7b2zTcqGZhT+/Hjfg6WOMPy9RNyZkwRSTOzEE+T2j3w+D
         h3vH78Le4A+VSvyeZp/K0Rv/hcnm7i6N6Xad1i4n5P4+qeuyQcLybhWnai74U5u1aO7Y
         BFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283227; x=1797888027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
        b=Wp4qZGwKs1lOmXTt/xRLF/iS2vsj1E92qgLWc2OtJiArZdDTMB+W5OqJKv/5Lqks7R
         c+lRq3vDNH+EzmgB9iSQtE2gJsE5ebAijonfM1Sc8t8i4elXgbbGaNLwTLAw/Q0s3srl
         sAeMqnzrzlC9zoskgJ721C1pR6htjYqLmO9PwtGfgkLibkVwbgEaJ+vVr7pNJlQP5FOX
         6icsXRX+CLhmOY3m5FherjCSfu/C/NWapE93AweJlJeZoBtv3zAe5aUqTmrr1OOO+IFh
         +b8KP9mL4hkQou1yEJnllBbeIpV30yCkiMXg2ceaWZSkSB86WSqWyj3oyWFO8f2vimeS
         cP1g==
X-Forwarded-Encrypted: i=1; AL+hErHyyyLrh4yfaG0QEYMXawTn1M9hPy3dhvZRTadLLKIrHCXAaIxf/iD8diyDEFpJ9nqIMDn8Ju1KcCu2Z5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBoQtx3r/HgYSXoWin9i0Mrx6ifxwTXsG7rGw6q5ZrhGiX7xJO
	9ATmcDivGzIOvStOX4SqGhLw5RBi18Eeue8CV01rLOZNSG0FBie39s6i
X-Gm-Gg: AZFdTZfRCRXjJ7MWcd49E5wCtuMY8rwpUWq2yrLLrQW1U0llyFrbRyQHehU873O4ekp
	OKauu39Xj6RaUkiDR+5aDRnGEy5lt4TWmhuIvt1xc8QscTpSFAABjwSSfQTG+2rL2UTTBK/f2d+
	mWmIXw1T4WwF0aKhj/MXDh0dMIFrKCWMNdLoZjlzmFV5eAFc6rRM4tpkibR1tzsuUURSaHtZfD6
	G1Su9KoHuPBDwDZP6yXoBxrS8nzBD39O5tXFpffbZXErNruixfELSEUJIHudYLRDXFaOBIBPuG4
	/WF02q9zorBmdzdWhxG0+iWa9+WURC9bkkjsUrkzJVlmssExYGFMewkJ+yLBmLNf7AQsNxwdQsI
	rrUZ1c7ELwUXFTEwGxR0YukL80VWOq1OvdOMbvIpKoU0gDVF6VJYadm8AB8JUXdTUs6rtJzQPYY
	lamkyuLDHtms+0BgfTrh1G8z+KwM3pOF+Zp/JPPHUkxx8yBIbMqstRQOS/qeUsAddvDn3vakoTb
	yVJw+rULB1yfqtjZ9L4AZhHFNxKatZA1zit07k5HhbHqwzFOzIjHVOqEWsKhUCFYXXMTJ8BaQ7l
	TktRVkcegbfx/1+5w5hLvcWcuQTbepZKqsHNyWDyySlCoeukcCTKIrNvDY8o+dc98TOSbd/gMJe
	eX5J0gZDXql03HzIv
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr7648412eec.28.1797283227352;
        Mon, 14 Dec 2026 13:20:27 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e2be:b9fa:5707:e0df])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30802649eec.28.2026.12.14.13.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:26 -0800 (PST)
Date: Mon, 14 Dec 2026 13:20:24 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: Peter Hutterer <peter.hutterer@who-t.net>, 
	Siarhei Vishniakou <svv@google.com>, Benjamin Tissoires <bentiss@kernel.org>, 
	Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	Jason Gerecke <killertofu@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
Message-ID: <ayBdgcZ2RfempRQ3@google.com>
References: <20261126024337.4168845-1-svv@google.com>
 <20261126024337.4168845-2-svv@google.com>
 <awfJCmpYAxF5uUfm@google.com>
 <aw-3US5YGXayXGbj@frog>
 <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>

On Mon, Dec 14, 2026 at 09:38:15PM +0100, Jiri Kosina wrote:
> On Wed, 2 Dec 2026, Peter Hutterer wrote:
> 
> > Either way, not sure we can do much about this. This patch is
> > Acked-by: Peter Hutterer <peter.hutterer@who-t.net>
> 
> Dmitry,
> 
> can you please Ack it as well if you're OK with me taking it through 
> hid.git with the rest of the series?

Yes, sure.

Acked-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Thanks.

-- 
Dmitry
