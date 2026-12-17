Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498542;
	b=CMreQkGrxmPVerTxOyrYE/SKz00cHFssyxRIehB7dhUQRrYavjj35J/ETvYXQxf/S+Oc
	 J2GXvL5knkvlMgO2ZwFRwQmFAZrCF3rEUnnQvIer5zvwzE3+r0eY/EJS1DAVBtHiZv23l
	 EJiKs+3gxBGvdq2P9NrgVbZmED/t5VqHUruegNw8DhKewmOT25zSRbknWEMDvo70VsfIy
	 GIwgRlr/z5xXKa87wCRf/k8bPIezHmoZNUJGEx0uObRwNKF1W4n8DciATY2b0Xe3s1+uM
	 PxbuCNm5t8ZCnKHFmPCVXY/VLRLwe/x9/PM0YRHC2Diic7/v0dzx+2KEbh1mOKD5xaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
	b=Lz/DxgaQ2GUHfUMTnRy1UpcArAPgcTj/eVA7p0Drr0C8bxg5zP/7kQCMjFA6pgQlm+CL
	 Thbb1LAsr5zmCk220AQSM8SAl7eOaCuAVhl4V5MLrvgB5+AlcShovfJjBMN3cEUYkqsO2
	 Ud7RcjZQryygMA9QkSnNHCWx9tuAuQ0B6MKAnONV3+yWx6vgVKq49ovkkAOcLSrfiWYDZ
	 nxLGkAwIfgpOpV8I7hW6+WeWcELK8JUVxymdTc+ZQqkGxnPU5i4lJnla88XBrVtXL9eTa
	 UqhGBzSIxrZUmtWsjdDPGNSrWBFmFbIaWsvEeT9XUy6Qt5srs8gZWGlsh+V1ZedgISg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F32D606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F32D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so369962e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:09:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498540; cv=none;
        d=google.com; s=arc-20260327;
        b=FjfhKDDXmH/1klY4gVx+USHJh0r9/6rEjXh/9v/vLVzch57hy720TAXn4eblOEKnIZ
         3eqEk3bx63DCjvLhWvSNIG6BdOIXhCg8D9gsrflS5W2vwu1j4JMyh6eK9puV0iykaiHf
         SuN0FhizdqABGpoSrFvDPMGQWTjbokt/9hxwFgz0nlLqiCoM/SbNIRWBVLtOyM2q/Cnu
         XVee/qT/tSoojMa7v87mjpN5lvtDG7XvHljpf4WgLnXmwyy7faS9iYGt6aFV30sYS4GD
         XYLNDNhQcBd80QYo/qtMzg5RgZbBgeRrDaIWrN4eNP8VBlU+U7cfOGR+Zbr/YBHj+qND
         Df0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        fh=TmIMQpbOHfOwiElz3zzQaK0aIMyejXqdJePNjk9HFZw=;
        b=ew8Y4RCrrKr8FCnmOl8p/ohWJON5odhWMeW9WfaYf9iFbUObU2MdBAWDCw0rOhbC1A
         aIIT6U0/JHn4lOrTM+HfgdeOoCs8efuhzOeZo37/5n0GwGAUxlqgk3+04bCPB4D8uQIG
         2qXB/gR5Gn+2gPlufejxIe2epzZeHtB+CSVnMFmvQeWdl63mQnicluueT0itj8z2hYpm
         JQ53JglaRe4ZsxCZIxp58GmaLtFRboCaP2AD4Vdk4jVSpcq3xLnbg0WOhj73pDJkDZva
         vIkjTlXSFWnQmpseGXsAwRsVwt7QveiaKXiJqANyv9pEA7rSJSJPyyEXK+lKsyufhZ4q
         8aRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498540; x=1798103340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=lrfEBraYiqlhEm0Be4Lz+OfEptuIGCBOm8LxUFjg/ReVpq9Dn9bbnKpXbl6GDwlbAo
         io4uVhDXMYlY98dUoR8fh1V6b3A1B6T3Os39lJHAWknRI1bWzKwj40Eq0f7GlBclB1Ml
         j/7TNTbcM/z2MeKBbzozapE3u1PqIAbunrB5L56OA0wtYlqtWiaE4CTASTJ85FCCERbU
         +FVURMO8aeR1gC68OulzkYAKL2IbGW7C9db8vwMBA2CDS/EN7FZjtQKpFzd7riVCfYNR
         rxPwMQ9WBM1dCj3/DF/3cthRPsM/mMlEtvziNsDCFVFJ9ETThFtBKEKCITyPkq0DXg/m
         nhJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498540; x=1798103340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=m891xTkONa6Hgnbw/a+Gf9sB3a3qLufMImUTm2wiJ3iT/DL6wA6DiOYf4+YHDLOYP2
         UaMeUdlp+xWhUmzdkFY0+JfRlV/MQfwxoa4O+XxaDpME9JKRzc0PpYNWfZJ3gIdPrXxy
         psEprFNE5eoOzP4VLqywVs7zF11P83z+Nh3CBtb+NUIMTs27JnBANIGVL/4RCwvqGL0p
         iBItlMv9x+K9pewMqEoFvcIt8jg1F4ZRwqh/du7tEsebqAm4xlQvl2Frx+sB2RUIbcVC
         mh8Zwg9WHqDS8QhGk2OPmVGHHtPciB0cO7h+vMek0zT7HxWjgiKfQxZSw3ZeNxKBrA16
         Wcpw==
X-Forwarded-Encrypted: i=1; AL+hErGiQ59VRLKDPXb/6Z0NT2x48B1AFQfmWjdmxddN3uAPZVjh6a+A9xpz9Rksa+V7RP675PCDP2tO6xmkAAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+WB9Avqc7cG8BFggeffIx8oJC4t/6bZNMJgol1IWPWJVyF5HZ
	RTsHy31oPslptQVqSI/paNhugDPTDSEP5y8gZh7S462vaWuglNfP85iGLO5IKKs0n5tQ9k5psa/
	DRC4XSbF8XuvwIeCk5YX+0gIVA97f2HT+TcyXbn+tXQ==
X-Gm-Gg: AZFdTZd5Plyh2O+3cDcsmyZ0i7esH+rP1yBHd+1KGG4GU8pN7CiKxKsWaJVxy9GU4CA
	r9ycAML8PszppNoNYCZq6EV6jaeOxdWNHAkTSPNDshw2+hQfhljMKpxRF2QGhW77axrCffBWP4b
	8KvnqFniXjzWcAt1hT7iO961ManJuh/s4GNN5t8RKRrDtjNQWSg9bDxcS9ORiONEhDvRw8tSOLL
	SjJnn3x5WwV0/jQDTKJrvGGQ0Oy6QIzYlqyS/1ceNVgEBuxsrfg8VD9CJqZzovvsXODGEpvYNJB
	GKSVnG0W2XWJ9szxapg8wcuhyjx3UXlJklw//AkJXNB1nqsekHrbzXtb1i2w7lg4sRB42hsY8S2
	u0gVhH9WTr0bH2UmWI5gWv6FgtK0cyvg/gPg3V7TjkdRz4ax+lZzGcYw6Vg==
X-Received: by 2002:a05:6512:32c9:b0:5bf:d6b6:888d with SMTP id
 2adb3069b0e04-5c55aef5a36mr326131e87.18.1797498540661; Thu, 17 Dec 2026
 01:09:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <20261216161551.1120431-2-admin@hifiphile.com> <2026121645-exterior-gents-8e58@gregkh>
In-Reply-To: <2026121645-exterior-gents-8e58@gregkh>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:08:49 +0100
X-Gm-Features: Aa3M54pj6oAuckr01HSKvwUEx0hmp7KEvsOaez7EG6B1X7T9O1Ta-dNbEKCUbek
Message-ID: <CA+GyqeYW3caO32j5qRqyAsz4FvoDiFz=Hz+fTfJ3dGXhud_Eqg@mail.gmail.com>
Subject: Re: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 05:25:03PM +0100, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 05:15:51PM +0100, Zixun LI wrote:
> > Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
>
> A 10 year old issue, isn't really a regression :)

I agree.

> > + rcu_read_lock();
>
> Why this lock?
>
> > + for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
> > + trigger = &kbd_led_triggers[i];
> > +
> > + list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
> > + trig_list) {
>
> why rcu?  For an LED?  Are you sure?

I admit VT keyboard is not my strength.

It copied how led_trigger_event() walks a trigger's LEDs, as
trig->led_cdevs is an RCU list.

Dmitry explained that setting every keyboard is the VT's design, I'll
test his patch based on K_OFF mode.

thanks,
Zixun
