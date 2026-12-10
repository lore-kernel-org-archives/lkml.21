Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927617;
	b=IUI0dZ3iViQJHCI9WU2lLsMWTE597P9sgSqWgEZPFmLZ7xx2M7Y2D2EF2RAQQSmkMDMn
	 z3ISJHawQ/gBkWA7xdtTBb8Kinv3ATTOPfk9rLCRrOcJiPV+c+WyQ9MFvvtwUKXFUP6/c
	 lFV57ZdI1lKbDCfpviu2XcB2GZPv1wOXzFrKXo9D7CwjhLuIVchH5ToasxJ6VP7CHyAoo
	 pq3lTF556VrsVlA11bFzv023k7AzR8E8CVdXQD5EQLxZnMJQZxLfy/pg4OfgoQhIdTz+3
	 Wz/3uJQiGsPA3TP6i9A21PXujJsaU36w8wgv4UKOGrhqK6WFTBj1Kg/E3ACQ11eMRHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
	b=pw+44kA3uY8CW/Qqkac2uAsYb1OqfoEqQ6BUQcWj9qMDUlfEN6ApMeSgkUzJ4+yJZt98
	 BZnkIjAMIA/KLGVgcn6gvZ8qb3cRtDmYr3O5dcdROFAVQK7TBj/9KckX/Jj1PkmiqT65p
	 9eLg97Epc+cRrbG2kZf6Z/F8fTfUKikQ/f8LOcAsbDYKNWubYg5EfUmO88v2F+2ck83nZ
	 PaXws8rI4CYKNSr0LHhCdQJ2APYsQl8T91mQ2i7ciqqaWZ5wHeQCPVkLIJ+0+gVU2HmjD
	 batJWLdXzvJKgUTSCUBCcgXuQrIsDEjTAQGAaBK70byQXH/RWI+Zrab463HpZ2FOcgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UDy77sF4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A4D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UDy77sF4
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55be673e029so19331cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:33:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927615; cv=none;
        d=google.com; s=arc-20260327;
        b=APB/vLtgSnTkpSrlKGY5jxKQ3dSlUeeNzEYzxQsMK3yig64yigPt6AYIrCsyafXvqY
         GPj+2FCi4UirzcSs9mGT20nRCTMiGAcsdjI09YLzm3GaQ//9sHYG25L/qDAPJyam8L1p
         GLwCyG7tvZQrpBsTqmi7vFpGXRkdH9CppwxP1aj625y//ZP+PEEOxugiqeAMoslNyzuw
         /3SGiY4f80E6vQ+ENth2c6pQcpOPwrQIgQR+j2i24F+35mbdKn9hUz3bsTs+9fw/TFzd
         HnKMmQ3L8cR6TiWccLAcnBubLF5Jm9koWhaVXddEcpt5Mure4oZ11DHNrzY0dFLZo25U
         BiFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
        fh=EzwQckbv+jrN/hHaAdFBrwV7gumu2/c2lS6/77FVnYU=;
        b=nZ3Hi61l7PT0jCP+tySjHv6m9o0s86hzi7V7ZdILuzFnWdfezVNaaK/WP+nbG1cyxi
         NT3zgmgOz61tiPzRrOJPp/LGwrMZ9GR8Jc0IIBOBmOJSNVcFwst81wQo5gkKgd8+xYZ+
         YIeXnFcoxyOMdCrCvsiN7lX9eHgUXF1oJ9i4rAX6HB+cg+9omDyTvidRRssvOMzU7ZId
         /5bz+XGjZDtUG4OlKL1pjFnrCCxrHUDqCeI8oFMrF+/3BAOOCM1bgBweq7xrR8qftgif
         yZsiDfpFW/4uLLxEaKCrp47Mt88Y7duhOgQqR921aSwywDzsMWcrsll0QGybbbJO+pvE
         lwuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796927615; x=1797532415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
        b=UDy77sF4F1nqj+RmyCaIehaFIvlnj7kg1v56/1aTgd5AbJ6NmPpx2LtIDBdxggmJqS
         FRiWVLlyzbwbedNYNMqDohIgpuRelNduYvbls2GFfsZg5uYCB0wVn6UQBTalKQbotDI5
         7MHLAqikzdLnMaGAZ2uMpnOWopZ+RIW1uLqKSP0XDkN4w+rY08/AZaM0YQpFWcW9+5Wq
         /pKlrsT99gyJksGmCpIiVkAE45hPA8nP4nExXHcRAGQXQdo1BVWzNoekv5/TIBqELVdb
         PtCkoKaSjIVlx3WbjwIddOwyQFZEOOlaNwKqgyg/qnaNH97oqGPLBvnR/OBfFQvwB6Qc
         ukYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927615; x=1797532415;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
        b=L2qCdQGXIdclwJcjGYwvUbybUU5gr2CQ2xCsn327JmmXaRFcK3yPOlJRhU8nceE9AS
         uKByzUyCfew8UhPwfpRln/BzkRF6mceF/ISarC89spJHQKK08CR4IT40shBb6lNnA/r7
         QI0CBljZzVf3+JYamNENngI7vmNiHaHZXjJ+unfSzTuDDTo47LcnhyloqvR0QmrVQ47V
         dxCo937KIWxJdgryNdB1SJDP881Omvw2Vf2w6yLBAne9TncFnJ7t2RCTa+QeC3vfICRa
         RrFTqKU9nNpVKw+bhapvyFKPNCDxYVByURSs/2KpwLrG6ZsTuvzye0DQ47wVeTNV/DYa
         2dnQ==
X-Forwarded-Encrypted: i=1; AL+hErFIiQh/CGnTwaOWgGxTRpfwqC0SbzlB5amzDEz6PcljeF3aGqbNaxfVNAQUzIbQm0YmDVi8FhXQumgvO7E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p5H3v6JXh71Rb1q2p+KazjZTVwA3R3q3gTHyEQH83CUJBmN3z
	gScVeSgPIW65XTcUYBkHPQRnfvoG1dxFgjDDoooAmQngDVBek86lihWgqHNw6AS3TlHsZBRER5K
	HwcQvhRwV0DTgrl1fPRnxynynwoqW/gcpNpgphp7dLykdt3cs2YD1ukSLYTo=
X-Gm-Gg: AZFdTZftut07OUVL+ryDUnEgDAjNdtsQKslKBXtviNCiEtrmMUQG51/KRYDw8D6Iew2
	rccUjmQhmdkzP0CN1uKfE5K5qPLe5viZEF3AUWvnXCw/dxo48sw0iyRLpJcz8vAlDKBw/ddaO0f
	PfllehYS5w6OnMF9ozj9y1OmT8H6eiZ9S5KcpgPpNxUo6stOGg7sd6JCjNarKBHQ1XiKZtli8Ci
	ISIU0qvT8WYuqh5U4MZYObjid5Z/rwfb471kg1z7ekBx9A1Mwbpf+4k9Ox5jKt3bS0sEMyWjESR
	s+xLDRN/ISjj1UDh3z8OTVS5YkCW0LZrGZLpLapDbZf0TS6DL/4ZOHa24O5FMN4szzPJHXPh1qG
	JUUZC+sNqSV4wq+PDH+VYGvjVzP5XzQsWUiwiTON3vWT72SMnZHKmc+l2e5fK4hUlpTkkFYYMxW
	UWRcCnQ2mTTyPnSK9W
X-Received: by 2002:a05:622a:5591:b0:535:bb33:6351 with SMTP id
 d75a77b69052e-55e9a04a49cmr587201cf.1.1796927615057; Thu, 10 Dec 2026
 10:33:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019130241.3751829-1-jprusakowski@google.com> <axre2EPuMfozL7SL@google.com>
In-Reply-To: <axre2EPuMfozL7SL@google.com>
From: Jan Prusakowski <jprusakowski@google.com>
Date: Thu, 10 Dec 2026 19:33:24 +0100
X-Gm-Features: Aa3M54ogn1htEM15iPPbL7Ry1tUzlzB6LyMOy4igYpimvdH9xInmBYOmQdL5CgA
Message-ID: <CAHwWnciNDve54MmcBYJs2iH_43kW+0_uGLwXDOmqEJw896z_Zw@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix stale extent cache in inode page
 after truncation
To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Chao Yu <chao@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:18=E2=80=AFPM Jaegeuk Kim <jaegeuk@kernel.org> wr=
ote:
> Still a problem?
In regular testing on the dev branch I last saw it fail on 1st
September. So probably not :-)
