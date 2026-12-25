Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185494;
	b=3HgRZxz1qI28NyXYZoxdVLBdVk61ZBsIIqZXexzl9axr3/f9TIMKKDAf2rZ5Z3eswwK6
	 4bjiiokJ9jk8160TRPsKLHhzBVuJwjgZPNhtSSlHyFSQLj8JfLUBFNArpRZjnzspHgFpj
	 7NLoyFp5YGSVxaOFtsvoWlrgyWXWNK1zm/DI/7plwtI95QgOP1MvIJPiSYOhETCy8il4k
	 cLtgLxHPtdhCbbVY3Zpk4VhnKBjJsrRvWEHLFH0EoU0Tj8Wok2jEs484me0PCneWWNYQ6
	 BsTyxBJEZKyz/n8xjnXFBcwUR3AyUUv+6AHeFzNulr0Hibu6f7vfo+6nlftKPwwB4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
	b=Va1rHSX6ZledBqDaR5h6BDLv1Iwv84+AzMKLkDRNpWuJevIyXhq2q/2oxZ1nZ7g3tGqX
	 bjrUHHV20rrOYGnFHplD2U5KakZdWkGBhhD05szhWtE8Jwnno/uZ4eqVnEjq3dwJgrIVE
	 KbLoCULM9TqT+vhWwXkKSVvHZQrW+52rlxFYZK2sHjK5qkCWIEBgTXUO2E5R4st5BNRIj
	 RELBUfgIYaJMibO/oBtIbkH+YbYZ9tBkAbsxJfeM6P82BEEicmiWOi5o7D+R2l9agwbAC
	 pX81xoy+ltEDxOiUwQljhr5vDIbyrgIt8VnAPYTKDGz4YoRNOndbA7eHEqCLYUfiOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tTPH/d+g";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51448606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51448606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTPH/d+g
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e647b688a3so2010931b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185494; x=1798790294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
        b=tTPH/d+g7AvC/WwtG2Pl8M2EgK/1amsRXf+0QQ2x7aRuBzeIKt7uaAVb+GNkmfCsg8
         C2ftLNt9FoaL5n6vcxWTZtP+b3L9oD0Ok4pAx3btzLrSMWQ7q//YKDu+J2HQcLeDlqHo
         lEcyQye9Xpm685ao5loYHwrmaEjQJhfHttICnmsJe92BIi1wqPXoN7vErEdSESGhcgS1
         D3MPtLGaKrX21fpMABa4Lp8eglP7emZ7D68mcfj454xNMyr0YcRsH9oFoXQ65qInoH4v
         q+Bf0Y2SFCvGLe1lp8xLuUs0Q4Ow6CDGgoF8rXNqkhRxVpMxq6kBNlpQLaobi7f3Wa8J
         VYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185494; x=1798790294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
        b=SeCu4Wqx1c3GF6Zx4LduBxfKpwxwjyhHA3PVbknLprAW+38p7hRSb2pP4ST67KI5ly
         DFI2TE5viXtrmU6Xi2DdkQF5Bgh5PcHlxo3iPAhZViC5nwPdaDY2U7ctJICWA4FF52Dr
         DzH4A+MRLo83ScCLTOTRHPt18D54Afdb2KTAplMy7lTRRNaUBbg4LxtcZGsWjxqy2HXb
         xSzQkarvQsrOJzLap8Qat61JVUNIWvwYuFEvMgAeS9HiVPuj0/hHJGyOzM0hMiShBasC
         oBkfs0SfBc/HSMgiUCEZWKvEpxHgR85y0Q9v45ac0KPbal1SyBJySZC0C9A1AFW6WOdW
         VUfA==
X-Forwarded-Encrypted: i=1; AL+hErHTXYDwOmjunMLvVXKZL1+/cvgWz+WnqM52ZZzq5sbBlS9s20j7zOPHXILFw/TvNHlbAM2iu/IfZG1Rrxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ8EjXoWCInH3LsFCeqYgIVMwPhhxAejO2Egoi3v0a6CSM2rUa
	oQF8kvtwu7gzi7G0hCxZwXSjXSryZwPItUtczlfsCvXuaPmu6LPQwNUV
X-Gm-Gg: AZFdTZeIDBrjCxdELuaERGcUpRw35N0cEA1CwzFm4koy5fNQ+MLAjGC1PzanVYKQZDv
	3kRhRKd9jTnr54JYOWGP9+w0lCy2mSMSvFSNtRRzoIc7LStqgb71paKflEfJqsZ07Wk6A0Lx0u2
	vunqAE4ivd5oNBwwkC1sH3+eQSt4jY7ObBo9kzhwUFBNi6Sv0fSDdbBNHRWQRliXCGytTFjIJu5
	pdhxdFUD1rdW6a1B2nIrdxKzL6W+WmwXUJb8wZ3YIlY77tRLfuhgEpdzAKa0sASWFpzvVlRYuTb
	4Gtg/vOsKKEZ1HdqF82r1xk6wE4o0GQK+an4b/TiP8ihh3Xs9/X2H6uuSGK6YTie4FHKVwifJHc
	NWZR/dGsuFuADDVuDlC72zZxsMyiPePolrVuh23FXInqigPjfRZg0SCayyR3wMCbIBDTU4SmWjY
	1kqq2OXKyvjv1KzFZg1bI5hoXAL0seSfmiaEYSnYwipqqFlNwPb8fQqrBP97CSv60lLrEVIx54/
	C+d5ivly6/+1EXzkGAwzRZG1fXktP7H6jxR+NmwcbihZoSRiupL18fUjEKoXPxMPAGFihTSk6gq
	UP1sE7yQCNFwvPbO+z+owNbZn1DU/r+gzxMhhQf8MDGN9NRk3G6bZpr0kdTawMOTQhHBoFYIJfA
	vsgzw6ftxWjF8YZm1etghsJxnodrVK+AfIr6xW4nuW9DvHLgmXSLbuVewWWseUDPR/It+rKrniN
	eJZxj+JgDuk6QPG5XFd3FxsRSzKxF3WMADtKa/QhOVI5ZEGI5/mT3nkUO9418WJ5brxVF1AF3/G
	g==
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr6767436a91.34.1798185493592;
        Thu, 24 Dec 2026 23:58:13 -0800 (PST)
Received: from end.8.8.8.8 ([49.244.122.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm14000204a91.3.2026.12.24.23.58.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:58:13 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: Ciro Iriarte <ciro.iriarte+software@gmail.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 13:43:04 +0545
Message-ID: <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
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

Hi Ciro,

The WRITE SAME part of this overlaps with a patch I posted on 16 Dec,
now at v3:

  [PATCH v3 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
  https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com
  v1: https://lore.kernel.org/r/20261216155009.93582-2-sujaltuladhar1231@gmail.com

It makes the same check in sbc_parse_cdb() and returns the same INVALID
FIELD IN COMMAND INFORMATION UNIT. Yours also covers UNMAP, which mine
doesn't.

Martin, so the two don't collide: since mine went out first, could the
UNMAP part of Ciro's patch go on top of it? I'm happy to adjust mine if
you'd rather take it another way.

Thanks,
Sujal
