Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794195;
	b=PxQGpnCb7GJzdpzGt3+RTVYQU+KMDcw05lS8j6ytvO4a+NjZFSjRQQmseaPTCRXFZS1N
	 uRdqfc3g0lTHKgfoKh05oZaS3DlTUQZvjG798xAx8YGYcoKA2PZxuAOfF1O0q1RR49qQS
	 XxdlO8ZolvWjOw0QJOn9GFaMhku1xvZ5gS0HLmAmk12Ry+CZay248XhVId9OJrIqY6lkT
	 A6Q3stD4YDwrGgPYCCT53rXXoxD8UVaT2SpUiWA6jmW9gB8BPpNfHIPV/bymj2TqlCFJm
	 aC5945M2dvTmralzvSb4jkU6QS60568lLd0ArF1R32TuIydsomkxCjYWmkdTF7BX57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=T4mCY3T4Mz38x1QN7YFC1KuhIEfXLkmP89Ap53zm3/I=;
	b=3pu933nCQci9WHwtRjCi+Mx326WjPpctazl30S7VbJPq40Z/cA9cTlQYub9Zweg1QGe3
	 J6Hr+5SNeR40vM2WbVBlgALVMib3j9N1uEjFizGCYrL2gZiU38xPGZfjSCS1I7iPmdYYI
	 h5lGSTW3WTm3/P5z8C/ogFChVrgyYBEehrMnW2sN8BF5diDDfiCJGTSDTq/odTEUmBG2B
	 aXyZL97pVlXQna6F7Pba9+HXuOYJ6hwAnHCPJ6nV3xWJG6iKN6gXpInsOhrWISorHYz+3
	 NqxmkQCihGRntBjDBP0pC0nTzkl+FkD7TTfMR6UTPxhZPB1IRFiWS4KJBEIPqoFOQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IC9kvLtj;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5071606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IC9kvLtj
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so1226619eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794194; x=1797398994; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T4mCY3T4Mz38x1QN7YFC1KuhIEfXLkmP89Ap53zm3/I=;
        b=IC9kvLtjTQq8v+QgT14RVSS7dH5CVLVLGTz5xOKqfOHBcd3VBmAOCHk7kHln2n1hNp
         NDlpR2O0bDfQ6l6KXyuPQKm5l3oFDyo5dKMXmZNho+v5s5UmP92W4Dg64jvTm8qHU315
         FNTOhRM47WoJG0Ioi3O+XLKWH/VwLmB4DiSpNhqFiDCFrI7lG6JaHmuM0UKkvAb8dUNO
         1wZQFrMxx373ZLHmOhk0htYr7Nt0F7affLWXLUCmmFCgwhiWbu1bdU7u8qZGGzFVI4tp
         RtCeBvBjegTGtAbQaAKCQGqtgYZt39jE0wF1YCvaHH1TDY9CFuDe+uBfZXcL/CnJE26h
         PU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794194; x=1797398994;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4mCY3T4Mz38x1QN7YFC1KuhIEfXLkmP89Ap53zm3/I=;
        b=ychLqIePjTmnAesa5+vf/b7k3ajWaZ33oudVqsGN/u4jY0m9OkmCLH4IUnCX93dhbW
         NMBa6D2FHxgwIMpPOSQwFhWqavSw9egwzmcROmL+OmSQe1bXgNEhQ/CT+Jq3Cod8h/iG
         Cy+8F09HpcFGT6ijkE3qGQjgRObD5PoqZvHcqPalYBIhKeAUOV9BztNNKRrd2O2hxGDB
         rO5OwvhazcywrGlGBBbTJ+J+Lz08Q/z9aYAR87Q4IYejaXXzMIHYfhaXBmkPDmWe9tHv
         6GIKDf2SjrcmonqWNE9gXENrDiEIHVo9D7g2/Q3jiF+mWB2+WwruffOaL/bBdFqeM8Cv
         DgQw==
X-Forwarded-Encrypted: i=1; AL+hErFnKUOkQ7qyCVbpAkCXydLUf7A+rRDddd8arhAn8hA/UpCnbuBdywIUUpAHWciU7NmLbam6H+bESmqOqbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgNwWh/ef3x7rbsLVoGOpA9Mo64Es7KZGfstmmrQ6iplNkRUTJ
	QgVK/0VMfj9Ps++11Z7mg4KuoX+E+PMX9iCnYg0ZpWuKWvSNmaOarFncfoV9Ww==
X-Gm-Gg: AZFdTZdA2gce9ak8ooOQvH9StLI8xLES/g0lTFNYylI6UWC/S5oRYvPGxdT0p3UVFY8
	iwqVDhGev6RmNRNDSvMis+HZtXgH+iqPnUJMpV++XvpizsMe2tgk7DQOYLWKZ01oVAi4vLHCVKw
	cW7UhcMWptXABnjnWbS8k1YZL6mqlvnI9ScaG6QMn2cs8atnxqMjC2+wCS0QeAEuzZqJv4hv9xj
	HVJJMBJqrjX5ZMWcAzN+F9Qydy/pt7bN6QDhj5HlHA4GdXqhCAgdG5CxLzyiy6DkStrAHBjNufv
	zjSjH64QYeVxM49SX9nmpPBWoz0MqocpWddg/4PDPtZmI+AjqG+sthe3KWcTO9YO08s0sz06uvf
	yHetc8esDnq34/dBV9AgimbKKsnGKBLnTtpGxJ3UGzaa2mzQIUGHpaTDTRx5SfMaTXVJnZY58e9
	h/NMPIEwmLGAan1v4Wwm00aEgMGbLhAqNsVepZ8uV04AS3L25os3l9t7vYfugdmCC0OLn00okHn
	5QJexML8uO62DKLD2ssOUlYGeKL6R5pTSAuYbrGxBkX0NXEhq+OUOVxO5vYZdj9xH15ukXxmXAr
	tzmPmxxXtWBDgjUbUNLl07nK6xw=
X-Received: by 2002:a05:693c:415a:20b0:386:a0cc:b97d with SMTP id 5a478bee46e88-389bc2085famr1810662eec.4.1796794193806;
        Tue, 08 Dec 2026 21:29:53 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm4275063eec.9.2026.12.08.21.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:29:53 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Thomas Fourier <fourier.thomas@gmail.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, Olof Johansson <olof@lixom.net>, Jeff Garzik <jeff@garzik.org>, "open list:LINUX FOR POWERPC (32-BIT AND 64-BIT)" <linuxppc-dev@lists.ozlabs.org>, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] powerpc/pasemi: Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf()
In-Reply-To: <20261127091206.13045-2-fourier.thomas@gmail.com>
Date: Wed, 09 Dec 2026 10:57:42 +0530
Message-ID: <ecbruipd.ritesh.list@gmail.com>
References: <20261127091206.13045-2-fourier.thomas@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Thomas Fourier <fourier.thomas@gmail.com> writes:

> dma_free_coherent() is called with the wrong arguments. The two last
> arguments must be the virtual address and the DMA address but the
> DMA address and the allocation flags are passed. If this function were
> called, it would call kfree() on a DMA address and dma_unmap() on the
> allocation flag.
>

I don't think we need any of the above. 

> Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf() as these
> functions are not used.
>

This is good enough to justify that we are removing unused functions.

> Fixes: 8ee9d8577935 ("pasemi: DMA engine management library")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
> v1->v2:
>   - remove the functions instead of fixing them
>
>  arch/powerpc/include/asm/pasemi_dma.h   |  5 ----
>  arch/powerpc/platforms/pasemi/dma_lib.c | 31 -------------------------
>  2 files changed, 36 deletions(-)

With that, LGTM. Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

