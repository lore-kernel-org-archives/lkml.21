Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243957;
	b=LR+pgiJMWH18xrR9cEz5Iv84J0dYP9QdeeckB5kjhbZmSzCPAsxsJP3i4ErAY2u9puEU
	 FShd5FtaAdhUful2Zsgzxq+dB1NCaptdogG2C7z4X0d6AYSpToTkftH4YNVhWmSWGrae4
	 UVWZtmwPB0MeVh6PDc0O0tDS61VTjrCPfydfNhLLJDqTGCKWdJYj55xz00049w2RcP7dQ
	 WjFPTwxxaTfLlahbMSvvVsY8tArGxgJpRgZZYm9BeKyQu827n0ueESYrpBm6gW3MCVMIC
	 kedKWRCQxdTjOKz6aIN41aiUUfz9p0mx//4nW7fz5gkJIz4zV5Psv2KMmBpKRT+6BFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5juM8VpAzksRMy6muw3QO/UMHnjtICf5zcF5I2H4uQw=;
	b=hwcBKxY9UmOqKwBrHgvsbDN168kZ0rkYxOFbuUSFtzPPwC+0JjhSmez5EgVGF9YEhrrh
	 4uStJwWtxcp/kv/KfatuY9CJ9NZsE5lXK3XsJl7sOEKspgi+qw28NaD1O5935RlqzF9Qr
	 1nEiHzYtvHd7AcXlCGgyyHEQcN36c95gTMAtvIZZqZEshS9g0HL0GHccJeDyBJ5ioRBdj
	 1SMYAP8sHRTCpUDGMQ/EEXrk5fDAnxqeR78YICyIMaU1niA7ESYVoBNXF9bE+6vy7h1Ko
	 TfIN2Nr0lYyOAa/Pjs57Azb92mWvt9gSAArbrCNOaGDEsTr2BI+9+pLGVJEHRE1WduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOUw9r1e;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D0A606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D0A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOUw9r1e
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2419394f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243956; x=1797848756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5juM8VpAzksRMy6muw3QO/UMHnjtICf5zcF5I2H4uQw=;
        b=IOUw9r1eCnqmf7pJ1rTQ+Cfld/lhTyEOnyFQDOnUT3yZcYz918L8qhjTeyNzInj8Jl
         zoZpBHOWUT44hopVsnM99yzhDjTZnId50IsFoHDoqaXILj1fb3i4Df4jtTeqau/pjyce
         PkuNHZ0y5BqfLDIwhw57/cS6NlGa6o4GrxvnUXHM/q77carvm4JMr5TnZ9TP3G67qEpN
         d+b+Tw+5H9IOGmdVE+dhqybuU6chVXt5rkOpx8FipJ2V0hT3lUa4DIPJnqKdW+/RK/q5
         0ccIFDlMKU2GJLXdT4UbYtwQb5BxcivD0mLfukO8OiSDzXalkRZ/bT0LyHpkySDc458p
         S4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243956; x=1797848756;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5juM8VpAzksRMy6muw3QO/UMHnjtICf5zcF5I2H4uQw=;
        b=FcBsZfVu207IrqZDQ4taqBdsoBB3vBcpnM5M/nKZALI8GODdnO8Ue5QFR8qQKzr+qk
         uKgozz4iSUXJIJfEEPTu8UfHFHCFMdHG11iEix7kMJrfisw/bnYZa2Wm9IninibApBuy
         e4N5LaRWcmxKi3oYbIAVMjAGd32dcCOfEz8eyXaP7wNDqi8fMG0JF/sgdLlVzetwFdK/
         9mg4dFO6nrOhu511qyjjAwR97goFQZzY14XThM1ITMNKx+hz9cCvP5etkl5BrrInx3Bn
         nqlAn8COZRmxVIs/1LqUZx2U2E5N/PvHlMYhaAxOO2AstuW6Ldf/RWkB993RfbWV8fNX
         ZRvA==
X-Forwarded-Encrypted: i=1; AL+hErFQqo5lTsJmmS/v5YnU+ayzs1OZzkiVDuEyy46e5YoJ+sQSmp8ISHrVLAicQR/xLUYTEN9FkkBJp1xOa48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrzle0Mmq3Fe0qM3vZ/Iuo1gbtwkUhcHeAtl7IQci7hdR+Et+8
	OP91ODunGF3tdjbAN9V8ojORdgbMNgbVCTBohCCEwNjTiq3aagiMQT3o
X-Gm-Gg: AZFdTZdmq6ZzM6o9x/r1htzwXgUHlOxoA5NaOXcXnr6ZrbGc9bIRjTV/KS/X9YE5Mr8
	1Vnk56/Oixp1vYv0aobGmoWw9+rV/YYleDTuSl4+MmwxTtAnOPR7hn+IfHcKjdHlzIWwq25XAuL
	uqVIXHmNO1fmaxYm/Qym2BWjH/cvhHMJdxJC+OCVRsytbSnK/SrH+QmO7WkN4pHtFcf94Hj/oxa
	7Cyn6S+akhMWaaSDq5n0/kzKNn/2sb7LWL4fUCI8HC6aB7yUMqA4ieertGk9sZT61QaxdzPSFMV
	KBNGTKvb9X5ZjyUCn2GKWS5RjsPU0ya++NL+MuDtq963Jb53brj0pcvY/o23m+h9YEHr9OMN+9t
	hBm2Wr1uu+btwY84QxckfMIlU9+Fbb7FUiVyOACcDnITeylHMpIloDpp9JjVeI/xMNE3us7f7Lh
	Aao7Zsp4IuqKMf82hmwFOWGJYzBLd83R31TcVCfdl7HGg9nm8ZibZoSBe+gdLaPZJzTb5nMjcL+
	FuEZLMF9iLSYZmKnCFCBycFU9Zzn0Dk9s4TUx6frX0t3wS6pzJoR4jmWrcJ0760p7p+j3c3VJfC
	MdR+kn7IH1Zy4PC8lv9ymLINLBs9ckag3EV98NV7
X-Received: by 2002:a05:6000:40e1:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4e55a7d95cfmr9435019f8f.37.1797243955663;
        Mon, 14 Dec 2026 02:25:55 -0800 (PST)
Received: from foxbook (bez183.neoplus.adsl.tpnet.pl. [83.28.37.183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9583807f8f.2.2026.12.14.02.25.54
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 14 Dec 2026 02:25:55 -0800 (PST)
Date: Mon, 14 Dec 2026 11:26:04 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>, Alan Stern
 <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison
 several urbs at once
Message-ID: <20261214112604.77b1d52a.michal.pecio@gmail.com>
In-Reply-To: <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
	<20261211163351.63686-3-ms1qaz@gmail.com>
	<20261214105409.60cc0af2.michal.pecio@gmail.com>
	<CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 11:19:52 +0100, Mateusz Sikora wrote:
> On Mon, Dec 14, 2026 at 10:54:09AM +0100, Michal Pecio wrote:
> > These checks seem redundant; usb_hcd_unlink_urb() performs them.  
> 
> usb_hcd_unlink_urb() dereferences the urb without a NULL check, and
> entries may be NULL here. The dev and ep checks are copied from
> usb_kill_urb(); I can reduce it to a NULL check.

Sorry, scrap that. I was looking at usb_unlink_urb() which performs
these checks, but usb_hcd_unlink_urb() doesn't perform any of them.
