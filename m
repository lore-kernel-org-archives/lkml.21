Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165618;
	b=PwZXCRiaBKrMz0bwlRGCITeMJkd0grh4/PQFQC3q0OsZ6yIQgR9f7/zTSQgle10rQtkl
	 rKsZPq3GeW+sxiTibkusbxcvp+sXCNghgAf3ub1YNpBwrXhoZjIsx9M2P73jo0ZrboW/j
	 vX/iWoJnAfNrvR6mP6DMxaKr1F/9ZTmWLokpXMOy6sJsm6o0gejuebb6IGh/HgKWEDyIu
	 lWEMsEgsz+WT/n7GrmgoMmxa/CwaUEx1HAWQ5AEJbGvgOAlVfm0C9i9qPA+ZKfEho3PDd
	 Bo/7j2KJYkOdpL4HIm1TXKFOv2f4e2FdW3AX5AiZzTcjMhK8iPf+OjkBxWsq2rak/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165618;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xn0n4BZbehI+YERr43kp1REN0PsICt5RnkxnjdiB8r0=;
	b=u5PqKcavzz0AJnQ+ZYY7Vd8wlS2+us5bskeK+KACjkLuNCadujiASAhorvajzZKVfqF7
	 PICRb4XKtpNUYCAHapary3ZyrM5uCFwM/f4Oms3QM8MrOr1feppOLnpvTuEmdTIgkkHtN
	 bTVpVbiZpz6cBxhSV0xCohEdRNJMCC9F7Pg/IQ6vrOy2PrNlN49O9bXCEyUd3U973e6FT
	 IEl/eGg7+JwzOUGUwjmG1Olwy4u8nImJz6lP1PWOVeX7ht+GgJ62gtxxASkCunzkPuRgv
	 N22ksQJgmLLjx46n6S9tztPjv04xXw/g2CUEquqvJjj1eoCYVGOPJ58ROkfrADC6+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jn5Xcfav;
	arc=none smtp.remote-ip=95.215.58.95
Received: from out-95.mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BF1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jn5Xcfav
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E0LsBnmKwPH5Jy3PGKPlAabNhWEom4eS/2sPs8vvLq0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798165615; v=1; x=1798770415;
 b=Jn5XcfavdXGOSDBjsGeMjg9/Og0Y7/czE9W8n2MFNe15wOSdUjpNgLIA9hMNJ9M59PhmRxXK
 lBamHwPpfK1ZePX2Pzicw7jyXBpIp34iGZ/sDdZA5zc0FmfOgwSfsl2E0cjh89kUrhWVs3vl4cO
 4VYQ2g5yr06fo1Jog1nIChbg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 6de97f0624a1d8cd;
	Fri, 25 Dec 2026 02:26:55 +0000
X-Mizu-Trace-ID: 6de97f0624a1d8cd
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 10:26:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, pratyush@kernel.org
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Message-ID: <ay3UZn6kCuMpu5o8@fedora>
References: <20261222195745.1699770-1-tatashin@kernel.org>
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
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>

On 12/22/26 at 02:57pm, Pasha Tatashin wrote:
> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.

Thanks a lot for helping maintain kexec/kdump all these years, Andrew.
I have learned a lot from you, thanks again.

Acked-by: Baoquan He <baoquan.he@linux.dev>

> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..bec10df2bb02 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
>  F:	scripts/Makefile.kcsan
>  
>  KDUMP
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> @@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
>  F:	tools/testing/selftests/filesystems/kernfs_test.c
>  
>  KEXEC
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 
