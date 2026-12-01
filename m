Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126331;
	b=3Nx9vAyMaeIIbhSBI9RMqtwQjZw7hWfGwtIoyhCgRs+0wWrG9gJ6hkiSEHyAnmL+VjSl
	 /9aL1EJpN0KWSCY6L41ubFk2YpsExZQnmYcWQHeUdoRoQQQjeF6VPwTZZfW8Z5zQlf+Xu
	 tXCm0ssXvk7fyvJaoniIFgJD3BoiJEAorbwsaj+P2zLoaBUNPvybZ6daVK45l48VqoIwb
	 axv6vEU0Ccr9o9lMhZysLLbf7VQ7itRw16awp01Z7ZVXpGVtTNHogwqC4sv0o7JreGwM5
	 864TST64ITxWtud9LgqQWs1cjz8eFGECg2T7jI3c84Igo7Bmm0gwSFepkv4RKeEyFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
	b=dIPVoUs/6KHdvZw8sNbxXvXtlKQ6G+rkk48NFS0Opetf/XCpDrGxk41k+Ge9lvfPm2CL
	 TN46+qJuCDLMf4WrHGL1sYy/5BJVufYI8bEiJfmdv7wGaBfqCJ5XsZSfJyTOvDDTEgStf
	 D4GnWKtr8nDruyPU2NjWQC7kLQVLPg8tPTPYWmePx7x/gPvj+MnH6yrcmcqH7XDaYRoYl
	 +gOx+RNZYnYt+EUXflsXs9UhAbr3THtw75q3D4EJTD7WMJe46/a+xHHzxgexSdNV0ytM8
	 v5qJm7ZZLlN0v8iGn+hqf+VI2P6PgQcX80UGoqxGflGtGn42GReiW77ykivFl+r7P+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=duqnoHdM;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B153606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B153606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=duqnoHdM
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so2345282c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796126329; x=1796731129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=duqnoHdMM2SHzR0fs5/ZJ/XEJCEX54LB8dC3CB8HGJc3jn/Vu5Hthdtgx78RtNrNJu
         3dLuT0xWQWGoOGM4TwoEjoG2di7wxoI4a2yop90HMzqdU8HZyE6NktA3QypfQRPrYN9a
         9KwXmB8LA4w/zJEN3kbZ0NphzjwysKPjh8lKpAFSXZF+KJbGj56w4n892mSBcfs7cObK
         /E1UkCQ6j7C7Nht0HGsNhTIdJPeWO4wmz5ZZJQQeK8NuU445AwiSl4UV+iSs6IeNO8US
         nDdBtSFdnMyU+uUDiv65P7ykL2HAC7+26aSub9CT5Nr/3dXfV7QymNf75F6b+Lf+sdTk
         EJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126329; x=1796731129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=rRuITe6UV74gkYPbcQdnBGzpX4hZqDrRdG77qyPnjV0oimNkUlrvBYMKiZIOrvXFD7
         pJ+azogS0X4ureuV2HvmpH9MDs0dPWsrQXE0Z1GbEALbyu5UKFzAPJh9btbHptpTBYE+
         WNRT4yTSFYcBpaWCOHgUspihCtRF4u5KT1IORqoh72LW99tp7C9LoupF4pWpXM/6ZzNf
         YdgQ//hPXhmic+OxXVhJgcmrSTk5wP9VOvoY+XLuadxIotUQrpQxga/7jG3evp9oolds
         5SScprgaU4yYQ4Sdf72l7nwjW6LJNe+lqInQbJoBNiJW2NM8TpbGMZkYUzvgXWorkMIi
         +zmA==
X-Forwarded-Encrypted: i=1; AL+hErHTqGnC2Cw7+pXIi5SNqbtS8JvlJ7mao68L7RcRU60DueYX4qXEXkQoLV2iNjyisoB/AQpkrYm3mnvT29k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qrd7z0Mny9+Lmh8Jl7p4UE7P55Mylq87iUiaY7CZydc0wo6fM
	48MtQ+vC14Y7ypRVquciwZqe+ybp8KZ7BXEFgZQfMyCTrtrWpNTz79UA2C75Q4G/Ng==
X-Gm-Gg: AZFdTZeHxVsuq9Y7itZadsVl7+bb3cnf1OEh1evdcIP6GpHnZd60vvJxjpmBiCT4ZMC
	JpCYks9tGIH9E8jjwNLN8MoxGCRNMFxucEaY0WpnZ6u7sO/GXtCHVd/gzik6Z6ifpp2fgmIczjV
	gkeI/B9+DbgM8Xj1vNWiNnReL6WUx60prSOcf+lxZ2ZFbvdnhtZ+fPeYdwUy2WlKGEpVNrSMyhu
	HKGPr1bVZLZXJrzvetK6fG7aEsvOXjqUC1GwUzcVinAlUJOe9fjIXC+agzan+EgTXQHQ9f+5N5C
	TQh8TswcroZS1/Fes/XDYEZGfBkJkQ5SeNxYblGcUAfNt1vj7HhqKI0Zy7TjHpyEo7vgbEXGyse
	LQBreP/pRYbN74Tsq881SpLRHWfa2ohsOq3HI/Q2oHXdds97SZ65aTdNusCv3Z9NgKtuldDrLlR
	dXUBaPXrB6as46ZxVKYFQSCkR7crq7lbBKqlgDJ55TS4BuXaVAXBPKqOY0lmAjlQWLZdmYVd7lK
	VPpmEUw9ZipFEvSDho3kOqJsEj1YtBs7L1WsdzcTphtAPigaDoi4iVjRcInKFm3AbVfyu+zyZtQ
	dcI6Zunjoy3IueCzyFxLfGuBgh5P93/MDXT6JdWkrg9Vc6AxnnUvMz2UzrKZQwJ/HMF3EHIUJUP
	XbfT4tNtwNX8kPNhSWQ==
X-Received: by 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr34340099c88.39.1796126329454;
        Tue, 01 Dec 2026 03:58:49 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm83957010c88.1.2026.12.01.03.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:48 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Tue,  1 Dec 2026 18:58:42 +0700
Message-ID: <20261201115842.3173386-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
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

On Tue, Dec 01, 2026 at 12:53:09PM +0100, Thorsten Leemhuis wrote:
> See "On the BeagleY-AI, this results in a probe loop, which has broken
> booting since commit f918e3804498 [...]" quoted above, which is a
> 7.4-rc1 commit.

That's right. The bug in onboard_usb_dev is old, but the regression is
new: the BeagleY-AI boots with 7.3 and stops booting with 7.4-rc1
because of f918e3804498.

Maybe the best solution at this point is to revert f918e3804498.

James
