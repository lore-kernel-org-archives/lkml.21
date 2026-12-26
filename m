Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316595;
	b=fdRiPbef7+XQ/IJQ0dpWYxs6UL/M5NtEaVT5f9pfkQN7mfk+pMrNNsDEpbJGJeq0Y1rV
	 YEhK55VRHLOrr8QArRGpXY6mR24Ehwe+CJ3qJ0c/XvxJ8ecn3XsBzTSiJR1Z/wANth18V
	 ir5rkRqGKh2ihw+DW0knwZRwVRVgtBkHmtPGnHGHnT4cAEfQBnM9YumA/PqSFu8T6+v1h
	 Qhm1pMNNawkgMygfv1FLBjSecFL16loWrvkUtLj7w1+V3wHj5acbBc2O7iJC1rtPhW2aP
	 CspUKTSsYVam0GdZnn9IUeK1XNmYGmTDa1qJqjgYv0JFcOSnaUW9ygrKUpgLWE2zOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
	b=q8rZgT9/SdTbkB54FGgBJ/NaZKbZtA4OA4xCh4qpaNH7hYhdOuesJK/BPPqeY+oaeFo2
	 yWfh9CaoU2m0299AnjbFkH4RdH8ViF6v0MFCdOCtX6dDg60ab6A3rZL7spnAW2mf/8g/L
	 vUArMCvYTYaE0wZsgVbBa0jOhp3ECWQ36y+/HnQmKyf5li7B+g9DX1AFXMQyRXLbNlgzt
	 1PLaxsuATrCXhYEiuilU7gIkF6rCi29MgwEwLekOQ9QJzxCE35EKfYL2rCU7ZVVm2vzZB
	 FYT8e+IxJzatbdMvKBVeksrGwH+RA6sv8FoifPc2Or4f4KWHuU3IHY5pmC2Fq/opkaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HFpNutd5;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F9F606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HFpNutd5
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566b9e2899so679192666b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316593; x=1798921393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=HFpNutd5K04crMJsjxTrB9grE0fKBxfuxQwT/AAEOhntxSCPUqxBdxpOuwV1bhUAoZ
         gG28zo6t5wt8pxYppszWTyBmezvPa8Nx++MeTEPzXBduf668flqIBXkoiAeTCgOWkDY8
         vPLh6rBn7rG905VFzTZVjoSEXziZwdsClGG7/BIg/1TIAj0gpi0kFG4B5QrYh5HwEOx0
         pi6mzyEb3HCKogznFQpdp2MFvfCAlDbDh3K9zXJuYFmKckwn62vJ13CFICwvrvAWwk19
         IsOJDmb1JiWjvWJGVyn8adyQxD2uZosf8jnbqlegZ6eN1H1xLUtDrJziNEAlD/lnVgE3
         HFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316593; x=1798921393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=oVHWvCb56bLnVDAoQZHQC1VyZkjo/XhBAViQxZss3Oo0JmVH5NIWZ5VjUiMK8AR55E
         v4VkKZnJ8Lm77RQdg4kAFrZ6KyeSq2gObhAUrbnFW0EmlBSSIygveRci+si2Zx7K7ikn
         oBsKZeSxPE9Qa6LxuFevJkqv73aixlFjxLKlcvrwjQwajvCWAWW4KqbJfgbTl+iP0zvI
         /GuHkjcCx8suML+Y8/zoxUCkhslKM4HGHaZhEsiRGntpZK78sa8vh8ah6OE0OBECYHZG
         OGudyxx0AvTRAn5amMMOtCMzHcDqVWdhvyrIAWbObCUstH586MRUnZOOOydhqnOLHnWb
         y5tQ==
X-Forwarded-Encrypted: i=1; AL+hErEkhwJzabnVCvQUKsHEN5dVcGHf2eSORmOMQ50ZAdFyti3V1zTfvEWk0y98fzLHrhza9vfCDaBHyZpeT0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgDU5Nw8x72g3CqScaqrlAG3ey7akhVJgAI7ewtkcDMYHnqOTG
	gQd8LCsse+4fkzVLyazNqc/dfjKGF1a+9j9mPL6SHELXL3w9NtVDCeDYRgLZVawklw==
X-Gm-Gg: AZFdTZfMBEjJpHvDX1mdIPT4iHlg3hP75wUtt4QkXwbdFY/cCe6XxzKHtzucPN9oEU9
	+HPpyXgLtvq8jE86ppTxUQsrcIiw1+pVHEzOQi7on7wJ9nPhaHE87W6UCndmqXcsZNFK8hsvrWJ
	VNBpu+eHWYr5191RkqdIU7bf8fFBpuZcGtFdKqUzwQbnF6xEwB+uuCzdInBiPDbk38GdkYRGvGH
	h2liafdQ2Dhrm+L+N9mzY5UJB6TNQB0PycPd5wMyJ1BaCMPL0ptMIQCOyQMEVWNmhvJLBytGoVH
	dhG+/ZnfuqHsCNCFIX6hoUD4r5Oc0XgNn7fLcMHx8B2PleLtI5Wl82ogmuPv6vJdo3SGulqsE7G
	z37w6TmaUvKlMwCHtH5mjadtSCGVt8EbwvoWEbexwUpWSoRNh9xxfHVXN2g+0+iOdwIhGCR/CiS
	QXDljAJufdZr0HoMTSaNNRn5mIuBXQcp9caqHa9YyUF2B3URR0GUchB4j5CKqaZUnVfxifqCVWb
	Mlrp5tq8YLYVoVdUWcztkbus/Q0tXwx8ORbg9GQ/VSuR6lx+yrM85KxurXqVLXmWn2HS7jz1ThP
	5Par5tLnPSEJbdh8iAikLInRdwTPQiemLnZxsCagEqVy3E+dwfJXh5hIDGLOQcMnaI6xNBYzzCZ
	bAIBEKEGkxKICyuU8cKVYQfx2UUK84Pudw2b3nz6j1k4/LiS5fR86KSWNr8jnhftVOVWQ+dh/6H
	nDS9GSpclG0j1wJUYRH6yNInjexCnEEyrbFCaqByDfBeHPTtEiqsugXqmk2unmD72ZjVklg7yhs
	gi/rY7zm9ZqbIDQwtfJiic83OeA2cnDzX66JJ7H/3pPYa/aDGOigJw2IK+fip8Ppl/skh8D3Cvu
	rkxhiEHdgA4rA8EP/RaQoRI6JRRKngvjywKrl7WFeJWr7aCB9MIm97v0h0UYZ3dBVL6eT7LD470
	=
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c59ea804db0mr929427266b.8.1798316593059;
        Sat, 26 Dec 2026 12:23:13 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm642302566b.7.2026.12.26.12.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:23:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:23:12 +0100
Message-ID: <20261224-03-1252276-julius@bairaktaris.de>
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

On Wed, 23 Dec 2026 13:21:32 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k announce some capabilities wrong: the number of streams [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
