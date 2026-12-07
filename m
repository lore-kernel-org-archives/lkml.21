Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614001;
	b=3Tcr563spDrx4smKyqA3QOIc/fXhkWzjsh7PawNeJqFTHJRmZQTkzMdMDzZ1VZ6rxEYZ
	 9vejUsfy1qJDdhgA1YJ/amFfsDUUcqwtLJobhiFpAYyLxkh3l/J0QbBog2fQVRvTvFniN
	 pcB2KTH/z1Ne2oErCsWx7pQsCbI63iVElbVIAmEhqI5NqKHchAFI9d1CU9xg2os/yIdBF
	 J20yjxHhnc8b0ZD6JQevQXzdS9l69vo6qk4ZvYlHQpjDELvgwpRkK/kVh+CxrMAGQ0DMG
	 xMdySL423ocVDK7WlqAOenyf4K0QmbVCzYTwnyqiKoSrZ/FFG4Scfn3B2TGXl6Ghq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RtKp0nSc32o8U/dUW4W1fOZY+w0jbI1yo1+po/TLSMg=;
	b=ixscajsu32z3FemRIBA5teG2Z9d7LI2UGjlzMM9+wA0+7ov21sWxRN5pY6w1ZDTZcaCQ
	 zRbBUGaQquoOcG3de11RiriCBAAxURHo+Cz1sZj+aIiTEgv8RzEjLhRnbIDL7uXxLuvlF
	 M/Tnsby3ta8EqVIBlVXvpYXqeOWcC3rnJrzSgg8xc/xZhVJPReYIEgxu6ZyQ1bilkVJS/
	 kLJfl8j1k2APZb2MrQzRkwjcPIwDSgqrbuTxxWWMX3270bxTd8oEeePWpw2s3ROcbBCW1
	 7/N2gWVoyM6wq12LyOtT5ZLTmM8n7XIlgoXU+1t1oTzheIjeuKCynZ0zN2BsR+Z3TFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=EUSlT34w;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C31606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C31606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=EUSlT34w
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so25136945e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796613998; x=1797218798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RtKp0nSc32o8U/dUW4W1fOZY+w0jbI1yo1+po/TLSMg=;
        b=EUSlT34wzObwRc/bvh0EOh4yX5CHtc2Q7h6Kfih9IX9ccBHIHuLE7d3s9v7vdOylpG
         KXp/cvGEo3Bh3bBFlq7cKniNdnFGata64ixv/w6bkdyZY8x787qImHdsZYy9QIMAy8AM
         ymdczR6OikRCGycaXoTs3pYwYoWTJIFfgdlneLLQe539J4X2jbz0YfvoB+3vo/oMfy6/
         dmkBI+WGG27OeNZ0FB3NfaB/Vdq/chRRbQKkufEb5utgjNe9S++gw2dZuoEDbPbg4Md1
         /zFj/tKrY+nSCKefcYm4mzyngX13q+H3fECVMwhpvgZ/4jxj6kL9i7AoG1+6iBy4zd4h
         uOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613998; x=1797218798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RtKp0nSc32o8U/dUW4W1fOZY+w0jbI1yo1+po/TLSMg=;
        b=WnlPmeDgYTqJq3sFZ/shNUTB3sFkWTFbDvgEUe5cxFSaifrmw2L/QD7f51X6hEKAPA
         wgTFLyN1gMP/n57EaM4rXwFfJjWRD9UHLMuKCl7j8GJw4CX/UhzM6+LK96dxrTiCWngl
         XKyG3zClizY5BUzg4yJsZ5igJlrXUQqU1SKn/w/ZkszF7M8ecglZQvpp+xRvScx0k+77
         IAauDxqJ7qhMOrXUg82EKYungXrbKlYroBXSfFpoQ6IDaxKduFKCmudAgmafGmnPdvaM
         sgy2Wb+DIvcOZ2aMhNPdwhBkddoqtfcCxDirHmzlwM4TDgwN7WGOOJ3kJXf6A01CTJp1
         Us1Q==
X-Forwarded-Encrypted: i=1; AL+hErHU+Fqk8Yt2yYEDGgafhpkG4mZZ5NmfClVTuuPl79kMGQT61WSZfO/5rlefBL8frmHeZkybyY1EFz/Q3fE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VeaRO3VGlUF6DZTngW3T5ZSk13vX7DeUiQWasY97gXkYjn2j5
	MMHBmAYHAsGVDTVRdZeuTNck1LMNTV2o4KjJYJPd2wCdHI70hm2sd9+rKcLBrHKOB/s=
X-Gm-Gg: AZFdTZddHki2ir10ud2w2QTEwvd3Mb2y7vO0s5Iv8UtF772LaLJAGCC9M+ZqUK2EZsF
	vhtK9OztCXuol++2Rky8wbzfyHHF7jSWKcALulu9yPjxDcthoO2U47xXScfMPurn2hH/CAdziig
	yWEQc4Y36lFeBl4ss+0ZoDHz+pTU9DZaqEkAg4HJ9pXpexg1+PvDl1JN79hTnYmIv4eGXLJFnCn
	qH3txjK5j74hgDkeeBZ66rXJ73JwLSax7tV0h16ag0MscqDhjucxUz0Ulu7gDdYJ7zkE0UkMUeL
	1HLnRM/dDFRyjuVYMVNMR+a+8/WpVbhB8awU5Vs9YFhRdEvteTxsiJJuHqQSBIvxCOE1TuawWfv
	kevZ2eK5OjHC4uH40+wFEIALbkt9aXNDZ1BYk+vLQ8G3rRBTvuZY3o6N4+Od/GuVQWGvFrWxHdh
	sWyUj/Xxw+N0i7zAcg9bShenois+3aVECAdsiPQkz88GjenjECUeGeRsTsuTCPTTCvEJaxRLxSv
	sKeIkfKRpK+yrxoSWLoN5IhlMgaXcAsKk0VlLvk7LmC1UOLVNU4OnYRZsc5AwDEcWxwYUkQM+Sx
	U2CMWQ1oIJOjtv92tbDqyKvd
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr191259895e9.20.1796613998290;
        Sun, 06 Dec 2026 19:26:38 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:37 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>
Subject: [PATCH 0/2] fs/ntfs3: check the next index entry header before reading it
Date: Mon,  7 Dec 2026 04:26:22 +0100
Message-ID: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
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

Both index entry validators in ntfs3 advance to the next entry and read
its header before checking that the header fits inside hdr->used. A
crafted index where a non-last entry ends exactly at the end of the
buffer makes them read past it.

Patch 1 fixes index_hdr_check(), where the walk was added by
98d6e5d9dc1d. Patch 2 fixes the same gap in check_index_header() in
fslog.c, which has been there since the journal code was added. They
are split because they apply to different stable ranges.

Andrey Misiurov (2):
  fs/ntfs3: check the next index entry header before reading it
  fs/ntfs3: check the next index entry header in check_index_header()

 fs/ntfs3/fslog.c | 2 ++
 fs/ntfs3/index.c | 3 +++
 2 files changed, 5 insertions(+)

-- 
2.43.7

