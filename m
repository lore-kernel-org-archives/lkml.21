Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922158;
	b=T7sm8hdR/AFGaDd+t49vqTJ4g7JHITTcw/27HjfhRJzgzq75wPhOiTRtVLSp+uS+qWXS
	 mrft6D6QuuP5YnP9mijUU+3pULEA+VXLaZOUovMGQNmXEGwyXGEIjzwgc4GqDnJRfz7lP
	 Vk9QLX2Pn/p9DjrScP3B9YYRVcxASDkwn8RWqNWFp7hmDU1NUxuCdF1BXcV7kViV1e72o
	 MggKMhPBt9gmdkpeGnI0U2rODngB1glaUkd8g2RbdSlFzSGjgCeMoSB+VbKoFNndQrNP7
	 GzpyuPVuMnG1YeLmhuiEYiIL/BiAMuKiCl+Ib2z68LALvoJp5mnw27WxSdey9dEFYfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
	b=W41O8Qr92UQGo8fDPszfzL+oWpJsLNwfW7/pqqfW+yLfdjmXs07+fdOLTcvALSeMHfav
	 7n3d/I05MQ2D7EfSixT76K7KJAfAVI6P4GODxiNPVhLVeKwi5/wg8UNMRd1dux9HDkAc4
	 MQCQVOFCTbQjoDpBmCm7tPzSBRVXDhM6DcLO9mLRyT40cCQ4dN7pR840nY2rkYEF5mZGr
	 O/Dw31wAnNlXN6qI2TftmyXdeJZPq2TJZB7G9y+Jj6WKXKhY7ek++LKe/u1pyq48R8xpN
	 9Fxm0XkL40vj8vsYGLXFpuGHprZTmBfGEaONktafMYPLQgI9kHkmuPX8aNoFkm0bkmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WmQ++Mkx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAE6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WmQ++Mkx
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so117852c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922156; cv=none;
        d=google.com; s=arc-20260327;
        b=o+qXVKXscdKil/innSTWublQ5X4pwQDpMFw8fvSKSwPRVpqH5H03O34np0bq+ikIzr
         AurcTMTqRUmy2D6M0InfkUjfgYwJBnyTfZDnGz6mNOarFOeLW8/wzxXzODucoZol7bEp
         enmfO3HWGqgxfvSFmTgy733uejGFvVVXXJ6zwH8BlkYwrUFoht9wcNXZoNAss95fxVcK
         dOmNaRh0YsVv12aTyUe4iCkZqCB9agwVhICcNL4guS7Zlj68aTkfnY0Y/MRLNf3vBUtd
         06eGkB0v6UHX3uraiGU650zM4pRJ7VjrSEmALztkFloU1CD/C2DK08MKx5EZAF9FMLA5
         JhSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        fh=1kd916pg6tLYUfBOzw/FcjlOcrwz7APBmAC8OGuX6us=;
        b=FUaz/66BirN9eKmFUFj9Dr50Wyhj35flMQkmtKNk6kJkheYAQwVrYBHwzTONCPAXA4
         byv9QMA4G0S0blXgwCnaB8ioRxkmCCsg/4WhUS4lKT0l8JZw+LmoxGpePj9uWUTej5sH
         ZN+6ipdnVONguCwxd9QxHiAXZbrPvRRCy9gGEckJwdZeaAxiPkGrn0eqLHk0tphnF8Lc
         c5YX61+snxVr3gExOnFpxDV3IUjZGz54m3fXBjWsRvuDgJ4aaBbjhlYTxEwr43VLNokR
         xiJ/hdcMdU1adlsGjrmHz/2gIIvsLgtSRkhJ040L7hhgS5povahtBkCltH+g+YY+BpHt
         heBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922156; x=1797526956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        b=WmQ++MkxPLbhtQmV63+4MDoWOzQn2Zn+bfdjhJrBZ/apI3qFims+WO2e08undwnIIZ
         Jsm7++u7jlzlMRUDhL47EY6BHN27vPZSIXjIR71goFZBTJ4H0ycEjsgAsP0eJOmUfyJH
         vmn37zLcfJZGJXAo8oxEMy8XtgDvGNpB4SLsTaTPPmKTI01QM9mxk5Al0OePD/ahdmhS
         UCCSYxYO6qRWKDopCctZ5hWlEn6NwSOnjTeldLgD1jq2mMm+TKKsA78/Hf6s08nHwYSR
         DW1naNqONKEyrfpIcEVxz2VCjiO75Ntx4w0OxecDTDXjwWgfb38fX+yO72FBQReAiPng
         P/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922156; x=1797526956;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        b=2OQekjnVUKh4q1l4DePhhoRWWi8/4p7TFvHcUCZvoqtxBpn12/Oi1nYiwWK9a95ebp
         oZ+pkhlw8z+ir27LflsxZJ+pQ4WmIz1MsjOSdIXB/TNLfeyQ6ogtGIbJZN++3afu7Fqx
         OXsAZzTwQkXx2AjjPZb+aztmOfMdXBnpwViO4Ws24wGzXqAI/8+OYTGhrb/ULWXk4JW4
         AxCjGAVZ50yZ9GNItsGqCHv708K8AMD/kRWcDo4FEhnb/BqOVgw4CQh62CmRbdyvlmEJ
         hY8Fhk1vBVkAtVCqgp0ED/sZFwZVUmf8PRSor4KlKz0FWr9/mMyE+JdH0Dz9J4xFGIJ9
         hn/Q==
X-Forwarded-Encrypted: i=1; AL+hErHPOIdOeCLB4X57TKS9Vkr4XYE/BEn1J080Gos1CeSPl4bJZ9Go1jNjS8uRn0kMmAhlANiu55RHha1wHRU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9R4EOKN3dWqUd37lCI/+3PyLpjHN6H4dxX7F78VzOdL4AXmYYq
	18nTtATdlMuO/tKYZ3mkNJHHzx0Jr8BWpCFHOJSpeMx2jJ11jD09Z1MS7PTYKxpq9qiDKKix66Y
	9vvf4vlhQR/EG0uRvMFG0b4aUlfxyiCVpopO3bX0i
X-Gm-Gg: AZFdTZdb6FDDiTkLDfNnKhAVspdagdtf8eCg0Ood9sNogAHwXJQ/s1Fb7Q/0VGuZn7q
	eZtk80NoG7nUjx/IqHkGRF3v1bcYCFPE2TNfdVJgcMOLG/mrOJ/vWkR+UzUFCd7IITOMvs2W7Ql
	MidwmX1gaD1ZjC+yPtL/TCz1amWRsQDmRC4Aes25wquKK9KI9UBloyexZWdtYFi8znTkfAfSAc9
	QyD+MeN6yIGi17gMw7v4rj+G5E5a039QEJrFOJ0STBPcs0lcdqLw51XaoCcGFTJ2Jh23Gb6kCpO
	AZTyfYAZZ5foDxqjBH7wzeEAKeEaOaU11B/gpRJyjxL+rK7mfte1VGTA8wbsQ1yt7oZGtNzum39
	h+4p5qdxg5wC2SUOPSX2Vc+psqSOEz2rJ6c/is24U49x+6ZVRrBj2XbwM4qUOJHHeOEJztKVoMZ
	Qlmn0TcEjZyXX6VA==
X-Received: by 2002:a05:7022:29c:20b0:1b5:7477:ff7d with SMTP id
 a92af1059eb24-1b614dba885mr191330c88.15.1796922155707; Thu, 10 Dec 2026
 09:02:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111092231.2027735-1-arnd@kernel.org> <CANpmjNP5p-N6v=GiETYQMxgRMsOgKOdUjDCxSHj-6=pa4NkA8w@mail.gmail.com>
 <20261111102314.GM1779021@noisy.programming.kicks-ass.net>
In-Reply-To: <20261111102314.GM1779021@noisy.programming.kicks-ass.net>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 10 Dec 2026 18:01:58 +0100
X-Gm-Features: Aa3M54omxKVwcFoebPxn9D28DYR0CVRK2WqbuIbL-wIuQPd2jtF6JmIfwJl-mvg
Message-ID: <CAG_fn=UwSxRK1mHrHm2QJTfpJc8xB62vJz8XSVZoeJ0kBF2o6g@mail.gmail.com>
Subject: Re: [PATCH] [RFC] instrumented.h: mark instrument_write non-const
To: Peter Zijlstra <peterz@infradead.org>, Arnd Bergmann <arnd@kernel.org>
Cc: Marco Elver <elver@google.com>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Aleksei Nikiforov <aleksei.nikiforov@linux.ibm.com>, 
	Andreas Grapentin <gra@linux.ibm.com>, Finn Thain <fthain@linux-m68k.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> > If there are no warnings that appear because of this elsewhere, then:
> >
> > Acked-by: Marco Elver <elver@google.com>
>
> Yeah, this looks sane enough for me too. Shall I take this (after s390
> acks it), or do we want to have it sit in a CI first?

I think it's fine to take it, but maybe we need to spin a non-RFC
version considering the Sashiko warnings and Marco's comments?

Arnd: can you please also drop const from
instrument_copy_from_user_after() so that it matches
instrument_copy_from_user_before() and instrument_memcpy_after()?


--
Alexander Potapenko
Software Engineer

Google Germany GmbH
Erika-Mann-Stra=C3=9Fe, 33
80636 M=C3=BCnchen

Gesch=C3=A4ftsf=C3=BChrer: Paul Manicle, Liana Sebastian
Registergericht und -nummer: Hamburg, HRB 86891
Sitz der Gesellschaft: Hamburg
