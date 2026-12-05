Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491080;
	b=N92FJ6ASXCKy1To/XzR9ntcU2NU5IAwzVghEMT+pdw7qZ4F4Lu3vI1s4zv7T+hMdavFo
	 TODA5yQwFoTdNceV7jLJV/zNOZfyOtev5yTp7wlRPKR/cekgRY7WAHSNuxHIJdE1Bku/G
	 qkH89bZ5/RQQCavqTJxBQrnVViab1AFVikRoaE83/ET3klIS9srMICuXSeDXYcOifdkv7
	 UxmsAzOR9yPaWEYo0MuyzFoTcAjYzTSEGbabstXpmeXhceuAZALSbdWTzAR1hCIExek4D
	 UQT2zKc6vx6m1SAXmVZkAzCVAO02Yhn30HE0UoHfZV6iNSP84+LiKyVVSkJogYwBW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
	b=R0xfloPNJgfZ2Tr3JGxcBSenBub69RSYLrkvUHZumqAMAkdRSwVQUfiYoRb40L5sGLkn
	 KGgU+mLBFAp0QJ6P3jSUqwmXqAoj1hwIYh9U+1HNYjDxDKtljPz+7UQlKSbbO7mmcD3WM
	 3xQajHOjhBOkj5aoKCEVTrJAfHp6pYP358QTjhIk4iUHc6GbCA+UWYiRR105lGUL2x5Jw
	 tPHm/FQe3ALzh9bNFSdD7wiDTMVCxz9ouTKoOa/15I51J3LD2hWAYMhqRqZDsqwno1xsM
	 zNPi2D0YSjW4IbCR1oszSK5JOXtKyHXAjv5wZ4Ikpjdvvyqa9B4NrQdPPgsZh6tC5Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="04C07u/G";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA4B606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04C07u/G
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso15578265ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491079; x=1797095879; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=04C07u/G5iRGN0fxacUE/PlHV6FPOsOyeNpgDeyhdTZ/FYqfA+VMam6nF8dwRCOTry
         0a6gsNAwXhYK4kmw+jH0Vr1oW0gcqE7EodAFb43gPpeb/Peezn/Db3cyqsE1LNoo4Poa
         tEdEoBjioPWIQdfqPRXrz+aAa0bo/H38AwQeDm5B4bcdJejWlPKsMVl7US8p/Wic8neb
         F6lY6KrS81X09nf4sKzVQIPxHwdCbH0fg9qzFgFlRAS5Woqv5BrZZiEcf4Tv6APR2SWK
         Hmn4aec6F5TSWXJmXVjkf2UwWj63a1zLIq01zjyTb4tfrD6fFoXx48rzTsiLAk1kfpfE
         BxWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491079; x=1797095879;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=Jo9Ia56u1WSKGy4DmPjT2FN5uQBe494+YaHEDQ9SlqMXqDNcCEJZP3brRyRCsVKaEB
         uJ25edcQYB88cJtHaht7igXYCbuJXMDHpmcxNtATmm4PztBFleixtQsqb03ZKw3viTMR
         hyqEIbuMXHiyjgyOHrXn1sQXZTr2v4UuXOpTt0Ehe6OXkrA/OlR1iuffdtGIn6K0mBNy
         J/GOUCTJOku47zRyyyRqcMorsslMRl2lRGXz8cKGchSyuhurUVWlFGRSVZ9bt7xNYWz/
         Q/3tGh/72s8llbtpRuXd4WzvuM7DtTjIUEnjVl02CkaNWvfIdHrEQ0/f5linGxb5j3FW
         +meQ==
X-Forwarded-Encrypted: i=1; AL+hErHgskNt/gIXQx19ALAXbtN7FUL2YU50q/Fo2lRWZLEPovJ4kBcwacVZDI4zYXWrJB0cX9Gh6ua9NU9mpXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHTJy63Axs8uGhqt4dkEnFSqW3CU4lGTCyxNQxgUEzJiuLshKz
	XLrxprt1EeHqB5ZZ5hrI/U8W7CpviMdvP96gqv/N0l+v/DSGD77YxzwT
X-Gm-Gg: AZFdTZdyylWLgOM2LlWX6Wx9R83+wiGbhqcc3ifvidYuH4bMBMjL9SKfoqFhQYT7xor
	4ncSuImVn873oPXr7YR2fiBRD1NzpfcgSrCwDSHXpih/R9osMfu1PvNkezaL2UDDj51ZgDccJXB
	9zF6cBAGZPTyIIqy10Paz6wyxdb37Y6UG9hsWA8Q8LcRVUn4fGwt3zimwTBKcFbV4dU7BbIad9R
	R0niYvTaKLN3sZ2jfAOvhvrAMZ5R3NCSzqgDXGXF9x25b93uAuQdWcX2ZOsW+1ycW7YIrnnPkAo
	LX6702Xj6FHa4hwTW82bjpGm/NlCauCzrWJl8FyyGMQglC3p0u4GV71gCixjcved6jf+CCoEgnz
	bBh+riew6tVMgkwnuMlN2F2e6Ut2KBX/wB8p1BBVyipFKgashxm5slVFlcv4aXS0i1+T67bUiyb
	5ddfYcPUEHBfc+8Hlja/8TZD8KCRlGHnORm5W/ymzPwj5eJY4G1u8BFjbGmqESitilBk8sky6js
	ADNqRWj6i2uVPzn1VY93CvqSvp8fHFgdSdloIUTWEymsFzpvYkRqA9xo1EhPcBXg/R4wnt5BdC1
	W+RrGcmPfV77XTI5qJWWspqI33Kr9VwWPGhxTtVy+a5S3v36CTpdEPPKKeNJKb0uHs0+hl5LAWW
	+jKiA5J4Uy4Q/vvXL0VbNn+mZZpSDft58QIc8n1wXgK7gE8nrWvd5Nn4e2niVoePBjNaQuJxBAb
	uDemKWSWI=
X-Received: by 2002:a17:903:2a8b:b0:2df:aed3:2ac0 with SMTP id d9443c01a7336-2f1ba135b59mr59004255ad.10.1796491079296;
        Sat, 05 Dec 2026 09:17:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm28940535ad.43.2026.12.05.09.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] mm/damon/sysfs: support LRU-activeness based DAMON
 filter setup
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087825.104719.3685824866672489095.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-4-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:09 -0800 SJ Park wrote:

> Users can set up the new type of filter using the existing DAMON filter
> setup interface with the new keyword.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
