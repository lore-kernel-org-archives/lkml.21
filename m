Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990580;
	b=pBfuin41MHuCx4ZQHIPw0PKaNibZG2RFLlkVDl1h078RkiCHvM7AMqwjOKO5f6z87b5v
	 dM6ZP2lMumwC912vS97cggZs04cGplYT9Y5fBWCt3uEhGDgFBFwuqglavhfQHH3d7jp/4
	 HLnjM+1bCA65fvqV432dFSP6XH+B4C0WQdy0TS+s+tjmVrSeBh0YtD2WCZ44kfW23l+P7
	 UK42KtyvsL0I+f31QydzLMOMGumbqVV1922BxCEyBgGyyWHfZW06ME9376Z95ZVz5UKb2
	 /uee5s+BGff/wyxVeE1Q33LvNZv3kBkFbGlsa4e+dGDoLk4n/JbXcPCS1F80tgSoT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y5hTKSXbbE47zfjtm2Lhu1yc/ZjrnjobtnxXdreb10o=;
	b=35E4yACyh/X3EocF/h0JDodRiWQaf/d+tRDUW6QhOwzIHQfdoz5rvF6aErClFgkIg5b6
	 gsHOVgTO/d/QbDpxm9OMto0IPT3t3dziu/xFHveuyucD9m8bskUbMcdeMffAyjTl7PUFq
	 RtiIKvMeBu271WM8fw2sSreYVooR6t3o/ubdnksyYpBlviNJcilUAtq8Qp73aC7iATDBL
	 JFnXAI6jDTjn0HVUGvGG+JSbMMssuWQ88ZNQAgCp6n7GUYGiqn2wdgqmPNnVtfjN+tbtp
	 Pa4j1DzVtmm1YbgOV/7OqF8V6+LjlYKzeJcwy4VpD0GvreJlReLWIImpYp8osT44jLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZoajP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C33606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZoajP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5B21F000D9;
	Wed, 23 Dec 2026 01:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990580;
	bh=Y5hTKSXbbE47zfjtm2Lhu1yc/ZjrnjobtnxXdreb10o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BrZoajP6Vs/cF61V9JADE83mwIEhQHWH+8fSexSUXiOoBbCXC7/pcPQpz94KdDHSO
	 l05BUJy9Zip0ybhjp7aLePerQv7nQXAg6pwtNwkZoKxWnbAFT7e1T4IupZW683qfRg
	 EYHOVMo9daWxB3lob/xJ5NHkbMJWeynL4PCEPDcCeo0hi1DoofwtN02RNax88gqsqb
	 ABbXSMtfXYcnJShBdjbAAEA3olOZRJVkSD5V+EJaGHV4nty+4ybltEgMOJar2Y2wlA
	 kJraauQrp9w63+xk7bY3uAv87UM92WBRNNodExb1d/fHKWcBaUQWKl1AGWT3vTbKto
	 dHgKoKLq9OL/A==
From: SJ Park <sj@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	baoquan.he@linux.dev
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Date: Tue, 22 Dec 2026 17:49:27 -0800
Message-ID: <20261223014928.95331-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
References: 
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

On Tue, 22 Dec 2026 14:57:45 -0500 Pasha Tatashin <tatashin@kernel.org> wrote:

> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.

+1.  It is never enough to appreciate Andrew's great works.  I hope and believe
this change to give more free space to Andrew's inbox.

> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
