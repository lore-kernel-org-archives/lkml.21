Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158342;
	b=HMHpy/ywy5VfDlJKsOlaUKqmOs8qqoJx4ycZKhSdBtWZq5JdLI1rfLCYjkwOLH8mvHDL
	 Zgpt7sShLuZFIlBSxVChWWcdK2U8GDeJ2BWzCNMpgl97mt9EiGMOSQGUlSWNdRq2FiqAA
	 uhVFTqCJp4BTq1MR1CIXkS8iC7rrtDG6Nf95gZMPNbBEY9FLAPcaQZUGs9dchtQvwX8C4
	 Isj0yqnZW3CcLODykYiBRtFdavUejOmrpAjA9p1MdmNZZf4V2DsekbODPyCBnef8rr5Pd
	 IOlj+pwVIYX8x54Gk9lUXif3Ei4V/zOPH+/bM7ONa4Nbx/lwnXvTNEubfdxXf5x+83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wK3uHDUaqlAhaa5+Hk0K7taAjpi54aJ4wL4sciYpICE=;
	b=hI2oaerKUsLpKIna8ZeDBIdVwG0xEURMgBDgbwrEJsvYFgdaQx7xjdQ7KOTp4teQ+SgW
	 QqIY1Vr4iBt4AHBbSJ5jVAXSjFdj2P9gC+dO7AR46as+DTwzhif6sk5mCquwW1wxsUklf
	 foDtlaRzSZYBblYhLWI1fyDPJsc4/oYjb6+ZmmXEfL4SyM2IxgE6ZrsJKrMOqtH7I1Tgs
	 VSEcVfxEFHvAsYMjquheoVY+8u+S8qi0t2CrMTe77sFZnPXechI+X7gNajED9QHAj1w48
	 zwgTELYHJJqhLpebr/0W+C8OGkPbRWUvhWm6DJ7j2NhM9hRioqGXrOmHXgdOYE+BMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bc1JWZ4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98BC606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bc1JWZ4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5F41F01562;
	Sun, 13 Dec 2026 10:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158342;
	bh=wK3uHDUaqlAhaa5+Hk0K7taAjpi54aJ4wL4sciYpICE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bc1JWZ4e9ps5G0B8HthhAZFUEbwhrqNoqfENciGG2MxhtbGH5KpyuExtMWGlIOvnH
	 9BqsRPcWTvmEYsTRKsOzBwk9i1XKcJ99uZp9co66aR8T7MWP5PD7qdfCd+DslU3fTC
	 g25iA4lI/qsOpDDYv914VJB0hultQlpIclK633drYlK0dupveIm8GveDnXxgYKJ3Bz
	 a5f18QeokC86IrKB99BEW+B6NsINzkv94eootzQsbkdgiLOksQu9uOi4dOAs1vbTTc
	 KVkGKFFErZZdPpDOCl4U5Jxz9vE6Lzmbf3jZRYJXsS8BRx0+fr2jf26ERM9/NxjefA
	 uuomvlzX7PmRw==
From: Mike Rapoport <rppt@kernel.org>
To: tatashin@kernel.org,
	pratyush@kernel.org,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	pasha.tatashin@soleen.com,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] kho: handle failures to reserve preserved memory
Date: Sun, 13 Dec 2026 12:38:52 +0200
Message-ID: <179715832012.737179.7211179026306709122.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sat, 05 Dec 2026 20:15:05 -0800, Chris Down wrote:
> When a kernel boots with a handover, kho_preserved_memory_reserve()
> reserves each range of preserved memory in memblock, but it ignores
> failures. If one happens, memory that a KHO user still expects to
> restore can be released to the page allocator. This needs memblock to
> fail to grow its reserved array, so it's unlikely. But if it does
> happen, the result is bad enough to be worth handling.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/3] kho: don't use is_kho_boot() to check for inherited bootmem
      commit: df70b5a6107d6ba18d75051867c97c4e3ddc63e9
[2/3] kho: leave inherited bootmem alone if the handover fails
      commit: 0b38e69111e40e4a5feffaaf3bbd0df9f4f6314b
[3/3] kho: drop the handover if preserved memory can't be reserved
      commit: fa7ec2829a6139c2e1fccca750c3b4ac2c400c28

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.

