Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374932;
	b=Lf/sXm6y+e7MmaVo97+R+ACeXkz1L+iD4WPke6A8SZosiwprRO6yHG60RPKcQ0FkjrKA
	 WkeoI4/fHenqMohBpySviG7z2gyUI0d/mmlu+SSbgwzB7W/mJbzvc8ACTew5I3f6ZntvK
	 uayad8ceRkj73EPjNLwErIVQ26+4kJW4+IaXAmgPuTJUi3XdT24wLtsmDILNUXpgJUpty
	 22P6xo7fSyrmw9rvc5alPZxwGySZ7yT17iL1S+Ukv+XSpeDrFNuvXoVHwBgIap+Imy4PW
	 noAq0bmsNXaUE0NJF2gelRjrCvz/SZ6vir5dHeuOW19crIi0zQ8SoJ3bWQ/ChhivTSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374932;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KNTijs6TO8/k7/HQ2cyGK8FEYq5eUDDe27PLaYLhODQ=;
	b=4FXrERC2Nt58KfJ0Bhs0R6mh6nSo9I44zlinQd3WXCCAZz056ATWRCClkOrS4G+tDLks
	 GPCIBto4UoGOxnCUryLqvJ9jY9yiPOjSuXHs7mg/tjbGx15astUEbRjbr0zE2FBH3L8nf
	 VZJYjGwf80g7Bayd98kggHHuDcL4eK/8fL+8zSQYDFUB2VuIEta6WT+521SQTTMGELOy6
	 oLo5YrTOzuTO0sGgd/bOSQlUJUXY9MhsisNYV6qNDnhkFHiLwe1ImZkGO6mwg9LvZUG/S
	 EO57qR+D1TyDcKfy8O1Gh1I8Rt2VFoj+gdwVa+0OAgV9QYDec5AY0wMpG995V5xQ80g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj+eXfpt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F4E606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj+eXfpt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444331F000DA;
	Sun, 27 Dec 2026 12:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374932;
	bh=KNTijs6TO8/k7/HQ2cyGK8FEYq5eUDDe27PLaYLhODQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hj+eXfptT2gx5TkO7Ocrbpccc4TomO1ExFKbVCMCp9qHOOvO0m+9Rcy3rip3Iz3/r
	 IDEIz5zlGnm4JbPcGxNcNwrZA3HU4rsgyVA5Lczj6gCTr3aybfQcRVMqtHOXZeLYGE
	 AxLWWQNsRMcrYGejf5l9Ug1adb9TrN3kQKEvqosxnh/LT2vjqm/wU0r+u5usyaP/XX
	 k4MW0k+YZ4+ZLzrANATOukeLQDrziX5rMv65irYG1kZE02cFecCjP3N1JV6/P9M/ZS
	 pQc/MfnP+Q/QhPpM+x8hRE+Hpgz9yLODBG8WiuKdfFdzOOG/1Rq/WiOjnFd82/dklg
	 WBRMrry5/hUrw==
Date: Sun, 27 Dec 2026 14:35:27 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to
 copy segments
Message-ID: <azEGD3gaAeQ3CS_K@kernel.org>
References: <20261224151636.33871-1-sinha.aryan03@gmail.com>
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
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>

On Thu, Dec 24, 2026 at 08:45:42PM +0530, Aryan Sinha wrote:
> copy_from_user() function returns the number of bytes it cannot copy.
>  The compat syscall passes that value back to the userspace, so a bad segments
> pointer gives a positive return value and it looks like success.
> 
> To fix this, we return -EFAULT like the code did before it was reworked, and like the
> native syscall does.
> 
> Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>  kernel/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

I queued this and the patch will appear in liveupdate tree after the merge
window.

-- 
Sincerely yours,
Mike.
