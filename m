Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240598;
	b=lEzd5xXMErszIFE3IU8INbcyt/4Bj7DOusv4StSmuVi/emwKlJdPvBpLMCI//CtAJIKf
	 MkWs7NrJhYs6gLL58vFORu1RsGpE4xP39M3yeXrGXuKbs3CfdgCq1/tx5APfZbUyigXN2
	 1cXV2zMMD1J84PfulJ3Att0KaQTRSNksGESRnsKQ+Do9JobAS2UZW2T+ZYUbQsDBMzu6T
	 lbEiG2B8FwlPVXUdK6c1HnN+pNWlcjTMYliiz4Su+L/dDm3yueT8cO7zm+mHCXnCdVnqL
	 8m2rqcjrW317BgdtNN6+lefiUvqBBiM/PbgWTMCPvAmLInOjAVEw1/Ck4tqulanvQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240598;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=pbk+ucaQnz1whkn7ZHljkObc5q7N59TUpbh7NemYfUU=;
	b=oGCr2WjtfA3rTCH5rVFoqmY3XIFCNZ8f4du8h352csbmSn4YfebDu/Q0hXQP/6Y6q8cc
	 i2tYxzoRH9Ecy9GDBry+SD6QHsmcqYxzJg0ulE3vb49i9OgSethv2ISvsHm8pAArcIJtZ
	 6dK8AB26nvXLhi3wMPA41BvYYDDxFDhUDxvIEkE2Zcyd5EpqR1yTzGP7yD7+SEOxDQTb1
	 CSJNGuVL/0KVNRnppzQ9ewTmypw3DDhTc5HzeM7NZ5DD5ED8RXa5LfqD6XtFucFodsa6t
	 qjzaw8K7PVNFtvzbTFn5KCCzsLAxVz0+8Wf6Cm3wY+PXXB+G1yrFUliaLkiaCLgc6hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=K5D7BcHE;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6D8606A322;
	Wed,  2 Dec 2026 19:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=K5D7BcHE
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 35D4540904
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796240597; bh=pbk+ucaQnz1whkn7ZHljkObc5q7N59TUpbh7NemYfUU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=K5D7BcHEGmc7Wp10B1NyXXf1TvBq0HIDGukFwiQIIn+dXjCoI5pdhmGwdQVvQg9hB
	 0Q/eG7t6RYO0JSYY5yrrvM9Gg0aV1LybpQIwTrU8wdLHklLjxkiYmGL9wzM9ciKk6/
	 o/VMI5y10RDfIdNnr38Jl9r6LyXmwjbJtWoRn+oX9ssOV5ZVnEC/tL+wBIfBHixWF1
	 /mvoHD2EdB6xqWqiJMwliYvtM9QDWghHn9nF46mKVpy7WcwuV5D1+7kpiewMre6rI2
	 T4hJ2+LwphKdAWYaWPfspFuS+RDuV9jv2BeLEh4xuPellLSibBTm9tEmOXQNpAWvnT
	 Uk1/BK3HaBuYA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 35D4540904;
	Wed,  2 Dec 2026 19:43:17 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Akiyoshi Kurita <weibu@redadmin.org>
Cc: Akira Yokosawa <akiyks@gmail.com>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Akiyoshi Kurita
 <weibu@redadmin.org>
Subject: Re: [PATCH v1] docs/ja_JP: translate submitting-patches.rst (patch
 body)
In-Reply-To: <20261128050834.865751-1-weibu@redadmin.org>
References: <20261128050834.865751-1-weibu@redadmin.org>
Date: Wed, 02 Dec 2026 12:43:16 -0700
Message-ID: <87h5gvbh9n.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Akiyoshi Kurita <weibu@redadmin.org> writes:

> Translate the sections describing the From line, explanation
> body, backtraces in commit messages, and commentary into Japanese.
>
> Preserve the original patch examples and reStructuredText markup.
>
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
> ---
>  .../ja_JP/process/submitting-patches.rst      | 112 ++++++++++++++++++
>  1 file changed, 112 insertions(+)

Applied, thanks.

Also, thanks Akira, as always, for reviewing these!

jon
