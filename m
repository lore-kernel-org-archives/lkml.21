Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732944;
	b=jejRVZLhvIzeti5si8ZInzoTro3sdBlxj/6x0mIjTXoDU+lGG4g1Pcn49prJn7uoQxuL
	 ImXhyCqoVZKnIP2WG/WYacHg0+SbZZewCJck15N3RWhSQU0+Re/K4XDo/oyyRXQa8a1gY
	 jHvjQr+A9u01Qn373W6AuxoQxTT/ToHqoDsCrAlHUd7vX8a1evBqldJyGZ6nudBpcdzGo
	 xcw+o0T732noMKh8PT+kjVkIEdzRLgdFqwh4q0tQMoCbPmBoU9DgwV92gKdB6H78GmuWo
	 ncosS9SQUnEAfeHOQhAn12oSMdxSVA/ZRNnWWUeB8NqSrXLc9pKt0jsVkQx3zC5fgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D+dJY7CqiHk+EcmmQnetAQk2RrrV79aHYHVY/ng8KVo=;
	b=iNdxiX3Uru9K8w0oKL0htICKSDXE6irZ7cyDEOGDR1AeOvHYH0cdAzWpmypWBNnohtnQ
	 lPqJOulV3nG84aFmscRSjdd4S5Tw9Fv8hczviw+un90wEvG7AJi3p9X9DP1WsPQSrvur1
	 jnIt0800OZptNltSXSqGZ1i2nnUxBqnjQzPN0m5m5xQyS+xuyz7BeYLYpGSDuRZTvJDrY
	 GeW4qU4pFvRdnB6N2bR2QPH9t5ntyYYngGZCeXrkoW3evQd09DnxUs2GdMeP/dEqntc53
	 4XE8owqNGjKeLpdg6mCI2q8LMmB0y4Py5kbsa6o3NSY+7dUu2BA/NjMrV2v9ce0Xpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsIq3l2Z;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCF0606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCF0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsIq3l2Z
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so51094355e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798732942; x=1799337742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D+dJY7CqiHk+EcmmQnetAQk2RrrV79aHYHVY/ng8KVo=;
        b=xsIq3l2Zv3Df7gdwK7dJhp9R052Q863fiNgkhG27nuMB7eC73p6VkWr9bIY4nQn/EV
         1ygQhjMzsTFe5UOvUdRIX9b7Pg6Khx8pgujrsH5Fjn3aneIkKB86dGUqjSWNAdUcP4Mh
         OBR9ypIH6Lk11LEvVTnfwvjJWfOKQWXLPOhNIazqjAVfs8Ug4BDRv8z/UYZiNw+BKuUq
         xAUGO8Cpvo19Ju+r+ALtMm9n+uVlU8ZdAs6yBAq7uFXLKQQr6BAWTce+Xiskp/GKnB2/
         XOvCGgKwGmF3tvQM+W54WlzudOiKoUBk4EffVeNd2gJAzCUqbrBh2syIp3W+2X1FmgG8
         c6Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732942; x=1799337742;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+dJY7CqiHk+EcmmQnetAQk2RrrV79aHYHVY/ng8KVo=;
        b=t2FhsKVe69h4Oz7wD1634uk3aZTTBe0lsdi8wTpOZYIZMNdk/X/su8363/eGEdsnwf
         q33o2X+C0kNTCn10Uu/ZFZBjnxsT2cP7H5jpL8OoB5yb7wy6a6u8VNFEf2zna/Z2uv+t
         Ic3r/z7x1R0rvxUbHGlvbcZ0OmQp32vnjBF7ns666Erf9r4eyCJKJ0c/L8UgJkEyS26S
         eMr4W8MLrVRHKy7NNVImzunQootY94LIC21bfwDBCRcfYqcgrjtBKRe2opu9pbN3tsEJ
         x8+SD+czMXMxA4JfeLFEZfb7ejiSr41QhVmUajiSkeJik1qUGOcrJHHR8nf+qKCvpBRM
         0W5w==
X-Forwarded-Encrypted: i=1; AL+hErE4J57sxR6y8qwJ0+NxKFs+4/UaSTMFe37Y5KKxLXTg2z3xIWrrbYfyw2U6e7xwm45rLBHSOUYSD089OxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaRsRFD5ta1depO5cmhzE8a0mBuI2TTs9Ym36dXTrEiBqUqQow
	1GhIUoAQVWGqeHMeiLv0pWmymJ9AH4HNlmit/0Tm+2cc1ioRquZ+3jf+q6pczMZfWuTyjA==
X-Gm-Gg: AZFdTZdVmFOgsaRAhOpBWuFg2pT3UdHzr+MjYIZE74HxAEkd61p5Y+Y0xZVuDUI8SFl
	IfEkQcrnUGGxeBJdAVh6GnQ/L9Ls6DZwXYLYciSj1pEighhKqvuFartfh9W7AT0zcBkE9/v2xZU
	vkfG+hDVE9tj0bPNJFJNdyr8/s2X0PHGcupLwsxtv4KCZx8ZvJoAIFcMtPtpbjC1T3kCTSg4o/3
	i8mOAoSW4MlB0hbeRDWm2KyoSQKoWjBLpbxs5VfK7cwkNs/gw/VDYiea0Ub3fgiEPQKPyhdo/yy
	H3ph17AIWtGyYDuCF/v85r2Ia5CrlwFqO4rM4CcsQxbn+DZKaOUxSGb0KfLwiO5OYaPIY2FPZ1W
	DzDRgC7dhGisieqCgj/bXvzYoPdedk6ul8cBqSX4yVk3RQZ3oKRyznnyrg5N+1DqYmMAKxV7NP0
	F6xD664nsiNKbWcBK+Rfn985VcYwQiQzcUAThKqDdxmyDu8MXQCHIlB43PAPVm69l6J6MVXKe5k
	BTrdlhn8He/wAGhR6VvwluEiYHVQ3ktKVVANGcH3h1H5FIIuwVtRP97Z25Uw0u8RwAHN14uw1ax
	Soua6IYwF9hhOUGeZ+m9UEXlkEb6Y4wueCBZrE4HYL1V+3HsamS1j9a9Chr/zgK3BuB5dZix+tP
	wfaU7HD2MGQ9BYpuS8RrJGs1NBOLF
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr516530685e9.8.1798732941940;
        Thu, 31 Dec 2026 08:02:21 -0800 (PST)
Received: from Eyup-Cans-MBP.home ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm934860675e9.14.2026.12.31.08.02.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 08:02:21 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: Re: [PATCH v3] signal: don't wake another thread for a signal sigtimedwait() takes
Date: Thu, 31 Dec 2026 18:57:30 +0300
Message-ID: <20261231155730.29916-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
References: <20261231152316.83997-1-eyupcanakman@gmail.com> <BFC0DAC9-6A25-4930-A611-9A92B8895C03@linux.dev> <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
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

On 12/31, Bradley Morgan wrote:
>
> Why is this fixes tag needed? Fixes: is for when you **FIX** something
> that is broken or buggy, not for a improvement.

It's not needed, the changelog already names that commit. Christian,
could you drop the tag when applying, or should I send a v4?

Thanks, and Happy New Year!
