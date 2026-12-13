Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166051;
	b=PX8NnZ6zF2w+VbiimhX2E27kDT2SJHQeuOqkjTXH5E2dmaVfFgI5ylAM/m4IwDmnruoD
	 nnhYOMLZsJlhHAFnuAEZgvrXQHP9y+nCxFE9YSbJfcGkXN90quhL/1T2xLJ6XZYYdeW4B
	 t1Xu2e3PjkONNOpv081mdTwsmMVPVev/B8rjMRdzinKq4gxEOru+p8YGuNKOyqG+vXLyc
	 SUTB9bojkuitXam2NwbJbjcWZgkkpWRziN8ExrWkqoEwURXKSO4aMBgkyd4eGaZAtz1ha
	 MD7kZ/KKYvZtNyr7b9hvkcTQ8rTby4f/2CN+YauHKxzT3s1knrMOYjO2ak0CGHSTQjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
	b=aXEcu4OsLCvMkkBPjVxkb+6MyryFTwBAzJLOcCQmDCnyKrIwEJsQzxAFUt9pWqBPqrfY
	 dHHNW36jK6W+IH5jyiDSgKd7dNFaHDeQg3MP3EZ9/mWfoR9SDdtcpsvM8jJntq7g2bIUO
	 JEQK8KO8zABaEyvjbkFqJmiSkXTQRm3iDw1qKHotxF6IAE3emBImN8FFpAafdh3r1T4Rt
	 znVsDYXF1ZpkCOCy/ZqTVJVYzgHnQrL/T/2W17nhlivNRwM2OYsyHD7WDHGu4wkHgtCJG
	 BmgfTBQDtw4GYFvIU1ZCBoVMooxjTap9yXjvgZ/C5hBBaXutHxfjhmD23xCOXqDVEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19E8606A684
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D19E8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso5091763c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166050; x=1797770850; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=JUI+TKCIWhZ8Oy8qGJKbtVowfUSqtn2/LTSyZIrMDEdZkEJ+RlOK5s/OGvSpNIIsRX
         6rh2IflpNJW6lZ35VFrzNGP3H4PKJdlaTCePBOWn0QacUO+8bCGGuT8ACaYDFq6ETUpP
         D1/cNY4mdsWBgZZNBOuH7Kbk60ejiWRmcduO0fljUJ1GaN+zGo72V7R9Godg2L8nt0Pp
         /1wniYJCGj1pUVtP6RkJEUYe46KLkaVq077ZgVEi5M3Zs4o5i57weDbhnEJU2I20jyPk
         x8ElwatTG+fGgmn2lcaiTNsmQZjSGD4v3EBZQJSDHDsw0Czid2shvRxQfqByUwVF0acz
         k5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166050; x=1797770850;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=xpZUNqq2WeeIcFkKc8RLNo8qCPP3EYkTkDB8pjg7D/528lOCKcYcJ6w9GLGle4N4uI
         IoJ0ErJguPBGmLNx4iA467LSyfT+Wd2chZow0sDPCcR2ZWfygh7DrXI4fGLXgBx9MaN3
         zz2mFfQXPz3LALOHLlk1IHcll7ZTb5H6iQlzZrTevsZTb7FvwF/k8xsh8nLQY3VR2vQt
         W09d8fGFtZtwuSC5B1+26HsHfRpF9ud03ywWyTE4FTRg6HfTSPr7QNG9KDsEsrhHn0Uw
         CbRaRjKPhgHy4EqrYR8VeqGYjyTiZLxOYM2el1jjnef2X0HtUr1R+ElUm5FEdX6TUcKu
         HNJg==
X-Forwarded-Encrypted: i=1; AL+hErGWAwz4FHeWuRDOLnGBlwRQci5hi6y1FF3xzZ/WmHm52UXGdpeetppOYx4NSGDV0xPAj1xwd0kBr8vAyAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9FZMg9PO3dD4Hb/PnocvFKvvAN/BUlWxQrY5F+VbOO6wVEsk0
	kwn/9asnnf6S1ypN/xBTzJhRwQt7E6tTNlpYffVeI3DWucUgedxstNw+
X-Gm-Gg: AZFdTZeLryyZharAH0TERbHxflHwyjMFVDh+aLEVBE5+dRsxD1oVzKuB/unQ/EZOD9u
	YExQw50BfmN0LZhrBWUw0L0Ue7J8E+gbhWtW7xrSqcqnjPkicg6N2krICLpaODhbV43v8AlUwcb
	oo80XOo2sLr+V+iPh18TQRlZAiBpkZV61uApNVVZNJgsqIlCHriFB5qzAYNcFFwn42nZkFS0q3R
	wAGXjS6lSQJ2nqFtrUIX8uIQnVgILj98gUPAql2mwo/Jr66dxdtWT6A8dap7X9V15eK96eTrrFk
	bqMAYxHhJbRGsMiqqM6//hyAHGjYUm2ba35skyiMMDfC/rQb0EeiKiWCMGy/Nd+xvTXCgxk1y3x
	b/ulgwW7dzjTW7x6iSFGrcSTjTaExrmX42whzkuv3i6vH8GGypePvpBQ5z95cEkGNC3YTbOT7vW
	2am475gGisbEuDlUOwLZYlwgm/CggUFxKuUWN1yQzRo7A4QbRC23MRwBjTUiVLnith7UxHmeFrE
	zYsNRFVtgxiXXq0jLwj0J7Uflnm7j0oQPR11ZIlmkkLfwzBq/2OA8qi7QUO1WhZROvbkPffpYz+
	6ChI/+Sx/zod76/joKVrv0MvtnT3nmJt8tsUEXVxRIx+Pu5eLxYKELUWrDPHdmwFAiINKVHP+OR
	xqAsSKj609cstskDPi/rb7ggvtEQIvucH6Z8=
X-Received: by 2002:a05:7022:92a:b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b621c1c62cmr5391060c88.41.1797166049894;
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates before acknowledging them
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.9488254643265236358@gmail.com>
In-Reply-To: <179708174100.96393.11764144456235713079.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-3-getfeus@gmail.com>
 <179708174100.96393.11764144456235713079.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

The fallback passes the zero-based index of the port whose connector
change triggered it. It should only consume an update for that port.
The USB event path passes GAOKUN_UCSI_ANY_PORT and takes the first
set bit. I agree that expected_port_idx would be clearer than expected.

> As I said before, I hardly remember the hardware behavior. Is there
> a way we can observe the usb event with null updt bit?

I checked the I2C traces from my November tests on the MateBook E Go.
In 20 sequences where the same IRQ thread read event 0x22 and then
immediately read the EC registers (0xd3), port_updt was 0x01 ten times
and 0x02 ten times. I haven't observed a zero mask in that path.

My commit message was too strong in saying that the EC needs a zero
ACK. I was preserving the driver's handling of a successful read with
an empty mask while avoiding the shift by a negative port ID. I have
no evidence that the firmware requires that ACK. In v5 we skip the
ACK on a read error or an empty fallback read.

Best regards,
Lee Youngjoon
