Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797729614;
	b=udeoZc5Ll+rG8ZPR9YRJ6lXcE6KiuXYrj4BMNqlSn3o/S4GsVTXW+XLeJZ6I0jMuqkgf
	 5HGu8omp/XHAE5atbY/DMdB3bAFEmxDSNh8TxCBVUNdWy6k5DB2/hMsbo8f+VT36cOc0f
	 8fK/uJyJQiLM7ZsEiOV585zli/zVKgA26h1b1uBkspOHdZwvhfR+D/2lCPSF6CPWpyxaI
	 K7OlNbfC5FcsV8XBf6BzuJOHSb2luXP7iME1tlDiPm9hquo0KaK9vk1k5NTTeDUG6hzSk
	 sTlzwUGz06gmV5yX3Tt/I3ebxR/7iIrJOJ/r+rVjU7qfvRQrBITcC9SXiwH8FlPHEqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5zsmP2INJymP58EVB1tJnToxxJgew1iUsBN+v+/KKXQ=;
	b=CDtlKiweNromUuOJju6FNnjq18OvzqjdLKBuKpikBQAh6vpgNLKrV5wC7i3U8ai0wsyG
	 rIX7WHq415sUg5JYxhH3o0vKD+sVemfw5mzI8B9IDUCywp9vdpQWgI2zo7aWZuES8Ik0Q
	 bvgWGH3W7kIlO4edQ/ZQdTTueoLBljFn7nXPQYfDfhrvP9SLP08dmgXd/0i9soWTVU6Uf
	 5lSf3BIw+33aMdUD85c/Wt3TkUCZO+8o+XSqSAXYCQGjv/VkljsQLi5dZE2itb4zcAKYD
	 xJC2PubU9w2Qxbas+5ezjM1kPjwGaVqZzrnwN7YQURYu0/mtMYm0LYNgVoLqvVfP2pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS5UURjf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9C5606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9C5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS5UURjf
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b5e3f5d364so345453c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797729613; cv=none;
        d=google.com; s=arc-20260327;
        b=T8GUSwuoR0Fm7o0unfnaUcfzyvqPem3u87KL1jB652GEWegNo5jhajIVZm94pqdiID
         9qUX78NXJXDRmICyvEbpbPKXoVrDs560aVIIWOdr4xCpk8ai5r36IfXXd+zlOJwEbyol
         GJo/ZireE82ja1jbE6axQ5S+jeEEoHzJUvbqac2Iz94K970qi9w9n/ON84McsVQ0Ft41
         QrLDLBv1npjZNg7ONiyluwzGCX6W/ZWQnnfMKen0sZXVn+nqRCVNltHiyn7as+hv2RaL
         jhz0xJu5pe2dwcLPpPvj82CduRUmap7Vo+S+IfVSf5jP4lIGfeyS89Qr4dtJvMFid+l4
         hkfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=5zsmP2INJymP58EVB1tJnToxxJgew1iUsBN+v+/KKXQ=;
        fh=m1tlcCw+o64CrAlnHb9MpS9S+kJP0g/HjjcMzRb/3JM=;
        b=rd+rel/1JQH5LkQIQFGWaOehutE92orDeiqyvh/WqrKZ0w8PXmnp9o29/oIz3vrbvZ
         X9Uwo9QHkGnArH9RU4mptMB/YXToolELY+zVbDfYWCNMDOEz7oja8Cemev1l3mNpr3XG
         MWKBDGQWU965xw7kq9cvonYmivj9OUg5/uy56UxONrMO8qgYAGkg1VvEPuEdf2R5gNc7
         y31T3SdX94/SllY18oURR/yxfUHByFp57D7uqCczxx1wfG+mXZhj0ErKFtnDxNWXqL1u
         8q6wLc8LOKEkf44zH8njp8tojkAO7MAbaUTrsG6NLwZKcSGGXGIf8Kx9Lee5Hje1nSRX
         ZgOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729613; x=1798334413; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zsmP2INJymP58EVB1tJnToxxJgew1iUsBN+v+/KKXQ=;
        b=CS5UURjfQdEyUbVfp/UDFPUPnSQwaQjM2wC/xYxiLSnkDi0rMHAN5qBtA6XIOS4Fhv
         U6kRxz95YXcjXoXle9AhYB/y+y2EU487Lh46a3tECZY9N+ek7TN8NJdCiahiAg83QPhx
         +UIeitTH5SvgLU51ODpGUjg0Mw0qWvD8gfevWbv447PT3Cw5IhA7fQrf7FqmrROlEzY3
         CMiiRL/EKzxKyRRXJU1gTK/R7tmnE618WdqiSEHNcAGPCUt5JKQuWlGHtnguXTfoayyA
         24WvwrRgUYQNk4ZpKJ+YIRfMF177LNSjPCXQpgdwELWRFQMZWGiqxXwk754WWULVJFTN
         JHvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729613; x=1798334413;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zsmP2INJymP58EVB1tJnToxxJgew1iUsBN+v+/KKXQ=;
        b=d+Os4NV3J3+tSLFU+QGeLuJlcuOqWhWMwEPWcDcKPz4c5fI5h+t4csqlB2SN/p3UWD
         PYpmFYyQjmp5bRZypPbD2JR6NWOTQU3sDZN0PS5M7urCVGhkms+IgTqDXwLOGjqaRw0e
         sRLT+hx+hhLI4DAnIxTOaPntYSrdA+SgtBf/wA3MmQqzjuG/1E1tlwQ3LxJZFi10u2Uv
         5O9B1odkorO9PLVqb6qteesUpu3uC4FQTOfAtLhnHVitRa9PGS+opymA10jKhgDpvdPy
         RsuOvsUuDx13ItwWHtyT20TScWQfpUChkxrt2jlSgY63KXHrggUD6hkOvWidIuV9z2ln
         ShEA==
X-Forwarded-Encrypted: i=1; AL+hErEBUvOhTi6GgCiNAuD6m+zogTrwY4yGRwSga/rMwE/vU2vkKqRCLFX7YcxANzI1LlUTGuJvXIX80YCCvDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv+u2/9h7fb2v5IaX9ei34tstnKDbp40yyv9oHvPg5/+AlObKg
	4r0Uwb/19DzjGhVrxEmImMcE5JXnc9OnlYsfSo0Zg95+rPDOfJHNm8qu5JRTeHOXRuh6yVAEGbE
	GY4YHY0HT5VSr0hBBOQmGryj51yfELI3akJZ24yWdTk4g
X-Gm-Gg: AZFdTZfI5gO01ZwuHNZBKdGuw4xNYSt9cT4B60enW0ruReqWUaxt455MZaH9xNxtstz
	ee5yYrHchJolQjSdHWPw1zXzcFGOzeukMcD9NQxubEay7UKHkH2sEtjQ2OOZv/XiaO5TlCtGy4/
	g77q7y/2vGhc1vRIOYEb4IfkEUdSIdWmr88pDYQs7tegQPWLO7oDYJI5vIEn9WYQGORa1zFKMPL
	BHtra3qiOXzKbAuvDsuxmeKdBsUyNYbMPuxy4qxGU7G5kLe77B2E/UKek7hDqLLD3TNlaT5GVE1
	X5DQ7x8yeY6EnyDlV1BJScD968gQ2WciFIZeTKwhRfzFSSxKbNonUOU9WdTlwlmNhSL1jc1u3e4
	YPEbhSXM/urk2nvxaArVj33EGSYnfHk8Ho4vBLnOwSiGL1ExQqn0zeNIitkw=
X-Received: by 2002:a05:701a:6991:10b0:1c4:2ae0:8ee8 with SMTP id
 a92af1059eb24-1c42ae094b3mr354844c88.26.1797729613371; Sat, 19 Dec 2026
 17:20:13 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 20:20:12 -0500
In-Reply-To: <20261217-misc-issei-rpm-1-1797493497@gmail.com>
References: <20261217-misc-issei-rpm-1-1797493497@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sat, 19 Dec 2026 20:20:12 -0500
X-Gm-Features: Aa3M54omDSm2ggo6UVAiGpRLKZcKBZ8kngb8ZT8uD5G2-ndRWrMelAecqbjdgo8
Message-ID: <CAFJmquBcWh4CRo1f3doVeNbvAjG68ohVVSMthHzCbdMCntqVBw@mail.gmail.com>
Subject: Re: [PATCH] misc: issei: Enable PCI runtime PM autosuspend
To: Alexander Usyskin <alexander.usyskin@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Please drop/hold this patch for now. On closer review (including Sashiko
review findings), reusing issei_heci_pm_suspend()/issei_heci_pm_resume()
directly for runtime PM has several issues that need a deeper rework:

- Autosuspending calls issei_stop() -> issei_fw_cl_remove_all(), tearing
  down /sys/class/issei/issei<N>/fw_clients while idle.
- issei_open() returns before the asynchronous kisseiprocess reset
  completes, causing immediate ioctl calls to fail with -ENODEV.
- idev->parent needs a reference across open/release, and runtime
  suspend needs proper IRQ synchronization before entering D3.

Sorry for the noise.

Best regards,
Qianyou Wu
