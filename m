Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867398;
	b=0JLoGxT/xn9g42y1EJyl7H7pInau/Can9ZmWlBuqP4biZThP9Qhws29cNftQ2SkpRPs4
	 eokJ0UjJMWLm3P0TfR7nPolpzB2HokKQ0tyu9qF37QdNwT8qlLCDlEdmHS6EHwcDPxeYA
	 RgV2HguXYMSLfYMOT6LtZrx68ZOf0HUvkVJVDUQv2Z38+GiflTEYPHLpnqWvyxcjMw6UE
	 pvXylvKBPihD+47wa6sRXRffrsMmGLCRoUOz1x+skrvITTmAYeRqU38RSJrJybtaQ4YVM
	 cywPegClD5WWVIVa3Ks2qoNpV40n/+tNWjcH+81X1IeX78vvkCKqxYgyAUNMfcCTs/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867398;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZBxws/4nuLYXolRkZM5YVyIWbfwU+7stnRdQPTH3FHk=;
	b=1xL1FNsgt+Q2x2CAukX+Zp9bf1Jtun26rWX4mG/CvUA6alSorC/h3AVB2kDAcDrCW9b3
	 q+Z6bamtuRjN6D49Y7IzVGfiGgVTeGCDjOd8uPTgjqi7xVdjYInn8+SklGyrvihmEb3z/
	 o8T6hVCUudfDzCuh6ELWrutQOYnNNg5r79q6avkvhl9bnxWwEymN7GHYv21/GHjK+cbPS
	 biDoEew6j+Zeb23y+oVfUT7evPFe+nfjpl7jxBSlZELStu5qASHjU0XSHQCSmpnEk+Sal
	 sVCdyhhIeKcn2hblVUhT06YFo6J9QEDAcSX99QPeW+nCTJUBvHaIWDSkZJ7imIfOQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dgTOpS/0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E215606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgTOpS/0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C99C1F000DA;
	Mon, 21 Dec 2026 15:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867397;
	bh=ZBxws/4nuLYXolRkZM5YVyIWbfwU+7stnRdQPTH3FHk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgTOpS/0bxt1qAROsyKtq3KJIqDV9WVhmJN8c7CCqze1m9yZOSmp/jRTzywXtM4v4
	 s3/QBeWso90soSHNsbnMKnE9pjOD02KapgnhoGMAneGx3k0ocXtitUu5j3wogOCTrD
	 X59bemiJRxkfvcWKm26UpOK9nj4FNulNPe0IwlehpGdjPUrAkMJYHONuPqDq/sujxa
	 M4Y736T5taMguK+mKFzXlv8kyvv/Un6pzto/haE8NmwScoffbwj7jcRJjwgXjnrFyq
	 XVrNeSxcMir4Xf+YRbl65ryWrXoVaM6Mks8zU7f4HZZZKz2vhr0YUG1h+sj6hERqx2
	 fWh9tp6Ezu5iA==
Date: Mon, 21 Dec 2026 17:36:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Phineas Su <pohaotw@gmail.com>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation
 failures
Message-ID: <aylHgRegiekkj-I2@kernel.org>
References: <20261219193734.15999-1-pohaotw@gmail.com>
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
In-Reply-To: <20261219193734.15999-1-pohaotw@gmail.com>

Hi,

On Sun, Dec 20, 2026 at 03:37:34AM +0800, Phineas Su wrote:
> With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y, KHO is enabled by default
> and kho_reserve_bootmem() reserves the lowmem, global and per-node
> bootmem areas on every boot.
> 
> If any of these reservations fails, KHO is disabled and boot continues
> normally; the err_disable_kho path reports that with pr_warn(). The
> individual failure messages before it, however, use pr_err(), so the
> fallback of an optional feature shows up as a kernel error (e.g. in
> "journalctl -p err") on every boot of an affected machine.
> 
> This was seen on a 16 GiB laptop running a distribution kernel, where

Was this Ubuntu 26.04?

> crashkernel= reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
> reservation fails (messages from a v7.0-based kernel, before "scratch"
> was renamed to "bootmem"):
> 
>   KHO: Failed to reserve lowmem scratch buffer
>   KHO: Failed to reserve scratch area, disabling kexec handover
> 
> Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
> that their severity matches the fallback message.
> 
> This problem was found, and the change drafted, with the help of an AI
> coding assistant (Google Antigravity) while auditing the boot log of the
> affected machine.
> 
> Signed-off-by: Phineas Su <pohaotw@gmail.com>

I queued the patch, it will appear in the liveupdate tree in the beginning
of the next cycle.

>  kernel/liveupdate/kho_core.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)

-- 
Sincerely yours,
Mike.
