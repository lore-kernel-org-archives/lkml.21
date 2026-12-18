Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633435;
	b=RYP2i+FkVcgIO7vFqlt8cyXmZxdAG3lwKxSFGLgHg9uSGVI7JSH5Za/FySnclzHVWRat
	 jUSzIFcHTkwGXHjHeGyxHPfP+7qN6LRce81JDYRTL38Oidr/Arnd7IVZ2jY8YMKsWTo6S
	 PE7WlaUL4V+IR7wTpAIlkuUt4Wy/8qrtrVI8z55KYSnxXNZwaWQJ36XRO1sEIR4jS8fMl
	 9QaWWBOErPAtR4De2ZoDuRc9VNzD7phvyKEr9e9bKAsATFc3wWknUiJQ58XVBp+7rP2k7
	 SkKF2XzFfaFkNFToZ8YFcAsvr1t7hYxTn8QIfaFg4rsWwfBdMYp4cnH8cRkJaC8ghLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
	b=3vGSHdIqz233T0iDKymakGh3mZtwBmZg7rBy0a+mBzlFxmQhRijXdJcYeYW7AcpFwDZu
	 eZo/JxRNbccRW0ho1AvQH7scgdaluySVOcyLzaUW3z5+/pnuxftV0N6uvn3yPGBeHzGrN
	 Rzmo9FzTeAKCYg6nrzRgtrRm+AAb/PvP+YavtmAPAa5Bw/MBmCKiphpH//8/OzOmQRYrX
	 Qw3g450wKw0Z3zMQ2mPLeP8QFPZ+mKz/v8EfWnFQLPaIQ7m/J4rSt0KnbBN96zGHTSilc
	 In5j7FXiUuwkRp4mM4XFbtZevUfyhhI1L8nUyfXYlV5Utyl2VIsgofhKGalMZaOZuiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GxI8uk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2454606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2454606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GxI8uk
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so517115b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633434; cv=none;
        d=google.com; s=arc-20260327;
        b=ijPp/sL6GFhhGdqJ3KbHMwhRtck4N6wsEgQkXX6KBylQyzJkYdqZDzupCwn9PfTv3G
         Pzh2d3eBFIykjFMQuPlsA35odmH9ClcL/DmAON6urDXRYJKy0rs7X2AHJs0avgmiJZKm
         lJKKgYGao2btx5kU2Hp6Hhf/pP/TA4j5G5Z3eOzrcUakN5ATUo+UtT2H3b98lQXr2d8H
         Ym18oOUL3OwVHiN+q6sMX6lmIZ8HBtQEuC6eqdGlzdJrExZUGA81K/KTIzgLvejq6+r9
         VV8qO0HP/JTDrEtAw/6uNGWslLGua6+DYF6zmuSSnHsEA/iBBxWwZwPpsoeTPGmwtalb
         YfzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
        fh=xJ8kuDGYoBtGOtoxHsRp6cJ0gnxGTTg/7+EvCdpLdf8=;
        b=LQCVdWxemtcg/nt6AF/rjnf7eVZH+n0kymV55iJ4J763O5sue3dS3eSkVAt8yiKrmv
         albMnT0atz1Xzm5tEC4AAvY1wL9JBp6UZGOm4Tsr7wwLVBp/yQ3f3/fdz+5WQAgDT4rn
         T+p2pXwEgfXSEZZmEjWmaUADd9dCbZN+Kkr4kjbQP6WRF4I+YhudCIjefKKbuWiBaMrn
         i2pSlI6C7Kj5mXASaQNvFcFqDGps1cdmgUofEsalW6bsYtK7E7sP+sUvb6SOWmcLSi3d
         vtBD1FqLhTIZ+Pi/nJyVHAdG1pCxGThfC0ywUwLXFQMTMHtr/7LjwTe8/1zoQgeMBBYc
         E1AQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633434; x=1798238234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
        b=Z3GxI8ukHo4fhozMyBa7+bXyeo4wRKhLupJ+Kd4RW5v1yo+Ig7yZy24b4zyNcgHi+3
         JD7gvHP3YV0OyN54CpvpzWmR5xIk/8lUk6SeNBl5xoBr73Q8jbtNawP9pesA1vkqanMJ
         UFSdN9sCdRp9M/WIjlV7GO8RAalokXaQRAAYdwYPHhno/ratwR6iAQ3Kqcnkh5k1FOKR
         Z/uGAvY3g+SJ6YR2x8dgjBuuF4o5chbEQshrBJ4E0qZ1YXT0cQocO2m3+W+QwZNyjkmq
         ldH2//o9QgJrIEljjKs1vSVObAoAKM9HoT8BAImTOu+mHBNGVfKv44ykGlYKQa7M3Led
         r/cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633434; x=1798238234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
        b=fl+CQ6TlcA1SC/EZEMMAI2psRNWRos9CzUpLhU2TY46nfw3iMVSM8CqqXJnKgPK5Z4
         OR86F1N8oTjgHxqs8VINlekFyARjVHxz0Kai1KIyZJcC0YtK8Hvw8uHBtr90XhgVlrN0
         BRTSbPpENhbizwVLDE87Nqfxwkxsne5Ucl7BsbnVw85y5BU84CbM1lZdEol88Qi942Se
         /g2nRbRhWI7Dar+j24gKT4hQ40+SzVC8FLzCjyeNfoKEABw6nz3ECk7nywgCdtAiHYk+
         uf07Lv/qN9DI0lh6SCelkZkDrVlF5WQmDhfqlAr7xZaDBCfT3ZpTPuGHUJzmaGqjY1mp
         rTJw==
X-Forwarded-Encrypted: i=1; AL+hErESQHDd+PfJghjMxRRphkjN0QJj9eJzccJ2MjorhAxfnJ4KPxfC0UP8x+pmNtjV6bzSipzONDErabGVH7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRGUjQJFv6VYutuDYmX2/aZysmy6ArRieiZjw88dWQwwuSlwxp
	bAR2TzbNsVJ64qMr7Za1vVbOGpEnZxbCpSs1EXJm/DEq/YdbtktRpO4iL2B+STdbq2wOvrH3QHD
	aKvhwF5iRM/G9LejQYoMIjdeEgvn2y8I=
X-Gm-Gg: AZFdTZcyRn9O+yzjMXcVprt1qz5RASnhWEmj3wOKSG1235H5tQwtI+TH7P6VuJ6neow
	xpcDa9Q7RZPJlEU7+JuV5cX0jywlIkXnQmQzBLxHY6LWq3mZ1TZm5DjnuhhhjZ8CGrO10DnyNs0
	HP5FHUrunHDXi342GY5SzbTsTzMaCXuCGcrq3qH6SDSu9APh00zYG2815iEZyIXmX9Lxmtksq94
	ac2bICMNnkggl1YO2my6jg9iNVT6bu9Xm0pWS5gRZBj7twe6qj3Y4grMEjx59zVdnNk/oG6y9Z9
	QUGLXd7xFzttEaiAmVN9sQrzf5m/O5BVcBa3TCSVCflYgDJulseK+Nm1TfXvG4r2IvMK0gQYjDX
	ZjijavmbU5boIBjmUmC6JHvLiVWqcLDprIPO/fflbnrdV1mrbYKYxczxpNRMS6QMmTEWBxBjgAk
	fiwoMpQIoOeiY2qtSqSVFENUYbt8upXQ34Yl47oBN8oonZyOXMKJC9gvkAr1GSTmIqmnuWLryTZ
	g==
X-Received: by 2002:a05:6808:3027:b0:574:17be:1add with SMTP id
 5614622812f47-585422c58a9mr122781b6e.14.1797633433889; Fri, 18 Dec 2026
 14:37:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
In-Reply-To: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 14:37:02 -0800
X-Gm-Features: Aa3M54qUuPRLKrsqBDUcojosMda4rsLq_FNfXFVUIIObv6SInKCsDiqb0r3Cwbk
Message-ID: <CAGEkeHe7R9kD6pDKX4pEEhGbER6BSbBz0wyo9UOskhCYoRG91A@mail.gmail.com>
Subject: Re: [PATCH] timekeeping: Validate the offset for auxiliary clocks as timespec64
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Avi Weiss <thnkslprpt@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:38 AM Thomas Wei=C3=9Fschuh
<thomas.weissschuh@linutronix.de> wrote:
[...]
> +               if (timespec64_compare(&aux_to_monotonic, ts) > 0 ||
> +                   !timespec64_valid_settod(&tmp)) {

I tried phc2sys syncing a freshly enabled CLOCK_AUX0 to a PHC that
was created after it, and the first step back now gets EINVAL. Since
timespec64_valid_settod() already rejects a negative tmp, could the
compare be dropped, or am I missing something?

Thanks,
Hungyu
