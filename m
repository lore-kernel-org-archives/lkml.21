Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283158;
	b=xzZYf3D1y3fqKfk+4iF3n2HgsCXv+zcRm7xox2kwTv88TFwh1U3DVrM2aq5pzThcYweF
	 xrAS2FtGt1mYKXgMzJ3GH1X7mu3Q+Ne2ppHg4Q0t3Z+aKPdHB2cxpgJnE/rWttxEet+gK
	 DcGW3nlVembKNGzTRhf9Ou7qI74PjuBMDEZ+2nxDV2YBBIRqmry31mYlzbHWRrzqMeTFn
	 zvtOXVw2OKSvRwzsIcoiduRocBMp3ppzDpyZ6aqjyoZ4kShABM02o94XDCrrnGttwYxr/
	 Ak7P0DkPkqkKscPZpx9HEGdhYZSxg52ybizWTrAroobmHeSaFhuHKdfMgbYkI5ZwwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZADTZGXuwzy4gM+xn9kx+iXj6GtTXMFGj5oxZnfrUio=;
	b=iPTiNq2qdsdj9DqtCF7ZAVjWEwxauxFzeyrynnqpvnZYEMNy4qDYbDhALwjHGGuyiCKP
	 9B1bdw2Izplslm1w5NI42VdSh+SIB+PvTpkThVRa2/Mxy3fTl4Ab8UpgpyxPZOdrMTyqR
	 vHQOx/PkphErFYiELfwTKpqKD0IMDVVIRtB9w6PGf4XbRqrXgaJAKz8NqYvmZTtMnZNKW
	 2NMh2lJdtmbCqACcWWZPByjQz4m6lOcMq2Bstj6sQVG0klaGCJ73S98c95bMdBKr/kN2v
	 1pqLMYUTEKgHZTQ/HgpIDYS3ujY/LBJQ6HoTlgs8ibKsYNGaZCKAHnEyLp79551Nt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCpgkXNd;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9D7606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCpgkXNd
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so8267891eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283157; x=1797887957; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZADTZGXuwzy4gM+xn9kx+iXj6GtTXMFGj5oxZnfrUio=;
        b=CCpgkXNdcX/btaFUBOZtVLjIwLKuPLrbht2oAcCGYqawwmthN9FLo3PwpqJy/HRJpo
         hBbz6h7sm1phcs/73hqWH9w9dQuocylx6TULZXiuAtyd48MWVAQghwLVN7j+oz4YivkB
         eMxNJ6b43GpdplTn08mwR6EZvi/I+vUi62CIrRTZBphLCZqG6WF6VVxJAMJaGMuqVh1h
         Tgdm9wJRIhtY+THdqMkz87rWYcRWa/j6G2q+9TqJbrkuUSS8PSB3r//7x8uipLnyjzMc
         6yxnqAye7YzvaVzZZn7ZiPyEu4w9eiJxWi+iRpMHjoLsAuLw9e3oBN9OylaDstchQz6y
         KOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283157; x=1797887957;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZADTZGXuwzy4gM+xn9kx+iXj6GtTXMFGj5oxZnfrUio=;
        b=ncSurFPxFlyqLQ+fETGm514f5fKee7ttQzUTuX6KjXxGOzElPx/yMSWSVlruK9zZZ8
         IoHK88X+Oycty6TnuycKotrF7cCXlC63goJFOLNc8y7FqHs6NbHTwOxLrAONT+p1brof
         inDBRk+949juiXaBwDVclctq/feQTogI9nJD5x6f6si+pPIpeKShrEw+Ub+xNQRoAxgE
         cmwsLr3V2kN1ruVyam+htkTI4i8RWZJwW6PnNkiXAo0FRl6VVoeg8T15Gz6Ur7WMTJ4g
         TD1xAFiGW80v/0mx8buEiyo4j8l7NYRSz5xWu/36y6Izm83o0JiRkL8azpvoWmexPo2f
         OeLA==
X-Forwarded-Encrypted: i=1; AL+hErE/kvPndxuogNdoWS6GF/7tCPtDh46ssPkH8i51A0C0UE991tPwAvi1KPQBKxh52qjJDdciifzTTVZ90DE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J287Gn2JsaRwRALRGFYWg9ROJMe1doHskZgo74QyEFrDVYVPY
	1L2a8HHzfculamvXVg9A/j3+r53yw6k0aYgDwDmQ7mGF8lkhuz2YLQTr
X-Gm-Gg: AZFdTZeNghv47DZVov3MQoJT7H+LLNQGUNDR4fVNwHg/Bg2p4EYeqplVB6bSAKREMS2
	/MTfNYAfg1/aZ5ILez8PL49VK1CuJFyHChWWNd15GPO9RD4ElU6AgzxiawlmJy40DY+7ZXoDcRB
	RpyUmX0d9mk9sIH5oAFSJCvkIafAXMDo7LXgeY+f9CVdTxCalv5tBIj1QGA1r5IAd2ZBAII2Zxj
	5lGUk0uZBFiExR1wPVmJg5UdiFBptDr8xJ37z8armx8F/TUK2wOfekmJZqJPKlKTts/wUrc1CDe
	MJGBmIbMah6e7XApDYEN9rHX6f5Zs49VCDfOFBblPy1OKDaaWvJ5BA2KcDwe3rujj7eqpWsmKMF
	hDN4J361H+HoSjh6M8Zh9iZSHwYnvf2w0hGpcXosg/ZT5PgJN11TLbBeZZ6Tc0DknTtCTBC4zHA
	knbGPuuZpNiexb1emCv3Nokb7jOPZpBhL9O64RINc00AX0aWMoeKMgNZu5bgTnUVaHqqEYVUoT0
	uJOeIRfeSBI68BXNHUPTUHfUsHnw5HHhA2l9qoeT07l/mpXaYOCBO07T2/S6C5iPaFoFVuXGUKh
	laVcGqEWUKywotiHPWHSfZuj6ZkQVPaQuodw5rz7LyMb0gSr4X64NFEMhOyIPZjPjbZEVBs=
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr9430069eec.9.1797283157066;
        Mon, 14 Dec 2026 13:19:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e2be:b9fa:5707:e0df])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm28536577eec.2.2026.12.14.13.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:19:16 -0800 (PST)
Date: Mon, 14 Dec 2026 13:19:13 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, ibm-acpi-devel@lists.sourceforge.net, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close
 under HOTKEY_POLL
Message-ID: <ayBckqAoeL3pySJS@google.com>
References: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
 <46277884-9dae-4a36-9b02-caaf3501a9ab@app.fastmail.com>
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
In-Reply-To: <46277884-9dae-4a36-9b02-caaf3501a9ab@app.fastmail.com>

Hi Mark,

On Mon, Dec 14, 2026 at 03:20:00PM -0500, Mark Pearson wrote:
> 
> On Sun, Dec 13, 2026, at 8:09 PM, Dmitry Torokhov wrote:
> > 
> > -	tpacpi_inputdev->open = &hotkey_inputdev_open;
> > -	tpacpi_inputdev->close = &hotkey_inputdev_close;
> > +	tpacpi_inputdev->open = hotkey_inputdev_open;
> > +	tpacpi_inputdev->close = hotkey_inputdev_close;
> 
> Minor - but shouldn't this change be mentioned in the changelog. I think
> its an extra fix/correction isn't it?

No, this is a required change for this patch: you can't have &NULL
expression which you'd have if the config is off.

Thanks.

-- 
Dmitry
