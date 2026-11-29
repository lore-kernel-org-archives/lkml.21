Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980080;
	b=yQfJ6BRfrt+22ZpVfiWQ8wLHjdvpHyN9L39wpfS0NrsalxX/CFmcbOHQb4twTY8ct3/y
	 Aj4DULiIgYiZxxOkljPSacKuXzPQdaMqUtgZ9oBWvUOToM+W7gbiNbbYx8csEvURW5Qw3
	 8EAPViqz69kQVOf8OzY2gnRpTqmCp2ohPneTZpXbrT3JD9Bcm9nHxeezK/P5lmUdLvw6C
	 ywe2dfphl56fXQuT9X5UVCF5cN305YRAvDdfIBzPb48vj/MZn3fJzqqiDE0vcYd29t/0R
	 dkgybUrdMDSQmyWt2j2Rn/3sSwxm4O2i0L8J5tXGCfsCZWI7Jx0G2/ii6YWyM8h7VAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Cox7J9km8kemSpQ2cxOl2UrM7/j3fPuTDh7TXhNY2e0=;
	b=zUvljqdBpkyesqxy13h9AkVtWkKrzZJAFz1jqReygwftTzgRPgPQaNhcY10OkPynQqFl
	 hHcmQP5UQTzG5fhryPyhfS9Dcllzf1QamAC9O+b54BC0wuu8ECp8JH3nVgRXUM35MU9bL
	 x0jEfSLLcKiMaD/+Hsl6YlL8hgFS/YevTKWRIdE0cdtvmacHE9e6rC/rj6FzWc4QPv5iT
	 jiu6LuI/4k5Lt1G8uHCs0S1ZDoLJfm9ksBr024BVhWTH3JDP1RqG9rPLgphUbEPTJbH+H
	 yc2hx5EpO0kyxCog3VYYZG+h57L7OI7JTjmiZcMMeP97FlXrHHsJ/L69B6l/k494K9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNfkcPXB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1C6606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1C6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNfkcPXB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so99534045e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980078; x=1796584878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cox7J9km8kemSpQ2cxOl2UrM7/j3fPuTDh7TXhNY2e0=;
        b=aNfkcPXBHo4V5l6yWBwGiqeexiNpxwXQ7Sx3sNzNmYRgYRbLhy41SPnR9LL0uIYroJ
         cPigUIyxwKefMBqO57vhGwVNq9g+9orseM+9p159TYTSL7sTimv1gfVDvFSbPb67Etww
         ciBVRDjHNF67TZWmyYQNE6EuJsgBex1UCo7jiS6iTlBOlksM0LXgOCpGExHX18mTbATM
         0LvarIuoWyMCmAgTBodyYShOLNZduVJY2aRvGKLXt8q4RP0w2bKZOmZMWjwFa1VZ3ZZt
         qV30ki5Pith09guK70Y519vBcTfmu2PBVTTxjvFRtX43utLpZ0llN+l2MjJWCDnMCf9U
         Fr2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980078; x=1796584878;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cox7J9km8kemSpQ2cxOl2UrM7/j3fPuTDh7TXhNY2e0=;
        b=HtaJSR2kSq00PMrJPcIXiflyT5xoR8gomuSJLcEwcJj3w2ZKtQKXXKPccC57J5dkXW
         XDPpWl5puRmwatawKVMbsl3Ns1YNGv9YDLlLNG0TC1uQMmLMphY21JS6KfaODsTYT+nZ
         1L6dWbP4ApHIwk69mM540CTu9KGBuP6Ivhg7l82DJ84mL6zpBLZnR8SofDEbqxldDDsg
         3WUu3G0pPCVaOmIJCF4LY1YKWABM4wWZCMx1Sxd96tjrkxxTwiL/FGutiant45SZVinG
         Mxg2vdR2sAFCUH0Ua8icfg5PIHqAIM4wUiV9VTMcVFgZ3rs5cd2fTTFB19TPjJBtD0Pk
         GU5A==
X-Forwarded-Encrypted: i=1; AL+hErGSH1wwuLRZvmzFQ+uxsKatV2PXuIzoWb6ogTlNOwSbbt67G3ifZw6KGcvtlH6L9QyM57H43DV6HNoVVog=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8IfmGkYzzFCqquNGZgxps2ACuY3SBoRfuZzyJp7hV8ZEfqOUk
	QTmgSekWyT+SQ1h8aSqrKGBsDPQ8koClj/f3rd7rUxXWQU3uZlUg9SzZ
X-Gm-Gg: AZFdTZfiIuOTMz61PpJ0V1L5i3wPipeFTIymnoR2tRlVYOd/UCu9FCR7QLLgBF4xy74
	txn3w5RpymRRFJGVSPZ4RV+WhJWm9UM88ve0OjAqt8rdgK+Q8pu4ar3/5SF4cn+N++nrgyD/knV
	r07iSdd/hXJs8kDwPt1ZY0p8XItUG4RuW5q7XhYH3yIx/lh5mEwo1aoKMv2rlxKUZyTmFtZU+0J
	n1JutOYJPm+ALBWzl3mGE11GhguEJDSdmw+qPMFG/9aD+KytX4Gt4hryoE4NbzzA4OorFlCSGUu
	1XvprJNY5wNkcXNTlTvuk6ozGI4RMqee/Z4H6H1mP+Ln3NzNLOVEYNm+a4qcNh7Vw7wKuycS+BF
	TmMCBSNqi/EYZRtXlGh12dKe1B1Jh3bqJBvJnIQJwBPxXMR21+IqKMPFG177ax/YIVUSyCBpW4L
	dJSNnXE/zMnvMLREEQq9lw3kp9iz2bc898d/dNIQoKdOALrpmYQY9RR8szV+3WuVM+VG6HRtjYk
	lJs7VhJoLPUURLp7YllunL39q0jzZkG59xg++oYgLJTy8i4hYRttfIUamibAec6OQPKSmj6qsmp
	i1sSHEmA9+jir8en6JtQHmmkIxUU3gpbmF0hgO0=
X-Received: by 2002:a05:600c:5306:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bb887ca0bamr567822865e9.3.1795980078429;
        Sun, 29 Nov 2026 11:21:18 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm973923235e9.3.2026.11.29.11.21.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:21:17 -0800 (PST)
Message-ID: <82c3b95b-9600-4b09-94bd-d938669eb5c8@gmail.com>
Date: Sun, 29 Nov 2026 20:21:09 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] drm/vkms: complete the plane color pipeline
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>,
 Robert Mader <robert.mader@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>,
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
Content-Language: en-US
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Louis!

>I am a bit suprised, Harry worked on some tests:
https://>lists.freedesktop.org/archives/igt-dev/2024-August/077102.html
>
>I don't have a computer on hand to check if it is merged or not, but
>you can dig on lore to find relevant tests.

You are right! They landed as 69e9df7c8 on 2025-11-27, after our pinned
IGT version (129d5b10, 2025-07-04).

I tried kms_colorop from IGT master (c9e2cc311) on vkms with this series
(a1164a19aa41), and everything looks lovely: 30 passed, 0 failed, and 59
expected skips.

Thanks for the pointer! :)
