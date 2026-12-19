Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675235;
	b=l9i8lIHyRuujM9y+ajkvrYE0uzYAfEt6wmbWobm0d3hlY8uDiFut1jOSxXCW2drvkKrS
	 Ah1o+qBzV3x99wRbNblXfMCPuOrKXBCNqWoXYc7SF8MsLgQkUJzzM0PLx9FcGzAuHmZIi
	 XVv5g3zYCbf30t1o0ry7NqIYtRqNakjCajwxJFZdcXHFRGHjXA9JsUZwFUN8l4ChkeGgT
	 N7CTG6JXc8kfjUx10d15tzFKv+2rhNGnnrb+OZ2geGQGD1FqrsmIzVNvZmnqPn0SBPudb
	 elczI9bVAgvQ+J94bTSQWyxUJDI0ssuQx3md0zo35pOplNi4zc5dlg12iYgHG5q1Oyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
	b=kCHpnZhHOHczUJBm78AqgkJ3f77F3rx2MHRDGriCulpkckuV9w336Sla6JENK+ZdPtmA
	 ELeUTg4d6OYJkDmXQImZUztVtqtLMLgnFwVXSqwurgdPj9r6rRNfrUeu4dQMyHhdaQTjq
	 9aYbKwYGPXhivQlFUA5L3w1VKaVLKE4VzapkfcZ303SBEbJ1DMvzApohpjSs+zds7jg0e
	 /e17FNw5l0w3Ar0vokyM0JVFgrh0WZ6pte/UveAe6G7TilrgGHacRsqmDiC0BsZWWOXMS
	 ufKn8bdKXSmNHvEuZ+ZIAg/HaRH+NgnZxIMgWPHMrDYXr86Duo276O9Z+5klZIXDndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rElCve;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288AC606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288AC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rElCve
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5364d86f7f0so34787321cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675234; x=1798280034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
        b=q6rElCve8zajUiC0AclL65Tf+GWKAgJs0ZNT2rdZVQni5NZwmiCAiaefZQWKL5FtW/
         3Lpygro1aBOtx3jwfeilBIKAZgEBk8iKK3vT5yn8JCw52o0pVRVkitUefUGpTNEWoZS/
         /rWltgGg61BiL1HZVSdCjcKx5Uoal6mGD3crjMekgu4q755nHEh9PDLtA3RXimo0Tk5s
         pKWISuvOtTIYfr+PlwZi5fFiff1CVgV4AHKsFDO3d5o5YH+t+vhw99UdYXtq3k4NXaLM
         kbVtY2xJa9zpNzZ3Ji/Xbf+UgUUYxywsJSb6+S6r9fm0TC049qoTuefIO+jp4wE2WeIW
         bFOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675234; x=1798280034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
        b=c0EX4+rGjD7KQqUsJMYW3LKf6IwIBjRSu+J4l0QAlBHyIgXwSozg/rfbIgeQp+V7jK
         +MNvuKArLojkCbEALS9poxpUWaXcUGmnqMe7EikdCbjr6Ii7W5HMOT65z1noobnP2SCR
         y7/scyKhyvuk5a9wUhiedQYuJAOaNHrxj0xkzpdTmGxhZY3TocVbKOgXbnu9knm/bPaZ
         8P8wf1m51nwJN0Q2h7gBVasTI+xpiiIDbD88TDRdQNh373e1fS3U8Q65TBxHaRLYse/r
         sBmLvj1zwdnRaSj/IRY/FPesAzMb57l5GnpCmYrHcrcYfMb7PVo3qZsin7PepCgwKOka
         9wLA==
X-Forwarded-Encrypted: i=1; AL+hErHhKd+R5anPIy1063PSLNV4v/70PMDyWeRvty8UYeMla6Cjj/Okippq/1NeSRRMXb/YwzGAWJ8fa7xQbGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6uBo6KERdFUtNxCnxIdmMK9HHfupWzxeOCG6DeEvENATJcG5r
	TZvVib/x0AiOjuQJyFyb3UTHPdyPWEHtTMj5IswSYa8l7OIjLUXFpZtP
X-Gm-Gg: AZFdTZf3xNqLX2aN13N/w04weLv2NfpgHGp4q3pE3lJZs5rpnHYodsuZjmvNo76CaRa
	+bEo6Fu5XCer5OQFklPzEwo5vs1OazF9iqX1HwnHWFzqnd11pLBMlVgB0ZjQcfyhTgEMlJJt5OI
	6hZwVOVAFWXmVL9adbDSbfYMLMAIib2jskOAHb6xJVpwIfvovIOMIMQNGKnR7lEPsKimbKJK0uE
	KLDLC+Q4aUM14U0GGmfdqWuceteRI5cUmimMkTWjjI8sCITn/hBprnKk/n85O8Gbdq6QRVoQsow
	ezowifCOu3wSOwzK0bdy55UKDT2C65OstH5AHBSLTu8Kgc2pnIJmupZQf5asjQIFo1Kk0rIh+YL
	yYbNfKZtRt6BNQ1YCNqMKACm7HDj0Uut1yME4SHrhZ7HCjY6CZDGLO9nOPzofqMvkKAMCEEGX7T
	C+v4zBQ+uU3VRW2SAt9lS97wlIN8ZDtbOcQ/q9or34y4TO8F35uR+4pSWKQt24PwiERKiUEN4JR
	KREOvrkafmMK1RHztID0nso7kELBxPbLULvE8QsDyZRoMCJNJYgWB+poJu9oS4A5p7VK+fDwOvP
	4D+zVUMQ1tZnfiFD2Xy9k2J/V85VzbziY7WrQiZb7OugUXmHiOndGsKbUkhTfsCtoXAvHRxhVM5
	2EcOHZ6zIIY/AF7Kju7Gluw==
X-Received: by 2002:a05:622a:30b:b0:55c:bc0:63cc with SMTP id d75a77b69052e-5606c38e558mr15542521cf.6.1797675234125;
        Sat, 19 Dec 2026 02:13:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm12152961cf.27.2026.12.19.02.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:13:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC/RFT PATCH 0/3] hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)
Date: Sat, 19 Dec 2026 10:11:14 +0000
Message-ID: <20261219101114.407717-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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

Hi Guenter,

On Fri, Dec 18, 2026 at 10:46:27AM -0800, Guenter Roeck wrote:
> The hardware monitoring core supports HWMON_C_REGISTER_TZ to allow drivers
> using the with-info API to automatically register temperature sensors with
> the thermal subsystem. This series adds the analogous HWMON_C_REGISTER_IIO
> flag so hardware monitoring drivers can automatically register supported
> sensors with the Industrial I/O (IIO) subsystem.

Sorry, I am late to the party. I have a draft of HWMON_C_REGISTER_IIO
and was waiting for the SY7636A series to land before sending it.

It is much smaller (about 100 lines): it only registers the polled
inputs (temperature, voltage, current, humidity) as processed IIO
channels. I tested it on a PocketBook (Allwinner B288), where the e-ink
display driver reads the SY7636A panel temperature through
io-channels = <&pmic> before each update. That is all my use case
needs.

I am happy to post it if it is useful, or to test your next version on
the same hardware.

Thanks,
Pablo
