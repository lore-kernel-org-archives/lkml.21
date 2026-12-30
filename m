Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618112;
	b=Irh3b17sYSxycoz9KNm1CzidAGdWqrp20RJ1GxcaahBe9zgHFM74IK3XtpAYrRv0EX4h
	 Xbgyw6vIhR6vkNcstCNcxVMGTvMHnRdH44aILZYEaEFcA2AnLfPnQQRSlVPot29+KOTld
	 A0AwuPbV4aEmJQTA4pgmtwo9Hnbcw+eCbCHxErDOFEdokkcH0n/V3i8CwiZYtgn72vuN0
	 CvcJo82HVlvNF1IDCKu1GLudU+xMVXFWudyJkiwF6TwMofFyx9JoM1UdUH29SsxtvExrM
	 qkbGbTDAazEKnAnWrjwLMIWbT86QG3qNL9bzmB5ZVthocU6nChSc506Cd+mHhf0G4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
	b=afhgGW3hfZWM/+YHHBX2ABAs0mRcm06rI2XQtcFh8cduQ1X6p5ILGC1pCT0CM9Fl2gDP
	 kgUq2Fo4NikhmqBOawUBlvvnkRWzH9IeIC0APxhawbJjcfbNCpjGp7OTxrLl3RPP1nLTO
	 4JXXleqm+Vy53fYFwInxPd8y2LmbFj8SACm5oYFNsoPjQjBuFRhT3khsT4Qna8dIxqIKj
	 AKBE5go/mCM+kJkQQ2jf+pcDgPlbkY/JXMMVGIkH/IK5+y6pFPhXWRCSNdsIbPCdfxlW5
	 0mZl26zRixQ8b9Rh5EchpCVrfkY2urZWp/unvEGwOpTAGuerTvwQjrG4Bbm8muVLNNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqC1QPGw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4D6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqC1QPGw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so64059005e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618110; x=1799222910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
        b=PqC1QPGwdc9MQJ1fl2UGwWKDeZqkwGjguCzSl9aX986Ju19GcAZM8N1amNLLGw20mp
         UQk8i2169RtRTCbiUy/MeJkjMv+GlAgMc3QZ4gbN5Uz3NjXi0QGE0svT7vjeJqlbhc06
         kBQLmDKTEVvrmgpN6mSd+HMV8O3JNvsOciOfYDOZDoGI+PP9TP6XQf8cOu2v0nBrNYml
         iMat91yUYYmglEoEBdPFzusSPRKFAoU3yW3+ilCDcB+1pEAO5sTP4pRA+UaenRkeRZ+9
         iQZyj9LxNyvSWInCVFxPIhFSh2KIhzeVisX2dK+oCeMjMQS7sSadv31EeX7a9OfttGRo
         MVVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618110; x=1799222910;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
        b=QqfrDW5hcqwF9Urq3l/l2SZPeYPcoFMmzRZHtchiptr41p3lZmOc433TKWjHXiUTui
         Nv6RCCT9zdSgqZCnwIQ2lHfr6i8fpKj8JCwFRc4DdZHbRf5d+zitOO1fWhvPXC2JchaF
         x3hKREOBcd7SVxHASQ20csnj7Rvi3BsNNXUjE2S/Pg/bV4vqSOe5mERllePtiqv3RWoY
         PSTAe0OPYgcwkrCfxQsf0uUoHfp7mOy5SuqAazT9QuewyLC12RFLdCV++cizidu+Gx6c
         AdGDD1GEBie0Azfu+DxShtqz88GzEOTnqydOxXgEf/+PX0anpT/KX6GjyQ7zg/5ZmGrG
         JoEA==
X-Forwarded-Encrypted: i=1; AL+hErGx8GrEhA4K58vtrSAZeJTCOkqhw9lRmYhiQI+a+z3gay9FN8mJLDa94/j26IsU/ToP2RgvIPcvHGJSAE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESCQ8Oummy5rkdta+zN9dKmDZSYWu4L936GolF5sCK47J9GL6E
	EA7YlIUm1/DqbxZrbSKEaEEIH+oMv1pv2PTI66IXgusg5P8B+nimaUoP
X-Gm-Gg: AZFdTZfPSu15PsfRQeDPAJvE4G7wzW80ZEzT5M9RPjpB1Erj6Rw1gZrFNiqlzCpvG2P
	jEsmKu8NWYeoRO+BBc2Ql5i0rURxn7YAR4RpLiEhxcQcVY01U+08kVhvsuNiX1HmIatIC42o0Wd
	YUodo884WnfJvFit+n4JrNAPslgp/squVCyjgSvz5ej0MZ/ISWdt+iaLTocAyGWJKqoi+4Nklv+
	HLLqVymk8I+ic+EhqlUJ5E98KQvH19mXJwcqDLRxBvnePQqW5NPOLFFwL4/A8mwPcGzG4KHh52O
	6AH6/NfIeBdS0GIKw3OTTURzktMx9FFZM//FkYFI0iB6Jts//pXXtzDeRsFXtyt4qxFfGLoAKdp
	sbsA0/RL4spdae5ab8xCshOuhN3QGroonwKDU+kyPDEoZG3AhqYMP+H9RhiamMzAhuiD/VT4PRZ
	UXj+35MOIBtb+WGCSHZCa5kvV14ds/QeRPbctXPv/Cj/67ozx4v3zBard6DuMjpybcRgY4OwxG+
	ROqyUianPbKodngsPxiNa+p0fgKHt/W8tXX239Uw87fcIhkXRYZXdTsEdH7wXsdyG78Iub8A2MH
	xRfun9LoGH09l3OViS58UyDTjE/ZWx7bUarUTibeuU+CnXjFA5chlfsKchevNypLdRPOXcbQT1n
	pv5oPkFB/AukRdXYvTXJqRF81zlLtKjURE8T2TH8biLQ6C1yMRn19YA2ivAlIxFKy8zUFN12PlD
	s=
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr308377315e9.32.1798618110469;
        Wed, 30 Dec 2026 00:08:30 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm52822105f8f.33.2026.12.30.00.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:08:30 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: memblock: reserve_mem revives a range that KHO did not preserve
Date: Wed, 30 Dec 2026 10:08:23 +0200
Message-ID: <20261230080823.28115-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

Hi,

reserve_mem_kho_revive() checks the compatible strings, the alignment
and the size of a region, and then uses the recorded start. It does not
check that the previous kernel preserved that range. A wrong start is
therefore accepted with no warning.

I found this by fault injection, not on a running system. I changed the
"start" property in the memblock subtree from the hypervisor, before
the next kernel read it. The guest was x86_64 in QEMU, booted with
reserve_mem=64K:4096:oops and ramoops on that region:

- v7.4-rc7, start at memory that was never preserved: the region is
  revived and ramoops uses 16 pages that the page allocator has free.
- v7.4-rc7, start at a page of a memfd preserved through LUO: the
  region is revived, and the kernel oopses in the ramoops console write.
- next-20261214, same memfd page: the region is revived, there is no
  oops, and ramoops overwrites the first bytes of the memfd.

In each case the only message about the region is:

    Revived memory reservation 'oops' from KHO

next-20261214 already has e7501e73689f ("kho: drop the handover if
preserved memory can't be reserved"), which reserves the range on
revive but does not check that it was preserved.

I know that addresses in the handover are treated as an ABI and not as
untrusted input, so this may be intended. If a check is wanted, the
preserved memory map is already set up when reserve_mem= is parsed, so
the revive path could refuse a range that is not fully preserved. That
would refuse all three starts above, the memfd ones only because the
region runs past the one page of that file. The map does not record who
preserved a page, so it would not catch a range that lies fully inside
another user's memory. Is this worth a patch?

Thanks,
Seke
