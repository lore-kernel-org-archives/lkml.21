Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028040;
	b=NQ2QCmcVjBB2A6qbwPRBEFqp6A9o63NYCYsrEcgTP63XtQaPhjqPHDLROJGcA7G3F+Y+
	 /uWheE2BdDy/0hzvesuM5uws1kQvVtBT0A3CdSEq/qVjNbsIfugqFzA6KmiRkGg0fZBHA
	 c+TFef2hWp+m1yA/rIlWgPnvbkBu4cifN8SEGimwS2ZmCMSOj0AEzG3RUwmN+k8J7m3+H
	 yU5FTF1n5RTiZs7K6Fp1FXc5/HUg9pLUVlabmwjKA+GKArwqoxej0PTYBQxMay9DRExOS
	 KAGMKcMLjOOeO4robA6VQed3aozvnS75WjVNtpg7J5vLvus8zOzWPT4RVxBQiNvgOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
	b=YunTy75/XrRPI/hepTjo/c1qOBQqE57QzJkjnc+EgcG6XXLfaOnd70IvLsz8M0+qxVJU
	 mCrntHkOBiKEGng/FnP7o22wLbS49K3nYAdG2zClThjs4KhKkNJNbPIR7tsELrPyolYnu
	 /D1R2arsAYcj5YMOv5eFGzJgfiAPjnXczgX3svIrx9qd/LGS7+ilXPJhfdAJv8OZnHqHy
	 A26MRakE5e0PLmMkCIUYhp/OSmZa1Zx3zb/4TX7WVpZPtW3vOAld+WdsRvbjOYA/9bXdL
	 uWpxtsdqFlGTJv3kbkvcCx2u0BfkYRgUsiN9zkCx6wmzMHVVczejjlUOOltlxcI7Avw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AsbMpmKz;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBB2606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBB2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AsbMpmKz
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4ea3c5afaso10553727b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797028039; x=1797632839; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
        b=AsbMpmKzqIx3vO640sNGUweVDj8uqnWALwjrAbXw0MjcJsTL4Tp0TetGrQqx7IUbwR
         VhgVjJa2l2QxceZv/zEKcZ2XyGiNG2+zmMDBpGmuEfj6KloLd4iBDIMiRxanR6OJALaq
         iM/FXbOsskQC+nsi9DCo78m6VDmMgnlYCeo9v8qBhDCLdITqqJO2TsKwOA+2HxS4npAZ
         g1AWRgvhq8r+/oACJya/wtoQeXXCWMlrDZLqVk0GwMgCTzhYYyZPMvLWkUj2GjkelDE7
         2uEY7qMLIierSElOQkJ/51L1Rw2cAxe7xzH3WI4gaX5+TOuQ2Gw/YRMVAAhVANauGH05
         MzMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028039; x=1797632839;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
        b=kF/YPkDL1dqEgJ59QcwXdVO5Ut2BxkB53P9nebK+8F4Bjskf6Tf3tEPaFb7RHL62Hv
         gXqZZLocNpo0ObHEvuyEfm7hxGvyDwkriqHK0gH4GFWqSuHzmQZeJYEQx9KOhrcm9LLR
         jIlaqo5GbAv31B7cNrCMeeaYyjvf27QjsoDGAwOxyruFJeAt9HxUeLNJgfcHMfjj85q0
         WOkW6W8FeF/3LIKY1L3qaPxsuTAD7cAWOGQmWNG4MUQ6PEpBrBp6HrXuFC7OWw7zjWWO
         JGeSlPUrYa4ROi00dI3LrVVBsEwCVuiThYPgQ09bun9nG9K8PggRPuvzQHUadvP40XFb
         JhIg==
X-Forwarded-Encrypted: i=1; AL+hErHkTZq9Aqx/MexUuB2jJsPzrgIzvUROJT3DBeN94QraDWbGsBy7fzgs8azwx4znyzduytOSpMQTPVtRxno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtpLCyOsSV9SCf44jPkaYsqb1QlXU9wNyzEi66bNM9X5TtbuCA
	A1CwvOVtx3jTsHyk5FD9MoCxXDl3JHTKjF4nqJpA7g9dq4RQMnjsKiMPuD9i7PRhYd0=
X-Gm-Gg: AZFdTZd4JhT2rybCIm7P5NZFhr2vnUbddaLOGvm5TZlug7qqW+qmIWGwJQ2iatSh164
	Ncg3his8M+1ufX2BbbLMq5OPUbVCWg1CquflAttzPMWgYXfl9EQKA0jOvQaCb/jM6WXzfI3luLf
	06e4ZCpG+5e9NS2Kj/JjoN+mgb5MNqnQgvQ8npEOJvYv/GpfAbLgENFjWau0zB6xOwSIQuRDujB
	u3ECFXhznDYsUXVqfSrxUocGZPXJlTkRZzovJndyZMb+l4rvCgpmC6tUj26L2rGSWRjRYIdZkg8
	j2yNb4VyoboJoOnW+4mDV4COX/M+V1I9A929P32ZOGTpvTZeyJYhdnk5PXSGbV8WO+6W5DD/CNv
	3FehGxXKhFO+ANmGYdmYAW51pbTCkQ+GjcrjdSoHZn3ssz6ypjCAYVB3s5BHCuuhZ6kpZPtFD+v
	yCR4kCelDNe4q9EpM8GaOp1M9SV5z2HQuqrYnrOdLTBLa+stkOuetTA78Z8g0LrNiNwcPa3FAqj
	0vJm7cS5BBP+KB9xSGAGpwgFXLwP5+CdlqQD6HdbLetXFbv+sIiMUkE90ws0fRlKnqUkvQlQI2d
	5O/kJGDDzzQZnJUppmNnNq+lSFo3dzc9uY5YkiZEdUj/8qrTTeeYRPrCMzyfwQyayINFNWX1L2L
	vBUO5W96rmcufkizsK7n3lSmuUuUwjuJHsJ/xTqhIcY55fE+h/yuwGrhNKN5lR4pU5k4nxdsc+X
	0fLvJFnix8pDu43b16
X-Received: by 2002:a05:690c:368c:b0:8ab:41a5:63c with SMTP id 00721157ae682-8b75eb73e13mr16468517b3.108.1797028038976;
        Fri, 11 Dec 2026 14:27:18 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:1d2d:7088:668:af4e? ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebce54csm16269957b3.28.2026.12.11.14.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:27:18 -0800 (PST)
Message-ID: <c8de37533031916402df59833a93cd772d38a0d1.camel@dubeyko.com>
Subject: Re: [PATCH v6 02/11] iomap: add iomap_dio_fallback_buffered_write()
 helper
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Christoph Hellwig <hch@lst.de>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	vdubeyko@coreweave.com, brauner@kernel.org, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>
Date: Fri, 11 Dec 2026 14:27:17 -0800
In-Reply-To: <20261211081926.GB28433@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com>
	 <20261211010633.502503-3-slava@dubeyko.com> <20261211081926.GB28433@lst.de>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 09:19 +0100, Christoph Hellwig wrote:
> Looks sane, although converting an existing open coded copy or two
> would strongly increase the appeal.
>=20
> Can you try to split out the iomap patches and send them as a series
> against the iomap tree that convert the existing users?=C2=A0 That way
> we can get them going, and you can either pull in the iomap tree in
> hfsplus, or if there are more issues have it ready in the next
> merge window.

Yeah, you read my mind. :) It was exactly what I was thinking about
during v6 preparation. Let me split it on iomap related and HFS/HFS+
related patch series. Are you OK if I prepare HFS/HFS+ series without
iomap helpers and then modify the HFS/HFS+ code in iomap series?

Thanks,
Slava.
