Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542202;
	b=x7WvDXAeyDHUmKYCA87Dvby48hlFy09yag1SV5U+XrK3MVgevZh4jxSoENQlvm9RTnYi
	 JR9QjAm5LrTU+GNL3OjCuYB0OtLSvp7yaFFf2/qnz1XX/vxcJYH2MaqzXpEi177Hio/NG
	 RPU2SUIOq8WuqVWGpPsh273JYKf/W/4KnzAumSiu1uuCLqIY2Nkrc2Nt6bEwXs30srtLX
	 wMxuvJD/RvTFmrVuzUIRD2Urw0KtBjCB4YK73+HHYEGjgDvZ0ytu6pIGxaFjnbGDtsiZA
	 f9uzVKM9e4YT/Lc8Rlg8e9gvbzQqPfCSvvLjLFxSPRISNAqK/M4YFAZUiVjvH/MwX0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=16baFiFAsqcaicjEQPz6K50nTJ4K+LvgMv4HiVUl2Mc=;
	b=QV/MeX7W3GX72R3XWS9dVre1Q9kQtfATD9HsdckMEw3EjiYKmBWHhqIqZ7YILuUkFRlw
	 k/eK6rHsJFaQV5nY6MK22o9JN+Ahd3YGIUTqdC2lPTGZImt3xSMp+xd4jqUW5PHcRkuhE
	 aZRmYODUPrZJtCEE21bWm5SZzs8g+pngNDqEorG/afDIm537EhKmVh8jCD0DKA9ZNTmGw
	 AbHTfxdimZnWiPSW6ZFUp7VTtoltDjwFpB/Lguy6bTaqfedSxxOlwIdteMzmGlZW6WufZ
	 q22DgbOPwXcgfLgnJMYiHYX4OZzvwQcF5PxLe9JHkNS0eh/jzX8T7xhdVzDSZ7nYNog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMz1rnAF;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF69C606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF69C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMz1rnAF
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso867079b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542201; x=1798147001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16baFiFAsqcaicjEQPz6K50nTJ4K+LvgMv4HiVUl2Mc=;
        b=QMz1rnAFi7+uAyanvn7EqPbMdqd2LyngXoiaEbV38EegiEeyUAknNxabcF7wfaD7VY
         PLATSowHhXTJb7NGPSzi+CCtLmmXz3sx7GA3U13/SHyqMd0ymdVOwXy95XvKcDdDSSGA
         XoPZHoLGlRnvzw3tULLmxJFjHiQ2juCzdVqPhQRRTEIuWdkOSRGqO25F+ctu4gRbLDW6
         hcCzjjng40S5vMDaYTOeiHqt3muPShreg8/ZeN0l6fhb/GRSNl81RJl0EHLXSazmf+rx
         DNbLLtE0ye7s1HUpGOkZerz+Uaf7Yi3S1+JAg0OasfzM3g0rfW/+VVVG6x4A+rE3CENX
         F13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542201; x=1798147001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16baFiFAsqcaicjEQPz6K50nTJ4K+LvgMv4HiVUl2Mc=;
        b=mybfNg6ugHRXM2q0IudQj8s7jySbwglTJGA6SE0pJpZ3fRg1S63RZyv1RNjvjvWia3
         3/5JD1VfiCKPi4WNZ3rjAS6MrgSpjP6cQ682ECH6Q6jIOp+ka6U/q/o+aZuDMUzObZYe
         6pfsGLfePtZHMKFv3mbxFxRCdn/af3kzcrbJ6w9j/pWTKeavzxwhlJhfybT0wnMG0Cpl
         hxH1cVHTkXvvl/6HhFolaqx+LeTDKsRM+drzbVmn78CSkd1qWi4iop3AP1dDawqBGkIB
         kTwwToqYwT0EKrO6sPbnHSlAzif3UMaN1LjbemYkG/31UNL6TON0ZfBMXAat6t/t7oKK
         iX6A==
X-Gm-Message-State: AB4q+uFXTMbdL3m88g/BRpKGCkm8So6Qrr6oSajsnrYxTcPXYlOjd+Mj
	Azuk5G9NFpI7wVeEta5XCUDYbdz29qxc1dwG1salJy5IbmwKRUA6KZHKcBlvHg==
X-Gm-Gg: AZFdTZcB+uQIGeewg9CWP61CIhoPDto9NrX7Zr4MfMKnUBP46ynncMYBUbimKDc/TU7
	Vj/iXHS5oJ1B2z5qslIrSrRXYtRla/H8LRoQngGEhNPAyX2MKWv7HeUE8Tdkl0Ej8pxbjgLbtL5
	EjbreJrL4qovvclAGA0FObj6/3gTwuKkHy9BRcXREd2GEeFUx/4MK0o6+5NPiN2EAQI250g/5kO
	LgLR+ZAcBPFjAqoY2Qy6taO8IO1BLjBbAbwWsOJLOnA6tlK9oyHDNUMD4f8vKM7pBA+bGTZ/QvP
	CRPQkuMK7Q5+wN8SGiHYv4qN2fN8fTempt88UjK1JmL50RC6kwispz2FewNjuXJcTjhjwDdGNM2
	i34ejA4qmbC8gDU2YqcAHNuEaOEmvf/9Ewemm2WEfNiYXDqerKetZMSNRAIzxAsMp6lcanPIS8Y
	5DK2kXOluhSYdNa8pqiBV4dZXEyKrUugYHsXc9w07uUV+Z0HaxS/1PtkDHXHtlPasX3k1obVIF5
	5nO0PWzZBv8N1yS2N7Es0Khf2i1/nrJUJlKaCCeqxYb1qK0WmLFfPU9kelZKh4BUSZ4Z0j9P8To
	UHskl3ylf4f2dVau5++kxw0Nje6SmqxLJymeQoYKyAlnvunl6WKUcKrvL0CN/nJlvPU9Kyg8
X-Received: by 2002:a17:90a:e7cd:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b96f55b4f5mr2442178a91.3.1797542200816;
        Thu, 17 Dec 2026 13:16:40 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:13:cd9a:4afa:989b:9f70:8364])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm8729601a91.6.2026.12.17.13.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:40 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2 0/2] platform/x86: hp-wmi: fix power limit failure and introduce board specific quirks Victus 15-fb0xxx (8A3D)
Date: Fri, 18 Dec 2026 02:46:00 +0530
Message-ID: <20261217211602.24441-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261025073406.10085-1-nonameblank007@gmail.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com>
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

v2 changes:
- drop dedicated victus_s_set_ec handoff and switch to flag 
  ("platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
  (8A3D)")
- introduce a dedicated quirk table 'hp_wmi_board_quirk_params'
  ("platform/x86: hp-wmi: introduce board specific quirk params")
- rebase to review-ilpo-next '14d4d49ed486' ("platform/asus: asus-wmi:
  Cycle platform profile on Fn+F (0x9d)")

Sourav Nayak (2):
  platform/x86: hp-wmi: introduce board specific quirk params
  platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
    (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 71 +++++++++++++++++++++-----------
 1 file changed, 47 insertions(+), 24 deletions(-)

-- 
2.56.1

