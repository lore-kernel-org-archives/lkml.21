Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709558;
	b=iFAN4Mggj3+xVHRClI18HEjROQnS62CpD/NqrvYC6bA2VpLksQLhAArBSsBaX3ZAtuSP
	 OieILneg2q8lE1AlVuauyljVKDwPm0pOAgW4HE5T25h+RH84Eott6LRO/VAfCaYFRPOtr
	 xFjzE1BhpWKfPeZx8qXR0icaVlVZQKhw4pboTUULn4sqwIHLEcZ+/iBJ4ugHWt1JcDHWI
	 9oxeMbQ/a3R5WLFkLSh6jtfeU6e08zU1DHYrd3qKSaN3BPOuuqf2/xdx+dTajrhJPKTUZ
	 mFzb1Kfhd4C658PXbNSWZ5kx9MarR2vwWVWzjgmpDod51FOZDfLTJ/pPC4kT2UR2j2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
	b=bnJYJRh6fHg7+TrXA1fBumoB1B4rOXImxFGfY8x9Decb74p9TAIPdG0K5LEYiUxbwQ1j
	 YGnc7TPufPszPq11bDI3g44m17bzY9AYa+eXPIUJWacKLs5+V5ifqy276EzaokiiUj2XX
	 Mg0kuq4QQD65sZ37nUWE1u3SM37Jz6A8/SgeqbNzqlyaUDVrZiWXpqnWqUDLlY8B63yQf
	 t6vbi/W60Aw3gyNwWSZUJXodteukdLK7UN0bYcdLZzgoqha1uSdMvq2OKsu+wr0uMC3li
	 J3UDu0Sl7tJ//ejLMxRFQZiQpWwDV5/vqmYpxjhb+7HoIgN4VG9jg6DDd0qMlqHo6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wk1HnCn;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F346606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F346606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wk1HnCn
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so3640572a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709556; x=1799314356; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
        b=0wk1HnCnEZJb0IQ1X5RhKQI1EvsJOD4GcV4KBWLe+iex1q9ZCwXKYfx32T1JQ52zEG
         JmfxUtsxQmAyCa7aaZN/EuBtGULUSGPoqhxzIgrqRryU7fwVEr31haGP1CUZ3bCCqbzP
         tp469es/+IjegubgJk19QLnS4qf0rmgEaGCKSIlUAz49Ap90rSKekfhm2+Nc4PIMbmop
         xkW32GX7ca6Rv6bPXo3FJRGLqYrjDuEHhkIwYmePtsd+GylkbMlnvoJhIcPrRXG9RTGw
         McOomafBRfVnu9dFUOzNHRUe4weWFZKVvRxgitaEUlJMQ4yiL16NNW25CJVsBhj6pCM/
         OyUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709556; x=1799314356;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
        b=uomkE8VEw47sl20XWr8KyUwgkjDPZJEVlu2CuBfGsTMjhYkwjsYAeCP1Uun7ZHm9lT
         9+W5sBcS9ZT5doGoNm+Bsfwi6OSfSvadaRDSgoUYjf8TkBM5l63HFsbstdEI8dsj8LfU
         P9VnXRD/ZAg7hqLoFPSUfycavxeCyn3UR7+IYdlAJNBvp5iAqb2AuQMQ+bqSEYSkvBnG
         64jQGdLfW+bRhi+WrcgIYC3p8dCC4jMly1l8lO94bWO/jAkOqJct44W/YvQU5mvO457E
         2JK54yZ01iIxHVbtscyMefu1ihomFQeOxiT/elGhDgTFXfAKMyWpOU5NODOs6T9t0wbK
         L5eg==
X-Forwarded-Encrypted: i=1; AL+hErFh3QKbMg27iTjowuzctUV/Kic6de8vpq1lx9xkOWimM9/EVgx/gnGEpB2DgOG0WwgEBcSfGA3p30t4PvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3CmO4rFJDEjgFMAWUimUc9jIyONjuFnE8RTulzt5XVYqXbnYh
	B/v68P/KEvEt1NHFGtLTamwTjEF4X5rMsM7sbaFGNqU3ZsvxMMAIsQsE
X-Gm-Gg: AZFdTZeyuBqG1NPH7knaHcf4ekJRV/JCiZtfzK+Daso5y4Eo47LyHohFljYfzSUFCf9
	BK9ypZRvX1MdbiOyMZA1AXK8fdUhyvIv2ECBvQINAeNz6E8WG9VmyT31aGPF/3Y1+X57Po6rv1j
	eXfGcYHe2OXG0x/f7fxrDq/y9FG0Uqb+y0CRIVcyw9gx4GCI6jbsnNd1tKNetks1ofu6lXDrqZP
	K75A4iW6LdRrKLPCccvv+TTULgfHVPLyHAO//DL9ijJYpKniTmat+X4G8YJ4Av1XTEdaU1xoDNl
	yBgVORVm7y7k60gMhyCdcUNCZTYMaUkqdeA4n5ODNMm24fWu9SvrVVZY+Za93jUmceQUEqUE3qF
	cvpV7slUezGFOHY7l/O/bxLkqg/l4jpLr8UVLP/tPX6feN8Xz2CUmtUlSrJdlfgnEn19ZZC6JMU
	WKxgrkDf1BjNrka1VYCAzCmCRND6nSlJE2usy9+bSaDfSmL451KyCfn+WJLmrK06Xuc52r7KeuZ
	YmfH1xO68jpg8kwoo/mEFIPM4X/HK3wn4C816EbyvnIPuhP8EdvABR48ogHaZDTbkQMuqQnP8i4
	aqbsawBWYOyiIHvtY64w8oyjSRtAPKQ6fQlkssKexcGY6qlp5DFiLrIu3CoLJkP0a7M2YrU=
X-Received: by 2002:a05:6402:c710:20b0:6d6:ff4a:4c86 with SMTP id 4fb4d7f45d1cf-6d6ff4a501cmr6452525a12.3.1798709556135;
        Thu, 31 Dec 2026 01:32:36 -0800 (PST)
Received: from desktop-e5kmkj3.localnet ([64.226.75.86])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a5f1sm9749869a12.1.2026.12.31.01.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:32:34 -0800 (PST)
From: Mikalai Kaliaha <nikolaikolyago@gmail.com>
To: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Conn O'Griofa <connogriofa@gmail.com>, Jeff Johnson <jjohnson@kernel.org>,
 linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>,
 Tawheed Makhdoomi <_@tawheed.cc>
Subject:
 Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
Date: Thu, 31 Dec 2026 12:32:32 +0300
Message-ID: <L5ANHUJkShiidG9TQSFMoQ@gmail.com>
In-Reply-To:
 <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
References:
 <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
 <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Thursday, December 10, 2026 you wrote:
> With that, the file with
> the bit has run on 01387, c10-00459 and HL.3.2.0.c8.

Hi Shunsuke,

One more result for the shared WCN3990/hw1.0/firmware-5.bin on a
Xiaomi Pad 5 (nabu, Snapdragon 860, ath10k_snoc). This is a different
WLAN.HL build from the ones in your December 10 report.

Fedora 45, kernel 7.4.0-krjy
qmi fw_version 0x320f048c fw_build_timestamp 2021-07-30 10:14
fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL.3.2.0-01164-QCAHLSWMTPLZ-1.424057.3

With the stock file (crc32 b3d4b790), iw showed MFP enabled and an
RX rate of 780 Mbit/s on 5 GHz, VHT80, two streams. The AP reported
6 Mbit/s for the station. A speed test gave about 30 Mbit/s.

I changed only bit 12 of the features IE in a copy of the stock
60-byte metadata file and loaded that override after a reboot.
The resulting file matches yours (md5 7218bcced78fedb354472ea6c6510539).
The driver now reports:

  features wowlan,mfp,mgmt-tx-by-reference,non-bmi crc32 eda01cc5

The AP now reports 780 Mbit/s and a speed test to a local server
reached 560 Mbit/s. These are observations from one tablet, without
a controlled same-server benchmark or repeated reconnect tests.
The radio firmware and board data were unchanged.

Codex assisted with the metadata change and drafting this report.
I ran the tests on the tablet.



