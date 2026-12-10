Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902937;
	b=NtxXO9liqif2uiEjai7D60Qov2PVouh5OH0GpDtNV4VjXbhodKpFsLnDua7zAqoHb/9w
	 dSMCEEZZ7pkn84KswfSSg6+/lSi9fbODmFO2l/1X3b7CHpQsSbojEG9CdrgsCPL2BRAWm
	 9hyWTACpU7efAQ1xtBIx/f6WnhWG2+0HsEx/7qXIXCmBbqu/ZH6O4xmdbXgD0p+bEj+DV
	 A/4ftXUNNiyjhv+fz/LAbaWTH7eoBfdOGhNgwgO0SkNUjna26/Q876WML/Hj3/eFT0SPi
	 l7qtFlG2jrnKQMMU2iZit47OnzzMOzMxiEZIDzPtgpiSq1X0cOM+wiP3Ufar17Xp4tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902937;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7YhjjBfOR0FGqmzk5FSm/HvVFI/Tj3cYFnow2EfKP18=;
	b=xip/h+cM3XEtGEBWK8gbz9FX64bC/j7ipMJa9ruDHmojUQNCd+0Gq5jXFfnU3U4hq27S
	 E74LFzAr4DBZdwLfgTJNxakCzYfds4Sytm0l6nocOG6tXj86z02TKDVfqkCDp4ms2HDNs
	 Jnp95aia5UflzXtbw7QqYf18zenAHEB6WP/azYUI0zx1G42gjuKX+rSiCik3ZWW9Rhyq3
	 Nzep2HHfpstPxTzNmsZNZSptR3EP00rG7njwJ5r64MbnjHzLkebYWiFPUwOQemH2Il435
	 anmAXhLRx2dsd9xd1OtAZgQUfI9R0TuTmQn46CWagyLbMsIlz8jRvvj8Q9U70kiiy6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrl4EyLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E341B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrl4EyLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541811F00936;
	Thu, 10 Dec 2026 11:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902936;
	bh=7YhjjBfOR0FGqmzk5FSm/HvVFI/Tj3cYFnow2EfKP18=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=hrl4EyLAvPLfuJOB9bv8nX2KOejTYDkmHnC1vm7dhaHH5R42CnDj8goQOQ+lKPPxH
	 ZqwZppI3E75eCsgkBC4BrjxWoKyWWDDY3h0PlWbpuBHCGzXb/SIkz0T1n/vd7aHE1W
	 xx77gqBxwuH0xpRStLg06Vi07NaqFdJc2ZrPEswNMDFLPUm3iggmgxqKB4jwVcTGiN
	 +3pvjOf0jG/EPDmorLaTzhXlJUZroprvabB+QABrMtSdUKXRvu1efM+5bFvngfQARH
	 S1O2+5dbld92C5nsL2+PDwm0d1j0SU39tz12zkx3eupHUEb9GZzlK70KE5x0i5SOvw
	 dPF1JlSPUq/7g==
Message-ID: <6989b7bd-2b9a-4040-94b2-d5a650943da1@kernel.org>
Date: Thu, 10 Dec 2026 19:42:12 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Jinyoung Choi <j-young.choi@samsung.com>
Subject: Re: [PATCH v2] f2fs: fix to keep m_last_pblk across direct write
 mappings
To: keosung.park@samsung.com, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
References: <CGME20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
 <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 18:48, Keoseong Park wrote:
> Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
> contiguous sections"), a direct write in LFS mode that allocates a
> block which is not contiguous with the current mapping ends the mapping
> and remembers the block in m_last_pblk, so that the next mapping starts
> with it instead of allocating again.
> 
> The value is carried over in iomap->private, but iomap clears the iomap
> between two mappings, so the next call never sees it. It allocates a
> second block and the first one is left unwritten in the log.
> 
> Keep the value in the private data of the iterator instead, which
> lives as long as the write.
> 
> alloc_mode=reuse below is only used to get a non-contiguous section
> with a single writer on a fresh filesystem. Concurrent direct writers
> lose blocks the same way with any alloc_mode.
> 
> Testcase:
> - mkfs.f2fs -f /dev/vda
> - mount -o mode=lfs,alloc_mode=reuse /dev/vda /mnt/f2fs
> - for i in 0 1 2 3 4 5 6 7 8 9; do
>       dd if=/dev/zero of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
> - rm /mnt/f2fs/k1 /mnt/f2fs/k3 /mnt/f2fs/k5 /mnt/f2fs/k7; sync
> - echo 1 > /sys/kernel/tracing/events/f2fs/f2fs_map_blocks/enable
> - dd if=/dev/zero of=/mnt/f2fs/dio bs=8M count=1 oflag=direct; sync
> - cat /sys/kernel/tracing/trace
> - cat /sys/fs/f2fs/vda/dirty_segments
> 
> Before, the f2fs_map_blocks trace events of the direct write show that
> the first block of each section it moves on to is lost, and
> dirty_segments reads 3:
>   file offset = 512,  start blkaddr = 0x1c01, len = 0x1ff
>   file offset = 1023, start blkaddr = 0x2001, len = 0x1ff
>   file offset = 1534, start blkaddr = 0x2401, len = 0x1ff
> 
> After, no block is lost and dirty_segments reads 0:
>   file offset = 512,  start blkaddr = 0x1c00, len = 0x200
>   file offset = 1024, start blkaddr = 0x2000, len = 0x200
>   file offset = 1536, start blkaddr = 0x2400, len = 0x200
> 

Cc: stable@vger.kernel.org

> Fixes: f0a7adfedcc8 ("f2fs: don't break allocation when crossing contiguous sections")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
