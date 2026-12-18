Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587231;
	b=EWvYQlrJnsDM6QOF12YrlwL11YRziuW1IpFB7oGw7S1UB6Z0QDBgB893ZFQ4lo86aKxW
	 hZw/qoCpk+cevv3MTNQln+tjOt9eZZUVFcC3VIBhyrGcuFrYl0gx6GKMyzPCikPpSyLMH
	 6ZITqL6vWoxyAac9XQ9btJl5Bkf+/ADM4ApQ9wWTRSQxZYYj/4sAJF6fjZ77FWVQECPpw
	 AiWD9dMuY5NtoBZ+z+ix9W4U2C8cJFenHpOvEWriUP78UJ1N8fgMBxDEayfnSxZC9oVgZ
	 dgJi7rJ1hF2lQVhJrNsH8VcXLht98MllqcpcFM/XXfYlgCqRJ+UKf+SepDIugDJW2ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=73b5GIzWxnGbD6IXmIwD1PH23mPQyGbN5J/XwWrt6UM=;
	b=JqXE3tjSD72BW3gNzC4Ejp7Oi3lPVN96hUNzM6bArB73cbcgFIl5W+SM2I1awIiJjbS9
	 VcJY3VjDHOFFfDE2oWzeJeqNgnBcsBFg52yQIFIo9ZaWkwoFgz7rnAw1zyvC8dooEQd+u
	 IJ9ydgtyaGxDyTxPtaCQWZkJY6caDdVctCmLbUTKoKkdPc0uKCl6UoJiEbjDDXEBV77lY
	 BE36mwbxVxshN8FBNtohkDbzVGpjMi44pLLNnrMHV15eRUq5IjqwCmo+zkHU8qkJC8QG2
	 81qdLj8dPOgpMH6gNZ5P6UURRJYjN1tYjZaOmgD6t4wd4/VnCtcnXzvAWoNRvK84FXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyADxckd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DB8606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyADxckd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4599055e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587230; x=1798192030; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73b5GIzWxnGbD6IXmIwD1PH23mPQyGbN5J/XwWrt6UM=;
        b=jyADxckdGgHeDms9P/7n/APHxxpQizNZv1nrp+4l4ns7qIw/SSwfq7VXDQNYk7yeLb
         KeZvIWWroRzk+zVXDnQnYzofDbtDYgXkmsYGCUg5uHiNJlIb14r0j22f/KgUcGf0Z64p
         ipuw75FK5S3sSHZ98+jA3KbpBLSj/zIIIRa8T5ET1D9VvAZjbygDAI3gesH/36Gx9LIN
         QSovR7E5CTKnn50Skr3up7pTXHpHJxNjXL7bQ9L3XL9k9HTHuKZDq9H87Vd+D2+OQ134
         d0yPyA0pOqnS8NPd1TfC9bscpddFIvj3bDj7veo4dKWlj9+f3sbYE6SFYYRMFXqDV5WC
         W3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587230; x=1798192030;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73b5GIzWxnGbD6IXmIwD1PH23mPQyGbN5J/XwWrt6UM=;
        b=O11AREd3CzGSIozJHlupOD74tS3/j2FMYk6WV+qMZMwMYcF5PvABC2N//6gsNCYLsA
         DmEJ+zVlG8RyYTP3r+6EWw0V1JahkDgsTpMvpJBVEtakQZmhFgTrb2hsNhm/xJVP/gZR
         VnXNoGWvwV/GTlP1GZQYLwVKZaLHNNP6A227PskKa4HeqkUrAMs/pi8yhQOZ/mUWFVWG
         SzxSwrEDVOMKJEn2Han/c+11CmPzUvi+9k44HqJ0zsJFjhQVK2efGhnmmK7TDIEwk8US
         iEDRuVd0PsvACzY8tg5JAXMp+tLr7T1zh7K4pKk2PnBypCCkNHLoLjkM2TELp64X1txu
         GaIw==
X-Forwarded-Encrypted: i=1; AL+hErErNKFvvjS7sxwQZ2x+xp7UElA2kJD0KodMQYXAwVkmsMWBfk+W8i/SSm66Gm0ebi3nY2knufllbUCEVtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZRT2TVxmrljTJFaYXKAtXY0jwoOK5PHqeKKrUi2G38lTRwHVi
	27PV+BnqI+cA2Dz64jLJYscFMmpjlCXujkwjhuCAhpX7OSisjcC1HhU4
X-Gm-Gg: AZFdTZdwCGnpwMiQTzIz7PLEYOsd7WATeQNE0JonYH010+Af8HrQ4eEUsP8jfh3q/QO
	+CjUQYa7aPd4TC9ZL9TktSeO9vwHdtlOQgV4QOofow1PC3DD0cmizZmzssw8rKmdYZB1anOX5bm
	dOMYkdddwhUNb5VQvWFcy0VEePBFz6oTr0dqKCxRFz+63Vasl+X+dRajMwLiR8h/fsfdIrEa2ny
	+1WsFCq4xHYITdyTnuUaK+GNHTFAJ6eGII3D57CBKa+JGWZqs2rEAP9yMXwQk+J65U9uKiLZAqz
	400m9bge0CJ2hruA0UACVYRByezaWTeQDBXnbXHUY01ebwNq9KBYn4wu03ltNyrItz8i6Oqhn+S
	uQapNA38V+6DNzLYgjfBZQbJUAHZVhSZCNU6uHw7GQQ/BNa3ZbBscB0pe0Wv3cEt+GzAZIjDix3
	Rmu4ZexiIra6vNiLdqM3BO8cSJLDjw+zn7BRNrwcjh+EQEYvt+caqhaMXWvANf+wuj7JUmfHtHe
	5UuxNJh3bDoTpdOzLZrBIce7anWWkE41mzDmWcDNU3jLiWr3RlfqX/FyePU+3lct0a6mIcG4JtA
	LVT4cmV1v1szxk4aD/s8HvYeWfCOxZBRIsDKpwmGzxzlTIrk+2xMXyTcZ/p5rSz+05aKCX2a153
	39Ki/xgMuz6M9dZqrbPlK4cBQWambDXiLI/RdRBvPSB3Y1AhqF5EvFCoTpa3bRl4fZS6Y5sw18B
	lGYWMUyDMgbBgeng==
X-Received: by 2002:a05:600c:8706:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bd9e12ab2cmr77083685e9.17.1797587230019;
        Fri, 18 Dec 2026 01:47:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm269562285e9.12.2026.12.18.01.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:47:09 -0800 (PST)
Date: Fri, 18 Dec 2026 12:47:05 +0300
From: Dan Carpenter <error27@gmail.com>
To: Victor-Marian Albu <albu.victor.m@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev,
	parthiban.veerasooran@microchip.com, christian.gromm@microchip.com,
	Dan Carpenter <dan.carpenter@linaro.org>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
Message-ID: <ayUBGTeVzzSsqExm@stanley.mountain>
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com>
 <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
 <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com>
 <2026120720-lend-circus-22be@gregkh>
 <CAE5KA-MocHaNSRiaoQytC_6uW0SJZLw-45asObYmkERJ_vo8Pg@mail.gmail.com>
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
In-Reply-To: <CAE5KA-MocHaNSRiaoQytC_6uW0SJZLw-45asObYmkERJ_vo8Pg@mail.gmail.com>

On Mon, Dec 07, 2026 at 04:24:53PM +0200, Victor-Marian Albu wrote:
> On Mon, Dec 07, 2026 at 14:26 +0200, Greg Kroah-Hartman wrote:
> > Didn't Dan have comments on this? Why not address those?
> 
> On Thu, 5 Nov 2026 08:11:25 +0300, Dan Carpenter wrote:
> > These line lengths are too long.
> >
> > Normally we would just say 0 on success and negative error codes on
> > failure. Spelling them all out like this will be hard to keep in sync
> > with the code.
> 
> Yes. Dan said the lines were too long and hard to keep in sync with
> the code, so in v2 I shortened them to "0 on success, negative on
> failure." where I had listed error codes.
> 
> v2: https://lore.kernel.org/linux-staging/20261105202110.1081296-1-albu.victor.m@gmail.com/

Oh, Sorry.  I didn't realize this was held up on my feedback.

Reviewed-by: Dan Carpenter <error27@gmail.com>

You may want to just send a v3 with my Reviewed-by attached because I
bet Greg already deleted the v2 patch a long time ago.

regards,
dan carpenter


