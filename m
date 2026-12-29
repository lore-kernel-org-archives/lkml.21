Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520046;
	b=yeLq/VJki1ll5YKEG7Uyw5AJETyPpqik6o9ZDNlfrw/UJrB+8q52YqDc1sREUd3rNO3g
	 w19p8Zz3WUy0lYx46pF7j0L62gyfYMNsbPGF4m7GkWeP49SZ6z2CD7SxVkF330tpjkFae
	 qykiP5cROAZFJHrtMLt4Ol5YjSjTjSoaOmG8W9Dp4F5ptgK9cUPuk4YL4nrHRwAj8fB/Q
	 TUmaEEqRl4OkCQuZwIG3nDfbMQCkM4o/9QA1M8hDaOe52htK0ZVkdbwjBgJMn4XqQjuLf
	 m856aHubmQ2ZJciNhLi2V9osYMnQ1+ReGv8i3OKNZbbeFnRMFbzWDia+WhyO6QFgfnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
	b=H6nRGsHCNOJFE88vNZm0djOASHG8n5uB+okTNqB2AGSunhXJ8ELCekNTcPp0eE3aEfIA
	 f0Cd7D5sanupMJq4nzkiPScGyFzZcuApSAbk7/3gWZFwOpcJN005LK6/yXBWHgmwD5wrZ
	 xHI3Rvv2FUDL/V45iesf+ED9u5jn27t6FX8IAI1pzPmTAlkigxToV/NaWIENgLhUtQJER
	 RBaeqeV51mmNIFCvfyeOZ50nhSo7/SX69usSbE2WO0eC2tGhGSd0i2zimwxnpeOtT2GvW
	 LohVCiEuLWNB0bO4fNZTHkhTSeAq0dXOsL1GM47NKcDKC+W1lMTa3yWNXylw0DSNI6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQTvjAw2;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0B0606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0B0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQTvjAw2
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso2814581a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798520045; x=1799124845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
        b=GQTvjAw2woCMFHF+50X1Hq57M6FX9HjaqUSiOGRTycaGN72U3WRmy/I3VLAzjlEs9c
         buZJ9zAYVzeHnls39iEvC5jtqzdnfXpD/c4aH1sBLWk3leFs0z/gI7E+OSLinsmbVoCO
         j7uRBa3Dt3fESXNcdJKHtniCkOHSkGiYg/hzhk0/BaAYH+AcGGO8CIvYb3SPrhlJkUjz
         V0DInSia6i2IArcRgEIZejzGz/MLS+eqPIxqjSbAlhwP2zUBo3QaGEHgVj5qswgBilzn
         kstv55LeMv/K0uQHKrYkX2UUumjxxZYzI+NC3CiPQcTrVB8YRpTOFI1sG+bg+Jy1mOYy
         Lucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798520045; x=1799124845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
        b=ZH93YiqUOg7u7qEk8ONa9DIcGTGwQsVTy7ELZnX0jT+gCk3OzgaOkUdsw3LQSkkHJf
         WJM4cuDImmG6BTU1JeS/e60sZvnUpd/5+SVG/jtDauCVVVf6QR6ku4fKgcHRWl+bGQlh
         VG+e9TuHcZhR01wvLV+PSsk1S5tlQg5Q3TO0I3ohcHRwle5rj2W6dzX0uxqIYvBFgOTD
         EMz8B4ZG6bBYibkdeT5M3xwqyiliT84pzDQlpi5FRp+dy06m7uPwKU0GhcrwXeYQnXCB
         vSQbLxe1el+0NsF3dWQY3nS/OiOV/N9S22TpwiRrEGcw338ZWaKXZZXLgEvsVWO7yRSb
         O/rQ==
X-Forwarded-Encrypted: i=1; AL+hErH/t3CiDrVeAo4v+MXZFqtPvv7nFKr45DOLus+/Fl00/kAhuG1lU4muHuFYuV6tv+ijLajj1pQjHs2mVXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/qIGKoerU841VaMXl9igCS2VVmBQhw5riZV2D+fcUz4Lm1J/H
	uverBOJAIBwGQy3B4RA2bthhOMgzhSzhl6cJ9I3xgzCMWnhoT7okJsfE
X-Gm-Gg: AZFdTZe39EljWZWTihaaxNGm91RKiGCl4enP12GdZXmAmYWEwxOnuQo+j9raHl2esmX
	VCBEj93yIEFLKf7mkjy5/wqEWHyUjkfZk+mG9B/UOqYPx2LIT0GGmV7MGGi5xIJvB64tvVZ1m8Z
	b+hL83FbE9INBzJYo0nyzlr1QyJOgtrK6Xv4+DJCjajmDQdEEbfHJXdDTz/QPRJrgS1tfayjAem
	9YCKZjqQYLuETO64ohSRm97cbGExyuLU97m5pYZOxS9tLkNiJH5ykuvjXEiobRayjG9tolI6QPG
	cdGfOIZyVIJ7eIkAcz3JavsYlJtdG09eKQrkzPou4r5Kjvhi+yeQJSvhj1a/tOQGjEBv91KEfTZ
	/cUV1A0UaOyaHu3uJkIfTVw5ATcZ0y6uMxK2equ4GkAdpRvsklh7GdIDks5gE1ccLQyR7DtHNfF
	16TX7WSYvlGYkNT+pPAstXy28Q6cgK8d85hsBNfBefXv11poDg28r6MHS6ToUcyORbTnHAQFq8R
	hl2GUHWCE40lBGeQIUABJgk2cQEYsuJnyfondxGK0FpM1iqkgbJB8E0RjJX5APMmFYMqjUtxgyn
	fSXftd2gRB3D+vrMoK0H0z2R/0l80CPpyvSQaVxZdxmuo/rTON8qhWOSG3cyiPPlN6HR1fuPysj
	pceh5hw==
X-Received: by 2002:a17:90b:39cf:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3bbbb4672camr14863414a91.33.1798520044774;
        Mon, 28 Dec 2026 20:54:04 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm21093711b3a.50.2026.12.28.20.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:54:04 -0800 (PST)
Date: Tue, 29 Dec 2026 13:54:01 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in
 fsync
Message-ID: <azM86VzeMFXLs5dM@hyunchul-PC01>
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>

On Mon, Dec 28, 2026 at 11:23:44AM +0530, Wahid Khan wrote:
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
> 
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
> 
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
> 
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=windows and errors=remount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
> 
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
> 
> Use ntfs_index_iget() for index allocation attributes.
> 
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
