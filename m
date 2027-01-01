Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810291;
	b=sqOCTGDU71L2iKB/5hXLrvCC1rh8aJeAF6nD+6/q7MbaIWJbKwaw2JPmGbzUCdiCdl91
	 CTpLDd4uEcs6Ly8xPvrwA8edIZ+hJp+/ngNDO2ixzfJ+9IOt5uI9a4zQyWOkKhU9Tvtvb
	 Z/2+i/w/ZSh1gko5Xve0qALG3YbgN19xZuAwxU9Gu7aOR4kxK8aD7rNkQsxkmQY+8sfeX
	 Heb7JPbVydRt9eYKgAlkVatKrFcOOGHUa4Ph8SMOcJ10Aa/khE+Yjs2aZvBBRbhIGx4Da
	 iZHgEUEGRQSx3NEgqrTKmKHO2Ndet4+MTFnPrdJgKzAnO0RPXn93F37Ys684il4CCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1oRrz90xBWEqn9lbBB42oea2D08yg5jyNYrMatSQwRU=;
	b=fA+MeYozujfOlqpbRPQGJRq3EF9hOq7cJiui/y/+cwtJxEzQsRBCvVA47riJvfK+SKya
	 uuV/MH/nGSsvCrIJD+JYNLzR79bX6n7pVsIBZKmuCJv7VLumA25gogHF/dxuvfpmDMG88
	 +7VIZKSPLkIKlzaNfbxRKrKlU+smwd4J2+gnfXvpvRcPw3dmaFfS1dfjhh3/H7sp5+Yf7
	 Dj4gZGp7f6ex69JQoUBQ6IyaW0Ggb+X/AenpNA+/lNhPL0jStWXEkR+sK3Z1wfeUk4ZkQ
	 LAJfKdy0pVy56TWilnLjSLh1+pFQ2rI8ZpGBx5N3xqnTFCGJJ0yKhIShPNZE5SgiwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaPkjojA;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA4B606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA4B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaPkjojA
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso3745740a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810291; x=1799415091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oRrz90xBWEqn9lbBB42oea2D08yg5jyNYrMatSQwRU=;
        b=vaPkjojAEuLchQF8e/+1Xv8IdaUYZo+Vrl4OfLU8QvtmqNPp/PLVXMC5u/af7RkyRZ
         Syfy0V5RTcgmKolyoZfqQq4Y0pSdzIj2hGUOEIGXWIFixapYIEuPtxhAqlZKvFQ1XhEJ
         RF1EFkTTgSyOFQxQzKZ/adUHFfUq8c/1PQgs3Y822J54g/YwGxJFxIdKqfAqkRwKbFXW
         b3LSfRs/dLw0v72DIpuYqQDZyd/ZAnc4GIpFQdZ3G+Ck3kyao2/+n0xGaIRgmnHWLpGw
         h0FR+muRch705bxfflFp1/q6KJVHbgEldK3yKeYY8CM5lcmMtKyAnscLbXaQNvDqK1CQ
         bf4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810291; x=1799415091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1oRrz90xBWEqn9lbBB42oea2D08yg5jyNYrMatSQwRU=;
        b=jpE+hu2YBM66RLce631KUuuVF4h5KtQtCFiRy0cezq4p+o1jU7Bd8adf91rLmOWAqc
         irtQlUFEDeZevafF6p0HTqq6l/YSkyXvZqPqDYHRdyahI/geeLYB6JBGJURGZIPmgehY
         bDbhnWfC5O08lR8HSaxk8YR4cAx38sl6bbO0KIyZuXyJ8TIIOjSkPDU8WIPZqd2Jsp2R
         CyTjVQ1zZzDktDKXT9EWZTUBZAgKV7KbLst+1V8TlFhWil3Jg6ngJye7xG2SX/qJ5zOp
         V0E1qp1bpQ8E4Iu6IncAkehJYImOqbcdJ7KbW5kEMDjo0K9NBSfkqhmGoup6sXx+HN5L
         5v7A==
X-Forwarded-Encrypted: i=1; AL+hErEJNtvCgAhq4vbSiIOzLEwdrRC+vaaL/AE1DImtFtQSkZq/ZmbSfi6U3JLi+zYCyrsyxyOgPUn910ueqWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPAMu0H5pBlOxDYbhhpi8IT0EEJo8q4TtPzCrYJl4C7NhJlof0
	pLY6lsp0Va1+cbCzvOR0i9M8QMPXPKNS3/AtxAQsdKWoQwfjd+ciRmkW
X-Gm-Gg: AZFdTZeY7tLqxToNPugucHwEMjitoUjBho6hzPhHVsp+Tg68z3wK0++7L8y4ea+pG0k
	lELSFvuDZOJNtPVrZF8rnXoOu17+2kFBsiO54RzXDNPZFoqCY1eOauZPdQu4ZeSouc8UxBI9IXD
	s8Yo9Pcp3AtjQ6Jiv6vCktVngnRMKE2wHUgv2CRMvECTpob+4cvxewNgIR2DrptVQIxY2vHmkMz
	HJpo4UrlnloUMszl12lhgQREQzoSOK1OZVye1WglR++d9s5Pg2aAAcXYGRmwLDuh9bJf/pU617V
	7pZHn8RlhWe2HXIwXgkaOphGEwq35bzuVNh8snbSPF2fcsu1Ms4MtTKoIx7IruCGLq5Zlz+4JH5
	6egnDTNnB5nH4KYCaz4MajiSma6neO4rPnrewb4WGpv92A4YBkCJDWOOizkSz5AuP+ePxhxzBw+
	ABEeBTJtgdPDxeSQH42zTZ+t9WnY4fLwRHCy0jpn1etG6IhNj8Xpk2NmB1XasBXebhxdk1Xu8PD
	S9S9rVQ6L2jr/Z8BhS4OCJNUwbD0/LjwPae0EM32OyR9yDjgiyNR3D1mwlVL1IUdFuy6A/lKIjJ
	QrY1SLghQ7nC1meZJI7GomCmfxP3SMhSEnYRU2qvmabOOyabvNenoyaIojuaIZG+ZLvBhVTrgnU
	wQntUPw==
X-Received: by 2002:a17:90a:c2c5:b0:3b9:48dd:29b7 with SMTP id 98e67ed59e1d1-3bbbaeb582amr27205503a91.5.1798810290692;
        Fri, 01 Jan 2027 05:31:30 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm21629960a91.1.2027.01.01.05.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:29 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 3/5] mm: kmemleak: hold scan_mutex while freeing the kmemleak objects
Date: Fri,  1 Jan 2027 13:31:23 +0000
Message-ID: <20270101133123.749383-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-4-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-4-catalin.marinas@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 04:10:54PM +0000, Catalin Marinas wrote:
> Keep scan_mutex, also taken by the readers, held until the objects have
> been freed.

Looks right to me: kmemleak_seq_start() takes scan_mutex, so a reader
can no longer walk object_list while __kmemleak_do_cleanup() frees the
objects.

I only checked for regressions, on arm64 QEMU with KASAN_SW_TAGS and
lockdep, on the mm-new commits before and after (216bb802c3d7). "echo
off" with concurrent readers and "echo scan" writers, followed by "echo
clear", behaved the same on both, with no splats or lockdep reports.

Not covered: the race itself, where kmemleak is disabled before
kmemleak_init() sets up object_cache.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
