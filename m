Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239123;
	b=4yZ4GIUY/lbaCyjyZpE0QIIdpMlGjc6CxPOU+vnbNUykTmICknyMlc9/9tpP4PJmW8t4
	 +eNbj4ZFAFBI1H38Ti6VbRa3Z+qfooTWoJ9KAT0BFmM11D+oZAxochOOvdk2pwyrnUeEn
	 W6U5tbh/BLaqDf398tmum7CNoOf0NgJh5SqMpzbmwsNN9UFxxW9oN1X8o6N560VyUA5ez
	 YZYeMfqfCi8rR+lKyOSxLkhmj8sqBY/6ct11JslSHkZbAMVkE2XO3cP7yMQuggPCLCC4R
	 C9FEOX7FnLBh4Ni50dJbQhKmtoxAthBI5s8KaPyygVySuCvNePczoEKBgA8Fo/d/HDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239123;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xiQAu6iIKjOSsfBNA73YFcuqkofo0HN6VMxXKIPaaZA=;
	b=5Vg4EH3Cf1DU6VqkduWJSsbHsrFnNECF0kvhEefukYEbI8pZWQURTDZ/aX265kNankI2
	 LWmXZD+kkm9pUUXAwN73yfMh1x8XU5qMBvZAhw/nxWMhbBPAO6EKZ/uD1wJmGd6Ic//VF
	 w4a20GpYSZd+C0DvHi+KgSz3/hCASEjP/LiHyOto7rM75GRP/dUueqeISFiSyY6vi6R17
	 Vo/6uwfWlpuzMfdHjA03xB0fMeQqQd1+LEaGBXlkJhKGskDpZFdkFrGk6LCBfkq0xzE2F
	 TO4dKhJKpd96nacWn8FTFUE5ZLK3JihdSMJt/NtE8KyxGwDKT6zBQQit9K2BlgfC6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h8nrQWg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570F9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h8nrQWg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9141F00936;
	Mon, 14 Dec 2026 09:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797239122;
	bh=xiQAu6iIKjOSsfBNA73YFcuqkofo0HN6VMxXKIPaaZA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h8nrQWg0xdEKncdXtRXEFQ46NkiQhk0XFM4ZYq9yPYblriup1aCd0iSqTG2MDcOEr
	 CU1EM+6BqYxoRIlrLLUrioPUXC242xAkB0rLMJFOp40ZbSDLdtes9v2MvBv20Oqon0
	 WfkP8qTNusFd1Sml113nqiFnWhQoj61anS66sM6o=
Date: Mon, 14 Dec 2026 01:05:22 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Suren
 Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping
 failure
Message-Id: <20261214010522.1199846f5db546bdb1d50d04@linux-foundation.org>
In-Reply-To: <ax-uUDffJGQwyyB0@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
	<f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
	<ax9q5EhIm12jEM0_@fedora>
	<7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
	<ax-uUDffJGQwyyB0@milan>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 09:52:32 +0100 Uladzislau Rezki <urezki@gmail.com> wrote:

> > If that is the case, I think we should add 
> > Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
> > 
> > Reviewed-by: Hao Ge <hao.ge@linux.dev>
> > 
> Could you please update the patch with Closes? Or should i resend?

Done, thanks.
