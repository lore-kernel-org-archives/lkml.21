Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076957;
	b=fOmDx9M+NkDYYxrSMal3AuyAggpIDbUeluvMEbvo1icrwhaogxmPqeda/c7DnSx1vXNn
	 h4FBl7WKn7DcFQaMB7wixJoq6pOuGw0ZOjnuoP9WvcUjMVamil66KA22DgrixMopY/u2U
	 fj8KNWRWC/DUgfF7ov1ZO9jPCZY5Yt0GdvB1yI2HxgLl2x5R8QGZSQzJ/EKW58/X3JKIB
	 /g/EUb0CPBC0RiI9KOLyB05Qv8VeT5pI5Iy5+AD3zT6yUf27EvhZxpOGyKrAghLcBfvAq
	 VvXIGPBvxIzsk/aTHG78z5hfMJCOoj1ykxeWf8FSrNWGgPqxXrayd/Rfddq9EDL7IgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
	b=kHAb7PFKF9o8TFFK1V0qjNoweVeAbA1fF9+EkXVln7ko2heLGuk4cJvmCwf2/47Lpfjz
	 cPZYHRnIeB0RGIFvKmKqa52k0p5/QcFwUv1/1PW3tMmR1QlRmuEtYuxaL1L42mm3PUf89
	 k4hpZ3X2y42Ozoo+HC1oYUUisdcWL1Z1+BDc5WiWR0kw16i0U8Ca4dYMXCRSPtcZv6IYJ
	 Q+9LbPRuV9XTp1UVRfRMZEIEyXcNO5KCIrrCmEvesrq/ViTtdd4XKEaw90bAlQSbh81ui
	 hMGKdGvZxiRgyhFdzHR55clfYSEj6VjpJppCWys0M69QGEpINJyzx1o60/1C3YMOrng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwRdUZjp;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6B7606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwRdUZjp
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3216e517so2960415e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076955; x=1797681755; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
        b=rwRdUZjpbGFyYCN/MfGJ8BqZczhJrAIUDuyjOHVFVIjHM7WYR6r2w/ekYXvqng6fsc
         iDPS3g0imNQsQFpUgIFBrVs9lsPsQquFoVTIaUdO/qCnk5PquawVYuei+UMhpdE/yyv4
         2kRM4EBCrTWOOwI9fi9mxVu7JRblNHBZAzmmuZXjuh/zCIMP+NtklqKs6G3M6yM16/6j
         PriMUqQ576b5XiCp0H29RQnYnvtJD9p993gOx0kByd3RBcZv4BGklfeMJGCM7O2AQ/D3
         KlYZV7SNX3lnbjkfSlSN0fmW18DYo4LCXpXCJXlacFBk5Roh/eNvaXe+o7mCdjZjSzlC
         H6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076955; x=1797681755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
        b=wKkOYgiCCTjO7mpUsC0OpUjWjHr8S+6gdzW2uTVHbKNg8Zlo284bAmF4m8fXz9v/5D
         DSLPaapvjAYOXywKOd1A0j293PHyOLKZieubEbER3/t5QZoUToz4EO+mt3rMAIPd3LVM
         aoUL5/l25GOCbA8OUkcGjpnHuKMkZYZHQFS1StHcC/C2Xw/hLY//RPZYp6rHY5gRpf/C
         Bop3uc1HkrhtNd3d2NW6UWI+nUef3Db1Ly7UlrYBKxDTUyYQvChC4StPpGT+6g3JCR9O
         owG5b9vBhTK6RnYLjR8v50lXaCAKNtxlDcWaeOedmvlC8Xn3+/eumP0ytaE9Tfjbgmbn
         6Zhg==
X-Forwarded-Encrypted: i=1; AL+hErGWS7Rw1GOJ2XrJk+mGgzPzAnSi1L4HOnYqpRqetwsr+jqwfZ9DUWVXLITaLZ3b0mUMu9E+m/yRzc31yc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fc6KjmgaHFyiiw/oAUKTYgzmKRicx5C98psWX6kMGbWnpLOnX
	GbcbB787pbzMuxyreQtpOHEt+NyvLWnQFEvM46FZbfraOWwbpD+khTyp
X-Gm-Gg: AZFdTZf/XZ2p0UKRo1YzPKw5TlKPgHf0b9qfygyPL7IzzQWQp6LmoO0GzfIOqqeP1uH
	9/BJaYKQcku+lGHT3JPXnWvqp8O1xz9lo729NbpUsWmjyVBuQzJpVPPG077Or9qwIqBErzkiXxs
	AitthihdXbaks01oMnVCGOc2YLOmSzlu4K2s3BlDrU0WvvY7buqU8MFQS39tQNbiIEV2X1B6gJx
	S8E6IXwS8bSDjTutzi9buyFrh40TYAEB9bH8ashPP58OatbTC9b9jUu+WhNExZseXkEmEOo/c6X
	lWV3PA/QcwOVaS+aU5dV6wOWjlgUSD/DNW1QFjmYhRNWx7+VZ9BMbd4QX8SnlYXKamvVlgBY2mX
	7+wK5G5NRQjX25ZevJRjLyQ9PQzzUK42WpDSPItQLqeHF3r0hNbV1yPy40dlW44jrFagxV61kiO
	m39ceHj8GC6b+7xie53KZMqLxHyNFywAntmYZUOiHVgdy9jUZjQXKuweitYN04v+1ZZ+SNC1hub
	Lr8fAzezW9Qt74iWhvoJ3GlKbtJRoNgOT0Cpgyxpi7e41jimiPz5vTxHGMNHGGswTDAL/9RddAX
	9yeLPmVCU9SF0XORcBUOVioPc2kMgpeNvS8lTYKrqVDM5oo0Vn9NCN3+scczBOPNeQGJox807vM
	YW2f24cfq+B6GFxkYbhsqFX40DbAeSvEK21TLQ9pHW1IGIjLVEgRIi5Ix3tDfROujlMbCxq32W9
	sJDKvo8lnYJFkwh+o=
X-Received: by 2002:a05:600d:11a:b0:4bc:2595:1cb5 with SMTP id 5b1f17b1804b1-4bc31980624mr36933555e9.13.1797076955159;
        Sat, 12 Dec 2026 04:02:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm11269767f8f.53.2026.12.12.04.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:02:34 -0800 (PST)
Date: Sat, 12 Dec 2026 15:02:31 +0300
From: Dan Carpenter <error27@gmail.com>
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andy@kernel.org>, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: fbtft: fix unaligned access in
 define_fbtft_write_reg
Message-ID: <ax031yRS_s7ieMPw@stanley.mountain>
References: <20261211164659.491269-1-13343032355@163.com>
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
In-Reply-To: <20261211164659.491269-1-13343032355@163.com>

On Sat, Dec 12, 2026 at 12:46:59AM +0800, Zongqi Liu wrote:
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
> an unaligned memory access when dereferencing the pointer.
> 
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
> 
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.
> 
> Signed-off-by: Zongqi Liu <13343032355@163.com>
> ---
> Changes in v1:
>   - Use put_unaligned() instead of direct pointer dereference for
>     potentially unaligned addresses.

I'm so confused by this patch.  It doesn't do anything except break the
build.

regards,
dan carpenter

