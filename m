Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316968;
	b=3Pej85A8HWGmKPqW9lSYuAwSlHzPJaL+1omLWsTGzjNrnXQfrziMBeRRA9rOUywBTQ4s
	 xAuMhUPqZkfi4/xSgW72xHGgOzVTCItlh+Moo+/MqZeHT9M/0ON0ILmHm7qNkAbJ3+nz9
	 J4SdzFqSL5n54CwD5WS05LUaCKSTkIicOYreQrXAjlSQRj3eJSxD8uCYAP9ftbsZZOqkz
	 HRK83T/duiEvxDVtznOmS7p/xojeCdfB7P9AlGzsrH+QVEXvYC6GjfRio2dn7DS8Yx+DY
	 AlmgocWJexRNjejIiDCAmkeJpVemQw0scawWto7+ErNeruL4MU7YriJAH2u9XJHCDyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=2HNJk6SLFhfoLvAKAag991cJ47p0kU6ftjZrQPfuHpw=;
	b=WUwnNmZCkMbVSEFHayrOvdK22wB8XJU0fpeR9sOWYoLtaCXWnTYS8SfKDQYo/y89BTTs
	 E83ijmoid5ihcmC6qKV4CMd2V0TW2zm/D/cF8nVQAhbYNbYdRA8ZjN8E0wQZxAuyXX45Y
	 sdtqdc07VKCuyuRa9k4ndIuBVAweA2ZR27C+YpVEpjSH/OfVlL8T1fWk7RzmT/XAmh1Vz
	 ineaWTXsw07qb7UaCSFdE6FdQBVFwQJLdfTXKO8c9HXVcU5ZBCBEMnSIRKdALlkCTu0h+
	 utQZVLml5EIOan2lfhutLbiYs00iQUtu8ckPpVaxxVS+pv1N0U6ZgRR01FPHkopfDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rRsUrULE;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CB8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rRsUrULE
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56bf0629c1so735821066b.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316966; x=1798921766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HNJk6SLFhfoLvAKAag991cJ47p0kU6ftjZrQPfuHpw=;
        b=rRsUrULEmKOFFEUErG81ThP4I2/T9OwU46aKui1BsBxFs6kcdOUyR8zhdDggR8Fega
         2BA8+yof0nlIh5SAKEPlYkGXioftLaLC5GiEyEV/GzW9Q0uV2So8uZLLtL0baYbp6DBq
         8Hf9PvEXm14pjMwfCBmHWE8YfNV3nO/TWXksh2uOANrBuzJjX6CKLY8xRqno84tTGxkq
         tl+gE46s31j0nOoySXePdMCB7xwL2N+3e2cho1FzI4QDaX/WmLbhao/HdAT6j1N/0Fh+
         3i483cjhaXamI+7fOAoRTZOcyIlLImOwY5SBeNNFH5aZaagrvpX3u9MoDy5xpp4Vz4qz
         80pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316966; x=1798921766;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2HNJk6SLFhfoLvAKAag991cJ47p0kU6ftjZrQPfuHpw=;
        b=uC1vnSAdId1yFwZCEBQIdNr2lZ+0t+2LX/5obWldV9w5BV1WFEMtkkmdFbxcFHP94E
         1AdNcvx6qO414XBD6KkUp++1Cei8fMRpXmPge9uW79Nfp8LCXn0UTMeiUaBrJm+8wcGS
         Vnm+aQgatmy7fh0YwaecLDu0Q+EbZ0WDTH9COSEl0VOUvBHYwnSoZrANsEd0sueWzZVC
         NaSomiDSmNMF16n6Oc1AELU4t7ayyVNbDrT8qsxX7yKFECy1IfEC/bOzmAsnuOSuugTJ
         wzyPJKh9EdXoMwQBXhfZUP+Q9dMVoU1BmepKlXs9Gw+vZxg/obge6UjhZtnDky2K1agO
         mPCg==
X-Forwarded-Encrypted: i=1; AL+hErHAlitcHmp5CEI9PKuh+XGG/tAg7gWAa0lWvky7Ge+RaX5aaUqt6mWnRr1fnwkqck4RwXWWWcBf+loluxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHicfbkwqTL+1Fa6vngnn1rKc+i264pflRw3gxr5670EK5TaRAb
	orZMSGYmfrqV/wo6GkrlcQbgAeDWwrgpw0F5SatwRCMGXIPxsAODZ2RJX5sOKrWd5Q==
X-Gm-Gg: AZFdTZdFcKtlie3war+0hyIw1UtJUBn3O5c6+lOZwWMkvdfca0+mDIDpvOabiiByuO5
	D4Al26uRZlrHA7IFp3RnZUvclKlTsAIwvCKjYetYNVDTuZgjBZYc58/3H83E8HvCnhqA5oZAvTl
	/mwpMQHZBvmVuQdShwb8UP4nRHcJ/OlU1d6Gb8Sl08TeUzXrY4I/GORV4xcNQ0qEYFubhklR7rN
	Nn8Ne7HypufyUXKCrh8AAqU94shC0wkagJ0Sq3MgAGBTVjkW5OtEP+Ex6FhlaVuwtccrwauyxMF
	SENziCbICTEEUG0GZg0Hkx9aIfwkJfjbiHhwKnU+gV2XoQT4gF/3X6oV6KchBCiE+0D8QumyUld
	5l/bUS9oY1MG1HYtZAKSyaGekPqUVh7W6tle+xXZ4klodNZng1y8Mue/Z8vF1CoqLI5blNJgmBY
	ili2V+kOazEUo6nlSm5v66WHMwNp/AhqXUK/BxOSHsR+htO8yPX2yGLAtnyx2KsMKAggOQ86rJP
	yVqAMum5ulK0iUwKg0rtb/G5vACgtJRBQyV/oYrvM8+DhWfwNyv7ceRTEjUHiaZHz/6y4ErFyU+
	tywYpedR62UIoTJ3q7EmT5dppy6tWpUF+vlhEVYT8zh9jztPZTzbL6wkvzUJY5AdV00W4C7zWOJ
	lMEDXxkTSxxgoUmWyBY11nHL7H8o9PbLkjuuM6GOq6iFqvk2qnily+oce7SaxzHkrjSXm92d71T
	r3sbAJSX3DuEuboCB9mdBKAURj7c8nyYYAt0V6JAvPWuv/5aS0+pho3a1Q+GwjlquxW6E0xeErh
	jCem4xG5cFJc3umza+xZnK5w6H73U0LiT3IYNe6NCLEt0AW62pu8UHgKhlfPUnO53T9cgxIdsmc
	VAEIO78b/KURlBiestEQ1+VOcItbAocOUtwwYTNblp9IMkXiyv1MdopDw5tTV8Xio/fmu7pobMM
	=
X-Received: by 2002:a17:907:5189:b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c59ea5d5942mr960291866b.1.1798316966318;
        Sat, 26 Dec 2026 12:29:26 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm460828266b.70.2026.12.26.12.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:29:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 0/2] wifi: cfg80211: fix the per-TID rate and a background CAC race
In-Reply-To: <cover.1798014513.git.julius@bairaktaris.de>
References: <cover.1798014513.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:29:25 +0100
Message-ID: <20261224-05-1252095-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 09:30:31 +0100, Julius Bairaktaris wrote:
> A fixed rate for one TID never reached a driver, because nl80211 refuses [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
