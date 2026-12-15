Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297421;
	b=ko/hdy5nrY72FEY58iksxDYl5Lm/cNwzs28FXMHFMzibDbeqFqzd3FgobtrOvyPmFu5B
	 MuTLB0Hex5LppqFvxBdEJ46MJ276o4rkrCdiSbLEOke9ghtAZ5YIFEOHbaDrehSJb9+UJ
	 C9SF3lSLgiyJYgiBqq1T5Sadjtg6dJir7URKgSCUt+Fsq4/H3HP7zVuY30BKl3/dQxKA3
	 BnU31L0WlaHBG5yGkEcNlvrL3dOX0kiTTGd6bSdIUC3NuJUltP8LB3vWdTC+Eh2PGTp3h
	 X6Ek5xqbmNfGVAD5WOwTtM4wbJuPuO06QtGSlADHx9v8wueV4UhTatUohS6XgWfYxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297421;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9pyVcxQGLJMr0LoZzcNf6lhBUnzqTs2hPQR+pSz33JI=;
	b=FDdyQ1w17nY7ZeEk6lzWjhnYJC67xttADgOCvnQAqnrix3pujJ4NWG+Z8tQUK02nHzS7
	 S++GoDEuolnEwj3ETTs3NGdtD3Ezxmq84fYKN3n9GZCML1kTG2awyYmy4tATqrAYIe0M0
	 rhfWlCxnyfyUP89u9zs58NmvvFjVi+tVCX9uywkNgQmLawI5tyKBo0i5zvdK7cajbK/6L
	 XLTCiifbyEcXRSDjXcnKsr6jreOwOWFAbOoMZOtocT8PVgSHyrxcFesZgDXNNIscwEVaB
	 KFjXmQgZuz1794gJn4QyaINl6CuHXKMMdAXs3VLBjyg59Nb/LdxGaBKapLZ7IEm6Ddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Wle14pYd;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA427606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA427606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Wle14pYd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797297418; x=1797556618;
	bh=9pyVcxQGLJMr0LoZzcNf6lhBUnzqTs2hPQR+pSz33JI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Wle14pYdFTR4qgs/4E1OuHF+UPVwVzXku7Y5oFYpx+pcarb6AYUNdOJ+efxKwL9iP
	 d3Y1uTTFdaQcit6bDQjhaGd8aDXM5ucBQqbSf+mIkXZN827humaoTpUNQzLmHw56aF
	 LTSnZgXjms4DkuGUkT/ygfcwBdwLcZ2kpmFvsIxShBAxksWIZY5q0IF01lcCu/vLvf
	 5N48exeyscvwE2vBjAkGvpmCJxgfMAx/5o0iADwgbIi0J0B4G2tPYjEcY86wXeE3im
	 1PGjnF8wR/66hqnF6N4WSpv9+sfIa30FPe3MLgYNR4cFqDozr0gvRHur57KN1qq9xH
	 49VUYriXm1DEw==
Date: Tue, 15 Dec 2026 01:16:51 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v9 13/18] ntfs: zero a write fault's new cluster before the runlist shows it
Message-ID: <179729739995.1263229.8546643500075211404.b4-reply@b4>
In-Reply-To: <ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me> <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me> <ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 7fa0fc3f1ac26202681537b4661e181b6626f76c
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

I agree, and I prefer a separate patch too. I reproduced the bug with
dm-flakey. Without the patch, when every write fails while fallocate()
fills a hole of 896 KiB, fallocate() returns EIO, and the whole hole
then reads back data from a deleted file, even after a remount.

The patch passes zero_new =3D true and drops the later
ntfs_dio_zero_range(), as you suggested. The zeroing now runs under
mrec_lock and the runlist lock, so the patch fills a large hole in steps
of at most 16 MiB, the limit writeback uses for one mapping. I sent
it on top of v10 with your Reported-by tag:

https://lore.kernel.org/all/20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@=
proton.me/

Thanks,
Ernest

