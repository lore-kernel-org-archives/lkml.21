Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660105;
	b=yOgv6hH3DQ6eVFAC7YPiOEfXX1YBDRg/1C02uduUwLaN6Y3rumht4vmFz5IuP76O6b1g
	 A7dkJLdTZUskIsTOzGVuqWv0wbmRthN1GMOidum8EB1NZTwxM39Hxtk4l6OwB1A07ljE8
	 IihhWz46eeo/vmkleSCaAvw31s5CbLQIfyg4SidYA0M2A93pIquMGiTWzoFlk3sL2diMD
	 +mdqDGUN8Jf8glLttw4pjkat9IoPJIWxlNyeDvxYYrFOYWo8HZ3rRqPuwb+IzjIShxV+d
	 U6clvZNl/pd87ugXDLMpatOyQr1xCfegKdgKMW0vMEiJEunHY8LiWmXON6FxmL59Caw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UEyT5RcmB9HIUt6MaQfrlDkMWfIfrzM27wG6HeidBl0=;
	b=jg2wDsA1DWosjoF2mk0TcfGVVMSIGMIBSHOShdLicWPSY4rBYXU43wmm12bKwUwtsVbF
	 R0YK/DNBOo5LhwByZDiZX9cL3OESTHPHBmr1Y352u45kuJrtcBCdZuKbFlvniH37JFlD7
	 5GkCZjIFL8RbBsWMOVw+G6CLISJ9Z01rnsbX3QZhqTYqCGrqx5sxNKv9cHFULQH6VbcwN
	 ZqqrpBez7Qj9EdD6bCbLluPmlKiLoNvtJ1BoMIT/+bLNBftUkzTzP1E/j5vdtKjkj9L3t
	 lfC4q5aQp/ZbxDwqZoiJFuSVRVCGv0WVJYd0SDlDMgSL25NemvxheaFS+HrrIZQ5BJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dxcf00tG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22FE606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dxcf00tG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E434B1F00A07;
	Mon,  7 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660104;
	bh=UEyT5RcmB9HIUt6MaQfrlDkMWfIfrzM27wG6HeidBl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dxcf00tGy8SDJq682m13qKrb458+HvBLk7pBZF/odQEJofgRKKgDm4WBSOd83S23G
	 +3rYzDVCM8caMv7cidpFz8h2WiUiYt4oqsp21ipO7RNtHZYsJevkQ6eCdMlXW3w6B+
	 8NiLMq1DAd1kUGx5m8XcXYI3X0NgCLWvpWJPYbNlvNLfA45UF/hCRXiwTueFkmjvqC
	 PUEYGPQR2jaOMpelvViXdZmTMBokkypRM/dklvi+mSwuW7E59MbUJQNm3s2wuJWVYn
	 BTg+wGSpadwwIfQUhdGz5+9E9UaGzneIClpfDdgnm2o9kgiPPlV5A/TIyz8YfaMc3p
	 Qr3CsdIXG5QoQ==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: kernel-team@meta.com,
	Catalin Marinas <catalin.marinas@arm.com>,
	Breno Leitao <leitao@debian.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+527fed49e5b988882c9a@syzkaller.appspotmail.com,
	syzbot+4d078516add5f4f12cea@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] mm/slub: don't let kmemleak report rcu sheaves
Date: Mon,  7 Dec 2026 16:14:58 +0000
Message-ID: <179666007834.2350166.56771120146200553.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123152313.359601-1-ngocthang2710.1999@gmail.com>
References: <20261123152313.359601-1-ngocthang2710.1999@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 23 Nov 2026 22:23:13 +0700, Nguyen Ngoc Thang wrote:
> kmemleak reports sheaves as leaked:
> 
>   unreferenced object 0xffff8881009d4e00 (size 512):
>     hex dump (first 32 bytes):
>       b0 7e 81 2d 81 88 ff ff 60 bd b3 81 ff ff ff ff
>       00 12 04 00 81 88 ff ff 3c 00 00 00 00 00 00 00
>     backtrace:
>       __alloc_empty_sheaf mm/slub.c:2854 [inline]
>       alloc_empty_sheaf mm/slub.c:2874 [inline]
>       __pcs_replace_full_main+0xf7/0x330 mm/slub.c:6094
>       free_to_pcs mm/slub.c:6147 [inline]
>       kfree+0x353/0x390 mm/slub.c:6923
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] mm/slub: don't let kmemleak report rcu sheaves
      commit: 9d776af4833ace38e43e120ab077db8895493fc4

-- 
Cheers,
Harry / Hyeonggon

