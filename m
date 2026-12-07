Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640915;
	b=qs9rhpikQB9p6YsZe/z43UPbpPUGwjBCaxnCMqMUK8qC/LIXe9sjOH4V50ThrpUOZd4t
	 5EAXL6TPt+wDfvecAYxDmStq6aRNe7C3zduwO/o03kF2xSo4m/A4dtVcBvLs1mxmNWtlf
	 wEh3X+0Gy4fV8DuuLikZfKL0NOKQLl6IUD1x6+djn9m27xSxsF0GeKeBujqIPnNkQC5RN
	 bgvF2yQCAVMm8FSdtvPsg8jXjIzzoFsgXmppniXD/giAV/yRvRh4OLPfjs/nlAYRVlcRG
	 zHMHIUxJt3Y2D65ihFI2Cxri5taed8A3P9SnsIJBMzHQ4iCxrUhC+jXTyIbfV5/sznA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3RS+P287uKlEMk2hy7Gau6s+Ylv6wrMtUodfaz3Dn3M=;
	b=SzT/gH4ZKTazDK83czaVQIw1YC9J6/Y4S2t+HJol6YUXWYd9/TWymaycjxYW7fPAKH7l
	 F1t4j2/i76sPswaOngnRTvVosFhwNU49ikTPXKVdRJtQWYx+2UG1CFPuMeg2jwCqN4+BS
	 3s+BBC3orKLXHPUNOLPh/sulo5A/f0HfxhzODkC2/9kOe19bF7Z4ewAFxQraB2Fcsy97k
	 uSJatI8c6x6lArytK45eUNQwTMbfqft8tvrejMuq+n21Gu32VCuonU/mMPTgG3pb6Fb2v
	 JTB28P0MIPMKaueF77F/EcyalPN9kRGb2ITHcY9PR0q+IkXY6XRpzjCdqsj9ATYMtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3lalb6w;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B260606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B260606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3lalb6w
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1682995b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640914; x=1797245714; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3RS+P287uKlEMk2hy7Gau6s+Ylv6wrMtUodfaz3Dn3M=;
        b=Q3lalb6wE4UQXllhZdka1yhwrSEElxMV1WEbgXP1HNIUCrPCS8DsSWTMXL2sEbvIob
         ZFzL5e2oLssJ/3glrKPZ3p52jgD7Wuqn6m88ZV9GkViwBSNPM8JHg8/wdSHYwhk96dcz
         vvRm5AZCEFnK+MW/tDD8qA9dw4MFmSqNFBHAqaS0kf3G1zyAIdsi2hMS/ew9FwFYPJZv
         cYRaqqiz4IWJAwvrjQh3hEiBTcM00qO8vfrlm6O5LvrB4XD9fxDUkEWKjTK/MbxToyLH
         NedQm/mMu9PqOnFQrT8Z4pyPk587Mp4Kn+ERaDZJsph5hHTBdH3+zLfmav8Brw3JZrTw
         PaZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640914; x=1797245714;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3RS+P287uKlEMk2hy7Gau6s+Ylv6wrMtUodfaz3Dn3M=;
        b=Y1apLxe8fF2AWtB/Qz2yMq0MRKSIxg10SJpVirMKbmjVcs+FVxtM4+XUhp2lBd9fg6
         4Z7LBPulN1djV8jDwv/wrs7SQ+5Ln3aUTDm6g2Jr9Bc2I5LJTOmbeQzewXnTfQLa8xQ7
         Ns0nz81Vidwbjn1IZbbk/z+PFXLa0V4UZY1kMO+XoOj/1L2mP8KFJMfNOVXF8wYguGAz
         Fx9ScLh2LIHLmehmHMzB7msuq0jPAms+g/9oRchckLw2cmVhrIFHiza1oTpQW2MT7LbD
         w8zh5sAfanLOraNiu+hqred/b2/Ln8NPHiuFzyVFePDGqqwuCUijT2JYV0BNE+5/Po9I
         sQQg==
X-Forwarded-Encrypted: i=1; AL+hErHPFb8vrt2uo0G8Ormt3GbTH+M/GVT6LxMU4oEPDkMTbBRGkVpBXfXSjEdNYAmt5DuJ/UjB5U+u5BMtQLk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pNK8NSz5F1F+9ANviaLBIKTvNqYlY331f9PFaOIAbJ2cqhhMp
	K+blAvfYwgCNV76pWdDdjtAYz60gkb5n4V6KqlmvrqRZEMkkdOeRftRJvp66HxIe9dhGXg==
X-Gm-Gg: AZFdTZfyzI7SB2Mp9MAUf5+Tf55L3qOSQoyVmVgkyQuxtsweljYdjdnOj7akcf6Ng7y
	YaFfYXzQ2iYPLzudtRWb7XawxKx20dWNSXIFuqUJ7LrIBJh4X42GNmkDdnXkK3/BuwvrGYWhMnu
	PehW7AXHqNjDpXS6Ke0K7IJHPtxFDGE9k2czpId17VnyIBUCiDX52hc0DTG2a8eJS517dhB1JIc
	6s/0KoCE/5bbnt5dL943DOlohxwh+gq8avxt/7uAqGUP87JhthPdCg9avQhWoJ9RQmx+3JMRH5/
	i+OLOpU/zNMx+BZJaXwMKwVxsGZpajeEG8flFFN57CI4WL2QQ1S89zqmMFtEVyRQqCBYYqziOym
	C4zdJd7YheiGyG0/YBlUyNwfi35j35ZvVPAEQNSrkDg/hYwX2VzCVGdjf5B5r8bOMa33b5TQSvc
	YPWy9HWAyyuEQDdj4yMWnr/J0//V7ZTTMOkGIM1U/3J1gAdElj6iRSsKbjFaa67L1EoUXe0yl6i
	Ri8zPKMwq2TaiofGirlzQFt4gbUbpBUKxAMnXj/KyCuXedKQQ8vAp27fy2/67x6cIqT+fVFnmho
	7+MRKRLxFWDmZ5UEM8t+1MC+jsyo56vZk5pjuQmeFBg0SBwGsYCup4/vEVy1lNZINDwD4SZxC+n
	W5ANomkbN+aF4D5wPP8Z/EmdU
X-Received: by 2002:a05:6a00:1f13:b0:8e0:7478:9a49 with SMTP id d2e1a72fcca58-8e074789eb9mr3167366b3a.13.1796640914042;
        Mon, 07 Dec 2026 02:55:14 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0f87fa18csm2122526b3a.37.2026.12.07.02.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:55:13 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Markus Elfring <Markus.Elfring@web.de>,
 Nas Chung <nas.chung@chipsnmedia.com>,
 Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Date: Mon, 07 Dec 2026 18:55:08 +0800
Message-ID: <179664090842.2827242.4898707451731770953@gmail.com>
In-Reply-To: <d3915228-c9b5-4fc5-9a8f-0424c90b1020@web.de>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com>
 <d3915228-c9b5-4fc5-9a8f-0424c90b1020@web.de>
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

Hi Markus,

Thanks for the suggestion.

The spinlock only protects a single list_add_tail() call, with no branches
or early exits. I prefer to keep the explicit lock/unlock pair for
consistency with the surrounding Wave5 code and to minimize the change.

If the maintainers prefer scoped_guard(), I can adjust it.

Thanks,
Yaohan

