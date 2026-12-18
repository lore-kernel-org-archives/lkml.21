Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556526;
	b=vKsG/atGEPH8LPH229TsZU43APidycDu72vvlYhrqxuay4N1eBTCuMcjNPLh25LRfOYr
	 aju/1MWsgc3R/0H9IeTwy3o5Qm2t6YTiSpHMJ0ZDZjEiyBEjwyDkwoFay9XbWLiOR+lAS
	 mLHEeq/t2HDG0yRMxweUegJjGYCfjht023ki/BpTHS/yqbUYngxzGN53L7Ah3o1iREqTC
	 mySCA/0/W6GT4HuOQ6sfTgCN319wt8B51iCaXuRYtOQKavZw93xjnsRip+2vfb3Im+Iwn
	 7Km2op2UGiXuqhWNWB0N7/Q7gzAmxCXqNVX2C/Fii6/vBk1yjri6hIhRG5VIpHDBWuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
	b=X7BLCVZb+RHmfsbMozD4xUqSM7IhV/kQaiSBcn2efkHGk3EHyaQckW6QuM29mzVjCZ0F
	 NRvhwPBhGN/ZfmPgn/Btu2PoJusZfRLDpN00hPefxGzqUjOL4Dvrak7dyAfHfF32eiM68
	 dtMLkVOPkStxQWjE+918Zpjk4Tulb6GNhELQGgICKJk3OMMWYYNUkgDiweN3zopt4L5vU
	 5/5yH5UNBFMWwvk7XPHMhq85B6VUQVBYy0c8DizJ3V4871+lDeLpFnfdCu534fAcswqf2
	 WhHoBtUjZp6l9r93EAmT72uNr4cdtVm0zjx6OoVcdaegGDq9cH9pg7Db/H8LtsmPftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6E4606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6E4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso2036168eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556524; x=1798161324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=qSIbifTt0k+5VsUmNqVwybwuHDsUHMTXfMP+aV2QrEfC/jRaBc5xBTvKKHs3juTnkb
         d5tdZjmN52P5ENQD/VTWFdMj2qbUSPjVIX3zNkjT5WpE95wbG5nAYKg3rQU/8YUhvjvC
         pT+dSSY4NjtxVZDn+Ayp3ra0YluYR65gRE5+3BxshHSmMLb8M3aLMC+vM5VugBnz2HTo
         DA0/iyQWJW5F7csxsqeW6++K/wL4RiJzzN5PT0A7ingpABVMyURNLd3XOgZ4D65KdCft
         hqUyhFmqSCwJ0JYyLd3HPV1HqcX6FmWVIDC8hJy2xMBSPKYFfuFOcsP4/HWsH8QYrvtg
         LPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556524; x=1798161324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=cJe3Qv2cxar/cdw7QHm8Cns2uxX5S6JtscTZ9PZZmIaRZ0ikdhr9YVpTsnvlSQLLi4
         N87jbfiV1vmK42WAReoQcoYOp4ywUphznGVGgzJQig5G7VVnjK73TyigYPhAGXQskOAk
         WS+s4Ao7CPKcn6Rvx69RRro55RYoyP+Ari1LHpMuQKa7XuiMibhven8Fq0b3hKK46+7G
         CptVHecVYayFd1uaLE/uiNi1y7GhS9XkVAdQbzMUfgmmsury0xVqWTjpIgxv3ze5a1i/
         XQ2G6Z+8qt2RGb9HX5rK4PiZfb1p+P7CHMlGdKP3Xu7ravaS3yJYpcIZtqWwB/VM3M0i
         ovIQ==
X-Forwarded-Encrypted: i=1; AL+hErFOaMAmBZExW0R4nxhAkuNzs7rWh85wnjogiS4XYX4pc7UJC3GcC9hNPiK32ObvpNn+gyrznaquxV0LTSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJehoFZgOeJzZIglThTxtLVlH3+cV2NQsTi0z4A144WbPCEGUW
	48vJIhXGJol19WN2DT1lbSthczqQeCrdXv7090vESH/7dtW5EAigtRfz
X-Gm-Gg: AZFdTZdjpR5UzWI7ECoL+aNMgVqWU2MLLY2uLzuvs7eqtqzcgGreA6U/1Pl5UuGd4Jr
	UBEFhhq5w+QMOFbyJ9eC1zr8q1kCD9n3YpuWxpm8MuMKBV2kSAjV4UExVXtGLF5E/k9/EywuVxH
	vLNUnChuJsPwAEYQxpz4AqRMvGiMzKIRjfq9tHDFbhI1bPHdv8r3rBLmf4UEpVNP65s/t04AyyP
	s/YABOyvD1bJzdLjupWj2IsIvTF3qQleVfa2dt28+JwU1nd+4IZrAZU+vhFK5QdyEVWa3LN+Ti4
	HxS2sBl9egpdqWfvcKHg+W+8CL+S6A/6YaVAuFB9tIDrX4qe5zJXQHqQa4N0sdDzxYXdtzvsXRI
	IT12pCbs1QS4MvNFSKiX7ekh1cuEuC31vDRhi63Tv5e5VO8kGgs+3pMIDPr9W2bSqXwHmv+GPHm
	o18DtHV60AqrvtgExbY1WD5Koa6Q/xLpl0FWbjFgu1LTIq5tauNlfbudxyFpph475FXuqEHrSey
	fTS6UdZNIibRDp1R7oFTT763K2FWYT5whqN9O1CT0D6CMVXxbWM1SZhtcaJ+M0sGguzy5OguAf5
	Snz3iu8S/vkb41hFicauwJqWvTAhdHjnYyJwTV2CD/8vJ5zBUgWEtHicFquOVUW9qKApXvQSRLO
	S4OCGj2y4CYfQOP7nCbKhfXDyyECbFnJYbU5IZM2VHG4GyRgMXxerSnnVQCG1wg==
X-Received: by 2002:a05:7300:f60b:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a725a0f93mr4505139eec.6.1797556523847;
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 0/2] ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:13 +0900
Message-ID: <20261218011515.3088155-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail while the buffer is mapped, and PulseAudio broke in
v7.4-rc1. Commit f14f5be3c9e1 fixed it in -rc2. No test covers this
path, because pcmtest doesn't offer mmap access.

Patch 1 enables mmap access in pcmtest. Patch 2 adds a selftest that
sets up an mmap stream and then queries the parameters.

Tested in QEMU on x86_64 with alsa-lib 1.2.14. All 11 pcmtest tests
pass. With f14f5be3c9e1 reverted, only the new test fails, with
-EBADFD. Without patch 1, the new test skips.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (2):
  ALSA: pcmtest: Support mmap access
  selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer

 Documentation/sound/cards/pcmtest.rst         |  2 +-
 sound/drivers/pcmtest.c                       |  3 ++-
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 3 files changed, 28 insertions(+), 2 deletions(-)

-- 
2.43.0

