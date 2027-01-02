Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892044;
	b=adFwkF7MPd1rNJ+NSCurBAKdQG4kmqA/k5lFgwCoTpUFVlYKE9y6dv7cTSr83FrDuSGU
	 qC2qOju3YdBZRMSvpwFMO0iHEdvM32Y+GYtFY7v3g8FQDGi9Mwcft31Mq4EW6owbfkH8i
	 qLx40m+0CaFZHDUJv/FglZ2cozII6d2VwTD6NiM7C8UOtRsv6EYLbESeRHq/EcSqRe65L
	 Rv4Q8+5PJolO5Pv52v8qqmZGIUgeD04Y8dWkoVZedtLdoF2KzyEIzMGGUAJP9XxdTVF0x
	 iZ1QvpHszIWqStH8GV0TPPY5AZ1Mv4sL/FY23qz3Gl9JpecR+X+Sf21IUOXTRslI8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
	b=gXFaMDXMsXakJrRZDcOk4P3WSlJd5tzGS1zUSswjD15F7QDZorjOlG4G/iv3xgolbbn+
	 V4xwM9Pq15osc+vwCBkNV3B+pNu0AF4pI/QbAiZQM4GdWQSy/PZH2OjAuENBObiLEnMhK
	 OiqTt3qo60mFjM43QFgnyQVJubG7B801iUhbUQn9cBk8cPLZQsFdFGbWZmUGhRkZsuoMD
	 WvttXQxs9Vgxf+QbomRzmLGY7BEIbnGIa5/ctq2GbcG+CXUtgx33rwo9KUYtXh4kmZT72
	 4H7J49KfzdnuMyvWh23i0yOFw8ncIY7Q2ocof9AncbegjzpfyYbAy90Fw5RPH7X5V3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUSxzyq7;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78626606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78626606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUSxzyq7
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3930782a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892044; x=1799496844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
        b=CUSxzyq7xFsS3DKoh5XFqNJh1t+Bu0VntKjA6P7IuGbXphQ1Wz6qwtYNbVluCdIbNR
         pYTsHs25n5MOWTt5hJqUYFemPWnmRa8J8N7H14w8ElDcoo3VSfTS5zmPLdb+5jb7rBTV
         26y4ljwqw4LeeZ8IWrbr6EgBRvh93Qolfg0jqn3l6Lzfr0M5X7jml9NTnP7w00fTTNfs
         Q8ftZK3mM2LYsWH/VcpoTdGq+UfzvQ8p1V90QJLUYdyEGHOsH15A9D4LuUwxdpwmWYjN
         bkBhK28RStBf+qlc+c95cEcx9SYPspP6IqWHSmr+WVlLopGil+6iTIhp7ymri8A4ul+z
         eyTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892044; x=1799496844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
        b=oc68HX88RlenIdE/MtJKc9XNiLWkGShigEx6/absvAtuYcLbM9NkCzDgaqrVgjUXr0
         SdPcRwFBliyfLxtDHo1XZ8m1RyJpDJ889+pmPDVxAiIZU0tyr6oxG45cOjv2hddhAtsq
         r+MPi4l4lh7u2KUivLJQB0zJdve44Ib/7j9/bxbstpJCuieuCsTop84TKUAs+pHbq740
         vDQU7UekeiWZA19/e6On1W0E1zrL94OtLehJVKtUJp/Z3QKPMd84VJltsVexSM0eIEyE
         m0wOCeQ9lclTVwwkPd159qhPjrslrNlR7AxUTjOqidiOGLG6FFNaU5IKeF8dra7r7vio
         xmuw==
X-Forwarded-Encrypted: i=1; AL+hErHyblVpFUQMBzGASB+eodoAdjMOE09sjWjTyOv9W5tzkQnv5lKosLLUzggDeVABLofIDqoEqmC+HhitD7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBdZm8+zmwRWgtchHgZxc2qNgFobpQLtwU4p5CUw5aF9iZgzvO
	r0AjXiL5bqz1rAg24/T7QLEL2mfvwyxkA5xxIvswQHwCb6z+xd+cfvqqT8ZNag==
X-Gm-Gg: AZFdTZfopyO6gaeJ5VbOAPuVc4lx+vs9mQlwbVLCKCLYgUP5Lsd9tKNbzRMbiL51Tfs
	BYcpMW0ovw3ACNmnuNhqiZHXi5E8Y/Mow5mRbviFsCO+g9Qy4vRQ58KXO88KCSi/mJCBSoshsoC
	jafVt3zRiAYfrDICZeps9EVJqAAJbhxrt5OZpcf3BrEc795QdIdRZdo9HwueSCiXUGlk83mFofY
	kzPWZ5CE/47od8O5A86GQchfUOlgnPUYUEA5M5/k3lmAP3f8SyPbC1wr6vRILZTPBGiherp26MS
	f9hJ8zMOBXTyB8DrpFsbleRy7KYAWBbi8WZGZhizxOidttUeUm1SSg/gzzyQPGrlsay+e1tp3TU
	66PeSrGU6Zx4jfVziEPgnqAvk0akSCCfStzFDFJxKx+DQa29+OF09hDDVze5TBeSv7PBHIkXRSS
	yBJXLpMhrwH76cKwAD2bEnFD/vEkV+QzhvKHgrvxeNUzPyEtAC32NVm4w2pvL64iF2hmeoqGCEr
	9nOx8Z6asYKGKDIK/GjVKvCl5zB/SeyKtFaFangDoAESuzYyRn9dBVhAKI+ejYR6aAso+F/BJsY
	Bq0JoLUAp8eY0BHOqrSMe3BYoQ1HxFc0GxCeuDEhID9dPrcZpWBT26lTTrbW2QaQoUL3DA==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr18109816a91.17.1798892043802;
        Sat, 02 Jan 2027 04:14:03 -0800 (PST)
Received: from hj.. ([163.239.22.29])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm30252603a91.12.2027.01.02.04.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:14:03 -0800 (PST)
From: Hyunjung Ko <hj351016@gmail.com>
To: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] NFS: fix use-after-free of group_info in the access cache
Date: Sat,  2 Jan 2027 21:13:52 +0900
Message-ID: <20270102121352.90721-1-hj351016@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102120647.76459-1-hj351016@gmail.com>
References: <20270102120647.76459-1-hj351016@gmail.com>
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

Please disregard this patch. It duplicates Cheng Yongkang's earlier fix for the same bug, which I missed before sending:

[PATCH v3] NFS: defer access-cache entry and group_info free past RCU (Nov 30, 2026)

Sorry for the noise.

Hyunjung
