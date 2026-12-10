Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872703;
	b=gecjq3nSldfxm9mPHuA7gio9NN8Mps4pPZaJ/2gU0OgffQuQVz5vVIhFkiw1/K2htCz/
	 7LuXZaS7KsYU4jNO+wGBTkFKoZ/FdtvMl320EmChpUFsa5ekxBbkAX/kAXRNx1fu6t1H0
	 452QQPgbuIZKKNKhHEciZ26IbL3ms3K3pszSQv5n7JKdSOblS7KEgJwAyoXizEXzdsTQs
	 a0/v8j8fTWYXizDrGyR8DMqkkLGESpl0P8Cuez0NcWLOZZ8AdrX25SniRMGTACEempl5t
	 nskvUR02X3wCgybmK62UM15eJ6E84bpz88XnflT0u6nVJ0/gMsJXSkeiC+XU5E8YnEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Date:Message-ID;
	bh=S3xIv+0d5brg+fJwxQ/siM3vd3yqpzsp6DvH0L7f0HQ=;
	b=CDb6AlAwAq3j2o6ajanI3ZCVvcrL3L5z9MdQrQEaUfcHJi/ij85C5QNsUbDTGUaCB9IQ
	 BxZrSzqKfXfP6zx95xBUeaBi5pKAlWHbt3hb/LVkIiHuScCjavN6MO33S2q4XWjP/9jRm
	 Pt+/ss0Ow8bm+7pUqeSMXdYQ+TkZOnMXuOG7sc+j6NmEszWxAfqF+jWEFma/WXE7GP5rW
	 VZwxmyLWsdQEF9FlgYazIZ37rvaEcZd1lAGRIuDf0ol+1CWqDnhqwYsmN/LAnD7tlecQ7
	 yUPk3+7WYBtlYY2PIj7jNCpAuN7TzOaJgBEKy+Fu7ugYOtE2ZGstceYd91drF/K2yXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s+rmVF7T;
	arc=none smtp.remote-ip=91.218.175.33
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA41606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s+rmVF7T
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S3xIv+0d5brg+fJwxQ/siM3vd3yqpzsp6DvH0L7f0HQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796872700; v=1; x=1797477500;
 b=s+rmVF7TK+i+hlmfi8b4wTNmoedvMEfV0DGiCXUCXPL8Daj2eojMewu8G1Q9p3CnfA6rwBM5
 0A84SLVBcHMvLeFjXvVCoObloFXAIp2cPnktVuJGJ/HZ6XoXoijsjp7qGFy5jt/hQiYZaS3cSxN
 fFMODMuO3s3Cgg7B6ECUw/T8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78efaf2dbbdd16e1;
	Thu, 10 Dec 2026 03:18:19 +0000
X-Mizu-Trace-ID: 78efaf2dbbdd16e1
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
    Alice Ryhl <aliceryhl@google.com>,
    Daniel Almeida <daniel.almeida@collabora.com>,
    David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Sami Tolvanen <samitolvanen@google.com>,
    dri-devel@lists.freedesktop.org,
    rust-for-linux@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    sunke@kylinos.cn
Subject: Re: [PATCH v2 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
In-Reply-To: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Thu, 10 Dec 2026 03:18:19 +0000
Message-ID: <2797b42ad7e3fd21.1796872699@smtp.migadu.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Mon, 07 Dec 2026 10:16:02 -0700 Deborah Brouwer <deborah.brouwer@collabora.com> wrote:

> This series prepares for the introduction of the vm_bind ioctl [1]
> by keeping track of regions that may be out of sync with
> gpuvm and allowing these regions to be unmapped.

I tested this series on my RK3588S board, on top of my Tyr ioctl series
rebased to drm-rust-next.

I wrote the test tool with AI assistance. It maps 8 MiB, injects one
allocation failure into an UNMAP of the middle of that range, then unmaps
the whole range again. Without this series the second UNMAP returns EINVAL
and the range cannot be unmapped again; destroying the VM triggers
io-pgtable warnings.

The branch with the test:
https://github.com/alvinsun039/linux-torvalds/tree/tyr-mark-failed-v2-test

Tested-by: Alvin Sun <alvin.sun@linux.dev>

Best regards,
Alvin
