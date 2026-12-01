Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133648;
	b=KA1emZhoiPH6QQHtPGyutkkKN14DhMCKL5GrhEIDojA9xFTvo5R5Eas+7op6OOKmPlQ0
	 ovntAW0cEw/ug4YN5ShNPuKr0gHhU+PtXQ7qDOFY+1HHtt6kqNka0EtXTCF0+ZNTFyo7I
	 t+nZcPyMoVJxdPI20peKigst9ksA/qOAhaNYzEWRZM15fuAgh1ZeGkV7eMEnc5pVfJQVO
	 8kAygsVwBfNBQcmORTdNL1dfNc3V3aTOBWNZ2ylO/jUT8kBvAcBWF01x6ab/f0PX/8lei
	 2xrkEdmpSaRlXQAXYMa6rtV2gSoXnWOr+ncHzLK3fQ9xhRyjOyTc2A6+icZU+X5I8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133648;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=nOenDx/8kku2bbWi5soFlLFbjz9NDN8XW04EZYszX9I=;
	b=Ux0QaOcgIdvMuRTHG0AtPI4qB4zV/NDXL+IJ0WXbQaheRhNxAC0QmWsa2gKhMvvh5atu
	 ntGgQB/pguJOJNIbxO4SWjG52TBb/syCxKuEwXncVcjpbbyxF7e4+lh0F/biGtuUmegzD
	 PsEYXDgG9KZCpvPQbGguRj183ROYx+0k5S+9SMejsSRIiMtvNbSuLaMiKbNsw6KGtqsCo
	 x/+cWDrRyYp9KhGsWTynZPvOTFj2Dg4IvKw65+C8dpZA13lu5CHyHy+pjuuqWUh+7/Gij
	 kU/07bcgqOkciEyWaxBzsBCgKhuy+BsIl0XCulMFatQJ+5/bF8E9lBDujS426LGUdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjyy1Scn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="hAFE/zg1";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACA5606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACA5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjyy1Scn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hAFE/zg1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796133646;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nOenDx/8kku2bbWi5soFlLFbjz9NDN8XW04EZYszX9I=;
	b=cjyy1ScnRS4yDkSizx/NsEwHWLKkdDxa0C5Sgovt8VujNuXf5xG1oHH6uRrUub8H+G18HK
	woL8EX2+hf+C6tQW8vhH5oAL6mK40BsS1QJ/yuVMGLUOcasPuwzdmGWUIwSbaJGeFQMADe
	89IPpMAg98INJeTufqtqGpOki2dQ8Ak=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-97-6MPUzUr-OvOmtl4k8yBQXQ-1; Tue, 1 Dec 2026 14:00:43 +0000
X-MC-Unique: 6MPUzUr-OvOmtl4k8yBQXQ-1
X-Mimecast-MFC-AGG-ID: 6MPUzUr-OvOmtl4k8yBQXQ_1796133643
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso96181735e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796133642; x=1796738442; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOenDx/8kku2bbWi5soFlLFbjz9NDN8XW04EZYszX9I=;
        b=hAFE/zg1C+c3pRUMl4EHjXrrr5Us/GQUhqJgCo6jUBoTOaqkmBMYbjbk8jRkw376uJ
         hfQxIoMcQul2IxP8+9BPYPaZsGOsFjfXja6JzRbSY3riN+t/xBjU3DZeOEsmpn7p7Yqv
         b+kR2SsjGwwkGEP+euJzi3ap7sweTNz5LKll38niM6WP8+pesyI/ooI3uSLx/Kk+MQFH
         N1jbHkRT4M+dQRrl67ef0t4Ee+4pqhv/RSjC4ppMJ1PkEspaQDhCXdjwmkIrtYoDy6fZ
         Parz+DzZ2ywrpm7lfBcWt375td+wb0E457AJvBbgZo6J5kWeUKWz9SAxveXKzgwLn+q1
         mIMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133642; x=1796738442;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nOenDx/8kku2bbWi5soFlLFbjz9NDN8XW04EZYszX9I=;
        b=ZkLi9UXHlwJ61IYdpI9+fnkPgHmJw3m/xWxrdI84S2/suzg3WizJ8ipFnaCZcTd7uq
         6TGfl5UnZhFgS1NZSPhabbUUgimg60Zj46+XcWbeU0eU3TQ6Mb/j7VVzkkjrg9+R62YJ
         ILSfMurBu23PrYsjQniGr5it75XDjLe8CrjRUhZl/9okQM37b56SssXJ4fVhYD0vbziW
         pIfmjaJXPhgU3ECWcPkCaZpVjTQIGhdVd3cffJH9CiAaHeAZJ6mkPJJc9pOiH6yII4Ql
         NR79EF3/r3z/e0HM1a4sKfzusf+hVAfaIibpG62pbxjbgZs/N4yE7PrqnkCNiwPsTt+t
         ChNg==
X-Forwarded-Encrypted: i=1; AL+hErE2+r8xUaWXEy0PiUNhP88V99QsKY2LCx2wYyWSa87b+IgegcMDXgKygnJZ+5VaAkjbXWKsFHDcctgyCaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dfE7LO3YLMhaOihc/Cu4+4Jz2azez2uSGslHLqS8H7vQpfN2G
	opACNxGKP6gQkccInX6w5xjScg1NuGRVnVOwV8F047fpqqQp+Qb70kgEzizQHDw87/keLofHzl6
	Jmbn0kr1agKBVgqo6PgyOnhvEf7YxN6OSmqv2QOTUMMlQtq0QnaeMeyIiuTcZUwezog==
X-Gm-Gg: AZFdTZc7xGBJiaaETkxsxM2aixN9xac/ydjBSAz+0OuO3IwTg09QsVb4lSb7ksHL9cJ
	7X+BkB5MfsTAWNktoqQDITcBrZdjt869dvQsw/ExTkYbXbo8G/SXGCqhts9W7dDuSEK9Gi9kTJp
	aHaWpDZkjifNQ17T87TJiAuGAQvuGG4FRBW4QS2/W46AFBcAqqPNw0rN0wuxnMN9Lw/DxgOZd0p
	A/4BfYCnTFs+kzJc5MBufNhjmwVWXdu2FttDomGwrqMssuUvFq8IFsATLlhvRaKfUfagvWqbxHi
	f7ZlNua2Bkx/IOHpDkPVXDQVFS2TSMmLipFXNNLwee3wmJivgcLfe7anYO1qfxtWHlie+NgD5eI
	o+Dy2Y4b7UREp6Wjz56ebRpG2Y8HeO7g2yK4tVwhESmhUqBfM5Zzd7JOUR5PhutdpdJwFFWJh44
	Lp0o7dtJRoAr7q+iVLWa+Hh4ImBvgtdeeFn9Wzh5w=
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr847435085e9.31.1796133641723;
        Tue, 01 Dec 2026 06:00:41 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr847432745e9.31.1796133640437;
        Tue, 01 Dec 2026 06:00:40 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm946486665e9.12.2026.12.01.06.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:00:39 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 4/5] drm/verisilicon: check old state CRTC in plane
 atomic_disable
In-Reply-To: <20261118153448.375639-5-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-5-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 15:00:39 +0100
Message-ID: <xlv1tskxp0c8.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> As atomic_update hooks of both planes would utilize atomic_disable
> functions to disable the plane when it's set to invisible (even when
> technically enabled), the atomic_disable functions need to check whether
> the plane is really enabled before.
>
> Add such a check to prevent NULL dereference.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
