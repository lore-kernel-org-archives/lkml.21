Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307596;
	b=ygXEfLJPYiYnpxJBNmur9IOOUdRXoQwNUX05GAm84tRi0f6o9vZ3SPBBG/KWcSnvJSwo
	 ti0WXe/sPx2fNgH6BOvijeRetEsYBsWH45kx1ulZrBOM56EVTNpVKIkt5/z8+4StSy1Fm
	 IBloqjqIpqqjfRHnisEIUK39o9LpydoqXjjblEwfAdwJ58z4mNMEhebgRWtYHsnl0M+I/
	 XmB2H+O9S7+rqV5+sPYDd7dSGMi5lITTOHTkl1FaQ9l4gLtHtsY+50ZlFY0u7e/jDfAv2
	 /G+tb9iFBDUyBidC6ndFrw81qZQD3SJ+hCuzJ5X1kpYl4Sg/upL2MehHFEl0rZ6sXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307596;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
	b=ToRghofaqzvodq5XiOgZ4DxZ/BnnZDPqhq/Y0xUUewnqay+c0rj+gd5lucJXJtKcncd2
	 dVVoT7b3O7DsVxnkHV3gVXkxJPpmTyxDo2yY7a6m7cJ5sZMdBEcM2JMfzGdfMnkMeLo0M
	 KBBGmv9JYa+fuWJ4wHZuF4ijYiEbjS+hHtdv0M/LclfOuXVjTv1JU01xGzFpXBRCVoRma
	 LS6mR0knS07TJvFl7I5HnTHbXWDZmrUa7T6zx1pLoPzgWoeNKuaBPBpOP+dfJsIBOHOE1
	 MtHM8tOF/C2JeKAkDONzS38x2v1s+Wy+WFt399tBeT2QBShEWAg7lrljDDVMBBdrJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xc3kA6QN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dOszJbo6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B14606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B14606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xc3kA6QN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dOszJbo6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796307594;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
	b=Xc3kA6QNCCsTFQITHzarGHUdUbkMtPeMladRCx6Hz5Z+vQeuFDewbRbqH6S+02g3E4wlKg
	ftvvd/InEzOLjYDJKienL8Wxatsg1BKVxQLkZf924NACxsbeoiJnAUUtz578yt3Ur3ITIv
	mpkXFZFaDwxwEhINJfQxUfi3KGrAMZ4=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-590-zjm9wajpNJ-3GurfuZiFyw-1; Thu, 3 Dec 2026 14:19:52 +0000
X-MC-Unique: zjm9wajpNJ-3GurfuZiFyw-1
X-Mimecast-MFC-AGG-ID: zjm9wajpNJ-3GurfuZiFyw_1796307591
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5246a2f3d9so84690066b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796307591; x=1796912391; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
        b=dOszJbo68adocrLzg6ZtuVARZ6ZmQWM69wJ4inc3qy6G7vYvIirmMuiVJKfS1II16R
         q55c/2j/if/yN9hzORlJ9FfLfYM8Ou/8V8MujytAshZ89RlcQySo/pls2BEz66SSh81d
         la2aj+hsYAPZYGXN754D+z01u/Aq+WveHGHDW1f4jAvmn1wfuuK3ooIO85u8KNvX8U6Y
         owqJFUlyYQXUckMstUZiyR5lUmFVfpuycWPxmGwLhxch1KJL3UCKLVkDXst90QXQWYGA
         pXjtFZNnaWnk4h9DeRdbqLWLTHxO5n9LPyDU3JuqjWs+pq9kXVal1yOYtxmrN9nuQ9pD
         zLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307591; x=1796912391;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
        b=PVBlKu/OxsTbGGA+XC9mK1ENqrdviMbgIl8wNpcFCx4leZOkaVoS7hAJOW7iUR85vA
         LUMZWjHSuVMIaZ5LfRRozWW1bDHB/UvtqXrHfH4kYEC5LnPP+y8CkUqry1ij+yjyt6Vj
         JWvWUBC8T8ueuWKSwh/8UOYA3wlpA0xwCFZwcRrhOnbYVKyCCNuLThhhYGZ2QvBZLZig
         HjveqRvPybTvzdkEwjiHIs8CymOppat0UAsPq2OfLas05B+qbWf/j4yW/iHRcO6eaaOA
         KneZWudTFO8aIhZ6rOu1xmqHOFKbG8aV16++ayHr9XASwt4HOrYoAEHx0aMOGI7OzmQs
         HY5w==
X-Forwarded-Encrypted: i=1; AL+hErGSyWrAGiv4t4nfmKjIXK4enxvbkjSVhTfyuaa5e9rAdIo1gOyGdCNXHHHztaSghsYjh76yzVRVdfagPO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gnm6aK4C4rodL/QR1OdcFqphxbgP7YlepecQJXiuMLD2Gtv7x
	ykJXQma+pTNB1xgVgLMqi/mBn1UR4Qn9EDfonb4eX9xLh48ht0xiSPSnPSWIjm7GQce7wbZ0cI5
	Z4mkQqIZ6kF5GZjZZxa4F1wxz5Y7BaneK8B3nMKk4YTvz7ovwQ0Dsvm4m0iP2mVxkam14XEYmXM
	+WKG0=
X-Gm-Gg: AZFdTZeWPxPS5MTQw2Vhp4sVAk+sFTYxgM9o7MhOZKKKWENnOzVY52Xe8nkFfJfyLTW
	DW3n5FGrHQ/3aMrE85EEjAZWXXW8oquUwyp46ZNh7h+63hIsFuI81uOz9GE5pUg9oEo3buBRpO8
	yXerAd/PhsUnwISsmQdMm+SqtZSuuR5errprXfjb4FPOaBdZGiOFk0vxZghrwxdRv+YuhAFa3LE
	th85+GbbINg7EVp3JvH8clN5tsl7bFypvdW2UK9bQohVlGCpcuGafbZifTBQZGvQyzMGTI/6REl
	zgJZC0Xo0FjDTklB7xu7/4hxh4hnuzAySKh3flub+L8gU5gvfUxwVHTfz85+7exGzQMBbX+kR6U
	KTKBNpwkVtutt3ZCOd88tqjpkimR4k1Uj8fKtQy4LFy16/a25GHDJ4N73jvoP3GkVJNdSMZJ5bN
	sDBg==
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr3367616466b.3.1796307591239;
        Thu, 03 Dec 2026 06:19:51 -0800 (PST)
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr3367614966b.3.1796307590873;
        Thu, 03 Dec 2026 06:19:50 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1472484866b.19.2026.12.03.06.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:19:50 -0800 (PST)
Message-ID: <8c22154d094f05c36e2907d16b3ef9931e406ecc.camel@redhat.com>
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wen Yang <wen.yang@linux.dev>, linux-kernel@vger.kernel.org, Steven
 Rostedt	 <rostedt@goodmis.org>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Date: Thu, 03 Dec 2026 15:19:49 +0100
In-Reply-To: <085b03b4-ec33-4032-a50c-9774d4205d6e@linux.dev>
References: <20261201073453.56226-2-gmonaco@redhat.com>
	 <085b03b4-ec33-4032-a50c-9774d4205d6e@linux.dev>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 02:15 +0800, Wen Yang wrote:
> Hi Gabriele,
>=20
> Thanks, this is exactly what we need.
> We v9 series will rebase on top of it.
>=20
> One question: started now guards the timer instead of monitoring, which
> was published with release/acquire. Should it follow the same pattern?
>=20
> =09...
> =09smp_store_release(&da_mon->started, true);
> =09return smp_load_acquire(&da_mon->started);
>=20
> Reviewed-by: Wen Yang <wen.yang@linux.dev>
>=20

Hi Wen,

thanks for the review.

I'm still ruminating on this solution.
Certainly we need release/acquire semantics here too.

I'm a bit in doubt with the other reader of started: ha_monitor_init_env()

Here I'm trying to fix another potential race that runs double initialisati=
on by
using the same started flag.
I got paranoid about it, but I now believe that if there cannot be concurre=
nt
start events for the same monitors, this patch should solve that too.

That's already an assumption we have, though I probably need to make it mor=
e
explicit in a comment.

Thoughts?

Gabriele
