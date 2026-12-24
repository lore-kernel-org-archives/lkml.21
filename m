Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083049;
	b=QzI4BPmSfRieSPWG86Hg/DjIVgySR/wQKIDfbEmmdyDb55sEWhW7gpAANFVcRsNUwQoY
	 OIpX1xYNfF4f+UHjrjVWD5gSo8JKSg49iFNegzJGNLRcem+bC6yf9IFJKUAFK7jQfgM/q
	 d6JZuX3dXPQW4mvIQfqTkkKBb9S1a+DaXg/gxiB548mbm/f872kMUhPrI4FMDF7DIrc+f
	 wwcM6bX9yDaJRN7+BnPlBPP7h/wtULwSVEl9pvCBN+85gmftGZKeRWIZWJxXlEonm5tFb
	 0HgnSJ+WQoFPCHso09+oeFC7vu9xYYQ2WBeBeNxKlv2VV5tQagZSqoUex2XrjjNmHFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
	b=4QuLN5/GOJELwmhcdLI3LKFhb+1mUp/zl4iOm+tAZfDF0XPRvMNCAJCY0xOSXzlEOolN
	 mkEeu2aI/XylGRe2Ah92mKk4fgUOWlgU5FxLBkv5w6i4M49YqqPUL8TczrWZe1TwNqXH4
	 GtGjS8SsHCZJOrzszrmkCDhsVGsq3LL7z6FvQ8FhaywqOfNgIbUMN/RaljbPD0luQr4zX
	 KH7RQLmbDpUP6MTmOCFhW7qgCC0KAGaqukIXGQ/WIL7ubra5R4WMUPg2cUdnoJgvBOogH
	 H3ZLFmO09MhzIo4kYzYSWPInjdSupiC5gE0ROf0Og4NQ5cBR/N9xUVBdIG0/OLUf+8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OsufeMDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7037F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7037F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OsufeMDK
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1726764c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083047; cv=none;
        d=google.com; s=arc-20260327;
        b=O7/GWTu7Hmm4sphz0yY2NY2eF6Ha07Go1KRD/9oDRrjQhDhbkDL8f1CyLmwLPCQHMM
         Xuyx7OA0FL24Avt91F5CJkZml0IwLuyhAb7u/fHOrG0nKD22ilmxmrEZOZex8qWhYM7Y
         E0OoI4h0wsyRbM4Bl8Z6klef8ytM+o6cH3vjxYD8meOKbV2oK/ZtmzLSn6pDbXam4Nla
         5+P3oerhxA04GPysUxjRC6quV9d8LvVq0Bd8NoYMkUpIQ2Oyeo5rMugcINae4Di+usxl
         i6BTXl38PmGYTNtjbdaYAb86CiKAnnful+9I69QnBaagVU6wjMr6TGj3SH8dPYthz0t5
         EOPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
        fh=3GW3cl81wlPltLNPG/ke1js58FRsWaCry7WpLeeTuSQ=;
        b=AoUTntVmdM/znkTdxd8gNWkCIA/WT6KEzIW8T/bn3fPJUMuljEy6OXeXC4+ROK/7Ms
         cs+LjT4lZjv9G7cNmEe98hEyaDX2edh+RNeW/xwxphdseDFYdYcodaBrhCwWgGllnM8h
         GW7luKyLPwhobS8H5q2HGU5p6PYFdaj/whePaQb9xTHoNIrYGBnQe/TSwrY65XsZeeQK
         njPqwUR989J16MzLbDHklythbdFDrJcySIqXvyxE60wc1S+4kh281a0bqlQwY90YM+Jc
         RuRqvzrp7h9zQF7yKpTj9Aac/1sstB9pB9Mht64LuOLDtEviYsTrGdGNYogSgMwYAr6k
         HrFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798083047; x=1798687847; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
        b=OsufeMDKJIC7dyPs2mrTQEn12FBAmLaQDbEhtPGc1CwjrECufoxjKH+4c+W/JHWz0U
         6s/fxuGVZ/isN83W3qFIrLy02bpOtGz3mS4SEoGMTSbqC4V7fBL1cQV+5KuugpmUi21s
         l6s8TTtQL+dLorR4RrNyMTRiG+pLyMF46zSIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083047; x=1798687847;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
        b=O8LTql3BZ6eIML2g/rpwntpUb/RoN3OI31UduiV94zS42x1mXaJW4C1eMTMINIFkgY
         lva70mX0PwLtbjlcxvgLGONd4GiMNRJWFsY9+dEXDUjup0PNjwhXtAbsW41zpY4gNYU7
         XRe5nIx/kPIdcUHJl+K4L6vd71IHy5JxbVGewe0hiKWvClCggBPATRkL8AOVdGL+kuhT
         xcIcYyK4RTYZlwrZKH+ygDIE0VDITLQOwE42tDdasbyws7p4kD3ht8SYSS23FRTlnrgT
         owizRiWu0qriUbb7po4XT/MEt3NDrC2Xp0TOpjWgDLLFFqKIvntDJCSqnRE4xToXBVUA
         +P1A==
X-Forwarded-Encrypted: i=1; AL+hErF34naOVCqaIOq7Lf/avHIK3VcTkZECVLihbshmnM2C1gGqCTlsVSiVUA6baQIvsSB625u8Q9yC7Wz02tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0zDQblKyjdTOp4nENou0Bhnv0rGFjGAFtdHez5JKJ6SL3+V0c
	4JMf7B7ccXGZwtKXparYIKfdq65h8XbQnFb+gfawtT+5WOtf+B/vEq5U+2g/dH4pF7ooGmsgPGi
	/o8iFLsKoS7bDjV4EiVH86QyJ9K1TCNigzK+As++7ww==
X-Gm-Gg: AZFdTZeplqZe/JJASlAgSgsQj+JWk+EYCy+7n5UDdGCJ2pm0enKkS6JVeNE7/LqKe4Z
	clYmhuomlvesfZ0aG7DNXdEzNi8W1pyu0F/i8qSj6PWrz36xx34cmIpnZ2/2aCHyITRIwQZNU2c
	HWKG3Z8mKqWE98Jx3F3xytagKN0BIP9BPOIZDEUEyKamy55AoCut63V1iqpiYniicfq863pc7Ya
	ZRzWva0pn21GtTYOLGdm701IXL3GMk1UPvI8A0PcWLs7uxBTLVBAh98hh/9pwOzVCSiXNTiiro5
	SUdLmuE/wKDdkZmz8cI9Am0dUKx8lDtbGV4/mwPCiZeNIq4nti/DNaF0e5/p4cp/oOv1BQDmTNm
	1iOwyFalmMsp5I59YUa1Y3w0zPpoAuNg2ZhpgC+DU0eBq+29Fn0zCDjdOR/nVfkaSWsHPWYhG3B
	92J7BXCJHY9s2+Kivz
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr6520170c88.31.1798083047310; Wed, 23 Dec 2026
 19:30:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com> <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 12:30:35 +0900
X-Gm-Features: Aa3M54pBgEO485XkjA4z_MutQntoz9e29DPvmaKoWLvsUb2tsz8rnfNhg6TV9aE
Message-ID: <CAFr9PXnxzeXJLY1BeN6YNJSiueYm0_gbJ_CbwJ8cyGWj0maaJg@mail.gmail.com>
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Dave Airlie <airlied@redhat.com>, 
	Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> Seen on an RV730 in an HP C8000 (parisc), loaded with radeon.agpmode=-1
> so that writeback is enabled, where debugfs radeon_ring_gfx showed
> "rptr: 0x60000000". PCIe cards on big-endian hosts hit this by default.

I tested this on my Amiga 4000 with HD2400 (rv610). The bug doesn't
cause any issues right now running some test programs like an
accelerated GLQuake build but that's probably because the CPU isn't
fast enough to push the GPU hard enough. I confirmed rptr is wrong in
debugfs though.

There seems to be an issue with new sparse warnings but as far as "the
patch seems to work and doesn't regress another BE machine":

Tested-by: Daniel Palmer <daniel@thingy.jp> # rv610 on m68k
