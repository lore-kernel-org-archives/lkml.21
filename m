Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276352;
	b=XwLkiTUYbKnQv4sPvzUBYtl9YzkwxaT4aoQrYzYe646VnJojDyHymmrbUeiHC7iyFRRs
	 kGZzkoCfd/NxzpY6OBAfQswbM53/nuDKJjmSL/Q8KxvREWtDn3YSq/NJBCbsXZZPWfXDU
	 d6drtRgjw+ygYzVo7YQEAy3qAsgmKuDS8X2BSxSY0xjsNyuStg2YBzCdo0tkq7NF0ZOPA
	 6EzHNH4EVo7brDW6n/VFpFLz0Oa/BcTsA2csLJptjJ40/I+vgcI10C84/tJuw+8xM2Lox
	 PjyPhUsMhsmOClF2jcBB1agt8ewm7Vjf+/YaW0xFpPZ+y6Tgl+SKvf0n8791O0cRACQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
	b=j8stbRkvkr16u7Gj7UNjOevdbYYyPpYeAzukE5SmVXhXVFg1wtV0PBizGhcbiCPD+3us
	 igauqJNQqw84ywVnpuYsV2FPLWyDc1mginwGTHsQX+US6eFUucaT/00LZqQIapZd3BgKW
	 DgBYS3vklb3kPn3VJEtTPKgCWdltZp+TG6bNtY4l4KQv6O00hH/4nRY1yPHE8Ey3vdDdD
	 OIrmB2zzTat8l84lot8xsRJmXWRATZXm4iY+aNXxQHhXFPaZPob1mTJyld+TwQ53J1pkU
	 JeL3q2gudc10eRAHqe3k1GgieaN/mqi5YLcSCfWQHoLYWt0ejtmiuAO7tFFIkSNgeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMmawjup;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11318606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11318606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMmawjup
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so27908985e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276350; x=1797881150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
        b=wMmawjupauu+4ys/3H1xB/8QgkSNkz9sAtBnD6rbbqdjCIENxwB2aWtKFF8Tlwucuz
         oqtDqciU61xs7xSl/Jm1Wd5C9nsaHHGl6S58H+zOORLgZMI9qK3RwnT5g9btoDrK+2p3
         a5eoyXZBWFqa+w3u/rNzSEnxcpE3HlyQBQnrgtoBbD9TGpfBIUO+giRzJ/lXhv3TESYH
         ZSSRigVlUeCOPoel8OToQNJRRJ2s6gutT7lmfESnPddR8oiLeB/MMz6xQCtwZliLZe6I
         4AVv7KZIJ0/nMwB3Shq9Fq5gdg19X9tvoewp/SklOGrW3H6JyBo/bbTVdtnYrdnyXt+s
         OtZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276350; x=1797881150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
        b=0X9nioJHNK6lg641jo+I/uEkeOA/gQeqla1txB62hct8RVwf+5WY2fKh9gD8IzqbR1
         pcF93fBoRWzUfiqlrpqidCJ/k+VP+sRp2rB0sUI7S0oqrlIXOLSueY4vZ+gFL6McvCTb
         PBu9HJn8t9THZmRE9qylap8jvw1VlhQegVevW+ZLNd4zxDTCqKlgdl6NOkrGIS1cH50G
         b/HJxjTu79EhkXm6vvHhsfb7ZreGLu59iKswy0ecTFnca88MKM9v8hkda/DSnAvQiFMu
         j5TKUhGYqoQMhBhfL74aIVfLo7Wq99ba8FhZayj/qfg7H4m5pmFqz1ghs3bRyxbc0ccj
         7TUA==
X-Forwarded-Encrypted: i=1; AL+hErEmteG9OR71WW4SoaqOiu04O8QRFpj6Tf5V9zXbFC+osIsUWVuOY36y5tc8QQrQmvMCEFBIub0XnSJEQXg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aO3h46lT7d1hitPZnD5t15z4esq5DflBKvpDh4RE3qYumJWPx
	i0wv1OgYLDPBv5j6uUdOU8CLVBQa3k7MNMeZ1aJgKKRgCHV9O1wjTdnR
X-Gm-Gg: AZFdTZe6uswh4oD4J7E8gNMyVM+H9FrwBbXQk8QzuzfxjVj3qFiLPL2kNV1BpiAtALW
	EKB8ONd/tHizUgTvuc7k0eGv29WZENtM3gmacf6JORZe4oHiw4LB3AeuwgZ+eZ3XvMpTWssLQ2S
	A2EWyvjyKdAhZzEsKzjqb1HAWXy5rZwZEQ0wk2rXfEjsUu/8H7/WWMmjk5CpkfN+jGhTUAh+UA0
	lZIPksVSPJ6H6zeWeIyjp+qH4gWrZM+ElKuC/M5vL2U+jF1JJteteH/0y7+z9qYSpFukW8M9NMg
	Ic07Qo0wuJ/2DwYoEP2qofT42KYOdCC2QrzPIYx6+JdpsE8K1S9Q69rOE6MxyGgaIHuZppAlHc1
	WthEJ9R5YGHfRIUvTUbJkCfge49VL+ZeuRQaL7FlkzpzILM08y/XzVMl/aeKLl6SXoac07jsG4c
	WTXaMiHltpyHfh7CHfBnta4Oen0lIwgjDKJbfSJgxt9SZVO/0tCH8H1aM7MDZdhZjTMsPJemw1l
	AorUWB/Z61Gr/DT1EJO/6tM+svUOL9FxYCKl4O+ckopfHhuj4Bfv8TMq08atNGY8ogSQ3Th0FD9
	cnXbMYWCkypqeBpOD4vdk0zwMHvCvudL073S4lBMcxw6+T82+ymZ90BgI7itpc0fPcMwFadSDmY
	lLPdpTLtdoy+110ly6+aBrQJ284HZzkk0vuloiCg=
X-Received: by 2002:a05:600c:4f83:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc368d900amr122364925e9.28.1797276350183;
        Mon, 14 Dec 2026 11:25:50 -0800 (PST)
Received: from 0-0 (host-82-105-235-134.business.telecomitalia.it. [82.105.235.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm12004095f8f.36.2026.12.14.11.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:49 -0800 (PST)
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: rafael@kernel.org,
	pavel@kernel.org,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	nihal.gupta@oss.qualcomm.com
Subject: Re: [PATCH v2 0/2] PM: clk: Release clocks across runtime suspend
Date: Mon, 14 Dec 2026 20:23:50 +0100
Message-ID: <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com>
References: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com>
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

Hi Loic,

I tested both patches on a OnePlus Pad 3 (SM8750) with CAMSS using
pm_clk.

I toggled power/control between on and auto eight times. The prepare
and enable counts for cpas_fast_ahb, cpas_ahb and gcc_axi_hf went
to 1 on resume and back to 0 on suspend each time.

I also ran three s2idle cycles with RTC wakeups. I sampled those
three clocks and bi_tcxo at CPU idle entry and exit during each cycle.
All four were unprepared at every sample.

Tested-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Thanks,
Lorenzo
