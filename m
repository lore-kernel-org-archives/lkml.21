Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275442;
	b=j8yNfcTkq1X/feLN4GKCPkR/ndEbMctEUh7GkNlRtZ5QjbUDrRglGhYlOX+GuuCSls8F
	 tAN5AMrdcQT9TBLXeRu38MyMueAiPjqY5pWYoY+xzuRC6MQRGFqoZxKouDUTJTUyd0H+6
	 lxCBFRAqRnhG/uiq13Ksl2Tu2eRxd0F+pV85yOucVqkmySlCJ+8WfgE0V6T2k8LE13Gc8
	 BhY3EyczSIAccVsmBDi2H3d4Vv6gJ5F8bsCoDMWfoRZ6/XyA+lYANaYFm/repVZuc2Ll6
	 nyfJg61PP6AcnFfJrZ2es966R6onwkPem0zg5gI9gy3e+jVABAQ7894Fma9g4GdtXbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
	b=JKVwMeItCHbtAILGkugkMvUhvYpUldbtJh8k1b1CtjlcXPzctdzhVKlJZNN8HaKRtLPl
	 UcUbuOybtbOTA049Koi+dawvJj/7gdjTudG6holKPXcqOUuyJfWSpKfumNbt3wMa3uD5c
	 yG87kcPRD9vbnN7x3ln4SEzsMsN+g8t8jfbriDTAjq+ks5ts8n+/8ZdTSp6cI5kbF7sJz
	 oGgBNtHvDXFY0aTvfAKyZCWfiLzBx5rKl2EuxvnYshClS2eFRAYxTXFPFOYe9o/YKo7bV
	 XmnFV/e6qusALxrrLGXj/q8c67LJ2XyXvV2j5rrrlAH6E/PdLhJ0akg9nPFuqz8NYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/383/dz";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006A2606A69C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006A2606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/383/dz
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b271e573adso1626768b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275441; x=1797880241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
        b=W/383/dzcNy01qD+ZOGo7D3580OZ9IY4Yq/6esIb916WVdnJLWvony+lvz6PIabm5w
         PhDHYukAxDLIaoBOa6O3mqeLWqYJj6LKMpO2JP7TXstLOYAuCTJGlsmZuvQWQaFlAURO
         /tgCtrPr/8ewdiiadpOk9FpGGrJUL5yLI3XEQwOnpIZYO8O7Ype8OyFiUV1sug/26BT5
         qnJw8JtByUVnbo1nwZqEXkwPv0S8bZ8UWmb3QjQYdjpFHM6lHEGuFqmiDIbrwurRCEwD
         1cfWscJL9FZfBi4IMODQlIAEkUYZM1uPzZbh+DHVxMiJGTFY29J8gW01189OlywPGJWg
         TLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275441; x=1797880241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dyv8tQq+eceT/9T9eouauxPI2sYni7g9tN2m7Ql8XGQ=;
        b=Lo4AfzZNIbJJ0byOomGjo/pzwULlMnEL+zzA9Ev/kT3WoBvnILVK9ZugzH8U2ZaZsq
         7GFzzxQvYZSYmrWEY2fH2DAJAJ5tVeJewIWpNAIYZ4jTGiGHyyNYx1Iw+gwg7XGicygF
         EXLTDt0p77yPC3bXEt031Lj+nQzrFn0BbbJH/kqw/BsOuljX+IB99qSBOwi9bStfPm96
         VgotLyRbhTeFIw6nwwBOdIKJ2xM/uDGdu7+BVdp2kzSw5xX/yw4mSg0blvqs3sVU14zc
         Y4WsvTd3vR999RMZjF3XIp0jBaXOeZOoC9HUG1S7alaz+yv1sirUl2xU933LL7N+brdO
         yo7g==
X-Forwarded-Encrypted: i=1; AL+hErFVlUTAvTKR8gbvXWYwHqwH/76xOoWe1vtwM7Wg3QQ7biRQ0mNpMwADc6OT774QNVvN2OxMMBRbTWGXFs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWCGJkTL40iCSYfgFiF/2k2QUMlUz99owIevJst0Tbe1sTO9eq
	+CYll5BXCtnLuadalzXsSIfZCvX0Dn8qVEnLCove8tmZTMlIxRvO5bxF
X-Gm-Gg: AZFdTZdhDfaC4Zkcd9njrBkc8eZBTXRD4oVRITrIci69L4YeMdtnaYu76WV3MIaND7i
	/f1E4GfkHRQEy2K7N2nXzYArvft/C/U813HdNEI1IuPYDQUX6XQPeo0DqavDErJWWbbWsApSEwG
	5Y76XaU4MPJb+geQZCIqACgbVKuSivv4nKI35V539BJmGI6hMeQWO5gfkjrCeL6LLlIVupu/K9b
	mBpi+t9nTin4HSpyYnJGO4o3osR3N+gefQ/vITG13t9WUZtlv/foEnqNJyP7+qYnfhYBYTfTt2L
	Fjz93nBLHaXcgSjDvGZkTYTkUht3RGZ9FyNrgM5f1YEE030EUjQA6GiD1yswcDSv4V3Q1VDPwhh
	KSDtBvJ9+QtTNkBtv3KyLG3CqwQJdZvYqadoZlb4i12fuzxWsCfJDeWvatbKvfyafsXMlErlkx7
	dShYhgQDIKMmlHvGzbPG5mg6Hw67rEhAhMwn/E37jAqO5WiTCd5QAKzA1EuuxLJH2DoHbIi6TMk
	djvL3+cZBg9bUeWN2x7CL+ABfWzcTKrqIso53IPdg9eS7AT4/194gEscG3bvtx/eSYnVojNJab1
	AB3zoS0/S94xorA0Rd7kYhSmJKP7Av63ittuJph7aUBr9pPzZ7R9au/WHwrnqW+jjtEIRqDaDNG
	0/Q5zMIQ5W/u6ivRAJWx2ZLSOFY24aQ==
X-Received: by 2002:a05:6a00:32cb:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8e9eaabbb6fmr5258046b3a.29.1797275441095;
        Mon, 14 Dec 2026 11:10:41 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm3984327b3a.29.2026.12.14.11.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:10:40 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
Date: Tue, 15 Dec 2026 00:40:32 +0530
Message-Id: <20261214191032.11152-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826362.3148.7609035964951816843@kernel.org>
References: <179649826362.3148.7609035964951816843@kernel.org>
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

Please find our reply to the review comment below.

> Could _decode_struct() stop at the end of the available data, or could
> the spec stay decodable for the legacy 36-byte layout in some other way?

Documentation/netlink/specs/tc.yaml tracks the current in-tree UAPI, so
tc-fq-pie-xstats needs to match the updated struct from this series.
Handling shorter payloads from older kernels is a general pyynl
_decode_struct() limitation (as seen with tc-fq-qd-stats as well) and
is orthogonal to this change, so it does not need to be addressed in
this series; if desired, that can be fixed in a separate patch series.

Thanks,
Hemendra
