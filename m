Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063801;
	b=ZBhNd8wYfZ0XcWi5v0tfsR8p7xj79kctMP1DUKzYsmfXo9g1IuDMC8RxRJHipOcLkGtE
	 E3gCAAZftohg2nARLOlRpaHGfz5/SlSp9SmVOXqZdhLMCrdoog7neQE+JhzQBJCePQRAC
	 otixMzo3Yk70uHhJtUpgPQiaLDum9tBkdrblZj15gderWJougOxJmI+xzzemnnQEYFK6t
	 nJJPFPEknXjbzZWpDTtFwxruc8VxlMJNNlTEdcZivUsgTKtWoHNoQQkoTW9HbVCcRczvb
	 Jo7wi04AhU4sF1hVOwRsAjODbMrnSjk39BQBbDXBsXy0vxOK/wS3YnBC7G7RKDsk2Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063801;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=w3uLesx9urof29YSA5QCikGvAcjhhlYjfT68//6/uGo=;
	b=Vft//rL4nDJk59tnEuUpXvBZrcE50OXsVzRv4Kzw8pfnBuXREWeEnDD5nP5u/81qB9D6
	 BefiHBlov82DDEYdnthNYRJuTilOHqK8GuHZKsyeRr4pz7+FiSCBbhxaDTNvAS+IwU3dE
	 AECRh237Yi62H6O3K4Bwuv+BazV6KJAbQ3Nu7/Wz5sTv8jSqQKIORl6S+TojKI8g6/1q6
	 u2Wm6toBCiKV6c1beiRBm3AYaZtSIGD5zOKpV7dc9NHKoBvlnRc8aek7fMVNfyOuRCEzC
	 UdOO5X6AAOxOmJ/hpmSwQJZrjgvMsaNXtXVRru2ElMSxJ07b/Yw+/p1N8MMejxsmCDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b="s57cL/0p";
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=kfz9lVOU;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB75606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=s57cL/0p;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=kfz9lVOU
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 5708020BD28A;
	Sat, 12 Dec 2026 17:23:11 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1797063791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=w3uLesx9urof29YSA5QCikGvAcjhhlYjfT68//6/uGo=;
	b=s57cL/0p+3EGKMFhZUxjtMSyT7zHC6n4blzRwYJip1CmwM7ecWBXgpDH5/3nuVAIhveJNA
	pYpOZa5dEJhKtKeArLwGaMkA85FI8ErM5uV1d4w4qVN1v5vnMPijeDMgjTCJkHVYGok9Eb
	oP20tlR6lT/AKIb97/31u++VEviQaucD/tv3iynwmkv7Rs58utbuMEPSKvy7zeQGT04spp
	2ESsxKDl98E4gjf6FnIaJU/zQp2RF4zq7PaD2wGNa7wqvawSbEN9lmREBbH9GYrBdP2u5E
	RyiI8YhpwP3xAPnxtPWxizx4SwGcgy9Ip6lRVBumFWmnqHOgLcLhE2bhN7ZrYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1797063791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=w3uLesx9urof29YSA5QCikGvAcjhhlYjfT68//6/uGo=;
	b=kfz9lVOUSTQjL8zWWFajAIWNqzkftLZ2nxh9OIwYNpjP4ppfU9/gTYMiTVBKCH9yBtQIM6
	448jH0q3p3ElE/Ag==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id CCAFDE0012F;
	Sat, 12 Dec 2026 17:23:10 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id C20C0220020C; Sat, 12 Dec 2026 17:23:10 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: zero the unwritten EOF tail once
In-Reply-To: <20261212063334.2374729-1-shawnq1@163.com>
References: <20261210151312.577309-1-shawnq1@163.com>
	<87v750mnhh.fsf@mail.parknet.co.jp>
	<20261211160914.1801645-1-shawnq1@163.com>
	<874icjwpt0.fsf@mail.parknet.co.jp>
	<20261211213715.1869459-1-shawnq1@163.com>
	<87zeubuvli.fsf@mail.parknet.co.jp>
	<20261212063334.2374729-1-shawnq1@163.com>
Date: Sat, 12 Dec 2026 17:23:10 +0900
Message-ID: <87v74yvrf5.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

Shawn Shao <shawnq1@163.com> writes:

> The image is not corrupted. It is a freshly formatted, structurally
> consistent FAT16 volume.
> `fsck.fat -vn` completes cleanly and reports `2 files, 1/4087 clusters`. I
> created the stale EOF slack using normal FAT file operations, without editing
> FAT entries or data sectors:
>
>     mkfs.fat -C -F 16 -S 512 -s 8 fat.img 16384
>     mcopy -i fat.img old.bin ::OLD.TXT   # 512 bytes of 0xa5
>     mdel -i fat.img ::OLD.TXT
>     mcopy -i fat.img new.bin ::LEAK.TXT  # 200 bytes
>
> `LEAK.TXT` reuses `OLD.TXT`'s cluster; its 312-byte EOF slack retains the old
> contents. On the same report-base commit and the same generated image, the
> unpatched kernel exposed 300/300 stale bytes in `[212, 512)`, while the
> patched kernel returned zeros. The control case returned zeros on both.

I see. For me, sounds like the issue of mcopy. It allocated and wrote
blocks, but it didn't initialize the remaining part in the block
properly.

IIRC, written block for FAT should be initialized properly and Windows
initializes it too. Can you create this image by Windows?

Thanks.

> The reproducer, image builder, `fsck.fat` output, and same-image KVM logs are
> here:
>
> https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76
>
> I also tried creating, deleting, and reusing the file through the Linux FAT
> driver; that path did not reproduce the stale slack. The mtools-created image
> does reproduce it without hand-editing and is structurally consistent.
>
> Thanks,
> Shawn
>

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
