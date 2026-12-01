Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154907;
	b=Sprt/kkS3iFPV/6XWEClZYycu0yKOOiE//uvRyAXLPxKNcKBvGmPD6+gHLdmhfqCiS95
	 ZTpgrPjT2TIbJRlPrJDcfJBMBoPLYaA6nqfTLnzCxhi146qpCH6QagEQz8Q3x2RZrKsJe
	 rh3JJCr1EoodIAAfOoCO+kX3znFePqBrd9fjatfu96/Wkp8VgD0VlrWEP8mVx5gr9q/E3
	 H+ggbtJJWMAYpbXQp4oxMlvD266eQVka3AegaHa2/hUan374yV0KqgIh+qSwZNrd4duaz
	 vBNzJryqBuWsP5o10i2zVvQ0WhrORVJf9gCTjRkBtrCa5OSCi99Qyx4oSS5JwAAWKZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
	b=FWPSf136TNCG8InkgKpv8N4jHIDzO1vWSZ1vttRW2i3+fkWZ7XzSZo+v+tf9/+LbY9km
	 OibLdI8nfrD51+O37ubAZMw1VsvCepWLcHB5FGlIS7QV9bXY5XmMDMEHdA10JZz97u1Q1
	 K8zccbhjYtVysekOVS2rRDhLK21UVkFS7LXJV/jDwvI1al7ZYRoqrVuEWxb3ybY1Um8ct
	 EoUyBk5pKbPWECfwfzQsv3KQWUwCqvAbqh/9I83XAiD5WXVO5RWK8BVsNB+h51BGpwSsd
	 /QOY/MUMx201H+On1CMRemOIOB2VpxmzyXvZtHL4NGUcFi4vkxTzbYiOiehK3HYzKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pVFq9/xO";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119C0606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVFq9/xO
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so10813056f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154905; x=1796759705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
        b=pVFq9/xOIjegv4178MkKtK+o523jer9FCyT2iDYjSk1OQjBZKdmhBAez7H8ChP3Prb
         S1FTMDfEBXNvW1ycmRubD1kzQW7KxeKSJvMi1V6oBySggDZIiV2jL2MwAPCA9kimYNv3
         AUo8UykjxS39FOqnI3cLCB+K+6FxNQk6VhCol9Ezi3NL/0nErGoqixu91NoVK8Ilhheg
         hYSc7xl/7ApYzUG2XOHOEb0okyW1hEF3GEgQMefSCZ2zFurFGE/lqEohS0HRV+9PuJr9
         iGO23i5TdQQeSfhPmlBqsa7vQrbeE0VKESz3uOpEqCvWdahMt+W1j5onvFwMMRB+0t6Y
         4VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154905; x=1796759705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
        b=akkwBD2zY91Quwjs/seacl8zHQHtrWbF/GJ2N6dBnPrmpl9LQAWGLSqSs/jruzSFf9
         p6+Fgw45A+BD1pfm0jWZjOgHi6rl9QlOOGIAoBBxkY5R9gvtI8kDfo80iKlmeDlfM9Z4
         a6BkostiqWoUYu01+CDgGjgj9mVMl90PZ7tf/tbHp3F798dQm/QMMaJv9r9ZbdgUcVtR
         to2rgVe19PtZIFoq47uNhEs5fcofawiKYb/EhukLzN7pRstzK5SrCwEinRCUv6YTHhFd
         /YrEOFslBtWE/N3ikc8fqfRI3UEyonHHxuL+lY9sMNArLOLrXbJgRb6iRFYxYNvWu/Mn
         30+Q==
X-Forwarded-Encrypted: i=1; AL+hErE6DGBD2Yo3ov7cXo3z2gjLt4aVYu+ft5xsXO6Zdr2zLLA3F6HavsrKPelzeCN/1a3pyU6kJthB0rjwXFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8futZNGlPwtlHSDZkBXcDQ36KWExpuCcYlsogSQlCn2XuE1aa5
	5q7TLNRsVQWMLHiT7OcIoaQpGKtMimCwjV9mqfb99gPLWQa4IQdu9Ova0rZxaw==
X-Gm-Gg: AZFdTZdFI2NzgwJmPGgMoPl5Opt5lf91+a113gmrFq5ze1vXLEC6q03ZbdKb3MsTqUR
	nlQELtED7+zyom1Y++O184jRmTWByyIklB9+M40/dm5pd9KQ33N7Sjwx+82Eq9YbuWJXJ897hX+
	G//A836OfYLbArzM3bNSRvIRqFhfNSgI9yOVe9e2dWYBKHDDA4Cdq/7hUeuJeWJcscR6jKpKotf
	KCwPblPvpp/UIWfeQzUYtc+SKOYOMCUk3imil/r5misZOw5vncdZOhovv0YrK/Z9+Snb9GTJN2e
	b6Mf1Azfg2gCFeu8eLL96qZVuqMf9V2srf56rlFKF6kcHpew46od1q5ztc0Q1kArNt6gJTr/ke1
	jpZMeUA4VEYsd78TzUGaVeHKt3j/q8t3epHcvyK/ksMg9e7GJEaeNcVydUoRbsSM0wfhuhUQG47
	WhafjxuXd2NIr5xFDOUSvgX/bX8VL2ylmInt+LmwVS9p1eXLWIDyslm4Y92y2JEUc+HXKp/zmTd
	c+Fc9+HCRRxnkuuMimQxebx9KgMynhIey6op7jnyBlCR52deE5l4WArIYmLSN/nk4UU24p/x6sV
	rSrs8VYzvMRGzgkfauTKVxbBzcZTdR768Fca4QTBmBRjmqaCrrmJAheST42GK8FplIUwhHZtQxY
	bdb6Wqls+iWnFO+RS46v+F3RxCb/HQ0WpG5+poUXwqX2Lib3sx/BdyO9ukzgckOZ0IDK+ztc3
X-Received: by 2002:a05:6000:4812:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4abb57f6e95mr72061446f8f.49.1796154905420;
        Tue, 01 Dec 2026 11:55:05 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.102.216.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm23815865f8f.53.2026.12.01.11.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:55:05 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: brauner@kernel.org
Cc: dhowells@redhat.com,
	drifabdelmalekmohamedsaid@gmail.com,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache filesystem
Date: Tue,  1 Dec 2026 20:55:04 +0100
Message-ID: <20261201195504.11066-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
References: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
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

Hello, 

I sent a patch for freeze protection in cachefiles, here is the link:
https://lore.kernel.org/all/20261201194842.10572-1-drifabdelmalekmohamedsaid@gmail.com/

> Sounds fine. It's the same pattern as for ecryptfs and as the xattr
> helpers already do since 80887f316729: take mnt_want_write(cache->mnt)
> before the parent's inode lock and drop it after. The call sites I know
> of are:
>
> - kernel_tmpfile_open() in cachefiles_create_tmpfile()
> - vfs_mkdir() in cachefiles_get_directory()
> - vfs_rename() in cachefiles_bury_object()
> - vfs_unlink() in cachefiles_unlink()
> - vfs_link() in cachefiles_commit_tmpfile()
>
> Please double check that there aren't any others.

It's not entirely like that, because, as i specified in commit message
of the patch, some functions like cachefiles_bury_object and cachefiles_unlink
assume the inode lock is already taken, so freeze protection is added to their
callers.

Christian, you can also check the patch for ecryptfs fixes here:
https://lore.kernel.org/all/20261127195500.1414-1-drifabdelmalekmohamedsaid@gmail.com/

Cordially
