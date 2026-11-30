Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024961;
	b=BowZ7bfitws3HbWMQ95/Pvf1CwmR5yZQ8x7JzFzv1UtxZTqqdk2V3RtAgoWl21nldkta
	 YEaq7+nQMn0itwPYiJI0KJPmMEqgblqbCPqaIiERQ+MNSuiFx7zjOVUSKyBe97ShgwNvd
	 uwmPkSCcJ8RKfjUmM88xL6vA7Vf38ThEWCD3qxlpehC34KWSkE/GspSfLAkBadcLmPnKn
	 ZdO8oVRejqT00ZEgJiAnhIcRi2HIL26BodQemMfpVIgYSLh57NWOKYfLHxs4aS9qLKzwv
	 BiOS/1+F6FrnwkLf/rQMGJ0/A5p1LWcKTmiMnNA8+BFL5JhkdbNuycT4iRHUEg2XmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=itMvXpZARcxMn2QYKFtNxNrfB0jquHmLMeQh0Bf1orQ=;
	b=kbRwhbIOF50//xX/r8/bL9R9jfMD/XL3yoYe0SKkVs/XLTpG6UTstuoky2scoyQtGrhE
	 r22uu914XkDEXEMVmccCAQjHJW+HzM7OXt6xqH8YQiONq/njWfRywlh+1OJO1nSt3X2XO
	 1iqdNCprRKo5CxSZpXIDRStxN2tOTFqLOl3AoEfSEzmndDolq4CC0EqxRCcqqAbHe2iQC
	 uYB+WhB3uDnhng6nsl3/u8N8kkRX6BvFaZEU50FCxNLlF5friRdYIzPss/R5qMn+akhWO
	 yFu/HwxyDbEdQovILL8CMyBTYrcXaZVs5WNbKoXDPvLkoiS8+clQU64T1OcP6iEcdVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya6hLtAC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1AF606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya6hLtAC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DAE1F000C1;
	Mon, 30 Nov 2026 07:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024960;
	bh=itMvXpZARcxMn2QYKFtNxNrfB0jquHmLMeQh0Bf1orQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ya6hLtACenEG0Oz51q9epKD/pCwo1Knnpy2yBX/UxAWoYIyUrXS1kjTyCu2EYSsBd
	 +I3ZLD41sEO16Cq3rq4ZP73jui3HEqi9NnNqpi1/HgcMTyD/8n31euEUSMHU9dnsPJ
	 3HmFmQBcQkmFXOsbtWju8BYBUSjOYj1qPIUMapvqChpsLbggbga0aJKp/k3BO+xw5W
	 6ShHoTjktEdUoA5iQnyXXV2mGms3GqY50W8WbrT0JLIQ0upZ9OQhIt16p6jrnSI5FG
	 CptCwEIxrbWr/1gRmnR/t5tqwTAQ4b9agRwK0PyK4gEzLE6prH9stExqrj7JGTZn+N
	 AOe2VjcDiDevQ==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's cma
Date: Mon, 30 Nov 2026 09:49:13 +0200
Message-ID: <179602494088.246013.16082861920715935273.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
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

On Sun, 29 Nov 2026 20:19:22 -0800, Chris Down wrote:
> KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
> so its free pages show up in CmaFree, but two of the CMA counters leave
> it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
> /proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
> kexec.
> 
> Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
> kho_init() already does on a cold boot. Patch 2 then adds bootmem to
> totalcma_pages after both kinds of boot.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
      commit: 87e70b5804ca0a315fd9f1539eff7f3d09a02674
[2/2] kho: count bootmem in CmaTotal
      commit: 0ec4b690e8cd27e58764892d8889f0046fdb3bd1

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.

