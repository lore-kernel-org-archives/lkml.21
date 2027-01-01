Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810277;
	b=ZeQOOmIEAkWoqwKf+PrmqLfrt/y1efbYdJSu5DF2pEUmi7moJ16ZpFfvFPUnHrjcY+DK
	 VjYObrj4ArY/SLbmPs+HUiiTzTllOiN9teShLM0ATQj2Dx/pJIB85w8ZRsKcytnWVbJyk
	 lI1UrsMkFMthJOTPUwOC2Cm6r2p7zRT2Vl3bBS+cIDkypPUxIL/ociUUYJwTOKSiwfCS1
	 QwGbdao0+/DEotuDiVub9D+VjuZB0hAu1+ETFYpNy3OJfc5vyJzkDiUsy1Ho0nQO3zCW0
	 sROujNSigRVC8fVGhMaTGaDc9GJZfM1YOiKCmqzRIf/zKfCiQEmfrUVH9+y0aJADrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ko8xp0Sp7RWIUayOy7+sdfjNi4dsGaWokZ87XhENFPI=;
	b=gkkvy3aDDyHI4vftcYervQ9dRf3/wmeYSL+bpRpC+vGoP9y4mBKjlPOm1AQK/yHjtb+h
	 A9c2HsxZ8RdhQ0rO4zxMQt/D1QIJ26H43nDXxyoqhkZudJYnMKVgvgoyyEgshEuEWCZ+n
	 xPHbOsiSCwVjhGvDN8Ul72gMJKHVDfJGGRhg/Tkrbc1vIVBaExj57Oica/MeZjXIr9QsW
	 8OZQEdsuBDrNGKz2GtiMcXgjW56XAh4Iz8Mokpuuxl2I3QanFkGaIdHwDSJCBTRmYkTnW
	 qUPufIvfoxYU6/fH6/IudYfRyAyuXPDJhaybstwSErBbdOi0Cl4z0YnrtaAqHSiu7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4cyKDAs;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1593606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1593606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4cyKDAs
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so5917695a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810276; x=1799415076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko8xp0Sp7RWIUayOy7+sdfjNi4dsGaWokZ87XhENFPI=;
        b=R4cyKDAsRcKUhj8a5z/U28iUqcMpeMRhSyO5fPuWlqYgIs8LnWOUVJn1GUBkzn0LCz
         JsETZWE+ZYr1mbNlcL0hX78OWnJsgQZHqrhyYWlQHliY0LTWwxzfCsgUNcw0y5B01xnM
         lZv625TzCXV64ypuaTq2DKtZinugXQA9sjqh0JeEVPqpYvSOoH654x5frOUs9w8L5wzg
         kgjO4YjMZ9Iqc9MIYUvvAOsEX7VW0TtPJG912a8Ika4fKCf2jxBVcBoKpofsVD9FnEqv
         fHWt22gNa3kXATVJAdXHo3tAD2+JjHP88K+7/xb1ANbShU8Txju9oNQ0VM3tHBlMC4mg
         vs8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810276; x=1799415076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ko8xp0Sp7RWIUayOy7+sdfjNi4dsGaWokZ87XhENFPI=;
        b=rrZLjM3cZsaBYq2ld6YnI7CKwEkA6t4w8ZOkDDbb2xUsfBIa0vhqURWBrDcbYQ4ijk
         zDaTQB47QJHAXaq3oqMA8dFPLPBM0gCrAf/vVAmuUM+fsfPwshk2Y+5l/Yxxrj0a//c/
         yV8QmvhNiGWy5IcqUkss8IlYCIVJj7FljCfl4VHsDKopK59izB5oMwsf08URTUCGFYJc
         EmNdr/+tG+mpFBGFJew4NjQNMioExK7EX47d+v0Hoz+x01H9bCwj5NaxDJYSF2tYgT/z
         AsZCyvbe1I8AdfCuyqVLw3QULhaY+FPw5JlqbdxAvoqo43t4ZcH35MvIiGJFpcwttYpT
         KK7A==
X-Forwarded-Encrypted: i=1; AL+hErGIKBug1bToveOLYD+bZwZCSurqfJki33NAiTmkcl7nxp2ZKzBosDNnfoX+chnVQShnO6YlcRMeDIqJSo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW1VTjmEn++3QVuTKZq1NQ+E/iIL3deIqR66h9DX1yvHnp9l5u
	uVDa+uilgaVelygFZtwtG8r//8ezEuVcDCpGJc7CuOYRgodMcpN1VmKi
X-Gm-Gg: AZFdTZcU/G8Xmx02ETqnHLnEdeu+vxXWnJ2d79Hvw+idIctwjMOE58WmBO3/OXVyW0N
	tMWfD7aEYUiRbUNUaGdOOMA9mpmg5tCj2u3dqGu3pvO608jeZOMyJD1aCaWiLUiycAqulnPPz1Q
	toJNeuS0Y/cKJ7138+uz64LAJ8HqvDmTRKs752qhphnXaQo3X9pIp4DkRoBcKKRt7AHJkJB2yvz
	psW1hOpkQ3lc5et3wARuHTyS20Swn+KQ9rgPIvN60LFIqUT2t2CZ7PxWiG4pR+2pga4O28RioHb
	7ke7IarOVgxS3AHylOkUl82VzJ42OWHpygvE5h7e2tUuvVRXiH2AnqNvQ89+VhtJW99AV19KX0q
	Ir+AOdMF9BhtsWeWtP/TixQRHg0Dcp4bQnE5/d0PcJo8+pK3BT3Nh8x+Byw163yPIA+o6b9hsRW
	RXnwKrP07bK39cA5dnIsTxkRFg0FADYYedV2RNZsGllfbzTZyuU20A5DrqTB/+qKDaowDUKmRsR
	TGAUAcli47WIe/pLncP1O1N+TuhznHz/Wd/ynMtkKyV/PBOyyrba+rXPJf3r23SaWhwmdY8jJcK
	BXjYr88x2mLxOlRtCAOBZjRR85SmYYZuj6AMth5vf8BykLpIdWwYP7V7nQuTdQ==
X-Received: by 2002:a17:90b:268a:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3bbbaf8e1c3mr25291382a91.7.1798810276077;
        Fri, 01 Jan 2027 05:31:16 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm55923050a91.8.2027.01.01.05.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:15 -0800 (PST)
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
Subject: Re: [PATCH 1/5] mm: kmemleak: ignore the KASAN tags when splitting an object
Date: Fri,  1 Jan 2027 13:31:09 +0000
Message-ID: <20270101133109.748899-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-2-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-2-catalin.marinas@arm.com>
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

On Tue, Dec 22, 2026 at 04:10:52PM +0000, Catalin Marinas wrote:
> Strip the tags before calculating the sizes, as already done for the
> object look-up and insertion.

Reproduced and fixed. Tested on arm64 QEMU with KASAN_SW_TAGS and
KASAN_VMALLOC, on the mm-new commits, before (343afb039e11) and after
(7fb4c4ab7631).

A test module does vmalloc() of 16 pages, vrealloc() to one page and
keeps the pointer, then I run "echo scan":

  before  oops in __kmemleak_scan(), unable to handle kernel paging
          request
  after   three scans complete, no splats

The change looks right to me.

Not covered: a partial free from the middle of an object, the physical
address objects, and HW_TAGS.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
