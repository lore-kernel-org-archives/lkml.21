Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533911;
	b=0NyL+bmVKsun2m1ZGQHemEHoNZR9EwHwo5AN7uwmkaobm3VvkC3pA5UrlKcvjlAn9xU/
	 vreNhCBX3Tj7X3uifWikCrq0Qi0QPV/n3fqQUMUo3/SB8lkuxjJBxduM4hFXa22rjZ18h
	 eviJbTHcqkNNS2je0RpWsF/fmZYJsQoCFOlAo5p1uW2L2ZpB2zZm7340ii/1/9eEjDJPJ
	 /AkgXtYxFhS9kCcHKBa4aiRDBNUB0fjD7kJr18UfLF13ic4ORLCFg+MemHd76EU5JoOme
	 1Wep670XQAJvKfZcjWVowsv5XnHX2J4eF/wWAYDmqrqfMwqWupxN5Fv4nvpNNsADUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=68fhfNhMiA0ZkXroPQUEkKtCK/NXNs2Ime/OIp5dYF0=;
	b=SfaxSuf5zi+4ot0ilyzrU4NOmeYeiaWzjuL2IVg4/hiUvu1KLKOkJIHTUv7QbZtMGsKp
	 SnA6yY8I240VeE2cgSL4vduUhiq7jp23FazAVWP17/t2xgVtR3vnDdrojWUYPsp7icZ5U
	 xAJIKNsL8Ipc4Wg8lQ5b2o44FRwTrDXU8gt2+UV9Kp+Z45+kZ6B7afWG4U+FCFxrFpMGk
	 bNDgT8BX01h6Dz87GlxVoLR26qAAsDR3lwKTxvGc8J9txHmA3bMWz4B2RfBtZpFnkNV2E
	 RF17ngw2NYcvfcvGgWLeG8S2Y2bjsliGLvCovrFrgjOJOQn85cqqwfOF5qOzUsPiwHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGcezWBk;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02A4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGcezWBk
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so9842305e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533909; x=1798138709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68fhfNhMiA0ZkXroPQUEkKtCK/NXNs2Ime/OIp5dYF0=;
        b=JGcezWBka0Jg24s+RwVPspvUmLSOfZ6T0otB69NHM+mFj/+I5Ca5Pywj3owIldx+KD
         gIoRf599dl5L64KMTg+HvF68Dt1b62Ie9MuDIYHNMJdN+jtVG0B1+p8yMfzVknxgJO4X
         1KU8jg9JbnvnlWHnVTC+GUl5/HjRfABZqEFH4J5DUqJxAf8YpNJwOrcW91AiOx6yVSrP
         tA+GY6C3kKex1m1tjv2y0E0vJtzWAHcXjpKabZ4tWTuibJQdH1cb7IDhy8GwqVzSb8WZ
         zClPe/VKbEKlExsAJUukW81GHAwkjQNypuMvNGeHokEy3g0bSAGJk1b9L2d22u6eV9CK
         jMFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533909; x=1798138709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=68fhfNhMiA0ZkXroPQUEkKtCK/NXNs2Ime/OIp5dYF0=;
        b=APYKx5llUfz4ninpce8XWPfpQwyChHmhjTPxUY7aumeh+9el9VAk2mMLdhXKXiQWzE
         gRaRVjCItEpQpFNr7Up9/LlPrgD4HC7AezTVTvSC27Fuxv5hAuEY/5qzk05x7ANWOLTe
         2O8aJis9PCfNfMVaV1LQWM+fqUIbW0cmsQA3SJFYNIGJdjX4d1QnIZHtD9sjs4FFyHJF
         COH7U978T0HMK2bOQW34QRFrncr1Sb8rct9H7JEvRjvxFeb6aD/LgxAEfEaYK+ZPsGkB
         dRZI7H7XLYr9jCZbgRS6TnzwVJK4EesVvkcenibZjc2rO7G+JLC+IrTCKcM9hczuH6BJ
         oQIw==
X-Forwarded-Encrypted: i=1; AL+hErHSUZp3Lo2uD+/F8RzPMiw5QddYKI89GDDV7SutdpTJCUtU/KeYBO0Iy0QvXM2QGakkcYVO+fZa5HnzLzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqO08RFWVOskJzz+qTToPTCUBBXfYURrDVNxfHuOjzVi5vfDD5
	3hWL5dA8SrQ0DduiQafGBIfIpa/9ZKhYF/5tzKKwgEV/TGZiGZUhpTkT
X-Gm-Gg: AZFdTZdpfFO2AuPUYDjf/qVa+rvRhKTcOmH7Jd03+ie3GNPSZfq1yHg6LV5rJZxWu9D
	9J9MWDe29v7Zu5ChS4ckrtCbnqKiIF1b2Ud7Z5B++6/BgPnn3hVEDkdUkCGqAXjMAd3ZpoDnNDE
	U7zSyjZo8l7rH07CpAtCcfAqxlgiY0b8pOxxIr3UJ+Ni4BnUcLXw5jT1n6TpB30eA8s5vhlJhOC
	E0r3zM4uVm1eHmsTAQe4Fi8mesqeX860HSjgAPXpg86RbP2E0XYiIudITnHtymW+pUiPTahLnss
	Cg0hrzGxdqc58clvC6YqPjJertCO5XSBR8iI9ujWKxvbZk77r48b7gSE1KYxEmuMmSt546QhcFs
	KtRGCbdUBDxCykAxc+HsSDzKKUHmXJY9ODY+3QLYd4bQWCuH9h1IrBEk+z9sSzojOfUjZ7rGtkP
	UalnqTdQJfm8AxzVhYr9ersXbldROG+P3VHgp3+0/YR7NyOnYUQ1YgECHHrf598AR/S2BjAhxft
	efONBP0qPmbGYo7lGNJdqLRUFzGXgyDPhkVIzz3i7WnUZdS++8ObANr8kY1D3NrotM69VCHy+//
	IjIogFHP7qxzwOEJiOTp647UR/innIc7ld+u+K5BdwY5IcUnZyI6TVyZUMkbeTu2ACI5iGLIEZu
	5xVeMr5rC1QBZ9hOA9eI0WQV+iDA=
X-Received: by 2002:a05:600c:37c4:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bd9e0ea1e5mr49011915e9.35.1797533908705;
        Thu, 17 Dec 2026 10:58:28 -0800 (PST)
Received: from thinkpad (79-139-186-80.dynamic.spd-mgts.ru. [79.139.186.80])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm199098305e9.5.2026.12.17.10.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:28 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: linux@weissschuh.net
Cc: luto@kernel.org,
	tglx@kernel.org,
	vincenzo.frascino@arm.com,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	broonie@kernel.org
Subject: Re: [PATCH 3/5] selftests: vDSO: vdso_test_abi: Drop the getres syscall comparisons
Date: Thu, 17 Dec 2026 21:58:08 +0300
Message-ID: <20261217185808.1276740-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-3-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-3-da2313f7e6b3@weissschuh.net>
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

Hi Thomas,

A small question on this patch, in case I'm missing something.

> --- a/tools/testing/selftests/vDSO/vdso_test_abi.c
> +++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
> @@ -16,7 +16,6 @@
>  #include <sys/time.h>
>  #define _GNU_SOURCE
>  #include <unistd.h>
> -#include <sys/syscall.h>
>  
>  #include "kselftest.h"
>  #include "vdso_config.h"

With this include removed, __NR_clock_getres_time64 no longer seems to
be defined for vdso_test_abi.c on a 32-bit (-m32) build on x86-64: "gcc
-m32 -E -dM" shows the macro on the tree I used (next-20261204) and does
not show it with the series applied (I checked at patch 5/5). If I read
the code right, "#ifdef __NR_clock_getres_time64" then takes the #else
branch, so vdso_test_clock_getres_time64() reports every clock as SKIP
on such builds.

Is that intended, since vdso_test_correctness covers clock_getres_time64
after patch 5/5? Or would it make sense to keep the include (or take the
macro from another header) so that vdso_test_abi keeps running that test?

What I did not check: I only ran the preprocessor and "gcc -m32
-fsyntax-only -Wall" (no warnings before or after). I did not run a
32-bit binary and did not look at other 32-bit architectures such as arm.

Thanks,
Andrey
