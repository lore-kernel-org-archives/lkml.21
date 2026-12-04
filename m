Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395635;
	b=RobLkMeHYNALlyi+CAMCFnCo3VOYhciyNtcl0/gcYa9N5CicP+WS+BZsrQnWmkR9xPcY
	 ko4nOvvBLbcxAe82xIPiTXQMDVW1TQRoX8kXxCkqd7IM00DPR14Atc6zPseFtRKtlebxz
	 gWw6egGgH0NqHRlBA67baEbFHgyP2omx1vkNH59SBmoIXNQEVqYeukkKiLFAV6ynKAjN3
	 ZAVx7fZXrS2uQFd6oyITUt8rc7/2rD0Mw/7GPTbGsIsi0daf07TdsPGMolWnSLDdHktXo
	 huKWWwQafY5JyhRAfgmESBKjgpbRKfbAmLCDb9yihyJ60o4MHNJGdTkNQZdP8LTyHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXSnirR8Vk/djBbxNmIpzwDriDNChpVrldsQKE7xcsA=;
	b=A/BaUUTrRdWN5mnt8khACmIFU2rXb6w3UmvTte3rtGit2yueofhX4CYWAHSo2R3DLToc
	 5G6iQpAZUy+oWlGZXqq7c6V54Hqmk21Pifzx/TpFHwp5ZtV+J78/NNEedrbNZFMzjnzzD
	 Fo6FMiHkBtfMesDCpEBgW9kZudjJElDMBhm9LyTzKL600SrjJvJ26vxxkB0zIeG/kJG31
	 7PhClayyndI3yWjhHUwDfAoIW1KE1ImO9/yZFMtGs21D9c1g0Q445dSDb361FO13xYURG
	 U08rlcbU0IRHfseUYJ431IobvbhyugVVwHzHuhlpnUBseXVE6/hNR2Sq6wLMJTRwA9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BZIO/wFi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8109606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZIO/wFi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19BAA1F00897;
	Fri,  4 Dec 2026 14:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395634;
	bh=dXSnirR8Vk/djBbxNmIpzwDriDNChpVrldsQKE7xcsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZIO/wFiyp5cDyfinwYY+7S6uTlPHhAGZp0DqyzfZSrlES5fUNCFtzRyZMSIeXihP
	 +lnz54EDbDDOBzfYYssIR7aRFQ/Anlk1WU0Horwn0XNmiGtRm3bnZf9KQHXraQ6qbp
	 ETH3C1Ay1CldQBmv0F8PPTxheF9I7uetKjFIRxJUVUhz+L9mnpYK4tSPs6undAR2BS
	 NSSoezfmYeeCQQr6NUZWl4xmfwQlbtjQ8AXYR1zXEEsS3BuySk0EfG1r57n5j9Qshk
	 HBNwWFt5jRFAU8V2WMr4j9iZt5fGSKvg7N6Hq74Le7cnmLAMePceyAgiaE0GmVry+9
	 Jkp76Pax88T9g==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: vbabka@kernel.org,
	akpm@linux-foundation.org,
	Hao Li <hao.li@linux.dev>
Cc: kernel-team@meta.com,
	cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
Date: Fri,  4 Dec 2026 14:47:08 +0000
Message-ID: <179639559078.3525395.14944769243839504613.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204042323.94164-1-hao.li@linux.dev>
References: <20261204042323.94164-1-hao.li@linux.dev>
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

On Fri, 04 Dec 2026 04:18:16 +0000, Hao Li wrote:
> The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> results in duplicate trace_kmalloc() calls.
> 
> Since __kmalloc_large_node_noprof() is a thin wrapper around
> ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> eliminates the duplication.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
      commit: fba07bcaada3a6cd6149725422e11ca4800726f1

-- 
Cheers,
Harry / Hyeonggon

