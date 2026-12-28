Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493465;
	b=vKUxcVd5UtSOBebM9HiBOnXR4NXUQe9yEc5jNVoZb883t/7R+0NVdLVd2uunEsOctw2l
	 YKAKqUDmik9eqQYO4fQgkE1C0xN8YlyFV0VrNpBKgDVnviNYZOZe7Iagf3+kM3oZ3t56n
	 HjqiIA9HAhaEtWiho2vQ56XAjta4nxYCF6sx92H7gNEZvoGaZ+0dssOSr7ZXw78/ioCXy
	 t0G5B0Mt3ODllv0NCIcEGdqp7gRo2YcFwzRBTo+u1D8bEYSZndhH1msKZGMl8gGThYFxe
	 NcKI4uk4/YPk6w7tRbcEagBveyyO+h0UKZzelEPjQbZiLl4AE6UHleKT/lwXmMaldGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yo/8NcST0t5Rjo7hG6p/gzSFNyzz4Zp+Tk4dXI23amA=;
	b=lwMhBEq81gNJz8uGZ5qgRlG2Z9Uc10Oj9PwMg8Lg7VXItdj73oTXeTRc+HiYgZsAUaDi
	 R+m8b21orb8TwvSx4+URkI785d8U6LN6iFJMY/XZ51MCGKhmTl0c+axkqXkGVTJRLU3lZ
	 9PyqQq2t9trrhR9A1YOdYnb6RWRhfgjU3FMqygapYPmpEKuNoegoOPEp1nnJYz/1CfwZG
	 fY6eeK7psfAMinyqaY5iY7PJSO5pPGCm7TOli3syOLh3XjgKxeuaC+ay9uj9QFC5iD+DV
	 Pi+qGUa93f7wSrjE3QVJ7zVb57zUkxCZlED2UgUzUGJxfOrVDpKNtmh9ab23ApuLHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoMWeG0G;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F466606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F466606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoMWeG0G
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so8800254eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798493464; x=1799098264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yo/8NcST0t5Rjo7hG6p/gzSFNyzz4Zp+Tk4dXI23amA=;
        b=RoMWeG0Gfh5lNksQcfIvTQbDELJIT9MueV6TYGC8yhH38452TEwfCSpwyTAExgabYO
         ofStOqQLdnh3s7bpDqNQZ74Y1heW4k7pAdRqaEKZ4oZN4m0z/GgkkduUeBFJlYzgWTcN
         75frDRLYitdrvP9GShQyBfhTDgJr+Wdb13i65lvZILglv3mEIwLtDki7pGDSlOqYkGMY
         o89cdIFfkTkiOa0bDP8U3IX7x10cmZXCTbL2qJo8Lx2uj590qAQo2K/sCMSeedA/nF8p
         vNtvOVmutVQfh0MpxX/gUt6S/dWGHJo9EY5/Z33WaCJ5+J00xuw5hT5+nWw0bRtjAPf4
         1VfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798493464; x=1799098264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yo/8NcST0t5Rjo7hG6p/gzSFNyzz4Zp+Tk4dXI23amA=;
        b=QvQP+XWtH6Vpkh3sW8ycmXdX62J/entVaZ0h3+facYQ26OsgFzgKXwXFtrybamcvRF
         QFE1Q/mq9oPltyZZnx5z0N3oxvw44ZItfRbEy3bn1F8y+5sf2n2kxWhWPjY7oeGFMnp2
         jr9GfhW4Ifk2ywnsatPUcynTspJd0ecVER5Agj558hLQVonpO1DkSu2YuGzLyLoeZYTM
         Fvrdecn1HyBNkfKu1kfcCUPtG0KGla8sfpsQyeK0du74qGEgdMz/sfqPVDfNK2xI/S1E
         7++ObwRjoFBM97jwSSRBsVSFAAqwcrTZfHPPy51CilgYxH/nyJAhKqOFIluNrWZcrXFe
         MYTg==
X-Forwarded-Encrypted: i=1; AL+hErHZoXMRjY7fZHfVV4mEAUYsyIMF+YWHHHarGCJsqBbm7ijA/Vq3abWN+tPev6UJ0oAyDalkqggInXQD1Ks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMt9kXt6ss0wp3m/cDIUD1t02X2NOg6Qb8eaRjwRH3jqRCnHV2
	Ku5Q1A/koFhOsHZru7w0QQnvEIwmRTVZCFoA9KUJW6I6iBFiUkd5Gfst
X-Gm-Gg: AZFdTZenU+PtVP7v6JJ/kW3hFwuP+vl+enP+ayg2qnKJRsoSo+TJuNrSycOP2q/bpPy
	w3TxpgZkXgW2FclRRgIWtCnuVwesSrrbORn4kq7gQSYVgWwAYCNzbdPujzh7s5O62amvGnoGIh+
	uB+ByyoONrFpLgzKc5N+H13c3ob5qblZ6GTtF/es5PjCb9jzFmiqtdinQrdR2xFmrUiwOw095q9
	juIdivLcokCi/9SGu0/jnBKhUr1xmbSv0IkAu5WS9MomWmG51xMOrn6349XWzuY42+KxFrPv735
	o/FFA4+MAdXd3YidLV55YKgiSr37+9s5U9DVvkxJY4aphImwtv6Gzj5dKyR922bXVAUgQbFe/TI
	pR275SghGUfuj1u4iFr/Rt6b3J4GwvlR7SBsAQaXsMze+mwO38y+7fYSNqRAKrRBX1fG8V+z8px
	t4ZFlkrXIOOr/2I2VNzzg1H8wXjf0Be7NhqDhMlw5uzUqbBeREYiEMFeup0MnNAaJf9yQgqbOGH
	a8GtAOhFD4f8a5O+s7Tw09CunnflbVnHsYpc0HiPexu1O5e9XZjWnXngdOiaYMtZPuX5cGtbivl
	gFLhMPrxr73kJvO3Zq4EZWiNxh90RfsA2iW73A5KeyjdinmeC+HXgCo=
X-Received: by 2002:a05:7301:688a:b0:38d:2379:77c8 with SMTP id 5a478bee46e88-38d2379a3bbmr15622375eec.30.1798493464453;
        Mon, 28 Dec 2026 13:31:04 -0800 (PST)
Received: from lima-kernel.. ([177.200.204.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm44023537eec.22.2026.12.28.13.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:31:04 -0800 (PST)
From: Lucas Gutknecht <lucaszem106@gmail.com>
To: eva.kurchatova@virtuozzo.com
Cc: shuah@kernel.org,
	jlayton@kernel.org,
	stsp2@yandex.ru,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/filelock: clear the struct flock that ofdlocks compares
Date: Mon, 28 Dec 2026 18:30:31 -0300
Message-ID: <20261228213031.47320-1-lucaszem106@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228104507.3798137-2-eva.kurchatova@virtuozzo.com>
References: <20261228104507.3798137-2-eva.kurchatova@virtuozzo.com>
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

On Mon, Dec 28, 2026 at 12:45:06PM +0200, Eva Kurchatova wrote:
> struct flock has padding on x86_64 that F_OFD_GETLK copies back to the
> caller unchanged.

I see this on arm64 too. Without the patch, the test failed in all
10 runs, not just now and then. The patch fixes it.

Tested on arm64 (Debian 13 VM, kernel 6.12.122+deb13-cloud-arm64),
selftests built from a79543c10, 10 runs each:

  without the patch: 0/10 passed
  with the patch:    10/10 passed

Tested-by: Lucas Gutknecht <lucaszem106@gmail.com>
