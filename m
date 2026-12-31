Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699089;
	b=sDRBTtgkuCKNXqeqzCfuTh8NBmhuDo8upidjaMBGFfxJumh5vQsHjFEY4JkiobMavTqO
	 VHB/B+YyyaFeVeqdGr7YN85PHJPu11gx2TL+sR0NcdWXIZ/MesUGIFsBQs1P9YQ/Cm7c4
	 NFhXK1wQT6gjjcmwUryMsNT2+btCQmnFoLCq8Q0z+aO5wfuq/uTl5VHXvxcIQyohZYIas
	 cwaanLb0rdJASr6wT9m4E2JocSO6ZJFkOJbXazIKkR+xSdXvCGnIICGV+GTHHZYpuh7kK
	 hqcA+bBbVM854W9mcZtnLrKRuK0zGRw9lSEYqjBvDAA9Gg+gXK/lJg8CAD78/Qt0XVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
	b=19Uhtu7kSIuw5yTjaXOUlZrBIJuGBJWcZypMf/oiOIpz7398boSLJ0W2nnF9hmd1ABTi
	 feJ3Gk4l8tZsge1rRHXVp6LlPB/4oLO52ceNLIeOsAigS6DjK/UH+96MjOLmqsZNmrmYw
	 5An2ON+kMicnJQwKKixQHawmZg0XMa5SYMycaWXEjEGPRmgAF1QpXVo5Ix8Ch5jK7Ix06
	 Y6EVi4adcinjtKcvKlJalMAUsVs14YdclW6plP4lLYvBCgysnYXD5qTtHJLmezg+Re8vF
	 8DU0iEH5eEUpWuvkupXAEU0aaeln1i1GmB9TWD9j0Gorw8Dm+kS0toojZRnVy1pq3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rp5dkRxg;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C123606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C123606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rp5dkRxg
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bd0c3dc3d0so451293a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798699088; x=1799303888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
        b=Rp5dkRxgLsyb1rfRPyCvDDpbU3DPGY+Qdrb2mybprX4lqC1Y2iAz7B6VOvmZQKo4/F
         AbuCp9n8cyaGJnlIfIrEX14axp77lBbVaozxhbR2yyFeHhARTjHcSMaBG/bCKolggB/V
         4UxJzXjBDbVecqs4N7UtuXg5b/5FRgTqPZDHQhuH3Gn/cUgDSSoAz8joigDFtbEBQiOC
         w39inEzYYj30Rzf4zJnMPvENon2faJxYFZOQTmSvoVoNtRvWBmfupJ3dl77I54lcDb+t
         F6uk8Blklkm+IIzE3wjcOfukDH6P7n/R/EcAjlWtuSpduLg51M5mZB2qFH/oTc2TuOQq
         18ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699088; x=1799303888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzGIGk6v+DAjSfNyOM96sMEo79aikhnLSYnTsghnJ1A=;
        b=IsKmgEeF+N5emL5YwqmAiY0zNuVQIYOrTr1vJQu3GViXJ4YXALTsNG8Cd3DNmcETA+
         gfa/V0c380Tn2avO8SXpw7EUQ+zo9BKmU9CZGu5GZh5LUNDJ5gdNrwU3hVDRGXLdLFBj
         nBZfNeuAddAU73uQPM4w7gJQ3HgQXCSlB4SVnA5SKYZu/aciDpuAR4V6/JjsXZi9Fy0K
         G7U19djTVi6uqxkHdIsUYi8dZW/lBWTr4s66a6kE8IGMVdufUhBCvj6mtRGN2cntYlTz
         H+yGvybe77RKDCldQkfFOblApdIzLReRmyQ3MBwwOKT3zPd6FgeOiLPXjIA6gt5zszUJ
         soRA==
X-Forwarded-Encrypted: i=1; AL+hErFQhjOPy9KsdQKSTTcCJpbuOqedStxeNMH2ZYZ97AGW7EzNXSBQYQ2pL0ZqiDvYSDO3+teZKcGHW8Spszc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZJ7a37e34rNJ/S4CGXNuad35y1da8xuSmn5U+6eY0F7ZlfqVP
	lo/4g1s8QxlNysjz0qaDNZWd5OPK1hon+U8Ta3Mkc71BNsX5DW2J190US4/S5raSsG0CnNtDrsP
	7Nkurc21eHs5xY5PR+8DdW5L+T/aVlbpKhA==
X-Received: from pjqz15.prod.google.com ([2002:a17:90a:b10f:b0:3bc:561e:11d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:10c8:b0:3bb:d322:7bd6 with SMTP id 98e67ed59e1d1-3bbd3228496mr13078952a91.48.1798699088156;
 Wed, 30 Dec 2026 22:38:08 -0800 (PST)
Date: Thu, 31 Dec 2026 06:38:07 +0000
In-Reply-To: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229112426.76726-1-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231063807.3712394-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4 0/4] ACPI: APEI: GHES: Fix CPER bounds checks and add
 NVIDIA Vera decoding
From: Priyank Rathod <rathodpriyank@google.com>
To: Kai-Heng Feng <kaihengf@nvidia.com>, rafael@kernel.org, xueshuai@linux.alibaba.com
Cc: linux-acpi@vger.kernel.org, tony.luck@intel.com, bp@alien8.de, 
	guohanjun@huawei.com, mchehab@kernel.org, lenb@kernel.org, kees@kernel.org, 
	gustavoars@kernel.org, linux-hardening@vger.kernel.org, 
	ashok.raj@oss.qualcomm.com, Matt Ochs <mochs@nvidia.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kai-Heng,

I went through v4 and the two generic bounds checks in patches 1 and 2
cleanly close the double-read length shift and short trailing section
header gaps. Keeping the Grace/Vera decoders private to ghes-nvidia.c and
rate-limiting malformed and low-severity sections by section severity
also makes sense.

For the series:
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
