Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798865343;
	b=ZWJXgZDBNlxOodRIkJdg0myLR3k3HDkqvLwc+NilofrP7FpQzJEEk4mcg4yyWVJ7gdPZ
	 Jk6ms/9D70X3n4NnKKBopLYeuddlYdSjuROoLyAXjVJELr45jXevIGFHED8MtIvFt4Pfd
	 66GN0nPpfFHQKZFlb0S2wL/jfLNRyQQVXK3FrnqIli7z/Uv+slfk2gd7JS8bPbjDDrmeJ
	 J7qoVaBWNnkpcD700CnD9hAGZ9mSmxU7u1u54jVbFSn8WPnjOmp6Hs1eYIKS8jsPL51rQ
	 ZxpCddREa8CBbZq4LbqOmqU6PgOBQh8jMfkKX3O7Q9XmcZ6f5eHCxsv/c3/3ADpb2NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
	b=SUgeqTMBSKM5qm5pJ3f1EUFluk0UzW/ZM0+lQkVinchdgLOVTgBNp+2qGDa3VsfB7tkB
	 4J/uQHTgSrybmL4to/El0WonkIZ31X4J0InNNv8jPsFwtliTaGIlpDM7T9n+JQ6v1XbiS
	 YqasDaM0I9gzbG/09FIIya/u0Jr2WzpTSZhKqfZYQltAaF38rox4igXzWpObdP8BPxDCe
	 RPYypbIUcRO43kGN73WrSU+L9fRfJD02R019TB6V4JFhuwDg/CCLMRQU/pjlC5oibWu0s
	 Z9NuzAtKN1YU+VHTVKWlfS/TszRqOWF3bzEkmaAFePO6NZGTfxVUn8qtDc1OqgHpbfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0GQwJUh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B2F606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B2F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0GQwJUh
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f71330bc20so78073375ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 20:49:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798865343; cv=none;
        d=google.com; s=arc-20260327;
        b=k/eKC/SJ+9B18lkEQw7RKns8yyQyylw+PYt3O7fRk8grUwBf5LrbHhbX6CjZ+8h20Z
         wtiXg+h9v+aGLM2ev+zosm74tNqIzYv9msIuKrjJK27qhSo4ACPc50SePGbqrGVAs/ek
         6C852F354FMa/T6o5z+p2SQnYIWszYXsE1USKR5QwDa7Gs3QjYmLw6bO24AJAJwhyqR9
         DHzoceo919+q7WBK9KklDzLk06pgvHlEVIeM/ma9Q0CXoewQVfLWlPGwVUqBDoLVXls6
         LZ9rL+K/PxGNZsIJNUIPNKsDgltv/eSr1StXGXqr9s4EpGrchcq5nJ/ibXlYDMKO1mDN
         5VjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
        fh=uV8mSzcXshdm0jfIe8N5+ouz6Ez/c8hm5mhmv9CAQiA=;
        b=gj7GywkMVyj3sTCrsWOVZJRXqHFebP2GJoSdef0MSbnQIP5TkDnHC6d0Pd1snOeTwg
         5o3YqIZiMQHUIVBGq8Ub2KGazJuiwglrsJgEv9Q9MQBTvJ2np423tqf4gjEoNrbZ/jmg
         VQwqYD38vA7NxtAIIFUXLXRGNuEglnWz/fSk2Hhnk+dcr5IVER67m+EMAARImu+LWl4N
         p4MAB8/Yl1atLodzLr7RF6qkox3MUqmi33wyPhrkKchepER0CVjpMXNvvIWipd0AWfkQ
         nHeczC/StsgxeW/7peILNJHY/6kTHWuq/S3GBtjsM0STQIVmYUufO1nrf1OVdLbaAck+
         dOdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798865343; x=1799470143; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
        b=U0GQwJUhNwvBE29munrXYYFoQ4jXDvjzK9/376M9M80VuctjYwKwY8+NRlxQYbGuIc
         RYgE55AuW3ARjhyznke2DODtU7e20yTKUspKDRoRyE3iUtJNEdvW1C3rbQg+4MGw7RW9
         Y5b6EgINTX0Q/WjlWSQxiVLIbwFKZOHszV0rJmDN2lwajembWDhUMIlmixuTtw+ubS5C
         BfHLJJJPSq4+3end0/cwFbQIeTniiW4meho1tvHVE/fYoJtF6FJJm0X8Etqz7q6Dy238
         ZXNqlvHW9oCQ+p43UUPg+xgTZ24lFSoHbyKbf1LKxEsrfPl0iNJdRXvVkl0kTvJUR8iP
         BxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798865343; x=1799470143;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6uVk7mdv1erYR2PPinaWtRdTCoEMyS9p6dNKQEegFc=;
        b=SJhO5sWvh+1zCgLGcG6F4qZ6CWrRMyr7N6fKKRP5ZGVbjOc3b8R2II19Dehf9xuqAE
         kUBOEv64sjMMiTRBHGK9LyEX8DsynShDCJrhQrqpiKwtzp2Z+1+4xO2ITpe0e9lRp3be
         8xsC5afOzNthci3bR1RP7WebmbkC1+fSTpu7RaCHkcKRXfWmILeTamc8B2swYwY/wMa3
         0JYhH/+AfjxR7mCm7mN2U/TUSeQ2gWt9nbgKf60AojI7U58+Pq0g0TNWMKUrj5sXLnYm
         v/vLycp5WOrfpPqkMoyVhaEbP/nKpySnxuJeSDzp9DWMCGPnTW4yHWxlv9OD6jybSwJ+
         ybRA==
X-Forwarded-Encrypted: i=1; AL+hErFI3J78m+YoeUmcT0lkE8CEPhkRp0/B+2hiIuU/88a7ZdF1DZ5MzTIUNEFjuzAM+RkJTGTVCBd+EfFhMKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv0T12fHY/O4FwNiXe90+FFKZOopVfrhQt+VgHBrcFrDO+nr6R
	MfSk+HCLiPIjqjoE/xxoyDh9AcqWLmzpJ27e+Eq4zKtd/nEVe01ThRl7SjPv2C2VxAZoZB6slYf
	M2yGv2oxzKcFwXoqxhKa3Yg//gWquvLI=
X-Gm-Gg: AZFdTZeSALM9rdE+YL9d9EpUT5Gi/JCiEN4oeJ7pLBQkQh8ZLwWGDe9t1Xpl0/WZlRG
	AfLj2HfVgfuplsrC1VQkkdf7oyW1/PnXO3Lnv7JNwXOPRDt1V1y/y71nirVTWevM6rrBRYzhcxy
	QgE61aJO36pNn+OSNIfvUzBsFgeeUlMn8ZL+WcbAYtgYbY0Lpp016aUZEtv0U/NnkqKPOx33zl5
	5b6iNgCXXVVLyD1ovF8hXJdsF8ujlh1qyJJ5MXzv8ZckoznJwQypcwjgWFbf0rbNLdOlvmE78dH
	Dq4DOQoNwA94eMqSYSVj3N/rfVocA4C08uxg4jVB6ZeMWZM72Iz8Ae+zDHRxWV+kD3OFcYkHbfL
	PWArihZVoZrE1izYBhC+GvIX6Z3uMMEgeiYc0wC537CVDbZwVGeq6TkiqZGs=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:7d36:bade with SMTP id
 98e67ed59e1d1-3bbbaf8d676mr26554721a91.2.1798865342557; Fri, 01 Jan 2027
 20:49:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 23:49:00 -0500
In-Reply-To: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
References: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Edward Jessen <edward.jessen@gmail.com>
Date: Fri, 1 Jan 2027 23:49:00 -0500
X-Gm-Features: Aa3M54p26yfDP9KQmCjbVhp08SsCFgoot7WHCXtYjbiH1X93zwSxW80YyMwAeEk
Message-ID: <CAHh78mi4k+A15juCysC49BR9OrqDOjjk+u96QRaxzJCxAe-Fuw@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: alexeymin@minlexx.ru, fabricioakio@gmail.com, robin.clark@oss.qualcomm.com, 
	sean@poorly.run, konradybcio@kernel.org, akhilpo@oss.qualcomm.com, 
	lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, 
	marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	sajattack@postmarketos.org, dmitry.baryshkov@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Follow-up after live-testing 80 ms on Motorola Moto X4 (SDM630 / Adreno
508, Linux 7.4, Mesa 24.2.8):

- GBM/EGL/GLES2 stress test across 141 forced suspended->active GX/CP
  power-collapse cycles (including 100/100 cycles at 115 ms idle gaps):
  320/320 pixel checks passed, ~3.4 ms wake overhead (9.6 ms median vs
  6.2 ms active), zero hangs or dmesg errors.
- GStreamer GL (60 frames 720p) and interactive Phosh/Wayland usage
  with idle/wake cycling: smooth, zero GPU/SMMU/DRM errors in dmesg.

Tested-by: Edward Jessen <edwardjessen@gmail.com>
