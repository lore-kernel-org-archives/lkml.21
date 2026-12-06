Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518564;
	b=eSrPEW1komv32wflH26Cr5JKv4owa1+bZ2eXewcl393HBNYh4BlePIdB2Vl/Wq1ovPfF
	 nOVeiqmfSrSW0wirw4Tj48/QMIJU+oM6jOXVKKlMnsA5kgCVKATHTSImmFEp3a86VmXhk
	 gXH9rymV25Olx4ivfKe9TOaT0493GYS+R5ze4YzgPOahHevcdxG8cykNImDGLVtGoPWEF
	 LZaZ3lktxdOBkZi+TvnPuC91xDaG817GttDwFcBZwIPJhUy3hVxzboMlz1511AWl18gY/
	 53YL7hsbKrA0dMTINmqKQQN4xz24osUGW/MLGG7N7WrqZqoq+5fpfRlh61Y1KnM97KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
	b=Js5SF63mEOa6YTqVQ58Xw+7lc6bH8yLkjjX4XpUvWiS/5sqBrdQp24IV73Lh+ltHfHv9
	 CPZcjVvepUs4NTUI7BhV/Q2b7UZkURrQZw/pkXl/m0Tg21TfREdkm/J8EJnXiyuhtGueC
	 D2hmhvXwABSWQM2CgyJ6u9kY/tHbDy1su4XDhg6bKgh7/eJPYT46U9gkFNDMAUFYjfU0U
	 HoU9j1NPoI390QCADTUCIUTN41xfGqVtO1MfU336H5+Vkig7zFy5g1B5GAFvV97zJhoZV
	 lfcEUuultNETGP1spqLU7Km07D5oSteYxK+uxzg6lc0P8Zp7GP84AyNgQUMzlkvF7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToUPbrWq;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BAF606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BAF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToUPbrWq
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b335eeb340so15662837b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518563; x=1797123363; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
        b=ToUPbrWqOjLiYVHWFXtp8ljvOgof9BUyBnsj/DzgmahfuHvXQwa7ON/XY8elM0xHVW
         LtTxhjgx8N3BO1uyGXDCJl2gYfN4LkhUaHSvONx+KibfiF2of3Kpm2s97wpwq3Dh5R7u
         KcaJWGtql7xVTJjAduJOv6obhjShBqL5GFGAStzvUUjmdRBs4xCAqXzxmVMttFOKjf3T
         kQ3SF3Sleby+ybmjiwqsqSzepYle4BOfJzGfF3Tk22DB7Z8SyxaOGSJBfLN0LOOzQRgw
         tiGfh9HBnTjKvm2d7hr8IrmsPvqodVGnT5tsWeN8c29cPKfL3m2FL6C/jfEYjLAE3gXj
         JvnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518563; x=1797123363;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
        b=YFNm5JgZO1OpaZuK7BXZuIqnh+cKbKAHljBdsw9qBH0MvsRwWTaZDvyFSUMjswH0xP
         ivewLwpYzWUW9KxNoUYahbu/t4rCAYUu5KtHu8dgjz9FO0sEHdMVsQnSq2BtQlY41sh0
         re83YkesAruaT+kvnhYuIfJEacRJWzrbmZlqMWCX88wM1qTtWYADON/1tTEyXkhlhfnL
         xBaDiEJTxGZaWizwgL2tQlBi1ostQtPPqYxAKn+SOlBz+0vlo7dj/d9Ffe9WMYK9lejc
         b8/rklmttBq/fZ5SBtmfgJxQV8TTWD+qkeo/N1JwjNuKMuY2gcOL2qOIYfiHtr+m5SLU
         LIsw==
X-Forwarded-Encrypted: i=1; AL+hErEyeGRQu4TGL01W4nm+KOZrs1qnt8xERPOrIRBl0cpqoI4WFfHkARIvqSySUiUlzl4TwoneGw5dMhKNGso=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXgAZQlSrKlAS47TaXvKKYHxgzuZgFnNUPzA6bpC6/TTLjDywA
	wdHHZwxoRGUP3ZWFco93sFzbZ10Bv66h+85CWZMZMKutVQFUOXTzqhB4
X-Gm-Gg: AZFdTZdyx5hjovZK/8AiY9HrhiEwOf/iQmyOPg7URefsf6iY8VQdmWlL+5g3Pt9T8lA
	RPPuA5Az9QT8XDUgMPPzf1Pf02gEzwKnp7KAWGesTrQwLhJfFz6XCiij2MDRQvIOH3ZEkA2dm1h
	cxSXzy4jvMaSeIMUGc0tDGwQUv+qioyY4COvohmbtxHmpTwAfDmHOmCW0IIFkiGJIzOGezOnUE/
	Rp8NX0C0ogKF9g1CnA/jj4s3fcREE3ZHwVJbzVCvsb/TuHJZbGnvJNWl1GRQCGpIHfacQVVqJN1
	F7IVg2MIW+qVWG4dAShCjJpw6/wG3rkMt93s+fgfqiPoLbcFdiBXhHLxUyfxVVpCBAHsubfpqoQ
	CxQPjj+RaTlD5oAWbI7vFGJJ/fIminxA/JEjeOFiqPCS+l3YA4SIIbG/FWDOuBgUmiQM6ZXx7GJ
	Wc/JGsTJ4ITAkybzUbhFLnuwHlfG4EJzF5KivB7GiBF1b25z2UsZiK7PmY9/bqETnp6AS8/hwYQ
	O7mDxtFMev7GBdMsr91G3MOZiBDtyQcfaOhpqUYL4Fz3qDGAFO1Va8fTHd4XBDLHAa4NZs+UxTi
	Uwgdb166i3E2KeXWhdvOKqjHHZjU6SKhhGM6rijR8LjWUzJzMMCxWyLS3yvnRuApBnj5AMC5XO2
	QpN+txrq5QAQ9+F8Y2YVxTyeWOuY=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2d7 with SMTP id 00721157ae682-8b66065bc13mr23983677b3.41.1796518563465;
        Sat, 05 Dec 2026 16:56:03 -0800 (PST)
Received: from runnervm5g69j.bgrctk0vrlie1c5jzx0d40xmda.ftyx.internal.cloudapp.net ([134.138.61.244])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm27531007b3.45.2026.12.05.16.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:03 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: George Zhang <george.zhang@amd.com>,
 Harry Wentland <harry.wentland@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Fix three kernel-doc warnings in dc.h
Date: Sun, 06 Dec 2026 00:56:02 +0000
Message-Id: <179651856295.2146.4120001127675774171@gmail.com>
In-Reply-To: <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
References: <20261125193813.2444470-1-takano32@gmail.com>
 <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
Content-Type: text/plain; charset="utf-8"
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

Hi George,

Thanks for reviewing all of these!

Just a quick heads-up to avoid a conflict when applying: this patch
overlaps with the earlier 2-patch v2 series ("Document the union in
dc_probe_status" and "Document max_gamut_remap_coeff") that you also
reviewed. This single patch covers both of those members plus the
stray /** comment on line 3883, so please apply either this patch on
its own or the v2 series (skipping the overlapping hunks).

Thanks,
Mitsuhiro
