Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208056;
	b=3U40RFv+s1kTET2ApsWwiwQzMQyhoouLouxtwmxUnF+mLr5bznk6mMrTW1/A2IoqfEW0
	 X4AwJa8Yh2Uc1iSAD541CJUVgRBPr6K/fwv+jORJB2H/OVAbgqVkDJIzIzyVBJogDUN/I
	 W8JLL1P3TMSz7WLbo43/UhG+je/fqmUOhjl7TXs0QvYLJH5zbA35P5SBRZFRWoxDDh/8Q
	 KRuJ5KVItj53T6AjJkbYaSc5r1C5DieEY4wKqCF80I6t0RcRyEHg/Wgtrw0cdFlKKYld7
	 Y81E6u0QPHo8t1fR1PQLYpNj1+lir2dfAhVFjzGzyBiaV9Xxj1fDHob5Nn2Lo20nuAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
	b=zawZjVJELtMjhjnQ+ftjkB976FEtAB05ngjvwnUS+qNrxEkwQEbDINNsjQ94pxv+erAG
	 uYtff447hRzMfCtUta3uCaeuVgLEVEzqFQNEHP7oBdN3NfHbCaEhkMO1NnkkwALha/JgH
	 3WdGbNBKCme19aAXqBzrXDeV1vW/YomrTJh3SwE3gmXdAettNlGwV8OnwKBF1H/Q0lgFB
	 26qfB+2tmodcova3ltIWtWkgn9Ls0Qhgb5AMsPZfD757elNaOwXt29wye92FSfSYZH9HI
	 8KVecVzrFTSN+v1RA0Uxl3bTyhOcLjUyGA8M2iCIUdj1Hj4EexrEBW452cY2lXqbT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2++MbJi;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0F8606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2++MbJi
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso12221738eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796208055; x=1796812855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=a2++MbJi3AEABX3/p/2b5mdN+7gHIwtxV7ZMNP0C8foJVfcDn9gZOG7w5ZWOyhpwsB
         b0o1mrIDD/jywRsvxYXduSn7zWkZxwrHNnxA5AKJVyJ3nP65nHOU8jX2VYSYOfgTGrPg
         wMVAOOoT7wHAxwI2g1xt3uIs4GbvD58QRVHI37RvuosmnEKGKBqwup/Y+4yQxFL6eObk
         Sya6TQpl8MfadUd8cXZ4rv8A/WJcqNXnWcfmlxdq0TUXKRcfx2X1jbWfTfr6fYktnxwS
         dH4oTtTC6Ftv6Xrqyupz4TbWavJ4Hnci9IgQy3OXm07ogQLUBLltC0QaviWR+DDCb4Fl
         S21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208055; x=1796812855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=pgCruH6PuWr2K1fAc5hCOyiQBNr9CM//rIiPY5W4DHHOA5+ZZ+v6D9W7sCuQmtMrxy
         e2pY8yGHyrP9kjVX5maYVseEpBFS+UfaYikoljgavPXzK7+uEi29lOtHzgD6+06VZm79
         UaJ3tAz07Vf4BxM7t44jqdbFiZw6TewBzVbhnPhodT9NAH16U28jhm0qrWZsAciZ61RF
         H8fc/kEv/GgZ5AxdRnJ0HXnpI2ATvqALx5vKRIBE9ZufDZA9+3u1XSxwcL59wQT/JFrk
         UGf/uy9ZqfvATa7pU/eMmMM9VjWx2LDE4zamEkr8h9mu1fSJYCIJdYYeRUqpOXlgbhz2
         Z0fg==
X-Forwarded-Encrypted: i=1; AL+hErELcGnNB9ulHEwlFC6u5rQMCqvWv3m1tKX4KxMx1MvfmEU0QF8svJJCWjFAXoCiqam7fi4YwfSNy+42HbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lzNtH1rkm4NfrQ/LnsFiEDkW/Tnjm5g4vyqdy6peFYi9qptmS
	bPpg1E0LYZC0fPHlt5dCf9t45DEWI5XuR8Si5aeHp47OvrZjuKke6Pp7zHjYJHPR+Q==
X-Gm-Gg: AZFdTZcpZ+9cA9X2SB41VkYarYMPqLqvKKwpXWvJHOYi7Zc/JELqJkh8uJPv+1NX3+b
	TXPw3Ztd0OcHMu/iFzRNfXiPu/28pn+YdPOhd+bqY3ox2KZhmOxj7zfBNVcaFTP2ZmOmEl0OnvD
	bFKhjgBD241DAPuMxE/uTjG6DFXoT2OyPY+JjyT85dILC59TrHU4dPDIbqF9b0+raH9KOnI6nf2
	xgNkQbeTWdjJJtbkeMZJET6Q20h5D9byHQjqZ9FerqLt9aaBc8ajwkm8iPrQ6XP5Bu7IbKUfN8F
	tnGFDDibFIGAGrs14vsziKpTMcplZyZbRvGJy8xOGPgN0a2ZN0EWhdof7U7c4w+MrM/NesWJ5n/
	/RRDMGXuzcbW7i6uschMUW1srr9uJHp/X3C3OTzFtG/aL6uCAamTxp8NUrexwpYJy0YmxCrhD5U
	yFK6WxRnMzDeDg2pbrSGa2Sv6Ehp1x1N6W0FPVxaclEVawazK1twC+kcWMutq9M7R+kYvU5jhGS
	4B/Vmo0rbrNkD1OZaQRl4ybQcvxMFyvfH99iY88GLTdnjNFV8IybcnnwEU8Y+5OneoWD+slxQuU
	xadDTPHM9ZpsHUDAwv2oAXhvcoBj2qcCDmiANelURP7LII19AYfV/Wu5spzA1eLEiYY9/7POKkL
	qA8uGDN2HZnCyES3ZEA==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr55952547eec.5.1796208054778;
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm78720800eec.0.2026.12.02.02.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
Date: Wed,  2 Dec 2026 17:40:49 +0700
Message-ID: <20261202104049.3885787-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info> <20261201115842.3173386-1-jjc@jclark.com> <2026120147-snuff-praying-afca@gregkh> <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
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

On Wed, Dec 02, 2026 at 11:10:30AM +0100, Thorsten Leemhuis wrote:
> James, given that we get closer to -rc6 and you seem to known how to
> submit patches, could you be so kind to submit such a revert?

Done.

https://lore.kernel.org/all/20261202103853.3885406-1-jjc@jclark.com/

James
