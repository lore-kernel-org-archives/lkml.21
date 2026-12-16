Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455809;
	b=Sye59O6eXsbwx250CDGnxZEmwMZwDX+2GTu+KdSu4gYSJzYcAyiI040JjsIktAZgf2TH
	 ONYBJK6VrzTH4343C/lobdDBkLNc9NR463CoAtZwy4wEQvPG+zVcQOwaBd7S9ArB5Hudv
	 M1N5rsliFxrnDDjTaJHpJ9R7Iu7eL+BI0Yek/557dV3G8iZKlu0T6mqHImBnv5Nj84xWT
	 CYTxXzCeqkQ/LxJWj+togae8w4VY69blD/Z6aH1K3f/F9HYbKGY9HzCqG18EAR9odcCwg
	 A6Bkhn1iS+0bQHMs5tLe8yZlkMgeT+2maqrrU7gqV7GC6dlf36skK9FR2oTSJNNF66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
	b=xIukdyvq7F6r6RV5mpM5KX+gsallpWHiOUD9O5yZs5ShihSikfTtME1Jw7JEe78HWWot
	 EaZH1kc/QZodXWlIpCenfswQCkMAIY6Gcgw77T5kcX+Qn0ojo0Erk2QczLYaiLGzPoucE
	 okAGx9+ytu2WRgd4w3OmBlnIZfXsWJq5zmPS1qmS23kSBE1F3OqGfkGyTLoGykJXkNhC8
	 jo7n7YBHPIERr1Hz0ids7nLJ2d6LnRK3utTTL0Q6iMcHg8H/OxjApcFhtZ4GFjjJTcYbo
	 Mh7YAH8bLUrF5mKjaaqEghGFGLEmGgkS9vT6MrBN+1RIb+h+lrw92E86+Sf9R5GVHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPLuH0EV;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF02A606A69E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF02A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPLuH0EV
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso19462a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455807; x=1798060607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
        b=ZPLuH0EVVW/1sJAhHQyySERLpu2wRAK4W3Bz2ND0HE3wWmaGq7Gnsf60s6ubqO5izU
         1sXvSMeqUNSEF64+9wgZG+C1vohde/PVOcyox/41nnTCsMruNVwRKf5o0nDwBp5UvNW9
         G+rOokRBQ2Gow+tpWhEGLtf047go8KlAqwoedCPwtnkFzmN+kIEgK/GKD2g7VKCC6K0Q
         pfxYfDg1JKo4dDy5iGMLlK+nmYedYaMIfLxgN3LP5sytwisSlQpXks0R4Og+SGDHhRCK
         wYMn0oxHSGvVHi8SE4gRdQA0LY8//mJCRea2Chjs/0wHkHuIVUktoWZTbs77wRHzyTFm
         hOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455807; x=1798060607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgMosoraTxrZ17ZqcyOwLmXXm/oZKVpD7ZCsHOKe2F0=;
        b=LNYDKNcncSm5w9vmBORy78MRC7VhCtYxJS5SsCAin5Du6jwEUu2feKzVqBV0X3TmmT
         ywWyLCHllCOblDMeyUL5Bkjzt7Ig0d+W3g1TAsW4Dt97b6I/SD+gKSfaPn+NRRUk0RDI
         biuoyOrw1+Pt4Ur8kA6Gq8iKQ/jtviyzE40i+GShRj08QuVbrBPDX083kCa/8WRd1cGl
         wSqR5WcXnoP/NmgM90E48TTDgrBhlmgbYaBm9+V1JnoeDGv3CD5uqPIg9oef/GdVr8Tk
         aeZhO28/ZwVqkCUeMyXeecvaIticeG8IeMxaxb1gP/j80t0G9381irjkctKfBBJzWo63
         fY9Q==
X-Forwarded-Encrypted: i=1; AL+hErGB7t+h3nxtCrVgBLIxLR/6QYMuKBlnuY5ZUIZQHlNfXYcpj9zyuDuvsuvBfCdARuX81TX1W+YyO9cK+v8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFovVlfWwVYYXgXdVa2U9WqWb23y2JGrLrdmbIb90aegf3ZR+sH
	TQnmOoBt03y4LLsj17BolA8djtnuBZJXyf7OZt3A3Bp/O7AvXIdxLmXJ
X-Gm-Gg: AZFdTZckIZuEsBNi3ajaUDfziENohehxquPwzG3qncDpjFx/Iewza8/tBcx57+urTVY
	8FP6jb5Bb2hmHPzPBAvyNz96nyR7noPgKi2wUZyNadmeOoSnRPOKQ7Omcw0SK8OJW/PGu8AaHvd
	G4UdtsXwH9MY8yC6+UYz1TIf62cCzXVU69gq3nYfoLIRs78hkTbSGQaPbDneWu+AO+mWDda/R5N
	ghjMI8GicGCxAVKSfVWq+xfPP5cg1pkEk10R5wfDXzZZpGEtwzXHLlmcRqXmqoI0MFc4ZOSFfIl
	Hy3puRGyFqscoj3+B+wcsT2SC72eg7HPoIt57RXzphJ8lRpbSKJEDuKGi+bddXju0pq/fPJdxbg
	QYEl7IalprLpZo1qAIs/4o7jQcyE1wF5gUbLlbGbxdJnXB5SBUgPcePtRzpDSKdDI5VnbUie5mu
	ElsS/ChbmamBICYJjZZ2lIvyyBUfWh8RgC2URcSkdE8lZJjHKvtfM4Tsl4mzjEA1shzbseEbgmd
	pA6lpzu/YyHVTARjU36uku1fuvnxPH2UZEq91uWQG8BtBEPAm2kzkcpZqi6AwwowyV4F2awT+29
	nGW27X5szMf/ikyiOqHu619Md5almzfPbL050rvxJFbOpd1g
X-Received: by 2002:a05:6402:42c2:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6c961ea0dc9mr2689720a12.21.1797455807166;
        Wed, 16 Dec 2026 13:16:47 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2113024a12.20.2026.12.16.13.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:46 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	arend.vanspriel@broadcom.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Wed, 16 Dec 2026 22:16:45 +0100
Message-ID: <20261216211645.225059-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-10-wafgo01@gmail.com> <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie,

On Tue, 15 Dec 2026 23:27:31 -0800, Jie Feng wrote:
> > +       if (fgc_pulse) {
> > +               udelay(1);
> Existing code uses udelay, but I think usleep is better to avoid busy waiting.

These are 1 us waits. Documentation/timers/delay_sleep_functions.rst
says to use udelay() for very short delays; usleep_range() goes through
an hrtimer and a context switch, which costs more than the 1 us itself.
The rest of bcma_core_enable() also uses udelay(1), so I would like to
keep it the same here.

Thanks,
Wadim
