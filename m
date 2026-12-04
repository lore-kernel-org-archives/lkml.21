Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420008;
	b=RalN0knYaU9E36/gFrUi3d+nzpaQePzG9JsgDcEqqZ6qZCSxbL6DO4oP+iX/ijqYJoz0
	 J6SnXBYnSeukots8W/Vg8sEmZ+dszuRHU0fvqi6QrAzQNnycI3Ny42eRjZlR+Bi7OyG8W
	 cQg1/U536B3zpHwXjTWJ0moExx2fM78aFJhJdAT8f7Cy2FEg5avrXr29NTc8EaUAIcwIy
	 gwojsOKpQqbjn+1QA2I8PQFFfQR1bK6FokFEhsQAYdOQ/+ockdz+JTNqjMYEc3cyKklO/
	 Tp9chKi0SZvyecxjmBhwcqN2y3GEjfrTjMpwIkPmyXE/FD7/bwx4+eDNaHCfg9X9BbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420008;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WXi24WzL4V6PpHEGe2Ff3EONxkQ5o7qmUcOtMlzezrs=;
	b=3fEI/1RMoanBRitw+JJmy5UZFhSRQSjEwYwbQSE7rHsyvKA1J2xo4xxKPiY5nPHalysC
	 lmXt/m7CUwLv91lNgDDGBAymrrtc4AIBS3FyGDliUXbc/wbeeDVRda6wZ25j5CYUKJse2
	 H/apf/PVviOSgx782y0Fkfy7w3zIjDmJIp85c7LNRXeF+WeYPgshVwGzVZr77TymQmjzZ
	 tmzatU3AIca4hSSVrujUazoRqXR2A5XJNGWiXMkGrcR51C4jNSIHK26gWwCJiX6O0Q4WS
	 IxvVInwljxYc4puiTR2toB9t91jOB5yP/VI+XpDDB0PYhzshuGG4V/fYJOpZO7/CWYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tAMeNKyl;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE280606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE280606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tAMeNKyl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3A58FC026DD;
	Fri,  4 Dec 2026 21:33:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 39DAF603C4;
	Fri,  4 Dec 2026 21:33:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 513F211EA1940;
	Fri, 04 Dec 2026 22:33:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420001; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WXi24WzL4V6PpHEGe2Ff3EONxkQ5o7qmUcOtMlzezrs=;
	b=tAMeNKylTZqc3qB5FMqOL4ReN8tadUeK9ikqOT6JpckEfeh9OM8H4F5IktwF/wHyobJ0nv
	4tU2z/xmvMbWPF42hgXqXhDaL9k1ysf54zV4uncaB0R8o0a1jiUtuZQzGPboth9kwZuMwn
	Ojumc1NEmQitiOHSkDnb5+NXgM/zfNKQvt4TxItKs62JSkTEERI8Ew8j1uGIAaiNk4ZWHc
	3rU032pVxXc32fLaTO9vPxk8iYyQFOFZ81p8okKDaMCHJ2bhlJ3p8pwQAlXmqtgnHs09ZL
	6DJ1HvJfjK6LSOL/TcACUFTr7FOHUoH5cIJL++++BRXUtpCPrmiy7fTSI495Wg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-macronix-otp-errors-v1-v1-1-8f64a2ad5a10@gmail.com>
References: <20261108-submit-macronix-otp-errors-v1-v1-1-8f64a2ad5a10@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: macronix: preserve OTP operation errors
Message-Id: <179641999999.1379194.902507985222096265.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:19 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 08 Nov 2026 15:33:04 -0700, James Hilliard wrote:
> The OTP read/write helper replaces the result of enabling OTP mode or
> transferring data with the result of disabling OTP mode. Successful cleanup
> therefore hides an earlier failure. The read wrapper can report an empty
> transfer instead of the error, while the write wrapper converts it to
> -ENOSPC because no bytes were reported.
> 
> Keep the operation result and the cleanup result separately. Return the
> original error when an operation fails, or the cleanup error when the
> operation succeeded. Still attempt to disable OTP mode after an enable
> failure, since the failed command may already have changed the device.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: macronix: preserve OTP operation errors
      commit: f378f2a1d8dac35b9f33aa2507d4875d4364dd6a

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

