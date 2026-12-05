Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508047;
	b=wXnj8LXdRFRd8Xr7Z07eDLAv09An7wuZc9DzTLW4idKA6c28Te/mr6CycX9++JNED05M
	 7OCd0xS89o2IZYyTIji9uhaTJJehVTHjASaSm7gczBLnAwGlZN4En/Ii63ZM4kGyBwPXg
	 YLpaPoSQ7Xu2K8wnwL97/b0yKY1cFRanorNcEpW/UY0e2ASFvX12PU32iWfCKnLhwC0Ue
	 CANOgRODFxefj9gcgjH8IXx8VH4pQ2ciGYIyv7e3Bgy+eXbrJ0/qkyN8BCPF2xepLWm7d
	 SEflAiqxwpHZN4SEoIvJ5FDYhXpDFq5Atlt21/ga3FNRcl1ZFWD3XEQ6aNCl/k2cmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P0YQC3XtzF/AlwYcsA4N9cAAY6S/zzbBE5jTxn9sVqE=;
	b=BXxuIFcNDx76IBuwwJ9oTJ4GPv0IEUJp3ry/fzQ9Db9d0mWCrW8NOC+SVuvl34V1dNy5
	 SBt8It9BcBRYRuBTsxMiKDlC9ofWmCsVXK/rxy7RwWax8USw05CmTSKaKpjJUwhv6Napw
	 6Rf6U1FEB6YreYi14ScNZgebPDLe87DcuZDsl5AYzJFnEFL8jVN/9fEJ2ikFUqvUEaBw2
	 A3kS274ZV8MEGTSHhBaXOCtrt851vYyCVm1nJhOHf0+w/up0r9+M5hPjAzjx3cilRydC7
	 0dnJU6bMNnDxM984fwRmrUMnCPHxwIr0ZsPE++Sz4nU2Z4J9V7TsIom7cMB8yoX9rew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buHfCMw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEAF606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buHfCMw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AEC21F00936;
	Sat,  5 Dec 2026 22:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508047;
	bh=P0YQC3XtzF/AlwYcsA4N9cAAY6S/zzbBE5jTxn9sVqE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=buHfCMw6qWeKwOZEoQ1ctYwzdCpIDoObxFeKt4CqqQUh1SzfYxoJdNOgG5gUGiBJy
	 eGiYBCIlGhvqYHrOtQD59tLQc0BOXka+J09IobLUYhJAgQrGk6d/HDdo9dNaYNiBjN
	 +zYL+QmEMbQTZjMdG4+uPVxzLUzVU8QXhBVISAuc1+3ZP1RZH9Qfk3xjiETHVSk4Xx
	 cGhpzuwlRtjdr6APn3U4SXrbPcTO6xiFP62w4XA7YduhkgyjYnNoXhNZso7Z/4R0d1
	 G9X6Jcp5v1cwdv3RQaYJ/oz2azR9idKef7ahqOXlEKtObiuB2KkX9ubD1eNz5cp2RQ
	 HtETN9GhImxSQ==
Date: Sat, 5 Dec 2026 23:00:42 +0100
From: Thorsten Blum <blum@kernel.org>
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: fix kernel-doc warning
Message-ID: <axSJihJM6KLoxL3T@kernel.org>
References: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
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
In-Reply-To: <20261122182346.1479340-2-manuelebnerli@mailbox.org>

On Sun, Nov 22, 2026 at 07:23:46PM +0100, Manuel Ebner wrote:
> Add 'struct' to kernel-doc to fix:
>   $ ./scripts/kernel-doc --none arch/powerpc/include/asm/hvcserver.h
>   Warning: arch/powerpc/include/asm/hvcserver.h:30 cannot understand function prototype: 'struct hvcs_partner_info'
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  arch/powerpc/include/asm/hvcserver.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>
