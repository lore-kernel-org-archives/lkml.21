Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638763;
	b=hmj3bK1LE3cEAJC2UGtPE0ho88FxfdKZ3QHf51aaI0dnFJkASwS/n0bkjoH+xZFWUmYW
	 +/Q3B/fMlQGLJz19/Ntxxw9T8t02fhWMs+r5qDAxUmaItoM84VY+GmUJlHpY7mlEWDJIn
	 BokDH4SIIXbtUjwg2tcNc7gmWh28j2lpJYZ9aNdeCvpYrpTRH8+hNNnVnFFJOAKB24sVi
	 5ENDLeXtAzoW8Z7D/LeqOv9cFhY3IEfos9drTIsdFYnCmigky9Q32v04+pQtfdnnq4bMK
	 xkeVkrPY1fY4NH+JYibRNtdErZ9zIS8hxY0krqg88MVXIBwJg9IoZJclZhxosc2gN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638763;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GujFjj1xhRZcqBvxLUGd5AV17oJnViw3+F0u2Bo5Hpo=;
	b=Cgteq83kuWy2vocrxR9K+7KhhUw3/1SWn3fvmqWz9XMV31VrZ1Ivwm/0vuUdi5Zir1Sn
	 WMNglib5tW3UeB8u/2+jXzr1pffk/M7pdOIoxNrBh3x/fzRf430XNSlcj1gWbYOYGAMPG
	 tInl37Rz5agWxLzVSXfFOfa1hXnRY9Hy04Enh0ZnZ1CJAHvw0jBsktzAS45bNwJNAX6KA
	 uhw90HI/Fj2gjBwGMumKJ2S5oBgbX6yTMzVS2k+xxECB4X4LjEFY+di2odsvsbPFHX1wh
	 c8m19UoegAU3+9M+mNa4kQZKU6746WCwPPcSKkWlqZY5i48OJoJ5471RXMef6Uka5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXAexgbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E562B606A322;
	Mon,  7 Dec 2026 10:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXAexgbe
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E461D1F00A07;
	Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638762;
	bh=GujFjj1xhRZcqBvxLUGd5AV17oJnViw3+F0u2Bo5Hpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cXAexgbevG9gDoGxW1t5Zex9L6hdWLBZR0W6tU6h/BYUzPaoRar/bgxnDY/FIYmwf
	 zHqGGrBJ2uZ4VSxb0QWbc8hMdYrr6kUXhWC6b2O9wNo36OBWI+8iEE0X1ZLm+BUgWH
	 A1BiL0kzvEDT5H6RLR4PKvp1jCKLVKW5hdVuPXtx+bTwtE41KJv4LkipJGqHnCRKAm
	 rD8LViEdzGHc+UuKDz9BdPemF1SkE5DoaC9m6Skcc+X0duXza8lgUbY0jaEo9w/+q1
	 UNRg+29R94PsHz+nRPDmn54WhN+aqAfkFNCkUBBlZAFjCcnGIjOBjZqEveuS7cSx/L
	 k2RRxKrUIn4lg==
Date: Mon, 7 Dec 2026 11:19:18 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, James Hilliard <james.hilliard1@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Mark Brown <broonie@kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmem: core: drop the leftover kfree(ops) from
 nvmem_unregister()
Message-ID: <yblu74d5xagbsa6watwuzdw6ovm3me2errquj3zjjddi3p3bxv@uevmvmz76xph>
References: <20261203003428.2867091-1-sashal@kernel.org>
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
In-Reply-To: <20261203003428.2867091-1-sashal@kernel.org>

On Wed, Dec 02, 2026 at 07:34:28PM -0500, Sasha Levin wrote:
> drivers/nvmem/core.c does not compile in the nvmem for-next branch:
> 
>   drivers/nvmem/core.c:1147:8: error: use of undeclared identifier 'ops'
> 
> Commit 4508485e8156 ("nvmem: exclude disconnected providers from
> callback admission") moved the teardown of nvmem->ops from
> nvmem_unregister() to nvmem_disconnect(), which frees the operations
> itself, and removed the local variable. Commit 96139b973a2a ("nvmem:
> don't use devres in subsystem code") added a call to
> nvmem_sysfs_remove_cells() right above the old kfree(ops). The merge of
> the two kept both lines from the second side, kfree(ops) included.
> 
> Remove it. nvmem_disconnect() has freed the operations by then.
> 
> Fixes: 3a4c3aaebfe4 ("Merge branch 'nvmem-for-v7.5' into nvmem-for-next")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
