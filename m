Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743175;
	b=HK2uGJCMinLU29/LnBfoF/+1yldxwIUbsGoSRKZ4+Tv/nwPw0ugWGPlqcayESSuSBTBA
	 imboD8AmHY4Oj5Skk5Y14AGLXqq03A9LJHYQ/wxtUNumyAXMH1kjEVxWbjsSlCpE+qY+O
	 IeOts+WV22SgIJoWVUep2nT9aCFvLzs4I1v3UAKQaiGigFdcY7BHr3tcfYOD7UrgnN9M2
	 8x7eaHSNUq1VVNk7zdIcChlqhBn7pGwf76H2l/KkX5uuTuDcGdd+vmpXMs61Nxzo/8Hp0
	 47tRsfGl/r4XYIPvZccDeM1Yqa9/oq4cDYT1/mcioqj1kfw2x+YuNCdRI3aSxICkKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
	b=hfdxFEKAJSywwvZUGm+Rs6wxTaiJ4lKDRLg3yr6sVNSWSX5qeitKcVugr2c/oxf3An/T
	 kjYGYP/GnlwYkG5qKS2uFkDhNfcLGH+iygAZmJHnzhSnh/ztqt00F5EI/mMZ3kYrtlpDF
	 HXu2h3pC3riccTAwfOgEITIXWj2S+wpbxzmudPZgXkR3FDLJhczAKVoMcd0fmgsFX6kGo
	 iGEubGA+bnqvvfF9J0Wq5rIks0/tX64hQ9sRGLp4W+WV+z6vjqZNZi7zlyo6NkqK6GBfs
	 GYkJ2RLMVL5WSf2MhN1WdD6C+llE1lrakTd4q4fAd9vbgrMgghlAErurlHRkKe6+SJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=swVjgWpN;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CC9606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CC9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=swVjgWpN
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38190551625so6397632eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796743174; x=1797347974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=swVjgWpNybSMYqH5+g6vbYkmlDexyNWWSndeQS2hRbiNwLJ8JWXw18lY8CwRHXeOqZ
         8Wkv1ckBGygEJcf0PBIhTPsCbuGG3IrdEY9jMf/k/db4WmJWR/t/KmRSodHxQ9RW3d1E
         fH7w4vgUOZlVclwu/FyNt/MwX3m07bVCOqgBfr6YmNGjU7cctd93RULvcBnKQ2ToN8nz
         imnQbVyKZ5PbgoPBgpQOD+4KGluEL2vVbC5U+UZbI3wZ/oa69h5vwlPEG4aJT7NIb+Pe
         yRmboNq4wZ5ue1UmdGmnypXyTzpkeImTjgC4j2G3IQM2pn/m3mdrtpJ9OwHmEEq4jN8H
         fqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743174; x=1797347974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoWp4BIE0GhsjEEHOz8MO1h6JZX2sredHwgmzzIyEg=;
        b=sPX3/OBq+y+vtQRJDD/mwYaAYO66O5s9q6jfyqh0XvKY/KdznZOldK+SwI/DjYDx9P
         QLGNU2mntYTS6KU2LzDj/0VFjLyH0BseUTnI69gh1WfnGwplSlGE5k2L10kdDjL00qfl
         YpuhG1eV7M9Uilf1uf38fyMJLoQYNzhsQEGma30b3ErefzYIqNv3e426V//hfvE5UNmU
         Im3W1FEoCYNeDLCtmStSPGyYxQzqE/3+i0R8rEhOOccmkl5FGw4ReaqaxjF9DALf1q72
         Xgupk3vOQWqLGdnUeF0EQ4TgqKw4wqTF2Udzyw8Tt88CTrEEMbXhJ3tJKZ2AbJEAxYaN
         cnoQ==
X-Forwarded-Encrypted: i=1; AL+hErGctxotZaxL3MsOZSZ97ezPWdlqw3q2UmdZ+1xLUoR2urAlXPiDgeGat4EJPb0HArOsRFBs/WyXMYqAY8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYbN8Xjr1zyTTy6dtjAPTsaok6k90omg+xDCjeWgddQjQrVbAk
	j9wKGg4TRhlTa0YId63qFLk0hOQuQX5Cn19G1dWHybuxH9HYq8RAN0MbpktFykzUNwhCAXUMxUa
	uf4jZmDrAOn9BIz9Jv3H5YtYK392ZvBrlX5jB
X-Gm-Gg: AZFdTZd4WdCzYwTewqUUYdHkJs2slGranP9I/uKR6wta5ABR1tAwhtz+lOvubuKjxf7
	4cSctOCi9SVdutI00aH7PelR+3KWBM2j8VKOxlotEZCGbZvnefi2aGkPaT0jfAz8XkuYF31SItY
	jA1mkieZOjsci12xIRD29EZN1UJxX6vAPb94TyJXFKDx6I8B1DzQk2Msy4xcBHgHQfKKHvYO1fs
	jN+pl3Kfc8+m+Z9cqnnxddtjvUYakdlyBJWWTu2SU9sjauEfTL4uBOwOp1iMYVjsYGc81fOWoja
	WKpEg9pM8hPenbTGYrXCtO+xHHRHo1j4iFmkYsStFj1j3tKshcipj60smnzI5IozIyjFRURCu5V
	87jbtgWAoS3V8vmqMonGvgDCj2jhsTIoyjgQ5YTI=
X-Received: by 2002:a05:7300:d0b0:b0:386:b494:864e with SMTP id 5a478bee46e88-3875218f964mr13299189eec.15.1796743173389;
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38752205499sm2265121eec.25.2026.12.08.07.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:19:33 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D41DD34028F;
	Tue,  8 Dec 2026 07:19:32 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: idosch@nvidia.com
Cc: leon@kernel.org,
	jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Tue,  8 Dec 2026 15:19:32 +0000
Message-ID: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144734.GA1087364@shredder>
References: <20261208144734.GA1087364@shredder>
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

Hi Ido,

> I have a patchset that solves related problems with nexthop objects and
> it can solve this problem as a follow-up. My preference would be for you
> to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> prefer to wait - while I solve these problems in net-next (these aren't
> regressions, always broken).

That sounds good. I'll drop this patch and the selftest, and send v3
with only the RDMA patch, pointing at this message for the IPv6 part.
The selftest in 2/3 is yours to take if it's useful for the follow-up.

Thanks,
Tim
