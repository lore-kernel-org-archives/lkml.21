Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434618;
	b=En8J6lN71xUyQ87OkNs+ST/W7QHHlAsJqZPS5uYRXD1mDajH7w1vCIdEnsgduou5v86N
	 zRxk/DhQiJtByxuSdGsNW5+V6uanfJNUoMEUXNls2xLUVllzQWcPnC4/5VV67vepvTkk6
	 /Mwg/wLgW1UhL+2dqFjGTRUX1TN0BFMxfprpUIe/iVqOzPwur9uWXDSGbdh73yDCSnHqw
	 Gue5eG3zSpLkORkPaGNSgy0ukwv5lpwyQujlC3ZpLqxqLPT2RPRxWvh2sMoWbirjvQN80
	 PzjO5vlIIJ42/eTF/i871+M7HFpfelRVSUyCCy2OBoOeyipRs7a5wdke7ePyFNm5hXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
	b=sd0Sf4JKtjczyPULRNMMuwF253xXc3QNl/JxsW/358GxoxjxLCgazS1HygglNS7JDnGA
	 6rXNE8YEnpCRlLu0Wod8IlptAMsJt81BLr9XQz9zPd3jUHst03Jbb4UpezJWnruOqVSZp
	 vK6zwOxUP1DolFA3xQwiN0Rt5hbueP97Ht9/AIIIJmHirrm4wbimur5oeXmUaUIBYL5zT
	 eC3YRASlkhKxYQUIQkKThxoqL1gczMpCpa4W/rOfBTxnalkKmF4SLyDr/fr5KvMnpiSqF
	 cy8zf09dfOjXTNR5rTHtJQXP6LiYbRe92eR8rfut5tUq4bIRoUZt7JbG90jAlrqHYuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfrh4n28;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960B1606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfrh4n28
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b502b9b702so20802297b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434617; cv=none;
        d=google.com; s=arc-20260327;
        b=JxHW73zLfuHloVF3fiYDqY4VuLVkeRnvVytR9kBi1NiMkaxT3awza677/sqqz6y4KZ
         WXBcAds4KiV/OYzRPBVeO87+V54DAJJs7iYgFT4UCt8wiaTffURwIqwlg/I1oZ/xcBL5
         sCyns8BEE6EH5nfi4aW2i1OtvRFlWw0KwF1KflSj2bBE8j/nSyWCA1i/KFdWAgiL/HHg
         Kc8LgyfF8sOBpP3+hixrYg4Ywg3oVuYTjaFDnJueIdc4SJWPYykyIpsGnG3Y+l7j3M/c
         Yuknt0mS5XKR5hovGW/HzYUzncO/78XUXIEC/YDP1+Wpu2lF2wz1+CY0sUy5OO0eDwO4
         N33g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        fh=tfXTk16l6K/swroy0IXaxg3vje4LiPo3sOPtaZDvmNk=;
        b=RuO+btqVZlSYOo3rhwembUCEWpbyg+h8QqjEDyjWkmwpO6CAwEcj4THSLq1dnqh/a0
         9DbkAhxcjveLFeEZTQduZndzJ3Hf7qNELpGc/pf37zAlgB97i4l6R/LjdwJm1p0Zh3mk
         8g3Pc1ksC3nfPBA+mg5apNAU3UObzFtX6RiQMVtZqJI050u/1zLw8gD1lVfdcDHx6OKK
         p4bFZXznwvcRG4UVHCuN6ctWvzE8qhfbLmEz67kTqhul4vmV9Wg7FFZfWBw8nftB2vza
         uZ2nDvAlUfFh5KSn7b2rw7LTNQg5SRGwdel6iWI3u4hA34fpoieuRaQ1Ocy+vyrvfAod
         htFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434617; x=1798039417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        b=jfrh4n28UJQA3nAbCuvZFG/El7KaMKqx1gwNoEkuHFOVxha3nDFrQphijfX/4ZhIp5
         TTCoduGBSSJ1bRV7yLzNXmhscZN+bDvYocs+erMaS0/545KxiBKbXNyhU9v5YGlvsuBs
         mCy02HF+VOUggJZlXHw1aP0LiyuQg2Ttu2zUzy+dqj4oPXkhOQ3m1VfQJ1i4CrQXo2JZ
         SIkoKqDcLk4lgchOQT/Dv7jTk2os7Yev92f/rvgLcYCt/xK8+sG6y4vksh36sHNfdCaj
         aVlOGDwX8cctCpDn0KPjDqgaj7jX8fwPGdvWxrOet7wgegKb53CVzLwQKF5dhXGJeoN9
         PZuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434617; x=1798039417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        b=2vYY7rezkmN2Xclw7MJfl0kyGQ9JWrBQaCm1dQnn2sDH5r4EKKoOm2iJTFY/JX1fWC
         19Mrv9Jg18kr8WSnylBy4x5ud2B7/s92K3AZLA9eIOmc9o7pXCDgl5tdb7EpVtc10rbC
         j/wY4EJQTMSU8bRGUj4xuFI2DpvfwdLVwGBqvlf196YcAYrmFrVpWUcF3OFgOsAdXaYD
         dzPSKCR4kQV0W/ylGNlKmqpyaou7V/1W42GrtVvkd9NdtX3Y9I2+3LHr42UAIoZV4UBo
         fwSASIfMcFnMZouOOnqRtJif3m07ReQwCzxD+zTcGllQxZDALXIbHz2eUgfIO5VWUmtO
         uGRQ==
X-Forwarded-Encrypted: i=1; AL+hErHHg1MnOYt3b5hT8C/2NYt055c1NNP/KkNkt8W+mafUEjuArttGBQcBd54ZAoclvDei8KQD1dStjoBy8tM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmav+2tEE0g02xkzyDUqTMITVYGsfAgl2oTn+caLlIrXLlmH/j
	OtOn+7Tq+3NAW0iXgFPFMRpucZffJvL3ZXawdmnPIALcPCsZcUDhvPMfF2GBkQovSaLKZs3TgzF
	AREXBASLXshwspRgo4xN4uXAP6VhED+s=
X-Gm-Gg: AZFdTZcyjXUhv/gx5lit7yGAquS3kX65ZJofDVanbEBgleSS+tjE2lIK/fLMzSBtGCO
	IrLJVlpipVv1ln1wtO9xNuTFFhs4y92odGom/IvT4ZN2kNkr7natgli2ZIGwupPrsJvEfrV+fcr
	Foes0Mhcb8WoJK+oCYRQyRGGLgJ/1UfQYI9W59P0EhL+sDnWWClaowYGHGKDrwh/O3Al0r3zn2Z
	6ZRUWZYbp2GSKzZTSjQjcRL/Yd5MT/3Tt2Gxox5jKSyMzLZHCOwVOMz/tTEZxlw79HfiX0D7J8L
	E/WmsZLSENMn0eD+h7LJZO6cXep5CANmj9yuZPeKES9jaiyZbvRLk/Kv5QZGsuaCMy/cEYwuyBD
	c2fa92wPAoW0Gut8KIHrEOxPFbwjnAP4NFcE5IJNi3nM+HurAXUG0ONDzF58e6lqiN7+5icvHzq
	iMhyIGK+vTWRlWgDVqiIjNqAuuXvJudAyXEcUBobCStm7S5+LeR7gLAXbBRgdGu5n+jwdsuvz1Y
	LA09vY3B5fQVk8qZgqseq45LGAzOZObelfrhoT7El9tUklToHloPet7Ae26+aal1Z/Vr7jE78e7
	ir4s04g=
X-Received: by 2002:a53:db04:0:b0:67c:2488:b2de with SMTP id
 956f58d0204a3-680a3df25a8mr1077563d50.3.1797434617464; Wed, 16 Dec 2026
 07:23:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216132522.10586-1-anandajiths2006@gmail.com>
In-Reply-To: <20261216132522.10586-1-anandajiths2006@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 16 Dec 2026 17:23:00 +0200
X-Gm-Features: Aa3M54rrMpyHU2WHRTCdfHRLsooXD8JuZE4bU5bu7w65dntitl6N5rjCMu0BCY4
Message-ID: <CAHp75VeBvXj-k10RMCJfWrHZJjW2hZC9oezHp6TrqMMca_SSqw@mail.gmail.com>
Subject: Re: [PATCH] media: atomisp: Remove unused version header
To: AnandajithS <anandajiths2006@gmail.com>
Cc: hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	andy@kernel.org, gregkh@linuxfoundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:26=E2=80=AFPM AnandajithS <anandajiths2006@gmail.=
com> wrote:
>
> Remove the unused version.h header and its include from hive_types.h

MIssing period at the end of the line.

Otherwise pretty good finding!
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
