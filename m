Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856986;
	b=Mp2Ugvj8cp4fotvHIRT9L0jhIE0W9qcR+mV3xolW9Tx58KY5tifGAXZLAxwG3kRLIlIY
	 WTmYAxWp2JUiNtubnPpHGo5omWbkdgh6L56lQt3p6FA2OhaF060+J9ci2zCbkmQgqI5MR
	 fBMcEXtHTHli0MY65zuIa8nJaB72yrqgYtsR5g48CRFo3C2WTHrvvxMR6Z44NnEcAULAA
	 HnXX/0KNDN1O7PFeHdbk1D0hbvmj+x6PsGUbYYHbUrl8vySsy1+20R3D+/UwDG7oyk7Hd
	 48bs/9MmO8QKLabhQW+FnJmG0SZDKamTh4TthQVe2mPpo/YcWKYNpzbq1DHJjSd3Iuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
	b=nHjqEkBE3VYqLntJ9d5eiV9A0mNLnF6h2OIet1CAYyubrXVg2lmqt0zZLMdZs603Rh3D
	 vf/GWtOLG6p8wL3bebjCfxi7yhCfTWaSH1xL3SSB1xBRYtdg1ygaoquGYT4pus4sBIMpG
	 eHKCJizVx4TL/RUuham0Xb12+3rjrfquGBM6miCwbBL1rkmrXFJkJRPeXlZRRiqr3/aZ1
	 ThN6pOlHZd4RLer55WTtLfXMDZxsf0urvImbjmuApapyVE0xFF2vAYxbq+Vt7trqbD3bB
	 5W04G+reeMO84El2VHMb2vhR0blNl1QMivmpKC9vSAJqUPkPiZtOk64zfBRvkJbEZRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOkauxEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F2D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F2D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOkauxEm
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e6cf94434so43736951cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856985; cv=none;
        d=google.com; s=arc-20260327;
        b=f8rBFO9oWAkSrZEk8Xa4vzg3/OFLkWOFcNONhRR9vl1e9Bwiy8RK4ULweE5hh2NX/8
         lrgEs0WeVuwBGLiSnvyq0WKJNJBXiKhZuhNc3qS5tkekva4b36J8L5ao2XP85t4oh3pN
         9tqNApDBHsm/vbU4mo4FSeNXQlQF0Mx8LMx996g7RIicLcElzCNUXqegxawEUvZfNBfE
         ceb+qoJUtMvzoJ6H7iy/7ioJtWu7icZpXmzWCF3Jz7epamYE+fL5Hy5JK4hAJrvQ1F4c
         ZcWoDFFMAv0mHogR5nniWGtWQox3dCaC0Mv+z7Iw5dQA1FkELnuZlol8umU2W5QXr6Mm
         UxKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        fh=YaG8Krvw2rtqBHlGaapOSbQ0WxMgKMAB45Hz/oMVUV0=;
        b=sdok+Th/Yu6k95l6cEgNfaKPfOrziWF5Dwt8tFIxXfsq8fWAAtX8iCESgiRsNdBAuG
         uAVlO95Usu0ZIDo155i/epCYcQrrx2WOxkS31WG1efhaEgHbsxBW9ZQmJpcbrm0OB830
         DQkymkJwKmMZV5fBd9jPDqz0uN02ku5vSSz00JfEmOUgPw/KAD3/gLSM3GYByskKNFIo
         j7gJoiF7cNY8MHZLPl3JzKQuJV5362HYGXyHlonVdPJ/LzDT7YBsH2aVifL5ShV5Zwg5
         +8NmGHplQc4TeGRubogx9pNoY76V5Qu6J4IrHHyUqpWmjUctFvIjIMCZt/h8UzNeMxPH
         ZR5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856985; x=1798461785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=XOkauxEm/wqDHafDceQKY0PSpNsWXcl3GJ3rH9iQ11s9GhM1hDbAwjgAXjWkcXwLBm
         jUt4sQsciNl5dBxeJ1WawEIoKK/0vd3xkTtR3CMGtJu+cjPyY+m8nPSmfUy9mNsXZph8
         Ypf5wouV9eCjHZtTKliZ3c4Emn+r3eC0H769kdKgAGSD/lW7Y/CbOievYPifPzgqjCph
         zCN+Fw8SKPhZZWCutw06DAjLiAcS+pn2lm5/fj5UGAQIsChrwJVX+GdV8Qdiqw9EPWW0
         N8b2Ynl3VNQbzLdjZfZf4l1poIO21XD94azEFNWe/Sis5WApmad3OY1ENYmNAmezd01x
         WzUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856985; x=1798461785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=Xx20j2dY80KpYSv+jqnZujtljWXL0KTkdTdoYjcSlpvmgWzww4FfB6zYUOpJe9Ruuy
         F4O8ftJEywqMKpNlukJS8VPiySeWFyGspArKaZ9jA5RqvBZ633cl2ul6hgUZtOFs6lhd
         ftfkDGkZI5oAVVjS6CXtvLJUTtSbLkjLAr5deO4Pi8yMtf6k7Zt1Zpz3hzZRQYK42xtO
         R09YOmCwzdoekw060UwlgcdWLuom6rOFpS+LNoxUCA8LDjZyp7dX5XmvtE1CnVCbhr5K
         ulOJnHPB7xrSfPfDWaN5l6o5V7lduOjSy6TxK4Vt9Clbqqrn4BCiXGTaKKoHM0pUCOXC
         b9Zw==
X-Forwarded-Encrypted: i=1; AL+hErEfPTiEXBj29XEanxN0cjgjc86dHqTqW1KJCyqZCDz88fDo+SnOwevZ5oLkF2Oe6aBIN2sIrsGnHEJ39B8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5+btTkSCIQva7tNzEt+qcv/ZvtXnFGBJRxO/3PHBiV+/NZc0U
	RhM7ZyA28CIKKbXoQxW37sxCjzwsyAZNrem0ERt7LdTe5iv33JuXnSQUhaqZl0uQXOAfm4NMyzi
	/AAYpOYpfjbFiCpN7AMLlAOLQLgMfOGA=
X-Gm-Gg: AZFdTZeqmWbnZwU7DoA8r6S4xnj1l0+4tBKjZPHVctSZoZwAaSd2dWm3VxvqVsycptA
	XW843l/oVnsSkE5xylV3Lz3S1YX7JLFMiJ2K6QUWfcdT2ERb+5I+Yrcmp8VENLvA2GwvUJQIJ8c
	NCWvwU0Ou8rDTacRqtCaNeNKdyMjfCvHmudPBhy6b/yPIcG9eSzPyT755yDFCBoUJEiScxj8VTu
	Q+0/Iuu+J6mLWGe+JWOeJB6DF0Xz4GTIII/29jWkEBiZxngjAGZBcqxN82UAgcSVs66SW420MMa
	axw/fLwkhZh9F3BlLo41KFXzIN9LhPYL59UWwOpF51e0Z9dqg8syOS92jJ75arKoxvBPO+g76Gm
	nqbMwFDdZO96juVgJph5S3BBO5JDjLkCTkgbqxU7wepTX3eZDus7XrcQZWpdblIH11HW85BzwJU
	s=
X-Received: by 2002:a05:622a:5cc:b0:560:70d0:9996 with SMTP id
 d75a77b69052e-56070d09fc9mr104269901cf.67.1797856984614; Mon, 21 Dec 2026
 04:43:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
 <20261218002105.1141753-1-dcemin@nvidia.com>
In-Reply-To: <20261218002105.1141753-1-dcemin@nvidia.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Mon, 21 Dec 2026 21:43:00 +0900
X-Gm-Features: Aa3M54rqFn6U488wwc6ahsK0eATZffk1Q2s0sAZBVX4vGogUniepVeJMX-wNtZ4
Message-ID: <CAKr_iV5Mand8P6S3XC8zOdG2CeFTbmwjCAnXyOXSGoxNpjrDoQ@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: David Cemin <dcemin@nvidia.com>, Trevor Wu <trevor.wu@mediatek.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi David, Trevor,

Thanks for taking the time to investigate these issues and verify them
on actual hardware, and I appreciate the planned follow-ups.

I wish your platform continued growth and look forward to seeing its
upstream support mature cleanly.

Best regards,
Akari
