Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553297;
	b=Tn7e1OA5I3PUXPdWuj7fEPukv3htE579/GCWSoblWQF2nPf0AEEBIcxNNmO/UJEkbNzQ
	 6AfmIOqpyiknwU3BeC9iPQJ2cOwaUE0DixA+jx//LiTAtuAlMqWlUtoNg5uT2BLfzbXgD
	 Ni1gscdOYr71IAM8CVWJKPiMxFnjDJ720SE3MekoqASG3clfwp9/5ZIX19LtWUk01RC0B
	 pm/kSb/ljjpXoPeHHv6t5di6+7mIfDSmXmo5NL0xNLnu4Z4UzzejbWkowsGU6TCI1e5fn
	 rP7sirZT+DHhvHsCejBQswm0qiEroqMOCYoUpzRDX0ETkC1Jp/+jhHbAA1MW6KBqONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
	b=sypqoA52fF3WO1cipvsW6yLSh58dZe+P82bBeZiS5FjZGUWoiKY9O3Iq0Hi+uh5st3C/
	 BB8PggUcIddQrO9zB1YybfT7qx82Mskq0ATev3Pitn6FHmADGCodwOjONlkntMVMsKSxT
	 pRXR8DqMOjhqpI4B5zWMblgJ8SOPM2ocpYjuKaY9yOJjNvYC1Q+56xUfe/a36JNlxaVu5
	 4rRxI+ZQdewrN76WLgv//sFO/+VLmYKNt41id5hxHF/WmcshnufwiXNYWxIhGZdLbf0+k
	 ez+vAQUWYNSMkdBFG0VPrVBYmoHic8rfflfvJPqlLfxptz7ZbI5IaNQTB5CklExbMKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObPMXp48;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B286606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B286606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObPMXp48
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso2342337eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553296; x=1798158096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
        b=ObPMXp48SlC0Sz7gw/srtHGcXcph2Md46rmP0zmO2/3EFv6nCq/Z5ZQTrzJ/dVTjHq
         kTj2+Ai6QVbAcg9/R1P6MdZES9uxGLb0ipqLlAEfoLd3q8f0YVBezRVJ9F2m5nyhToKf
         lfUVXUa/Qk97B8oG1MNQRt2bn0Wb7BgPE8Mgm9x9h8DLrgHIoUquXRDRnM0PQ6tVHZbL
         dbKyxhiSSDnbMPiLNEKKi6JQTdp3RCckC+PHl1ATw5YzXmbGSqiKsOv4S66iKsWkSbv6
         YRlb5tiv41fIwr3yqkqvNvbbm/W7P5WxsEHgQO2oeeMbYaVTeJnnQLiFKhukcY2obclm
         syXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553296; x=1798158096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hG405kEFHpKQ1zniXMHXpXozJ3OZINCMfV492kxOgLE=;
        b=FiwUZ0GbhmHsglLKvrpGF3BJuyeFkmqWxBlsVmVfASg9FtLTiREChxqKFW4Am/w0m6
         IpoTpy1oF9fmK53FY0ej1QfCyfDgAZUtG7UH/87cJoV80hAUTDlSvcJNtRTS2W58EEkG
         AJZ5MArPYomMgVP/LXJLEXi/TBr8CUc5lJUpMWEL08ywwf3seQ4vwOV8ONaASO4B+8xv
         bf6vsZsUesiUN79iah8dWvN9p1THMxf78lSzvdTPFv/QhVstVINhs3QZT86csV2gtJ+e
         N+efTfu1OcmHXx0lc0CrLp2LcyBw/UWfO/3/XOcBrXibXvU7rLi/K+keFSV9BE94QLNt
         L+yQ==
X-Forwarded-Encrypted: i=1; AL+hErE+s9LRMNUtp0RGugvzfeXysTzGDPoQH3N3Er+VDrtTlFQIM7HkELTdf6vvy3nj154wuzAfhEhRI2dZpFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMwJ0oAWxelIIVVDApXB1KVF1oD4R4wy3bmuoYbIkOnSjrXaWt
	C/zr0ODWTuud6B6QtMpAieGD0YX6pTpMho6tMzLwerpqHv6DtYdvOsG1
X-Gm-Gg: AZFdTZesfDVkV+mlMJND+mR1bFwjRqiHrcB5TmgZxcG3372XUp+oiJeigFpOMshwzQS
	WlvjMN8Nw7/Hjjoy7AEgl0xy3cBqCda7958bYBTSQP7YpC571m6lruImNrqNEg2VMboHu2AQspq
	VRwuUHlhBloa+Jd2AVjIDWAo2McFPPY3O2T8BUKqPqSQvCiSKMe2I8SYzYxH8Y/GC4oN4lPOzuq
	l+F4KwwgOSkX+dUobpEHR/jcoi8Jlg99kcPDk0UFuQpw5J63QSDi1AaabbQGqDA5MqVaDx6lMsv
	2xIyM8OvjkMrWv8DcS6B5iFNe6kGbS25UCPvvzYtXHKQjHTsSQa+8qhUaWs00Hc5tmxGbFi9kgE
	KvViBbO9b/FGNLXVZQk+ucu1mlto+XsFfm46AIkkDR0TlxuKXRlCUEzQn2bGiwBqwkGh2azN5aH
	gEy2eGy1J+DsjquG+lzeH8rToXsYZiuwe/nbMEY7FGz/IMnA1cmUlb+aHKGTGF7xKNs+k5j+CHF
	ccz53eW6tYYt9ay++ckwfA4ZkPZGqKEBG6npaw+5erxJDnvEL8z+gvnzTGEtVcvg8LxbbB3IQ/B
	wXtb9HouoJLl8BaQEblvo6MzijIPWtl5F4mOFOicmUN/97xgGAdAWYon+k0xiWqrN8mkr84HMyc
	bs3V3iIvy/eRpwJMzGy1lJzzeco2YsrE/
X-Received: by 2002:a05:7300:2d06:b0:38a:7bcb:a89f with SMTP id 5a478bee46e88-38a84d62936mr360283eec.16.1797553296159;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm15563256eec.21.2026.12.17.16.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 16:21:34 -0800
Message-ID: <20261218002134.2529324-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org> <20261217181132.2249852-1-heyheyco@gmail.com> <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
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

On Thu, 17 Dec 2026 11:20:09 -0800 Andrew Morton wrote:
> The xarray.c change is very large for something which nobody presently
> cares about!  So top priority should be getting this change down to a
> more appropriate size.

Most of the size in lib/xarray.c (+35/-1 out of +57/-7) is
xas_was_split() and smp_rmb(). As noted in the changelog, no in-tree
caller is affected and xas_descend() (xas_load() / xas_find()) has the
same RCU behavior, leaving verification to callers (xas_reload() or
xa_lock, per Documentation/core-api/xarray.rst).

If we drop xas_was_split() and check the canonical slot directly in the
!advance sibling path instead of rewinding xa_offset before
xas_find_chunk(), lib/xarray.c comes down to +22/-7 while keeping the
xas_pause(), xas_next_marked(), advance = true, and xa_find_after()
fixes.

Does that scope sound reasonable for a v4?
