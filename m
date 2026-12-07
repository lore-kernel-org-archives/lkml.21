Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623128;
	b=lYl6XiuMk9JuDitn+2/h4YgmNistWXLAmvSLklZvtGGLhQdVBlpWuUs+VlfU/9av5gW1
	 a+cDveNNaS8EKDY+Mcav3d5POE/THkO+Yo/YjFC63t1U3OFM2q9jXqDxIFkHRHXoG5xF6
	 afziFD3UJpO1RBaqb1F51gGnwolJTYQpDz8XFpOH5mzPgvz/UqJzJcXtxqVlj6YIvi3wz
	 NPj7JaI2V1hHKGJTkG6ve0dJWZiUB3dlnRKJT10PtXEcFsFqO7bckmBpMyWkc5aGOECl+
	 bo1auVZJxsV2nBfpTyitjF5/Bb5kgsgIeionEnq3j4+DwCdHKfohpWQHktSB8Y+xMRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
	b=C80vEXJ77xqkJe8SwnQctVHij5p7g7TjBn0eC82f5odCeNzVUvs9CiOTX2sUUt/upGzD
	 k5f5oEvy8S00bavvXTgdrwhiL4FPjsNQPhTixXZ2JNlcUO9hpgYoVLlsikGqIEvAeMC23
	 my3hnHDpX5Ql1RmYN8MeUbXCgAD/OgIXNP0MB2DW47Z1lE3E0Ps11KJuRWxbbfzd+KP3S
	 2HGPUyjd7NbvtS5/ZEdlgs0t5tXZpgyvU+q13j3rT6CusYeuv+JeNknvYHoWwQXR7uyAj
	 eCxtDodx30n0VofSgai906xgtYnz20p59KC4hRKIptKjsYFsG8qTCOtPExyVWdD7ENQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lB/Il5Xq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FBE606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB/Il5Xq
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554de631e7so132391666b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:58:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623127; cv=none;
        d=google.com; s=arc-20260327;
        b=fdRMapub3JdJDjoLB5rUhgJmMvugdVB3Ev8orb5sJ0Qy+n8J4SZadIVOap4z+bXb+l
         JdZDrmsKw8VUTSAdeTQAjtLrdTqtwSEImHCpYMW+BFfcIn3+Tw/DR8Mt23kcyTxOUDCQ
         nNDDOBzs/nQOgdBS1ALL1DIa4gKhGJFS+Z9s87q5iH0IDjO14z4AdpVz58yNId4qdw6T
         MdgtDioymSKMZaN3aeR879w2rL9WiBR06Im89G35KSYyO7eSFBgXq6AliqmR7lf5FmZp
         vKDR3Sot0/lfX/BrP6o5WUcifGowyEgRZPnYRerlmZq0hIUyKUAqWKFIu0Xe65tXu4ni
         yzyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        fh=BIaKUo8OsfsTG9xu7rKXNJaBfP+Tydn3hQggi0pVOgU=;
        b=moFIxMcCg4IHV9ldDxRKUucAJnl6kNPd+WlLR8b3WQJr11+UI92W5w5Rs3jwQXfcOC
         t05lr2byEIKsn1DScUwDcIOZjM4ouf/s3UMM79+I5Xp6p/wO4Fjh81pJVZlfAF6c748W
         mquJKfXkwVsrNHc69d9FAlOHUAOXNhWVhFWXCzZgVQhPM84a9rI6eQg3eLmIZlhlPyk2
         P88CAIYswJaorrkwXFFqqE7cP9iP8H6Nv/baCCRq6Qm4X3DnxEpXqeNpaCieSEfDomCC
         WJ6EkLZ5Gd3juRPhwF8G2PMNT9wCRUwOlLIxGeedtw6wfI4c6MecH0K8vE+UzuvHyqLO
         ciDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623127; x=1797227927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        b=lB/Il5XqvG6aXEivl9zctZnktrHll5SrORMvLcK0ylh07/fDoGitp4MR93R25ykiTS
         pg8W53czMK9/LjX/ZTJf+0rIE5vRzyJtHVDmlS89iiag/E7U8uAk0D25yhzXxB2J3jzD
         rIipO85EYSzxsx2xS4Kypgy8OgDzy8FHG5gsQ0RnHrG3CE7I9u53EveuQ5H4Y0E2CgVT
         9Qo05/jD/fpdSRsZdQ/RKlUWvl5MN87aPkB+pxqzFiaqdZKd2wAwqRQNAAwJWnBrgbt7
         faKl5HshHE3++fl95Y9JiR9/mBK2bhBdRKlfiEQ9YxWiA5ObhwUBH4QTwXh+7scrHSTZ
         vwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623127; x=1797227927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        b=uvUa8hNEfoYCFVGtVe01YVhcjTjwO0uSWBbeVgtsMuUhXBvsh/HesHEZMjM0dkAhct
         vY+kOXPqxOuwPeVDNIlpFa5BQH5uRM11BW91oe+ayKWYl2ZTKKOOQubrrDJC/x1RxuA6
         RWVyfNQAo38Exq5wqOJhpjDiCXn3vwz+1hyaIjxssdOoSdu8dtYRf0e31KRW4uIp5so+
         tO1V1ZvlLC3HjV+TUbiJoDZgFYMisWzmCFhIVqG9Y5qAHzbI994DX48GZsvKaCd88PL9
         vSeSrl2dvDWp7t5eTYfwwsI+Wkdy9+tGBkX0PAn2l6QFEymzAbxayveou6nm4I+8eJ7c
         jdLg==
X-Forwarded-Encrypted: i=1; AL+hErGG47OSZNZQp5dtdKmTHMgcdCUJU0D7ijDAQBOGfLoMYq/S2zIBf7py8hH3fGDYxFc7GbbaEKbFVrg8RtM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PAa3+40e1EUW3VIVvmdQG1ceIbXUO4nazGMTgkoy0DRYXB6V1
	8dvuOp1j4bTZoxWqehaR15Ym9gbCVcERLouEyVYI46q/yIcUV4R+nhN+HRZHH+Z+sW/7ZeRVduW
	HPVmnOAaXpLutKwkFQBqy2wu2WunAq6s=
X-Gm-Gg: AZFdTZc0ZURWUIERKdXYiEtiJnJ6VTdlkfMkWRubek/PgVVN507ZUDn4Yn8OEaMorI0
	eK38T3KP17BXk5RV1ea7gdOMZAr4Ezw1ixfnL/BVgSjrLVfBy3TDmaqfTaEZiwIFrsAo7BGKQHj
	Xe/LPXvBNuNHiinmnFJiRSyV3spE8H37dgVGavLqu3uPajthpl2l+Jg7Me8nSC157hwh8/RjYre
	gLI1ui6KgN5vmye+g7/LFOP3UD5dM5J1OU55udWl8ic9lygm5z6UaeOpysIVkRbeKG6C9JgOk8e
	UHljhRCxFcc37NVsmfebw4AXN5VGRYH64nZ2OzQfNjAlCw7CLY7Gpnm3gBtN/y/XRIhosuOFLVG
	LzQ+JMTIjsYsKMxNYVIyyyopPrsqQXqyWvuzp6g==
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c52619f67b3mr577663266b.3.1796623126657; Sun, 06 Dec 2026
 21:58:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206141144.713822-1-r772577952@gmail.com> <179656663468.3307.11499309691064967391@kernel.org>
In-Reply-To: <179656663468.3307.11499309691064967391@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 13:58:09 +0800
X-Gm-Features: Aa3M54oQdyP8xEGn82c2iF8aUnCS37qFcS5Zdzb6h8meydVLUzE4ShGGuukCfMQ
Message-ID: <CANypQFYZ9o1h=cucM6On=NMk9uLRFsBoQ7SOJ1v_DPPe+xGM6A@mail.gmail.com>
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
To: netdev-bot+sinfo@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Cong Wang <cong.wang@bytedance.com>, Peilin Ye <peilin.ye@bytedance.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<netdev-bot+sinfo@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=A5=
=E5=91=A8=E6=97=A5 22:17=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>

The issue was found by fuzzing and the reproducer is created manually
with assistance of LLM.
