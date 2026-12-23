Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043672;
	b=oIYlX5zqivQ7SDyLpMweW7/NSghJkJw3ebvu94JyLcHKVKu74DubEWq0CzNFQzvRr9cl
	 PHVzPKZIbSOFhC8ug45tQRldUvMQH1UdeUE6YIiyyYA6oUIH2Bg9mxC3MDSx0EO4LEl5y
	 QDI/WtbDyjA2jJrt1ooq6DL1Nr0LLi4fkET1Eu3L+hGrYsXJEJQbjQFekxjayuPr97V3J
	 qHGMGzx7XkqaMo7mtBFs9g13DlnXiHlhPVWngEqkjbGhTptmcOMt0ylwoU3+ga9GzfhqD
	 6XtHJrWyNF7yG/vww2Cta99nWKl29Ew0RyX0t69PsqzphJeD/GwAe7P977Zg+Oi0fEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
	b=Kb54NLnoiTZEh1l+9dsC87COxHQPBwMi95ImQBFt/d8bsAM+qA9s3Ks08Co3am9+SOUs
	 jTExKod1Yf0pzj+PUM0itOseb8S/xaTg6ILHhU/wUcKxPtD4So6ZBSoTFpYUGv0GXUPRd
	 OCTzN63VJDJsz3kUaIAkMQyi7+oQbQMPd3ofmwolraIPJtcV2KkzT/RySCinwvAxUufIU
	 slhF865Q/b11IbmRZP3ECZv6lBmOnDJxPcexF8L0H+vVqzcj+ViTsZTqHt1DwxmpM4ABj
	 psmObPCe9q9GFn/QMCb1ZG3ECfSTzB2QiAKFsOq3h6DzsgN/62NXS5IUD5DST95s2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64781606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64781606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f22cb83019so1056810b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043672; x=1798648472; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=eRK17m+FjatPklM+tFEpwJ/2i4jarGo9/8j455GmG5h6HZxPqKFH7lGVHe98/GQj1R
         EsQ15RNqhLoDYx0xjAXoGfHoOZd0xdPauYeiAKJ+pi9KK0zdOuE3U8De9PYG9lC5PKWB
         DI28cDZlSJH7qyJ7oS114d07NH64V1FmD6rUodmveaBZctSrfxDE6qHVKrJsRqxKY1g0
         rmUwWCUQPWOzOIgDz63KZ7UI/aIQgFja4kjORpvG4cN6JE4WjJxEmKuw1mMa/0sWaRT4
         mq7bg/+67EFGDGE4i3zbxCuOHt/WMoynD/9wR5tAuChR3eGqWHP7mj1K82Fr8iYjgicr
         TYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043672; x=1798648472;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=vqsLvhkqnRTHv0+48WMB3twch0OEPr5sBnrAnHMXN3uvl9CHk0TGRlU6ac9/WOUi9W
         3SzwTzRj5v4wWINSiNvLyYIOMxuFgRCxjIm9kQKnhHyiiC+B5jxtO9pu9Scu9ZDaCit/
         lvuoAN3f+hx1QIWftsbHY9koFLrs388BHRcS1NSsX02Q+J3OEocYN3KTIlGKsRNUe3Vx
         UcC4fMUlBKQeqwPmS1BkoU/kJVAvsVb0ShmGt+OIEnMvq/Rzm2f2hQtnNra+17rm7ku7
         yWToH/i0IPSduSfIj5Ny9+WEtrCvx7oXqBora6hY/mkxL420C75b9MQ4W/SP+MA2ew3O
         FVNg==
X-Gm-Message-State: AB4q+uFkbBL6a3nDCUk8GnR5AhDUT1Z4T4SJeDcIzSd3TIDfKY3r9K7L
	EVB00oIcWrMsNuI61hR6O5BwfJs029MzGXmtvUXRmsoK6j7oeHET7Fz/
X-Gm-Gg: AZFdTZdTuyOZGx7rzfIY2I/Jf1snmPKp7OWEMKMW3723ja437BJ75I3HrIzmpXK/iWM
	7kwiZsVaVMdDo46O2F5HTXRJvziYsTLXcyzdhTHPg3JYPryFXC7dVb7Hv2qNbq/N2v4V8kJACcA
	3LabHGUhBW6V4/xujcy82FCDhIFgbRMgGTEYC/QyZ9iReCb2fknaNILxUiqfRCVvL1tQ869+6xn
	KkButNlajAKGi9Vdlb1RPfd/aa6blqXylYHPf7U2gQ99jMMUFx4JLJHb4+wGCe81YIGIdNSiTys
	57IbszrX6ba0FO85h5rFtmaRIk3sDiXlLDb/RJpq4hLmSfBsTg52XyDLKn8D7TTtkTyW9qvEmH/
	gR55DhJGAU9l9hct/MwBDb8w77jGvUZCfPGNJjPfqyabKzCatP/NDwBsssQHAmhMFFc/b1O9qQx
	OcJnT2fdj39wAPO6LPMGAbcakgUzFkwug8rMt8PDGmEHRgTkPzOHtHk20OsvYe+NcOJj8EHCKas
	gsDCoIyHeo+M5Tskg3iN4j5JibO0RBzmkcimC+gq4x4zV10lK2PWHX537jbSCbR3sUkVVIPQakv
	Q2Y2hawbWKGj+fQaE2aYc2ORuhZzaXDVmBHHcAEtLzjzgmzHQqABWIKi8i8GGCAyAz3P2Q2RSQU
	NjzcO
X-Received: by 2002:a17:90a:f01:b0:3bb:fd77:b9ff with SMTP id 98e67ed59e1d1-3bbfd77be96mr412477a91.56.1798043671669;
        Wed, 23 Dec 2026 08:34:31 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm24832572a91.2.2026.12.23.08.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:34:30 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
 stable@vger.kernel.org, Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?q?I=C2=B2C?= host controllers
Date: Wed, 23 Dec 2026 13:33:59 -0300
Message-ID: <179804363943.12974.15589846603640101168@gmail.com>
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled.

This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
7.3.8 plus this patch, without my local initramfs workaround.

Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
took about 118,000 interrupts in between and was not disabled. The
touchpad works normally.

Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
kept firing at about 18,600/s and was never disabled. Loading
i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
stopped and the touchpad worked.

Tested-by: Javier MV <javiermv@gmail.com>

Two side effects I noticed, in case they matter:

- When no driver ever claims the pad (blacklisted or not installed), the
  storm never ends. In boot 2 it took about 65% of one core. Before, the
  kernel disabled the line instead.
- The handler stays registered after the consumer driver has bound, and
  claims every interrupt on its line. Here it was registered on IRQs 27,
  29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
  of them would no longer be caught. Lines 29 and 43 saw no interrupts,
  even though pad 84 is also in Direct IRQ mode, to line 29.

Would it make sense to release the handler once the line has gone quiet,
or to limit it to the controllers that actually have a GpioInt() pad in
Direct IRQ mode on their line?

--
Javier MV
