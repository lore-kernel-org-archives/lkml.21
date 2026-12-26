Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308484;
	b=cV4GJkAoWBSomv7hNYSgn8f14RCL9/VRZOD8pjn2fCP4ooU1aZf10ijiBPlbL8dzXilC
	 kW4Pbyb6CovYg9Q6brXhM++m7zqLTOuMhDCsbI9QnjoVITI9VCgZNhzvMmAQFFr8MvHi3
	 Zra9V71vZz2lhIy8kyNAhcnBPBtCHQUMCAfXF0minXtE98aiuVjG87FvS0UOVCaf/4x9X
	 fTXBO8dpWjw9dMBpq71H88zJhx61KfkNsi/rar0TfBkKVfWnTaKenO99q81Z4XabvkUNW
	 GsAu6949aDCVGo/UCbTNVWVp8h39Su7ZPOOV3gMpyObVAgl8cJuQLsdJrBQ4Rjqv0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3XwddJubRloNzQZQXEbX1SLuImXurK+xt5wTerZuG4=;
	b=F++bbMRYdNEKWocPhkjW/bO1TQ7x2H7ncM+OFSSX8Lu+J9dVwWMzFYp2rrM0EgIGgqzi
	 exR0nWZ/DYSu5zMaigFB9VWhWedQZZ/YkRlg4dRT5hRuG1qDxbtVJFL3whM5dMgnDxs13
	 ornHayAZ5/GOZZWupEhMNI8MXfLBBSYuCF7gEI4HdTJlHAvi8ronJ6mRMiEv2iLsd4RS7
	 pHcrxVsbqTJdK7mi3oiVQDDQMdwTiLi1K29JmMewU3GpIyRRTYe3qpjCNaJZ95JXWuER0
	 YnnyatmcT80/lYoWCqWkTDKre8pxNf43qhC96QxABTtZjey+T9j3Sc+g3ObjYCeexxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9RQuXyG;
	arc=none smtp.remote-ip=74.125.228.133
Received: from mail-ej2-f5.google.com (mail-ej2-f5.google.com [74.125.228.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0170606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0170606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9RQuXyG
Received: by mail-ej2-f5.google.com with SMTP id a640c23a62f3a-c5582d80c51so286331466b.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308482; x=1798913282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3XwddJubRloNzQZQXEbX1SLuImXurK+xt5wTerZuG4=;
        b=B9RQuXyGwDO1+biZWu6tQ9g0md9l2k8d4aa3ghbGcMvlUXG9R76lspQcrw5qkk0UHx
         8r2EFayR5nx8eLcLx+pwlXgPpN0Qr539JVYxy9fiGqmXQmy8oQmsK8o5bZtW3yfe1q9K
         ZOdczC7h2h924iXRs5Cp4sTw+Gw2kvTsuRo3YSOwMWolRNj1YULM8zvSXKNdLL2GZV3K
         DulttYbhf+C//3yTr8d+/M6R11DUsV23IKH4ejV93u1fka5lpfYR+a+kg3AfXJjf29H0
         ydwB4vdiP7gPb24xuW0qGr3tscVS10jGt6L/CrfTnTr5vKXsv2hocZguadE3Xd8sFJ+E
         153Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308482; x=1798913282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3XwddJubRloNzQZQXEbX1SLuImXurK+xt5wTerZuG4=;
        b=RdQPj93u6BWJZlNUZ3gpjMRblT+iz/zvBPYA0tfRI0byYlGS41Drsm12AYJ+IxOmWq
         2cJdI1BEU4jGqXKulLTEd66SMY9ful4vdweSUkG3LHVlYYBf6BIwbpDhTdkIgjHHbFb5
         jemUFoDcOqkag0q9KXuR/hKg4PNayHKFT14jNFt4KrIYLECLnkJZTiCbldlp6TlpStiR
         OwKfrO4PnFm1oQmv1hXLUct+dDUnZKIV39Z2+7o4znCUVjDMjP4audX41wl8UfunjdbT
         7v0rCjNhc5rq2l9NMGeonSdBQda1vjUUkpg+98qxuGYd1gUpyma3OC4dCtEA8q9Yy0tc
         4ovw==
X-Forwarded-Encrypted: i=1; AL+hErEiul422x8L72Lq34rv4UDDz6JYzRFlWdNzkjnRdEV2vIuOKv74EpUCQUBrqhWSN1SPugvic0A8fvws1Zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM6iY5YmP5r8KJ9Xwn3rlpMs3xzOCiY2LyplQXo7fYS0Vq2Fgm
	9SAO/KkCBqHbm05eRBMKlPvEPssUA7gaSVBPaJTvXz2D1Ff084+D0sAE
X-Gm-Gg: AZFdTZdQ4xCiV2jStqtcUaDpbEyuxk2aNszINbDItNDo85G23pTjyOMRrETI2M+y9WX
	wq7pNSSZ5iQ1Of9DD2DQlxmZxv9IRYR4pWNRcI5U2VHtuOKBxfRXMCfrz4+AVQ0KYxQ+GuVX/z7
	Sf2VFaa6gRD3Q/t8ScFnGmFKmeLZWhfgnQ6WoFxYMI3BOVb2siIt/9k38JIxsx0nkyGDbdUQZDK
	iwUmNYZSaH9lYzr2/ApQshD9IavFAWWFaR0oZfIoS6p2+v2lw1R4UmItqvnJ9vPi7sxfy5W+xkj
	IVSd/xmf4c798ZgXxc9dKkZZS+aL5IzoK7df3a+IdGW4FXeCPfe/a401DnIc3AT4kOe96FuGYuU
	jE7hTobL0Vmzrt3N5UwKW8137FPlSkH0aYPJf1PDqPQfwX63a5MS4q5ahB1VNuhD5gCHkd4k8z9
	uUdxL3tTEFPCtR/Rv4p4IUhQTqfjntVrgqFVdQf5FDZUnAmKi4yYk6/qB5u1fthYpVpFMtegNyU
	G2b6lQcJ0vWCmBj3nIljcFTJmTfUqC89W1EZEL5OoUhl19Ki8nRC7w2XSktJCnvnNhVSgas5srU
	EHoixXQ5ZAQr4YbZsjzg5OotkVBQSKU7Dkki+LWCMexhizyGInlStNT0xLY=
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr894599466b.15.1798308481794;
        Sat, 26 Dec 2026 10:08:01 -0800 (PST)
Received: from shuleo ([2001:1b81:c54:5f00:bce2:67eb:73b0:9925])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm622245166b.9.2026.12.26.10.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:08:01 -0800 (PST)
From: Leonid Shutov <leonid.shutov.main@gmail.com>
To: Marco Ziliani <rylos78@gmail.com>
Cc: Leonid Shutov <leonid.shutov.main@gmail.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Sat, 26 Dec 2026 19:05:06 +0100
Message-ID: <20261226180506.28338-1-leonid.shutov.main@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226161653.1428017-1-rylos78@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com> <20261222121426.47554-1-leonid.shutov.main@gmail.com> <20261226161653.1428017-1-rylos78@gmail.com>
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

Hi Marco,

On Sat, 26 Dec 2026, Marco Ziliani wrote:
> From reading the code, I'd expect the same result without the series: in
> the binned modes the window isn't shifted, and the registers end up with
> the same values either way (0x3820 = 0x43 and 0x3821 = 0x1f with both
> flips). I haven't measured it, though. Could you run that one case
> without the series, when you have time? If it does stream there, it's a
> regression and I'll look into it before the next version.

Not a regression: the behaviour is the same with and without the series.

Same builds as before (v7.3.10 ov5693.c with the linux-surface camera
patches and the MIPI_CTRL00 write, with and without the series),
1296x972, each capture started from a suspended sensor, 0x3820/0x3821
read over I2C while streaming:

  flips          0x3820/0x3821   without the series  with the series
  none           0x01 0x19       89/90 with data     89/90 with data
  hflip + vflip  0x43 0x1f       0 buffers           0 buffers
  hflip          0x01 0x1f       0 buffers           0 buffers
  vflip          0x43 0x19       0 buffers           0 buffers

The register values were identical in both builds and match your
reading. Note that any flip fails at 1296x972 here, not only both: each
failing capture logs csi2-4 "Frame sync error" and dequeues nothing. I
ran the both-flips case twice per build, with the same result.

As before, the test script was written with help from an AI coding
assistant; I ran it and checked the results.

Regards,
Leonid
