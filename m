Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407405;
	b=pTsTQ15BlAMHM0v2s3h8XRR+7dpZywObI/z0LJL6kDK7ybprxG7hqlM/VeAYzDHeJo5N
	 v6IGX9A/is65FrlsKpzI3H38dwtR2jnEWnAwQCroeq7zIE3zvP9rbuSLFagjfSNRFPwWM
	 0Tk2Vn8su5NNGZW+5J0Vg6uWHM0VkmzgniaAH25nm3u57I4Yhr3K+rckXHissXGurCuh+
	 +JH01Z5RUmOWDgAu8vHvkzhDdk0p6DQNlWPqT5rHtG7ZCC0GmadrmHvRywQ83hgr86pbK
	 qxG4rslNLlNwJ4Tr92fI0oyWeGyIiOV5Jy0jxgebjpBTXOgKnzJW+jYEGXXmPY/4oBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZHvPOGLCRLtG/2Wpb6SToZ3O9xl9+dWFXXloFRxwcc=;
	b=m2MS8uHvR8Hi6dRUEe2y5dQZ57lBnXgLBc+F6/NyPHoiBg5yZdKWGqRjBDz9aqDypcC9
	 sahZJZ1IxJL+weVwpMHLaL1ZsaceFzEBJxt5cf/G0l5uOwHN4VGB+nPA8/mAXObIu7C6E
	 TZ2HsPSAHMVhhCFSralFlCFbtnKd0a7kl+8Gtc6OVZn/bJ5Iy/z7usAGgJfmeAMulKVIt
	 F9R+xrkYB7OBti9tUlO3G+OVlkg21NvbZjHEyQn2MEmXM95Duk5HqoC3BP0IORS3cz6TK
	 WjKDzQ6Ue4tsyAEQZRipenqIUJ5xb39te13ZzRCZ2RjkS6XYtC9ByCuC4GULJZXzmoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXHzuOdj;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24637606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24637606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXHzuOdj
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9316550d7so847333b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407404; x=1798012204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZHvPOGLCRLtG/2Wpb6SToZ3O9xl9+dWFXXloFRxwcc=;
        b=TXHzuOdjQ7EbPWsEXv5CYIrK67fWeyqUDwant4Eiirl4XdHz2oHAgY3UdQxdu8qE6y
         rp41ZspaGAKU8sro+pQgy/v++HBzNbht0MAU0MNyqaeCgLgL1+s7/0stM21vDvnhdDbV
         z5mtuRoTB8xFzXEo88V5xT7inoIQYUalzSgKbvgxZKjAk3iyDoAXJZ6GDZuJKssxM5Hh
         jP+lOfvO7omLWXD84tuFxzTP9EZbRpzmZ7GjjALPA7BZ4sDwHG9RzEFmMoxpAth/S9Wi
         C6Y1O3yOspXEehWBi66dHcHdHJ4xISI/Sp0ib1+9VqlTeJ6F/UMHxarnGXaairDzcHL3
         Z9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407404; x=1798012204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZHvPOGLCRLtG/2Wpb6SToZ3O9xl9+dWFXXloFRxwcc=;
        b=K27Ky9eU0fj/Fg61njEDNRTd5AmNraqPKCGFXvW7e+/URAS8KfgOEpxl4OV8YuviJT
         HMipSsi1duWEKJzm5HnxrpgFt+5CVMMcjSSSRAiiMTj9znVPR3JHT1VRpexMP8ZPdZaG
         9s/utY7tEQqJPLAY/srzaOMiJurZIs6pxqu5krGlz8rbf5NVg4ZMP/WmLRWJAM0EFRJ7
         1JynVt/5nUSZsRHUuuS9sJB3pdQiQv7tH797H0jGgT1TSWGgsPpjABtFRMT/qGbowj7w
         Loiow/K/39xdQDCdaqRWKgQW98CYvXrj9p1v9Z6SaoCv8Fps0Bny26LRTHB7yI6UZMk8
         oY3g==
X-Forwarded-Encrypted: i=1; AL+hErFojg4DaeNNgPDTmlycuvDdjE/UI0EsIndP+JgQkWGRZqkSmUXVeWa/0nLhBQSoGVTK+eow0Ct5/jnGmSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwo8aXu1SfasO02YMoodK6DpNxG4f7Ngn5kmpA8CJTzlqiGwFF
	RM3ZQ9d2zDUK10KLI1jRemUSYLJnAnYu3P6c0wWkLvheqjtC7y0JB5nk
X-Gm-Gg: AZFdTZe/aQHXDbsvaaMZ0hoNsdClvnhuWxoEIqhU85FIsmIRjDrhnsolJt4wYroHTKp
	jXB+zB4tBoqci6r+u54QcZQWXfgXWwI1ThzIGi9ZSSaxpQ+8x8SBALKKB7jma/jo9u0mMcY6gk1
	rWZA4arKT6IFrPvJEHHL5lezX2UyauWKYRVFxrkQ2fsMpenL/7Q7ezx3IQ1eZJpF/lWufYZ2PPb
	FRUwhfbr5UmaUsKTXZEIpkyz+UHP9j/n8CDnU1JHofYY6YoSwaOmGmYARl9fTZBPoNZSjVtjVK4
	sE805rPiHh89qbE3jX8zBR5kfpola9+zT5F6E4P9oZ3vwGMocf6Oa11cHQIcZQdDYwMra+t0qJK
	qnSuxm44ADEpn/8rhrsTVMNRQVDn6/+EPAkMXKYY9eN0g/OeXUha7glBhP7FFq0lRp76EAa1M1R
	cW4NW51kPdieukhjTk4gN0hlYz7kCihpPtqg0StTyT7GYy6LdJk6DqzUpFSXKEFV3Hd9sqjTDmd
	TIEbGYxt/eG4i7l1weZYGc0dCAmg1ubAMaXj0kGWVHlSb3SzQL+2C0bN9+pLVoPSF4gcSrIbBMz
	2mLbaXHUiSJy91N3xMp3wRGmuuKS4ahcQWUbpvk4+lkKiU150+5hISjtknoqES6btH6IyerECw=
	=
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b94c9e408cmr1089248a91.57.1797407404340;
        Tue, 15 Dec 2026 23:50:04 -0800 (PST)
Received: from 192.168.0.7 ([2001:e68:5474:d9a1:91d2:8a13:82d4:5f7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957a58032sm224250a91.14.2026.12.15.23.50.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 23:50:02 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: Re: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE
Date: Wed, 16 Dec 2026 15:49:52 +0800
Message-ID: <20261216074952.82820-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-272187@kernel.org>
References: <20261216052702.79263-1-dracen1111@gmail.com> <20261216052702.79263-3-dracen1111@gmail.com> <sashiko-outbox-272187@kernel.org>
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

On Wed, 16 Dec 2026 05:40:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
>
> - [High] drm/panfrost: unbounded sync_op_count triggers kvmalloc
>   WARN_ON_ONCE and OOM
> - [High] drm/panfrost: unbounded sync_op_count causes CPU soft lockup
>   and O(N^2) walk
> - [Medium] drm/panfrost: leaked iter.chain dma_fence ref in
>   panfrost_add_sync_deps()

Thanks for the review -- all three findings are valid and confirmed:

1. Unbounded sync_op_count / kvmalloc WARN_ON_ONCE and OOM:
   I will cap sync_op_count (e.g. PANFROST_MAX_SYNC_OPS = 4096 with a
   compile-time static_assert), returning -EINVAL when exceeded, and
   allocate the temporary sync_op and signal arrays with
   GFP_KERNEL_ACCOUNT.

2. O(N^2) chain walk / soft lockup in panfrost_push_sync_signals():
   Capping sync_op_count bounds per-ioctl work (both sorting and chain
   insertion), and adding cond_resched() inside
   panfrost_push_sync_signals() (which runs outside locks) avoids RCU
   stalls or soft lockups even on long pre-existing chains.

3. iter.chain reference leak in panfrost_add_sync_deps():
   Confirmed that dma_fence_unwrap_first() acquires a reference on
   iter.chain that is only released when the iterator runs to
   completion. I will drop iter.chain via dma_fence_put(iter.chain) on
   the early error exit path.

I will fold all three fixes into v2 once there is feedback on the UAPI
RFC questions in the cover letter.

Best regards,
Dracen
