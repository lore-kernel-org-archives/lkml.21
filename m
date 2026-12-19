Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715770;
	b=V+Qq2U5dfVmZtUgqozEdUa00oNn3UnaZdnsfLQqZXu2CtDfxOIW395Knmgc/HOJM5lp6
	 qGH0O84Tsf/4TpB8jbOjJGSEBlOSsVVjCAofoaN7j8TUCetFKw6viwgLWT9pPYxG1Z6wr
	 x5EnvF2XVJDK21bxTB0GI1ofRCJokNq8ND+qJYX+/taP6IJDXS08WE3991T/gVPqNSFQc
	 nwzNjlKvGjLGe8kV7B+79k8QVxgPlXF7BfeM0ms8IyuOcm3X1JnuKUlJhhkw1SbWA9ZzF
	 wukwzibIUT8qxoA8kzE1huV8daoMxuEWUqiatvAICPtXUDX4NzSNxtH47w/Rzv9Rrfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
	b=cVc/agE1yBKJU0+DsWzqzGv92omUfFo2M4wgsTvXqa0R3lMSbeV2l0ivhgLjWXUAXkoC
	 1K9G8IDu1iC8dCqe4Uf4b3vuepINGL6T7UcWVFOZCZE7RVDbYhk8nks05ajRIed8oAnMN
	 m47kFrSV0SCW5ciHlUvXT3CJPqbSWhhtbz/ouuAcCWpJcFxvHGQE8CuXYDISWsSsgxT1E
	 xt2QnqHmC0+RJGB0nrIBt6jdaGT3u7mk4/apdVOfg7M6SR9evbQuvhpJPYP7a48ycbVzT
	 uL+ol7FLWz/rrzHLcgS2xU0eIwOztjo/YMC9jgaakBYUHvUyZKR72fSfowWPKX2CB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC5606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDC5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a43c0b706so5015172eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797715769; x=1798320569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=Fx2saCQIwFbrIAYcVXJciaCnYhKWzb4mzKhiS4MabdS3e0Jd5sEeArDaLZjN0G9qj5
         ZK9ALYgVfjJv1dfja0Zgcfv0mw13D42KTii2t0WPn4Bt0xQ51RrNok5wLOkJuTDcQ3BS
         VtrOXKROk+yE1eI6LCB4JJXTOB5a3UUfwdccxQjq2JE5A6v0bH3C6BqNiKr6vG7Veabc
         d7PLE7D5fEGtzp0AbiO3knb2Ht6fgV8gJHyxMO0QMdsDtbE7nT77orjf45WLL+Hy0Bo+
         jNLfN01lZntbndwYpfDEGMk6LiY0/k2Rjtcy5DCPfEDi0mPOh6QaYZsi+xtawWOVgbrB
         Esyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715769; x=1798320569;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=sgvPCJmxCbCZr3adu1tj5/0Mhj2iLdPTSK3diaGrHPQhGNpw9hoUFk+i/DBc4WyXtf
         0UbwNiIezhU1Vokv2Y4VlEt2i5b8ZQMR5UkvCgMRlKnT376Auwv7uQGDpUnQeRtFLFYR
         PglyZ+1eOzRkGFjPDpULQSA8UGRMdpp8tNtJN2Wwdbt1HNH6aDtMx6GYPjyoaLXELz/n
         seaQFGQVDJ0GvDdNlH0kddfWTuKNSuYaB1Cm9bDcRuqtzrY4XNKHp9n0dcDnNXnbSGjy
         KXjEFSNdtB1diWtXuQMdFAGXmSCS8BbKtx1z4Eh2x38qN5WDQi1dRWiyFrKNVnXjlxKb
         QgZw==
X-Forwarded-Encrypted: i=1; AL+hErFw71sIftmV4YMYJmBBZym60SHuIJFDQjEdN5vysDjLIXhS+xcNGFXRkOUlEF4McEbkN6R5sOg+7hklRMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SUKrbeMZaDdzIH2INaLCLDtZI6SeYI9oVier5+lh3gxmPCbH
	e/GhMhBPyHfVwtFBhv/dQmhzwghrMbaVJ06mmLek7l/3100yOk3PcFMhtEh+Vk2AdyI=
X-Gm-Gg: AZFdTZeM+J1ss2j4ti191Ig8hZfYo5aSF7wdpDqJxEjR9gghzyjJwOx9BFvFfHv7Hu/
	J8NwfuSzuiMXJ740v0egvpoqJb1gOLzFkvsfhHD/uv3u/TT6fpnPnWHg3TvTh8qDBWiGIiFK8zM
	qeRaVkSKn0S1nWigI629n6AzfnT/kqTj/QBCNR1Uulkrm13GIiC+8WItf5h9vpiR2vWb7e4mayb
	fgpup5ISYtTg327D0m+QltfwwuRbu/aUPFRSbYJdNjL9fnra99jO9ba3rA+uY4LG5RhWR8AUJAP
	PMr3nPL2UiYP6WQjMwIpY7LthyMTBXuixQXpHDRtqrUbqu+6jQwksTzc8fFAOQGZ8lzifbPrffd
	VdaSSNJM8Cu4Tkfp63X+t5y2K9sx6e19414h7w2/zU2oFphLJA7CaddvUq1AbYang3cvNkeG5cq
	xTKOI2//X7aaDp5ZXHnGnUT6BfXQjdIii4hX010LqAlQpGRY87IfbQQut20tHD8Pj4zqYKg7kmI
	ZNYuCjrDi+BaVHjRqoJCbn1WxWUjyjDIZsdm+rNt6FW/ttwruKEBQezWtHtn+4pO7Ng5WE5/LB7
	zFT0nxWhOLl6MreYuY6iif/zY5e1OZUKrExnyE18UxRTzPmZkeNsG7+T2d9gYGuu1uQsYDda9gv
	ZlsP41xtPLwm2/8uCdWY6/wJrRj0BRgHyB5SFfMuppifbsNY1lfIYEdT/E3lmSeYGf6dcSQ==
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr3760366eec.0.1797715768623;
        Sat, 19 Dec 2026 13:29:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm9020621eec.27.2026.12.19.13.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:29:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Peter Graham <petegeeg@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
Subject: Re: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-Id: <179771576737.1184632.5697376169841825704.b4-ty@b4>
Date: Sat, 19 Dec 2026 14:29:27 -0700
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
X-Mailer: b4 0.15.2


On Sun, 13 Dec 2026 10:40:52 -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
> zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
> while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
> writing wrong data if the bogus index hits a registered buffer.
> 
> Changes in v3:
> - Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
> - Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
>   echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).
> 
> [...]

Applied, thanks!

[1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
      commit: ad78e89530c1569bea8004a43c31213f9125351d
[2/2] selftests: ublk: test shmem zero copy with NEED_GET_DATA
      commit: b4157e095cd34c055d821541deaec9dab2d71209

Best regards,
-- 
Jens Axboe



