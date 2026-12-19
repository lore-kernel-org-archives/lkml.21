Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708195;
	b=xI9rfnWTtoUmrtxvngRdV1MrXP1z0R9NxeInur6HsAVZDSDUZodN2wc6Gie2cvvgu3TI
	 6Tp440btMqBVGaZWQYJGEfqnhqAuPK0Y51ArQ8Rip9XiBZNDB6tdN7kh9CLYLGXppSgmf
	 yZfDiCmtbkXHyC6CB7oZkssMKMN/KK8jEQQECc+fWxbQtAY/4DYEMofQ0hVcGObJxA9vQ
	 zSqa0QCM2d6zw50XEVfEGoWA6L31Xw/+Xo0mbFWIplSTXGvAwRCFwEYfCChwJTasbQMBC
	 0cEZjcvDGwIEmqZ8ktpTNEFLcgnTJRpx+Pbm0d4e8KkZo+Tv0GusQTGOWvNBbs50iwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KFRc1Ebip7fAYtFg1xJxGitlBujB7GPKjYKLkjpdAxI=;
	b=UzlXZ4Jxcb2MYAHm6bygt2mlAJDP+P1hxKoClD27BVjbMIlpOJumZ4V7dMLN8oFiRQph
	 PpJXoK+aYtL/pFRc+4ZSrY90zQXHN/aEr7czHo5TvQm2FtVB4b8OZ0kzthcT3AEFy1tBt
	 k5bb/tqHGnZh4hF0sdIQBLVw+e5JtPZPLz8r0BLYWuxW+RBVIo2syiKkGznypWzbcR+f/
	 IT5UElo37yWwYDT1N62Lg7HFc1KRIVWubfWtY3dy8Aiz6PuOBhv8RQx/4Ver+3Fru4fny
	 +HZyxwTpVbBGCMiKAfzlo0YIXrAng8su+5BuNNKtOarZk/6gMp1Rctq9CuGLfCrEerA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iphYj9Op;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C995A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C995A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iphYj9Op
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3cb325425so1322708a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708194; x=1798312994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFRc1Ebip7fAYtFg1xJxGitlBujB7GPKjYKLkjpdAxI=;
        b=iphYj9OpDHI7IZVviMhNPQAJExu4MThRRUmq1mvpwvr+9XlXWSFpLaR1GSs30UJ5md
         s9KifwaZLIvO/0m+etuHCG63ik20UaiwGgWoURVIyY3HYseANujBKUzoTj/e3DH7FaDq
         TJFxGI1H9UNIyqVzQw2rLWxF4oLUeyxuFXwGm0br7OTIbhkAsp25ARELnvcW2LeDQ+BU
         +cSksUgZfUz+yYOL4eZx7Ddyje/CYkwE3KshcDf/5ojyBw1ikyk9bHpreW/S/dy9CpMf
         SfHfpLFU63ZrvMJU/W79ScQhBBSaKP8XEs0blCNxWY2FNOafVyMF1Q94r1/q49BlQri2
         URog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708194; x=1798312994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFRc1Ebip7fAYtFg1xJxGitlBujB7GPKjYKLkjpdAxI=;
        b=EXm/QS5vLl8iTXM9RXujTKbcMhdMcit0iR7CBzKad0MJ6hnb64YRLH0jp1HTv26vzh
         eS4Y4fLaQSXRH+PyRD6Rz5tyHEK45qV+ouEyUuV304GWkvCJuqdTDJ5/S0gzdRkqNuz5
         oq9AWSiBQM2Wy4MokEkoMLkTSuT+gmVG4++AS+yeQJD/rxgU5RkUrS4Zk4jdAqsE9Gkq
         HOidIlNgL5gzVuruiK0pg4kRD57+CROcPm54JLGTIgNtjL1aybzLG8igtvAWHm1Y8+Iu
         y7PB4dn3Umf/623/jCf+MZELMR/HVg4Bj8C8HcCHdLIs+xbrdwQYG12HvoerR9HELlQ2
         VbyA==
X-Forwarded-Encrypted: i=1; AL+hErGLPHf2ldXHgSgdm6nfbLek/wfpeGGh1rZwDa6jXfMS4NRgWM4MDxJ8YLbuhaXUaCdbciguuPP19v8ickk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHATDEXwDs8uhVqQft5lEwy9H8heXrHj1tKvYwt54lXKtug0H/I
	QzmnH/au8ihbdSbksHYkzyUPipgKfcyt3D1JQQb3843p5Ctmhj4GsGc/qpR+oA==
X-Gm-Gg: AZFdTZentBf1i7SVc38hMAs91OKteC+L7wXs4Sx1FKxGxpttXMmrpilhcoCjejJu5Vo
	QRE49f3/bWX3bhW9Uhi2l9D2bLvaI8qVDl80FWnaYmBlDX0W5tyaLV/I+QXsW7tATjXZz5r8z59
	mZMzySyn5tK40VKzmocrf0WgcjNOBAK3IRL4KdAbz+jBYGQ0QuNjmSeFVtB23GHnCkmBlVzI3Wb
	nbrmFjOL4Dh26fkDrLkRHjBAFtDPqlHUAjW8o+fbiJp5sm58EXtHgTsI9+hx2siC5R5/s2hMM3y
	gW3ksIacK/GBhXVzEDbHLSOCU9tAHjAte7NJTtUD4IwHRrk0ytvFLWA5DDHBPrwjDqMYkfkcAK6
	GR5Re+JyJkDH7PWeVzcMHh1BonE3VAB6ISGBBgJZmMVPmdnqZVk8B1hF9abdDbKDWeaKqCX63Ks
	S4LdkW1V9068mkWkeNgOWOSHPQuJ2FbQ/QBXh0YhW/843BhHm31R0F7DIQ3Cv+L5fHzWJGOcWe7
	rlldNdAXcUyI3db4OcPhmHdZtJYgQ4PLP4eqqUZ8ozMcjadTVShvtx/28c9B36LEmsGMp7+sCOL
	/1i7DLvs4gHNRi0+Dbw4npkpkqI747mrkJY//YEQaeAwIeYTzmiF9pIvODJt9BAM2WB13hOdYm5
	kRtG/xotwiuq7MPgNJwXEdEgp37JvcVfCo7G49Bq5bi4FUzVr+Q==
X-Received: by 2002:a05:6a21:820d:b0:423:50c:73ff with SMTP id adf61e73a8af0-42cb777c8b7mr2587575637.42.1797708194209;
        Sat, 19 Dec 2026 11:23:14 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm1986332a12.5.2026.12.19.11.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:23:13 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Swapnil Sapkal <swapnil.sapkal@amd.com>
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	babu.moger@amd.com,
	fenghua.yu@intel.com,
	shuah@kernel.org,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	peternewman@google.com,
	eranian@google.com,
	tan.shaopeng@fujitsu.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	x86@kernel.org
Subject: Re: [PATCH v6 0/5] selftests/resctrl: Add MBM and MBA test support for AMD
Date: Sun, 20 Dec 2026 04:22:53 +0900
Message-Id: <20261219192253.930449-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201083426.26730-1-swapnil.sapkal@amd.com>
References: <20261201083426.26730-1-swapnil.sapkal@amd.com>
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

Hi Swapnil,

I ran this series on an AMD system without UMC PMUs to see what the
tests report there.

Machine: AMD Ryzen 5 PRO 4650U (Zen 2, family 17h), running a 6.8
distro kernel. /proc/cpuinfo has mba, cqm_mbm_total and cqm_mbm_local
but no perfmon_v2. The selftests were built from kselftest/next with
and without v6 applied.

Without the series:

  ok 1 # SKIP Hardware does not support MBM
  ok 2 # SKIP Hardware does not support MBA

With the series:

  # Starting MBM test ...
  # Mounting resctrl to "/sys/fs/resctrl"
  # Writing benchmark parameters to resctrl FS
  # Unable to find memory controller counters
  # Try loading amd_uncore module
  not ok 1 MBM: test
  # Starting MBA test ...
  # Mounting resctrl to "/sys/fs/resctrl"
  # Writing benchmark parameters to resctrl FS
  # Unable to find memory controller counters
  # Try loading amd_uncore module
  not ok 2 MBA: test
  # Totals: pass:0 fail:2 xfail:0 xpass:0 skip:0 error:0

Loading amd_uncore does not change this. After "modprobe amd_uncore"
amd_df and amd_l3 show up under /sys/bus/event_source/devices but no
amd_umc_* PMU does, and both tests still fail with the same output.
amd_uncore_umc_ctx_scan() returns early when pmu_version < 2, so I
think no UMC PMU can be registered on parts without PerfMonV2 and the
hint cannot help there.

In the v5 discussion Babu mentioned that the test is not expected to
run on older systems without UMC support. With v6 those systems go from
SKIP to FAIL. Would it make sense to report SKIP when the vendor is AMD
and no amd_umc_* PMU exists, for example from the feature_check
callbacks? I can test a respin on this machine.

I used an AI assistant (Claude) to help analyse the series and draft
this report. I ran the tests myself and checked the results.

Thanks,
Hyeonjun Hong
