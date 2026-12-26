Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307299;
	b=5YMHVnFGFoo3J+5IpGaeMgx7WYHn8jT7hCQskSaJ1Sgomp6SQtp5NXKJQE2EOrw0ys3v
	 FGBHVfS10tSrF1gF9W8sXbbsUHPjjqXNfHjdlKv2JBjXz+nnqzG98oBni1J7r/EUsC2dA
	 kHG9re47Y37DSa05zJrnz6d5Y9Ns/HKd9vq8fRvULRQm3wxiyF/gJfX1BuPE9UYNrHG8V
	 x9aFqBbLSgQ0GRbnoFCAXd+I9FiyVk+ZbpOWx6LWUJ0m506A+yeO69aieQsTRywZbx8rj
	 lqquYWMDnaT3FalNqRnWZHkKPfNygWv839i/YHPl/ixSqH11HNYVMuT+AkKboKzc+KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
	b=p5mCJl5YSkyOnZc1UT8zAUp5B8aILpuIKRHymQ2YPG6PN2BAIBqUY+DkwVqPuIZBdTwR
	 SNuvyXxFR8nnKQbFmjdrqlPpJvyAd2GUGN7Bez38fnDfbt5eXCtYYc5gVMQQCHQXX0da8
	 e38nCjsdv5bFW1Uwz3rn4uzvy3joswAUVvR2T51klOVjzAr60VdfoIidPxMPk9sGyWomr
	 mE7GKi3FTIjJkKyqUi1UYM6FHElKjaaqxbsU7N0Hlh5JciG5Py4sl3uormjWqtizuq2XV
	 2Eqf5bohqlhYwXAEH17nnjTmmGsphoYoNd7q4gWWbmIK74QbTg7IdTHdsPGO7w7eEpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ4H0HeF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB61E606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB61E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ4H0HeF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1325128f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307297; x=1798912097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
        b=fJ4H0HeFwJ97G77syk2DFffrLyqt7sXlWo4PqiNgOcrorvzRvaTlXPgP2z8FM6tk15
         rKRrz30LJdX1TOx93utYOXNJEeHEsvdAbaIlVMCDP1OqwMDYwBm0mClrGJbHbEq9VXH7
         XC4vFGjj/auVDEodiXDYqjXvp96adLmlFaQKQDueEAOXuGLJnaAR6CTm/FHH1SrcWgpE
         pKhKOTySIsW1Fk2JrKkJIHqhAuZvb1fSqD0FkLEnAAu3zrmOQ+g5ZuwvXWqptWauYDaO
         a5UiRodeEAdD6WS0B1CYeCwhC7To0KDDjwZ/Ild3C4VRhS4OrjSVb3but0koBMy6839s
         xBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307297; x=1798912097;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
        b=ECbIL926C8h070MpECh+VOQdyPw5S+uoJTs/RaeyJ1Udldsyc07HmlOl7jtzld51WC
         TvjcxVGae6FAr13cGHNoLY1ahOOL3/enwV0FSCRS0MvRs39Id2BO1V9TM68bF2LIXs38
         yUJa23evLamxCQbxK5bhuKD5IuK4P53+QEEO3Edk9o7+gbz64pYcNb2Q+M5gTrJqb0Dt
         6ad1BB49yYaLLpzbHFKspMqZqNCmns9/LH7EIn/WZQo+J++8IY91ljxhVIpl16KT2E6E
         ipX3K9YgQM3iu7fytRYArjDgDDXUlFfORJjBf8AvX0YlWQdKm8xPg3Wmn42IIkrPq3Bk
         qhVQ==
X-Forwarded-Encrypted: i=1; AL+hErHDdgtkEb36SaGnbd4tW6+VA6FHuHp879qPxE6GadJOclj/Cya3TdGvQ/JysCkEIvROdBx5sXHHut67EBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTVhypoe2EOpUQmB2PQjYRQso+OctzJ0cJaIeiIeaMCkkDvPL5
	G3xBjkZBxrWS6XvLBzI0QLFMzlGUXB8eZX8Sbsmu7F94uAAwmY96CTyQ
X-Gm-Gg: AZFdTZd9PvsisoHKVzpYVe/yTJlnbW6ydaVF82jk3VY8DcJQtGxKF2pGEsh3PLW1YpO
	YeAaCYJEHj+ZT8sRxlYssvqZWYmRAuP0uBKVumFva60mLv8w3lNx4h5hMyqvVkbegnJ7oR4Trhq
	2/hva5UpD5vkNya9a12f3arfokBNeut4EU6LpXb/wTTSCQBl5FVGDag55StdXdPWk27UxsJjzud
	FlfiKtV+DA/2ZCtEYcRG9FeNdWavcmqGms3Q029SqpK/0FOccB/9wmBr3+ddl4VqezMjrSKEvGH
	Hrm0AXcTrH5BGcnddHLyHnpamwnPeii6VEGIpTY8OiPyWzERy4AW3niaUbSkmdocUKbldOc/VLk
	n3bfuE7SVwBHUl4Pyf/jKA/kJ/F7OD7I7GTnEti5pbYqHaQFzSegnzIlYD9uUjlCZtxgpalSjop
	6521q/nTEIm/TPqrSEEsIYe25shmZSRd7T72FL+usLvTyO/XuESvGtvd9u/mui7nVY3J49xdZaN
	Ee3A12xyneRutfNu4VTs9dGr9nd4JJUYN/ICEGMHXPGjrL2RCS7LCcnv24shUkRxXcb1QGWXURP
	DNvNEIpAkkMExwQpwqSLnaztlFMAo60aeEvZsAVFLMhKyhuynfAlIXa9p9Jx9TRFYG9YY04SYIn
	a3WletklVCFX8qDE=
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4f00dbfdb24mr24961516f8f.19.1798307297199;
        Sat, 26 Dec 2026 09:48:17 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm43351206f8f.1.2026.12.26.09.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:48:16 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: srinivas.pandruvada@linux.intel.com
Cc: jic23@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Sat, 26 Dec 2026 18:47:49 +0100
Message-ID: <20261226174749.162652-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-3-igallaecus@gmail.com> <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 10:16:49 -0800, Srinivas Pandruvada wrote:
> Suggestion: Use check_mul_overflow() (from <linux/overflow.h>) and
> return S32_MAX on overflow.

Good catch, I'll do that in v2. The wrapped product happens to always be
above S32_MAX, so the result is still right today, but the code
shouldn't rely on that.

> Please check this path if there is any side effect.

You're right again. From a quick look, it seems there could be some side
effects: the limit is saved from a readback, so it could be lost or stale
on resume, and it's no longer applied for unknown units or exponents
above 0. In v2 hid_sensor_limit_poll_value() will write and save it
itself again, as it did before this patch.

I'll return -EINVAL from the sensor hub in patch 1 too, as you suggested.
No hurry with the rest, I'll wait for your review before sending v2.

Thanks for the careful review, and happy holidays,
Ignacio
