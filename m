Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798349652;
	b=vDnmLuiWI+tAtSVEAvDByrNeEz561hMN5MB1AUyhOo1rupVr1czcbWiFtIqUnqRwU8SL
	 nPSCllcxYuyhLjEzAqIQZyAAIIU3sq0djQnYaUvULwfPHa7iDka8unYdCMpNylGYnbtpg
	 Mf3H9p/SCi6KUedZvvjkw4bkYbUvX59sTAZEuFStpaBEKwikwExg/t5kJtfcCiLtRko8Y
	 ZjnJ54ZmOj/eYeAIwG1OhVNL5FDvjmGbZltSpmTaYCxPv3wnjFEyiuIdbDG2a510KpKlD
	 122d/QcP3Q0GeI1Md4cec0w6LqSmznshV+lsGREtOJrntOoVNzguegRJjF9PrXznKyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798349652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=HKK1x2LnVU6daJcRnaosxdvBCzIzr8C+m/M3xn3OiLc=;
	b=uWUVT0OIyTZF+IR/Kxr0uPVhWWEd1MT5L9fB74uaBWs0orTmlL9X+mU9ZfqbWDcPKjgR
	 rBfh1RbEsXwEQBDtZ3+RmtE3flTbccPb4d0pM/KxolyIiLl3xRmQloHeGzMKVFRBsOCui
	 Bgc5uix9nWdIXf9PzrI67VlzdZKNVgoFUzIMNR2Lj4WQpBDqxEZSq4kaFctG6akjE4DBO
	 rh7ZjT/5xzDATF7I4i0oAo/gspeTP9SbxBUHRFnTcQ8emfrmIDpYHNHwrN67Xew8Nd5TE
	 FmYRYW0rsUNJDH0RHvY+UP8yH+mSd/3yFz9uaCRHIndUrfIeEFpPEYXBNqFmutayhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFSlRBSE;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2129606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2129606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFSlRBSE
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso190901eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798349651; x=1798954451; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKK1x2LnVU6daJcRnaosxdvBCzIzr8C+m/M3xn3OiLc=;
        b=JFSlRBSEWa2/vtyJJYHSGk7Rxxg3vITYoKXiaWH0z0o0XnGkrEurHKjcPhpjLyfNMI
         hNELosTR1b2qLrtLA0eeodQ0t+ULW2lsnD6AIl8rd3uMB80YMODrkmkBkl5s94WKEjoZ
         DZDijstwV6hfrDSrOyMKe5lAEmwMr/4pEluXx9Li02sgYFnFlLuAXuosFFLHdA5iQtX8
         3mOb/F9DEh8MCkQLdl9KX51oJhkIr1kkmNT39QCWEJnHizK9aF0/941HRaU9+DgXegZP
         bZ72jIYReXxtUsiiJgf0AAr31MWiVPKOxrf4ZbaIbGc0r3zUEN6vRNuOjnx7up12zVxy
         OvWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798349651; x=1798954451;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HKK1x2LnVU6daJcRnaosxdvBCzIzr8C+m/M3xn3OiLc=;
        b=koySI9pKy4k7NfBr16f8fnjSE6OSYgxuoMAjOEy0gDXY7l+NkVvUIGpKBxa43oYW6d
         W6dfHF5Io3lUhRxCXg27mGK2ZXdB5z8zKJFWO+YX9GmeMtwxZWPiMLmT8ChY4/ke25LT
         sVDGNuEIEJ1S0VwUBiFqKNsf26dy40NMBLfOVo/+Myb6JWjQPFCFYHWVrCWslJBk8GeO
         8M5AoMe1CsS7m5yU9nwA8TO6KM++GdxUmI2e709HTpsEI+hq05I/ji8fsKudgUwYNX6i
         b8xs82SKVES3ShZICXiS0nDUDXlbEPXyUOx8/P6isbCFKEGDP5/GDj77R8q9jgetcKDM
         MPcQ==
X-Forwarded-Encrypted: i=1; AL+hErHbkUQi0ASeGg6SCSmXLevzeSdj4dUDGjDYpg/pEP1zXzuprzfxKzU7OWpBV0JOCnswKxHrtDIEGH5JTCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLr34oG0V+pQAcQ4hS8tCYLU9UMYD4RkA+yT3C3cCLkyTEy83G
	QqM7opmtiU4onfFOO3UnhddaKTLarnIHcblFHd6ChixNltVO1iR4+97z
X-Gm-Gg: AZFdTZdeJJFgGJxPckYzuc8k33ZrvSqG4hxkT8z6pGPd50JeCqNcKb0x15KNIkPgQQL
	ySgSW23xKMl0zRs9plsiTRVoG54/nZ34bDCi1EODbLIlhtB4X3ouycMkoIF7WIJN2+G/p5m2uvI
	uItqg8fpIDJ0JP6XZd9aj2rSwOY2NmhQzGMH7TjjuJySOUsCJQvaV+6rBV70TZAFNju9xmnsBGS
	5oAl4KEZ5x1rDsSFjHDRXug3VWGu2VQF7JtD2Saky4PcGjGMWr+oAT4S814FiL3EZ1grmq7Yx9R
	86J5CzlYtyqHNBU5OYk+s0q2+FVA+6SNNNVBTklgo6V+2pDOiVktigHpWVVsnn0Y7YRCRmNF8/a
	AKEBLn8ur5v0w/rF+YPiVgj3E3Yzgo1vXDJzm93bGozYlZBBZoQ68zlP7maKsERQMLGL7Zmk4eH
	ldIHtp9vyuJlN+3GytIfncfpONFk3AJgNAZK4+d+8BRgqmE37NzE7X5BZ2wNh9vfKK9qKQgP4RP
	mRrTK2To3WTwhUWZNaSYlcdOJqjtOH8S4NmRn+Vzx4nKgrysuZ7pTzsWo1O42mIx3/078hpCw3J
	di2rnAbGctCoRmtP2OunbauJYo9xNQff3IvzvGbm2pPS0/glGyR4JrgglzhbnCaGmwRZDuWkFQD
	gE37eKSTUCZSpeQs=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr23519909eec.21.1798349650773;
        Sat, 26 Dec 2026 21:34:10 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm49725924eec.0.2026.12.26.21.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:34:09 -0800 (PST)
Date: Sat, 26 Dec 2026 21:34:09 -0800
Message-ID: <6028ccd0e29566a37274339f4b18a194@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Elliott Tyson <planetlinux98@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vicki Pfau <vi@endrift.com>
Subject: Re: [PATCH] Input: xpad - scale Xbox One rumble to the 0-100 GIP range
In-Reply-To: <20261116195500.107990-1-planetlinux98@gmail.com>
References: <20261116195500.107990-1-planetlinux98@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Elliott,

On Mon, Nov 16, 2026 at 02:53:58PM -0500, Elliott Tyson wrote:
> The GIP rumble command takes actuator levels from 0 to 100, but
> xpad_play_effect() converts the 16-bit FF_RUMBLE magnitudes by dividing
> by 512, which yields levels up to 127.
>
> Not all pads handle out-of-range levels. On a PowerA XBX Spectra
> Enhanced Wired Controller (20d6:4002), levels 1 to 100 produce
> proportional rumble, 101 produces almost none, and 110 to 127 produce
> only weak rumble. Any effect above about 78% of full magnitude,
> including full-strength rumble, is therefore barely noticeable on this
> pad.
>
> Scale the magnitudes to 0-100 instead. This is the range used by SDL's
> HIDAPI Xbox One driver and by the xbox_gip driver currently under
> review on linux-input. Intermediate magnitudes now map to
> proportionally lower levels than before; for example, half magnitude
> sends 50 instead of 64.
>
> The problem was diagnosed and this patch written with the help of an AI
> coding assistant (Claude). The submitter tested it on the hardware
> above and reviewed the change.
>
> Fixes: 2a6d7527b35c ("Input: xpad - update Xbox One Force Feedback Support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elliott Tyson <planetlinux98@gmail.com>

I switched 0xffff to U16_MAX, dropped Cc: stable since this has been
like that for 11 years and changes mid-range rumble scaling on existing
controllers, and applied to for-linus.

Thanks.

-- 
Dmitry
