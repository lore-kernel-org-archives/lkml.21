Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906368;
	b=IJuWCTylP3VVSiQqAuPoxm+httPQ6HbvlLyX2KvGx0oMvjIDWJ3+im+gSHSDtPJcfB28
	 Dc75M4VIZoS/ifLTBGlccIAzbVGLYpgUhta8i3dtokK4Di6z0gB9kDbksh8u6rU8XaQFc
	 CWrfqwIrxDkCyxu+0wXKzD0Mw3r/DhZf9D8PXeu9Ouo4uG2HhCbePdhIlUqnLx9MGi9by
	 X473eRvimac9iVYjFVHTjLKLz0dsOmViHkFViJwF/nMDItud5UVo2OUeOJKgD8HdFg5aq
	 9GZd1+xSfocvi/GsR64lChk2stkAcK1LAf4vDSIkIPSYxrKkNm02wn2g4/nZcS/y1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=uBApS3YVRgJ5a/L2x7xXhKZyOyBoPVsopmDbHw55uPU=;
	b=o1+YG93MdpDt/CbYXjqw4ltVqdY0TvWDUyrvZSAgwdW81EzarI38aR+f5ZJgum6oG/xI
	 RqzcY/kXfq0tdvB+DW9z0TaSs2pJDn1YnyObPKBOFtHuUv+u4q40rz8flNupvBaNBuezW
	 PK5gDXUGuPBMEns16f6eNjbGYSpyiDXwsstIZtRipyeVndOJu3rAMNCKnRHU8rsKkbjwY
	 1MaT+l9gSctZzdn3dE8AARhNEj4B6i4Pvif1wgwZ2Tog/ls0YF0zuTBAduIKA3NfKhl2g
	 tN/a1ohOdnriuD4+3Z+IHQ5uBv+iEqltJuE0rNBQhM3T3yyn49rN8WVsQ0M4bc+1qXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tfzh+fvF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80071606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80071606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tfzh+fvF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a9e0bb786so38635eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906368; x=1798511168; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uBApS3YVRgJ5a/L2x7xXhKZyOyBoPVsopmDbHw55uPU=;
        b=Tfzh+fvFRlx9Sb/uRMjwOwV9l4ImOSTBzKlwIaJepQUO3cKLZgZ59rO7dwLW6HyrnZ
         B648OalJJvpErT9chxmeSxpCp0yjGkKtmLQSM8AYK/pOOJBzjis8oyRKk2FfOQ7evI0c
         ALpCk3Rs1RJqLr5tcgZHtKwLcpttXhazf8CSpR8v9yylwtewLAHv8hGPX+Y7PMCr36NY
         KC7bbXldQBc4gNdcQbpVL1N6xreBx3vL7uZxaXaZAH/BImd+YE20EpG4LFBzGX0xgikB
         JwvfLLh61UjTbuGPPSKgrfIv2gc274+weI+OvHqF/v0TW7GOczWkpaZJ8N9tXdTKi+Vn
         VW6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906368; x=1798511168;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBApS3YVRgJ5a/L2x7xXhKZyOyBoPVsopmDbHw55uPU=;
        b=oEhz7LAD4nZYYMr2VmBJTElYFq3IMfOVMmjxW008WzQdvMr3uI79yVseHX/4Jk/yCs
         BkczMzoClM3TdzVOr5WQwB+0DEIceoTovCGATAMk/mNP3CtAZfsI2K++zx5byD3IVVk/
         VweFAC0s2TL3jHEq+OxymvUPL5sxSJJ+l9Zy6FAT4NMJOW6HqhllQLw1pryEj6UZrNiZ
         YxHjsXAa0xxvtRP0Nue0fntcNm7vC359o3GmmEI65tUI0ul9cESoS2EOqVUnnU7ULqFb
         GfWaginyuPwr+1icHqXw+w9WzvrlweMgluUW77SC67zhOPn3QlZKyXnuQ+JRfSf/cYe+
         V2iw==
X-Forwarded-Encrypted: i=1; AL+hErEZN9woe5kJxxFWLnxZ9PZMjntMLFHarP7+Wj3bW666kuIDmwlpCGJtenJrzM5ToMmWpU6Jghk0rtWywAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBOFKFJTvL8LAt1H527uDFrkwngXb2d9qZsBAt7qnwkOq68UzZ
	e9jGguUUiGLiMUyJySE9oXPtJpIMAroeq6WoFvjqhbR5W5kAHol7kgqx
X-Gm-Gg: AZFdTZfHIW9IdL74syZ+sj0c2NlgKetQCmqAaJgdQ1nb+iWdIcjfjGYPzPSbCqeK/Sd
	4pK5CN0MOG0g146SDGCxNmN+LG8K11qP2Ql6eE4epqe74402vBlOLKPQC2FfqvnCuAbkUt/9bQF
	9d7OWAWRBS7nZL/bb3PYRCUV/uEKX5ePxP9DYhD8mUGeyj9Jc2HVZR2b36ZjHDhmbZJaXdlLUnl
	u+Q5eQsT77cj5hbjBdyO17Oz2SuhOiyc9ILckxdFeMrhN1B6mlCkzob0/bUIZsnViq8GTqzuDKy
	7dIZc5RRAbedSY6phBzArOipKaL5f1YofwB9AkqU8hflfCZBv6spg1CyL9VqeEMA9ec0P6mTQrI
	YIv5MC/mqnAKZk+Qi2mGXe1NtzweKMUrpm0fLkD5ALmjdzLoipmw2Ta7Uf0kmdUSEivn8HjvWud
	/QhGNrzvH+pnboZVr3xBvj3aaMjdtkjObr0vnnkH9u9Wc12yVDWacRV9GkH2Lg3q50YYLpFMtQc
	rTqTGBvmC18JnI6wM/cgNAu2X91/1wvX/GEm+q08MigW5Sz1fk2vpFYx8ZBsheQyXSWJ5uzCotW
	KMwPX2J/DzYv67ql23Nx4FmnnQ3Lmnw=
X-Received: by 2002:a05:7301:6495:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38b18236349mr705809eec.2.1797906367652;
        Mon, 21 Dec 2026 18:26:07 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:26:07 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] accel/habanalabs: reject oversized VMA in hl_hw_block_mmap()
Date: Tue, 22 Dec 2026 10:26:06 +0800
Message-ID: <179790636614.778303.15463189621623802180@gmail.com>
In-Reply-To: <20261211152921.3704854-1-wirsbf@gmail.com>
References: <20261211152921.3704854-1-wirsbf@gmail.com>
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

Hi Konstantin, Koby, Oded,

Gentle ping on this patch. Happy to send a v2 if any adjustments
are needed (including tightening the HL_MMAP_OFFSET_VALUE_MASK
wording in the commit message).

Thanks,
Li Sheng
