Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258782;
	b=iI6MEEaLeeYW0vl+8RZXtTrX8Z3mf3UukUo0rxa2OXwMg3PH//smbdymAjUa62HNlOaG
	 N3syEgt9McX1At6FCZrp0ORjG/eqYyBWtrjb46tDbcEUgP/jS5qPr6rNlfzTKSdLS6KH3
	 H0kYgzmlnzU40Dy/dfc0SPD5eHk4UHKLv0/4SWCtyGp+zsFQS54msTkma47J+MSECaZCt
	 TkpUv5cR8ktyHfKwAJxfPzsvBETGTM0oHiDxw/gOsMLxIHJdVQlbDg32CUbAaNzpGhr4Y
	 66chdrc+cRo6raSjI7OvbrdiGLobFKlZK9oXfTqGo9+BTtmbvupkff4C11HFyrlNOpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
	b=jjCpu+3pVK1SIjxv7gSGt7baipYce5084XsTC9LbsRQiNYJHJvGAvQ65aPpxUaB0ABi6
	 rFIxMFXr1CFp2YVA/I2+EYxEUP/AW+4Z+9m+VOV3zYwChYjjUVUkJU+pLREFxpWGYsgg1
	 +mjjOdPJG+J/ibi+9Z8c+znUc8hL9Xe5ayOCSFXR4ErZou5rNd23ZdGZMztsQM5jI6/D0
	 5KkdiVrmUu1HF5N/B3QZ9MFYCNnxZv+G5Kg8KM4V1+k/qmoCi6OwRl5mqfE6gIpIMevV9
	 n2vP5HvdN+KskSOyOLgTuRT7GjZp3ntP29wfFmw8upEYaUZNYKFwyp3uBE3X8MyXYRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuBP4K96;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3450606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3450606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuBP4K96
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413997581so1908045a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258781; x=1797863581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
        b=SuBP4K96YvdqQ/9LAoptOaCSO0vSSNOBwSPJceWfrEIAAQSGcuj856PvK/q9LcNB9I
         QVlmDufUh8076wfR7+MaH8KEXfgiLVbhbbAePwQDHjPjj4Wy55q+dGRoZNgEo3B6WxLJ
         WdeRiwYPfvb5J5wqq6Tjux0uMNqiHe/R+caNhVZXR3EEFwsNEbeC0VmKiM5Fp2DvJdH3
         Aw/uzjM9iBF734gK4x7P5QPg1xQDpEnUr0WDSAsfu7WKkoCVRaARDNdvOU9hDpFnABbT
         ryAceGHgSgW7frpR5i+07ISppidxP+S20qqbszxCjmxvuFogNCzuG5rhzs3zlErVG5Wq
         hfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258781; x=1797863581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
        b=AvYt1qeOvVOLf3wlrdqqvKgEl+Wv+ivjzEpt90G8fIx9YCbm6IjHgJ3Y1Qz5kMLJFE
         ewzwE/mSGcB/hxJ8ZvVtqFPC0GEjkiNkQNbGtO4nm+iE7si28LbTgFyRSts9JDHYT26V
         ru95cB6kmbaxJm1qGXpdBlTdZNO4jble2CqlR8ZKHDppqgjPE/ddkeJlRo2Tv9+tEHMt
         I1RVMSrvoHHwLkbSLjsmCscUl9c4SMQlSX5DUWeu/A4ynX6zmVgJRq1A8R/HxqLaQuBo
         vggysxvqLNIzN4oMLVNOg1aAz+f8dk6dlPKaRsL6wokFvrcKrGt2fEk8l/FKxU4CpfTy
         Iosw==
X-Forwarded-Encrypted: i=1; AL+hErFbnmsBr47EByOVWjd2TH3nSW2qLTfM4Xpc7HIpvHtHklKpApQvMdm9RE6K+xCueU1oPEOYSFtbri4M6Zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO3PuJK+yt60MWTFrswBbwyHCqttBc2NoTiRDjQfNWJEUaeVKd
	K3YDRJVqyigHhs/a8++qy3o7rLxxEPC+/uT533sJ9CN31xw8/XPWOgLrTNAEQNBx+nU=
X-Gm-Gg: AZFdTZfaVe1y0K5/aU+rvCqsO47OmRtYy3vORTwI4bO04fyFSTuITQm2yns8kcuobTY
	tZB5xa1xObmdYo10kTef+1asub/00Awj0ulkqxhQQO2U4/n6Ax89Wfgu2qXUvDgLFKjgUqIa6cm
	Qi64Ko9D1MDO5q+o1GvhGNK5pTFUPu6TbS7pWTsk1o66xSCQ9+6iqFRDYbdIXOGkqJw2n8DcXFr
	YKjJVQOLoYWQPmFTknzTXVeY9yWZBUGgE4s6OoDOhDS4Q42PuEdkWMkussSAQMd9v8PpateDDAS
	y//ViYcWhSImOYIjG2VfwKbbrc7qDHxcxUFJx+pk3VBkfIOBg+znMhfcCryoAtKEQNqg05YRKN9
	faE6cIZBKcgjRPc9Fa9an5cSfHSMUFbKe/6Ionly4ku7wbbL4bTK5OsuINGnlO+fVYL01yqb7RT
	ECbMxDp6km56MtZ4Y0BLvGsp6pYj+Xdx8nropuqeklSXhjTIa/qq/MLqGkoHQu2Kd5edwsGt+OX
	PL/tC1yoQCi0qgIk7RjuW04XzzNu/9oKfdOIrri2kf0vqQZmIPQHE3Ter3u1QS2RCBtxv93Uxti
	DP2HJGmB1Qcr42KMTy4bBcEdRItqPReF8A==
X-Received: by 2002:a17:90b:3c81:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b8e05dffc8mr4961110a91.11.1797258780862;
        Mon, 14 Dec 2026 06:33:00 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm10744654a91.4.2026.12.14.06.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:33:00 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Mon, 14 Dec 2026 22:32:45 +0800
Message-Id: <20261214143245.246601-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
References: <20261213072819.2694518-1-shingekinocore@gmail.com> <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026, Daniel Palmer wrote:
> I boot tested this on 68030/68040/68060 and it seems to work.
> It is a tiny bit slower (measured on 68060):
>
> Before:
>   [   66.040000] find_last_bit:               129455001 ns, 163993 iterations
>
> After:
>   [   65.960000] find_last_bit:               131886874 ns, 163324 iterations

Thank you for testing on real hardware. The slowdown may come from
the one extra instruction in _find_last_bit() from the notes, if you
built with GCC 10 to 14.

> Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
> (040), Amiga 4000 (060)

Thanks,
Tzu-Ching
