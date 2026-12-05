Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481235;
	b=P2HMg8UzyqySsRcQnBGHkmC40xmtPWniXqqRlhcv15opHsW2PUSsfu86CmyDRlST9M4v
	 Q/zBUScUl/dzehQf0mjPvKAPkrF58c/K3S/biazS1APebQiJcBkFPvdtyF0M/ojet00MR
	 E+CarYI+KFsUIdwmGzaNke6nSGmrk5oHy3AVI1oxxXt1nVVVyN63HbJWlgwNdyw9nEiEU
	 stVmqc3Gk2p4NEZmMOhEF5U5ym+ftVOgTBdYgKS7Cha3TIj1KZSkSZbjD1jXi/noMUe1D
	 h6fIiQQr8lNxv2xNYnZsQL1Zl2ywPp7lxxRqWc1kB4WZL0cv1vqdEutBW2wNcGMfsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
	b=YwXtw5WdE2PBeqp4s6wXPfmLtMzuJpsqcksG4ZBwS6meoQ77gkIM38kE4Uo21f1KMUTB
	 yCI4wsLIT5CaOB7aq0OMzQ9oAmw1GuijY2YUcHDQS0zYn3X2WlzQFc28xRKLg2fa+I4BL
	 sGbd+kpRPtixO10usVwpjE27QN0FCu7ewRUw3+GWfDLsS0+1AQbc/mQiDxWCb6SSeOBPn
	 YZ93BvhZFB43EK6yfkZgBfh3LJrQcE5hYpWqcQsqz+Bl2KIwi1spxqjSqqtwdBXhVF1LG
	 lYGvSvm4+kk+BVa0nqFZpq8iWxXmJffimdUZIflwuib8GsBytImBCe6YS6z7HZBd2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tYFZXpGn;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879E1606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879E1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tYFZXpGn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so2683099eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796481233; x=1797086033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
        b=tYFZXpGnCFjQyJzg9QPjJKzi5nkyEAMgcrLxvDkZ8NM3x7lU6JgHNkMgG31Uva2He8
         Rm3DIq0il9QT4JnLthRWDDdXR13QIEQigizd39bp0qtPOJmj6RfF3egO1WZqjE9ltUYa
         ok+yDOrKlUBhxUtFSutl+QLxUZafKhwtZQ8vXPPK6rrhfhQPICx039pQJ6xdIX+tOyEH
         KEQm8hJlYfdN4CRNy9UW+oiTBXHg+KkUnVkChDjRCnqoZ3EPld0UfZV+rEhCSWMsIpAe
         o9Vx8ek+Mv8VU/f/QpSU3EpzKj1QoVreUM1pCde6MkxhNKaxmbFdVIcc8B4teJGk2I9r
         VQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481233; x=1797086033;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
        b=FZN4FSXlLxL7yXjR7w6rXAqQlUhVHJyViexBn3NAMii+UeCYwUP33oC1aiCaakblUy
         LKrgGZAn0qcSplPSRy4m6kkxeAAtGA1LSJ/qZ6wG0s8QsgfwAcI4A+0UpIWhB/ckfab9
         f8iF815dii0FihnzD174bhv6Hbv+nnwuFODAGkAo/BpS3CICvogWCx+PdfNnKrHKptKi
         S0NNpcciGFOe5LrhaaZghqGVimPzDHBZRHuB24ykKakTyTzSfPsSgoBBQVxn8hrEoWvS
         BV1YktLiNP9bX3PkiUvetNwLlXCN0rzDYy869oD3GDqvqXuKIsLX+CYkFUtAFWMFm0GH
         Nx+A==
X-Gm-Message-State: AB4q+uE7aoU7dC883HVMS+fvwHnQ+5FHu9GZdwjbtwzyhvbO2nz/ISCy
	mKGJPUUvZXYTuAGTDsHy9VmX7pOYuTO+622uWAbsPBFwYckAFaFNByR1VBPK72/1ODY=
X-Gm-Gg: AZFdTZevPZejoGZMFtFjWE7meDxw4pWmRNA3h02AIoHBvYbAo0ylFQFsoBM8syd3Bdd
	iDdMY30AIC1oxUe4mcKZ8RnvJbG6lTNrckR3zmWMeWOD0RMU2I/dJosAh5HZIkIagEAI7Id3Q5u
	hT5e3Ag3i1nfTsFqSQQpXFsKrphAg1ogTInXlKr6yrtQpWlIDo8h1kNBJnkEJzyDFoSrzXRQ/Vd
	t7m6xaMZh7NrbVgee/dsTH1hK1VscqYEqhK2t4VuCWRqJvdMNWTMLfwxI7bLHVjnLEa2l6ZQU1i
	5CDK/z6mxpKtUXWsKGOVHzklWJOOfHFgGPm46Oiof9El1vULUnMZDbLubkDZsE4gGToFqz84VIt
	9Cwp1j+gz+KmkaqBSHbkORY8zcm1tfnh09omsl7HhExMUF/K2CJ0G188e5H9HfSGwjJBHoq5ubx
	RKDZgU5SDs37Mh0ZaojUDLwN72WjLTVN+9lZMMxK7ttge1WU2EEw8BZpfaWUzqVXw97YcU93HBK
	BqWycpTxQ76g30B7xMF2USbnxcGJgff8oMnAci5z1JlzS2/dgGnVzRBHGUE7WsuqdRHmnNOFTSE
	7rK7Utz1B1LRfTnXt4uvdQ3EqER/BlTactaRo6KPTf0N7PcwQRcfrgvkgYU68Eci2fNzFUlsNZd
	O+wn56jbLmSlIjENBzm5HiCTkz1b2BR+cV5o23suNdLNMtCqU
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr4168019eec.17.1796481233514;
        Sat, 05 Dec 2026 06:33:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm19616460eec.15.2026.12.05.06.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:33:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Md Haris Iqbal <haris.iqbal@linux.dev>
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
In-Reply-To: <20261205141912.37608-1-haris.iqbal@linux.dev>
References: <20261205141912.37608-1-haris.iqbal@linux.dev>
Subject: Re: [PATCH for-rc 0/3] block: error injection delay fixes
Message-Id: <179648123285.22506.7832315391234199419.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:33:52 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sat, 05 Dec 2026 15:19:09 +0100, Md Haris Iqbal wrote:
> Please consider these for the current rc.  They fix the error injection
> delay_us option added in 6bd856cc9996 ("block: allow error injection
> rules to delay bios").
> 
> 1: fail a delayed bio if its disk was removed; unbinding sd while a bio
>    is delayed oopses without it.
> 2: clear BIO_ERROR_INJECTED in bio_set_dev(), so it only covers the
>    device the bio was delayed on.
> 3: copy the flag to bio_split() splits, so raid10's discard split isn't
>    checked twice.
> 
> [...]

Applied, thanks!

[1/3] block: fail a delayed bio if its disk was removed
      (no commit info)
[2/3] block: clear BIO_ERROR_INJECTED when a bio changes device
      (no commit info)
[3/3] block: copy BIO_ERROR_INJECTED to the split in bio_split()
      (no commit info)

Best regards,
-- 
Jens Axboe



