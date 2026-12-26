Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798293778;
	b=5n/MMWaVbTiyDj2P6Elo7c3Q8YKk1uym6vp5QRU+TeRGKjnDQvCfexuVg9AcgxL7jz/4
	 c7QpzC20U1av2zdensCwwfIUAbA7PQAo4sj0DQmUoocrOgIcPt0VGGJd29AjbtrHqTSR/
	 6rdDaZDVZ4u/oB3wMUZgVnwULs9M9Xmo6ZA30BelC8RPFsGllUhSygXVab4gw4boiovV3
	 ncrOUXZuBgiszLQ+zbYapLVgk3WrhjtOV5npwVamA2opCuw6Q/B9/tjV4ewvoNydXDcI8
	 3kPgtK4eYP2BF5BrKz1prI9ZPwIQZGgc7E+73h9dJkPu1bM8z4nmrUYFf/NgjWLAVVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
	b=ljDwm4lEPoXZcjXnq/UIHJNfpzER5+ALyPW5iZ/LfKUqjDHYAAtJNHKxYsQPiPcgj4rv
	 1hMrRGFdRAguyLLRxeKSPqbKndu8zUVdCSZ5Rj2tw9jVAdewxn+7/tyiphoRF5usmO9s/
	 43AAv1LH7qpqT2BGuMAgvy/4iY3UWc83Pj+AhQ5WkHH3Xk/8+jCXDAgJRy6gQsllLK4TT
	 6vtWBNkw2iVAa+3Zsbw8xbA9h27JmO24DL2NBt9SERJGzWiw/hD6VyffxQx+6PhyQn95z
	 Me9s9iQHpaVk0m65zL8Lebz4YFNb/AtajD2baFMsgc/b0YFd+AdWSVa9OG6vR+mLiPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bjm4sUkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF0D606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bjm4sUkE
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56075a8ef5cso41678411cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293777; cv=none;
        d=google.com; s=arc-20260327;
        b=E9GkPKqS8bGkoLVpA8P9S8dwq5OEJKACauND9sztsC07aDWUBPqZiF2PH3Ed/PdMM/
         Wem89qJo5ekNDzfIzKyBJQ9A3MgKv0CK0bIUkk5LLC/YKkJ6WuP7mgcLfKXRnG2ZLnwN
         Lu6unbNzF8oCO28NBRqJo6B0IzL07h5Ur9KUjzT42XYWY2zA9uXrw/GXFwEJLIVdx2bA
         D56cCJCcyLCkObkDXlrCuMupI8JVpzFIP891ij4gJhWvZO7bxKf0vmUulAlV5AFkVwmF
         XPCF4/BCI6aLx2QWnaoIht1tUZNzxQW9XBqZYPKkqeG1XZiMYOKB2WGUVp03s7+Y5pcO
         s5Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        fh=WlGsKchLB3sqbSdusiJ9aZ/CGK2hXg/urcopz6Cxlc8=;
        b=cnRpliWGcvqqcp0D5rVhWpsBnVsStrHDq+77gsFKf4wmN21poKfMUcBx/HDtpKBodm
         lgpwKx6iA3f9wTxzi6/QatC+Xnt3t7wrA7IpXAH6XlLACSIDurqA4KfoVZXy7bn81+Sa
         ho/kj+PEzhkAC7+ecDsA68oy6S1A9FM+hLko+QKbiJELjPpF47LmjngdB070LtqX9I3S
         tkXuWvimnGaCbQ5Vo4VSQtVTv3r6Q+ScZZxjBkRw/WJA0f1Q1viLme7OdDcTwH9AewGs
         2kCOr6/o+dnIYdevzTiCXL/Ohzoh+Pt9n38oA2hHYpzPcRxgoVcczIQtat3UVnAzenna
         mTqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293777; x=1798898577; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=Bjm4sUkER30oZzOPC1XdbeHOiwcJ8xM6T1KLMWSHbaqGOXGkWXGMf3jtC9embhOWVc
         MzkrBuPoyCThPoSsdabo93wishXhqC/gnCkkuGuLq/mrndDOGPBh3qFhwLEba10Q3a/T
         foA5O35091Nt7moivG7neWhZZBjP+4WymSRmcu4V0B7+xNOOicTolXNYLR5NMzvWlelP
         UcJ3s56BvtJNrrkrvJVP5Phn3ORRmztRB6uzf1d2nw51W/6Vp7Rc0bBpqzWjmwuS3L/K
         6tMXvzY5FtbDIjNOlrMo7OVLM+XuN89kaY69oRUEhGs9xDmv5iA808IV62A+pbggRWZk
         /JsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293777; x=1798898577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=JJ7/mm+9e4EJDUjwExHKEDg9j7Qu5o5Qv83yVpfxWmhiiihX2OlOVE1l6xitFl9+2J
         5/ixCccGDc5DDa06vkpeH3avH6Q40TrpvjOFTZH3XqjfKNSphyEr4nuALhXk99Je/cRs
         Vo+x6iSa0JR9g8Ynx/7q5575HrjKEJi3j23mcKo+1lXpeUMatSuPMw0pxhl/XeJvyEHD
         xREfwGrygNdEDrFtgG/OiyMXqQU4ntV3AkPrzMEn6ok32Yq0RDRnz9GREV+7r+hyN2Bv
         bkZRUcuWqY/30urrwaDm+QuPLonQ952yUMbhb58nOIWmZrhrEuqMkmbff22RB7ndq/M1
         c2Ew==
X-Forwarded-Encrypted: i=1; AL+hErFpAv4cAWzKkI4lm9PfhdCh2/J+A8FBEvgDWqwWq3RZUqXy6Mj/oiIhsXHcAxclJw6TRUftXa/wtRHnJks=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOJig2Tum9EvpRpqIq+m7kre5DuGfm8pn0mLFQthwGB/Rklqci
	ftTLhZICCgeP9o2UMS1+FKVMxJz1hYp65eizgPqOpBi9miXE3UUkt5hGk94tSONFPWXu8lL/NhS
	7zKl9NgypIwGG1mtKDwTn5kOKaZ1LCj8=
X-Gm-Gg: AZFdTZf9Kau0Zh3ivauMjaa0BhiFYi59YC8bH0srROIolIUxzkSck5VGdx21ltyhcIq
	mvzRUP9jGDcLotXzkhkq/9Z+X8pWX5cM1mhdin3igvKgVhHOgSOzeSw9OrVFjW6USKbmfo/lvL6
	VqSc/46xymLtt1A9rHalBK9KruRiPU4S0HJ0OniH9dg8ukXAlVAdzrv6GD5sZELl2dCr5C6j2Nv
	Jm5mKEWXWeviUGcV/bgudrK4r0evfkbZg2iUL/TY/vwuV8f8GlD29R2oUOB6xw2gFGqsxhTclUs
	kuzSVxt6NLAugBJZ4UsS3f0ZUQb74rtvbq1QXADeZhxzgM/BCSUMqcUll2zBJ25IBQqjmUceHZb
	8h+GRk8uXv54U/R4niO+iWvO4KlKbxPxbe2sIIDlHnZbS6sjhslw8k19pl3JbF+yEEJdLLqiIwv
	0=
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id
 d75a77b69052e-56094eeab54mr245806101cf.75.1798293776958; Sat, 26 Dec 2026
 06:02:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260716171733.300885-1-akkun11.open@gmail.com>
 <20260716171733.300885-2-akkun11.open@gmail.com> <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
In-Reply-To: <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 23:02:46 +0900
X-Gm-Features: Aa3M54o86pKbdKNvxs6lfbalsLbbDWzT39tteLjyuQYrGudTYHxIPDrRP1Lwos8
Message-ID: <CAKr_iV4Gqb2zqh-Dr3RuAWwbWGvahONu5SfwycOc=5vwdLA6fQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible for
 MT6589 SoC
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Flora Fu <flora.fu@mediatek.com>, 
	Alexandre Mergnat <amergnat@baylibre.com>, 
	"open list:MEDIATEK BOARD LEVEL SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:MULTIFUNCTION DEVICES (MFD)" <mfd@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

Sorry for the late reply...
I'm currently working on v2 of this series.

> > @@ -19,8 +19,8 @@ description:
> >
> >     IP Pairing
> >
> > -  On MT8135 the pins of some SoC internal peripherals can be on the PMIC.
> > -  The signals of these pins are routed over the SPI bus using the pwrap
> > +  On MT6589 and MT8135, the pins of some SoC internal peripherals can be on the
>
> Soon, this will become
>
> "On MT6589, MT8135, MT1234, MT3456, MT...." :-)
>
> So, perhaps, it's a better idea if we say:
>
> "In some SoCs, some of the internal peripherals may be accessible only
> through the PMIC.
> The signals of these pins are routed (blahblah)"

As far as I've researched, only MT6589 and MT8135 support this feature,
and since they are quite old, it's unlikely to be added to future SoCs.

Since the list won't grow, do we still need to change it?
Or is your point to improve the overall description of this section
while adding support for the new SoC?

Best regards,
Akari
