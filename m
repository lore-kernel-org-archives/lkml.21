Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374840;
	b=vkRvfqWDnE+RhV8whnHxU8M3mHR8f0qtLhMlxsNuDp0FMk1vgh+GdDauSczlxSrthbsZ
	 lIK8Fsuk8g4EvHA9T6x0Yp5WPE0TjytIwT4EuN4edhBBuo3ljHTr1tAJm5dLJ4AvqY9/W
	 Gf8S+f2MuEDeJLAgMMNvAlGMPAg41XH7ftUABk4VvddS6c0yuQJT+noEXXuFzEFPw6fLv
	 7+SO8F1d56YekhIe64R1qtBnI7YYJf9rx6BpfA8LpQNeiFinp0l1hBsZ4xDQqOnnI9CPs
	 A6gis+45P56oVSEMs41NWSosip98E1YFbZ57AT4Xc2fTBHR/GLTW/v2Oh0r546jymNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374840;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2oylHm0Ip7+a6j4a1nrHJPoqs+h1C9LBcVXB3vcCs1w=;
	b=QJwH5JEi07zzn9D2TIbjuiuuFzkek3XLHA/uetEJfsMPz8dMNUSKdW5Yhkrku0pafb45
	 HM7N3QlITSX8xXYTbytVBZpjdbAuf+mJfc9E5HyUvxBBhFbRa/DXKSifx07iFLyxczjiG
	 JjEY+Y1kymSPVv47BYk9JHV/3lcLIolA+5TyckTM3JWIACQPJXfMLFEzNV5EHTEgwn7K4
	 Ir8/3WO6dFg1NsNy/3tW9DuhSE58OfNG1owa2yH0W1BqSGue6NqbHUS+r0eI3i5UN3qAT
	 g/M93PUkQFFSsOiE3+pecnCPk6Xp3j98Pr3KLGjTSdawGdOMXhnim7TkwEXsZEBki4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpwYrPE0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F96C606A31A;
	Sun, 27 Dec 2026 12:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpwYrPE0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E941F000D9;
	Sun, 27 Dec 2026 12:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374840;
	bh=2oylHm0Ip7+a6j4a1nrHJPoqs+h1C9LBcVXB3vcCs1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BpwYrPE0e+aAAE58ETSDTLaybR3s1UAMI7mIgxoCS52KKMoFeanZfVBd61czydEh/
	 VCOPhwqaxBVPsciztGvvZK+u+AqkKYNf4W30KgukUTh0UM0ITGeIVw7REr5lKqzu7Y
	 A+4yPs9EWtldAaV+wNFizYdZbF/hpn4ef7wsUfbOjTLuTrvibLZdJ9E0BbEWazNmWc
	 yrR6gZD34RKHRHtYPe0wlr3T8MW8M2vHdv1bCCSJatHcWilMFbNfDoElYe/ZBdQnzW
	 xksi0Jyxazf51y8Fbr29VaE9hJy44Gr1omsMc2Gj3uknsQpbiD0cfZZaJL8O6krZMx
	 VTitQgKnTGJaA==
Date: Sun, 27 Dec 2026 14:33:55 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, pratyush@kernel.org, chris@chrisdown.name,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v2] mm/memfd_luo: snapshot the file position only at
 freeze time
Message-ID: <azEFs_ZOozdmnwsH@kernel.org>
References: <20261224132044.879188-1-tatashin@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224132044.879188-1-tatashin@kernel.org>

On Thu, Dec 24, 2026 at 08:20:44AM -0500, Pasha Tatashin wrote:
> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
> 
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
> 
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
> 
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

I queued it for the next cycle.

-- 
Sincerely yours,
Mike.
