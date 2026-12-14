Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235281;
	b=b8oIOSP8fe6uFR+wmvrq/PzzgAKPzXbDmWU+D8swklF/p+eUQqrjcJOadciLMFE2HqNb
	 rA/9Gv0avwrUllz02SfocYdpxhKnayOfcseLHR4bzTFqs92TgLJBkPwBQU+ZT6NiY3ZHn
	 lHUWEZBwng37A//KQEXvDgdBk1VBHenCNNYOAt8o5ngOwo35TnG0k3l6Qs4z1FiBG1m60
	 iFCxQPOnNfpv2ar+WjhiI9Kr22B2SRafFkZxFvDIznrCKc3nrccSDqRoLQzGmhyreeDyP
	 hpP8miJqq23WkrgFNpxnKk1iElprdMH9yz8nS+IXiOM4AV6U/UusBcYypgQm02lAIIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Developer-Signature:X-Developer-Key;
	bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
	b=hRP6GeV6CNxr9kFwQbrhvjEl5BZmEGeKbFDqqX+WAgVzMe9UmgV/XxGs93OHrh2LdRP9
	 AR26eaun/QGwxILsrLF9CWPO+TpFr+YGjames1bqp5xvCKvM7PO1b37dpoK3L+WVtG2D8
	 W42FoiP2sgqriNgOJ/k7OCW6NxInFMiBjFqTkt7zLpZi+gonKrCSFmY9BiwJEToyEP3ZZ
	 oHAHBaRV/c+WBnlXucRp1HePPJSSJYgt4zCaVBFyqsvaE52Ea1umvNY3jzKhL7RHu93On
	 Yg5pDKUzTjZmqnhWRaunqr0b4eBcxq/tGESxhkz14SOZ046CrAG0Nm9jnXPzg1a5ILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWYNibts;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3E8606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWYNibts
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so377967eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235280; x=1797840080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
        b=xWYNibtsnoc2zEaboIIfFpf7AYRM1HVWzRa0tiA9p/NzyvVERzaLMxVxNxdEOw9gyS
         Eo3gzZf5uTmzArtuxVjpxhEqjw/A6X8DAKCDyDbxqi6nsYUYfrKgTNSNcGBpJNj9ibev
         yOjqWjeS7XVhb2Uv8VazrcDezxDYWaM6FATtAb/Iy6JRcFvwdN4sMS/VAGgidDOlvCzt
         VeX5vlIcoVWhA3+ZoCAfkSJbg/ynSlVtHIUflPAqsCMmVljUFDJ+BtmJeb2Vs2waQ6mX
         w33qz/xto5j6CU4t9jO/UrReuMXbuALLF3I7KmxI9YjTpB2wHtiUwcI1XOO8P27SCYfd
         dggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235280; x=1797840080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
        b=pBz1NghnvDswaDNU+jvT3lN6n887NDGjFntq1HwpvPW4b5gLj5N5wnfOfGaOW1ps2/
         tXls1yz29SrqykbeJWdvOqpvdOXy8lF77cv4gp0RQMHGI9r1rxWwNiq+9gTbbnH06n19
         U4R6TDOymtZjOCbkRJeHH4WYJQVJNY4G48SWWzJTC1f0UcfyGYLDITY412tMAd+dHBQL
         pGPtxybCHyNsfgMprOBiwz33fMboRwudcEp/k949m2n9gIH8asSqvVARAP44kriOnGc3
         TiKCBTUE9PcCuYXMVGiK4nspKWBGrqo6sT2JmwUm6zMo7kJVjQDeaCjduz0du+YpoUzp
         9+Qg==
X-Forwarded-Encrypted: i=1; AL+hErHhhN8/UwaBm883gtqWL5Blc2tCSXf+s7tn8nKFJTO551kAsGXjuk8NgUoZSSiIlPE15y5wGvkszVqQxhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zm7B5oAIPGmvFTKB4HksjAwv/mE8jPdFPTtq7YvCljJwXOJUz
	L4sXJpkn4jol10ZbT8r9I6Sk7fpluFI8X/3MFuXUI4fywwy5tlvomAGX
X-Gm-Gg: AZFdTZdiNLmwo43GnhZcROSZn/Ltw6keNa1QaZvkVyB26ydNJm+g6snmZyJbtRZoWSf
	DCMmzxMw8FSddkz4yKxGPADCAoeIbo2pQxF4XMzlRj4CBaiZA9vPaHF1dQfT2qdbyYg2JLzlN3U
	/UyCx3tpwy23NNbnIApFjx/gW/aoI0q26ZTTRTN9JnTkrpiMtoygXkzg4xKHWFpf3L3+IXlBw/P
	6F7VcGpXKKpKhmu1tmEgLLLvWoOCr9ah/NfYJTu2Yu4sgbZMPEV+HpumdFMA1xiDhazgOdes09r
	wK1yjl4XeVPpaINjmdzYurdcAzy40/c+uDnpMiAdxXvejmDTcJS66aDeYc2fdFT486ZMTSmLVX0
	0Q9ltgvizTg8EccOitJJqrtyCPfPw18tph2GwUybUibMdTr7YZA3C3NfIrsddaypdNNP2pISOuU
	H+K4EH2VTUySofBd1l4pGaeOHQEB4U1Vkl8Ax0n/GPBTsB6i6SiUx/aRqyHOFuTPs66gwdIY4Ui
	n7CQKFcodKu1nbt05mvhr/b4CmH41XcVEDTULFncmAQk3LYJ7pKVgyqkvMh9Q3A+9B5bQG6MZs4
	XGAjC7sr89YzyJNIVg3NGN/UMVv3cbnA6h2U50KQ3NRWZx2IvCjPujVTI1YHm8C0tBiM7rgUala
	OmrmpTVOVuFd/NuYvNGKuehYLNMdrSNfbPCkXBR60L+EoV88jb91o
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr7378193eec.10.1797235280179;
        Mon, 14 Dec 2026 00:01:20 -0800 (PST)
Received: from [10.54.241.192] ([108.241.87.207])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm23375514eec.11.2026.12.14.00.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:01:19 -0800 (PST)
From: Ziqiang Xia <xiazq123666@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v3 0/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
Date: Mon, 14 Dec 2026 00:01:14 -0800
Message-Id: <20261214-emdoor-intel-wmi-v3-ping1-e7ee684ce5e0@gmail.com>
In-Reply-To: <20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com>
References: <20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235276; l=121;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
 b=wxLtN9g5untrJ+U/MOFop95fLmmxuCKgP7ZQk6d7USgOTSCg6l3nr15Q80h5t76WxiUZEzMXR
 ZM7fIuqhXx2AH07aYm756mGkGTIfH1N+4VhEUtdKVrqFFYHUuA20pFI
X-Developer-Key: i=xiazq123666@gmail.com; a=ed25519;
 pk=mrJQOUoyemvqamFAwqXZF59Z8eZnI11ZI+BEtDNxq7Q=

Hi all,

Gentle ping on this v3 series; please let me know if any further changes are needed.

Thanks,
Ziqiang Xia

