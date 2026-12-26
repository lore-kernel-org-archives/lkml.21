Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307666;
	b=Ldr2L6sUEvFp2lc8hjXudsC4raExPRKuAQmnr4GxC8+QJdXq3xS6n78G//1J/PlMtEok
	 PRtZW7MzfaaR9y6IWdhUIIfMDVlvqSTnk5s+Y2bYT4Vw0vKeJUY/zXlwyTvPjg1aRCVfm
	 HI6VgmIEX40yoJOG1+3VeXu3GYKOardAxDwYzwdHaV2wTO9iFutNc+Wwtm3NVUyA/qv+F
	 WQcQihwyzLpuAMc3FzQv1p5frINM1KinpZnTwZeKg7LlZAMDznLIOCkBOWajTT0i8IJek
	 EmMiH4fw4JEXjhL2m5oNco8/7vdH485QGc8vsIfviNKZA3XZdIKxXdoI4ygcZ5Sb4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
	b=lVhA3Izj2xTjveCA/HVI53nxyRr6ocIQiCq2e7O8eE4S74eeJrsOoozMLsDKgkwoFRkv
	 0EUT8zD8Fh+Sw7E31wO9745WK4OMWLMNPMtwyTp2wMHsXcR7Jj7gIT27ZyResQaQva/+R
	 kZ8QDpyegjQnFifw/B9zTUvbseFA2koZlEqe/C4MJsCvy0Jsjd36zUNFb3TsSsHvK0z0d
	 3SHmjURDrM4rJx9OOZWjvuYtrjNGzTtIy4lKfv+jxB4aXdSc9b9S98xmuixY6ko8oxI9I
	 cCnbsGt5EOKiRvvj36sjF6Mwuk5WCXSFs+FnyEMouFa+xrtZ/Fq2Yzm34+WnkoXK0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLTxKgqd;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D66B606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D66B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLTxKgqd
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7995048eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307665; x=1798912465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=dLTxKgqdJLUvJXLGmgT1qKkd2o6D07DWaLOZ1/SRoARpuZFfyapFsJotkKXtMIdzwB
         ZYdTmYfTmOZMAwB+DbC7mgIOBJy5zVXvwbeFU4IYI0hfzDcR8O2Nv+tnIJH87Io9Y+Kr
         TV7DVU4vCmeD4uHLi0I2HWTM5TxQ0ju6gDCV2rR2shRGwzYSJh/w8BFlvfW5TCBjos8+
         KmFTN1VH/WMM6u36z39mX0qRpP59QWvsRjjmEef9M2s1FGwDo/pqabe8QmnnhyXWoFHm
         qqQ9YEEo/17tGKLqywiOdlLizrnPv8wCEjZIO1PcNI5rfH8PA8OiBoIhxmZJMLfkQIqH
         4f1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307665; x=1798912465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pdupuoKo0t5ox6b8eQaMOLtW7OSLbHrVVimXMKZFGs=;
        b=tComuVyAkt89ivR7ru0xePTnhULjEJKupzvCYrO1+OqdWLIo60YO/fp8hAL43laaLB
         gMno1pGnQ2FrRloQzrl3efG01EQrCT7zAJjmBU9wYWA4/6zENFvX+Nouu0wcEMKuHDhT
         NxSWWN4SFQfYwHo4Lu9fcXB9sujd15icfVxF7NqBXwrkBJoWu3h9isu7kSKgXYiM3HRV
         X82uPRDQ+ihv2BZo1vBRf5D5bOtnHqZXn+YVzBGGvLrL75pGcOno3y2y7C6HVZDp9ogT
         cBMiFXRzb3w73k7CaRnqvofshSI+iuvHaKK/r7ikpto8WgwbKhSgtbDZjEQcawqSm+fv
         XLyA==
X-Forwarded-Encrypted: i=1; AL+hErEKUFNRlaxeWU8oj7EwPjcrZZILku5ylKkiqJaQxy7xUSsLdbUGlwXFrDkAUo0oiQnIByxKecGNlwlGWJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFyLReQX5aP76qZLCBp0yXACpFl4rcO4Kn6FuwRNY7d91zkNEU
	uHgwORhVCXoCX97RC9/djU0u7UvXARNODPpxN1hLCUFeJq+c4aFoNCUY
X-Gm-Gg: AZFdTZcKHzduRNCJd/ZSYb8UZVLgevuHV0aePWm63fimo+MSEoQrlw9lHqkIrXRnhKk
	duxdNv5PesgLnYOYEulFrN3fNvZjYxHN8HvCQpEnU+BPqWVNe6IkDoWv+eY4QlfViC0+3s4+p8u
	zIMKh/WrUtXcTbRK2p/c/0VLOmnyOyAALtyXoNPR1Nicly3cmnGX7H2OmI94Ka+YSPmimwtlw8m
	/B8y/iRzFDJBZdBV9hjXwP+FuiMhfLAjPSpSm8h85K0SGrQiRiKLe2p0Phtk/1jvSomXxNoyPln
	lubl6cZYeroEr7mghpyF0bAOEcqHbmfKAHLqXTCiFn9k/F/7VDOjnAEcpARe3yw9aBuW6JU3sxk
	Nqyv7Le8RrLL7TD+7GNW9FQ0rta6oTAdVzUZ4cgrz0WdK0m6PaV1Xd/fUPHDPMebpzTyQAnC8Tx
	//nv23X0FcSmvdO0B66THD05zM6/0jEwaW/OQLM6rxrEQzOHojWhZH2N/OYumvHrPMKWpY23F7i
	EkvxRz1jMV2xfdW2luZoSv2a4c/p/GMvzvGYtePotbq2T19P2S5HpRyJQYWIjZNDeX8uA9utCb6
	ZRO+ss3iBfXkwkqCwhAFqrP95JcfChxE3j2VpSIqiSEEaiVn+7rg313Hhsr/frpnNlKN3wiYp12
	pxsH5K8NhNqXQnISDTip3KJHd/ZF7aRg2ommLIQcc18MrCk+8
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr23379307eec.2.1798307665114;
        Sat, 26 Dec 2026 09:54:25 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:24 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT 0/2] arm64: KVM support for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:57 +0530
Message-ID: <cover.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

KVM support for M3, base M4, A18 Pro and M5 Pro got merged in 7.4 [1].
That series had only the machines which were available for testing, so M4
Pro, M4 Max and base M5 are still missing, and now their device trees got
merged for 7.5. This series adds them in the same way.

Both patches are touching only the arm64 architecture code. The series is
based on v7.4 and it also applies on current master of Linus.

M5 Max is left out for now as its device tree is not there yet.

[1] https://lore.kernel.org/r/20261021-apple-m3-m4-kvm-v2-0-04905152cc2a@gmail.com

Aryan Sinha (2):
  arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
  arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5

 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 arch/arm64/kernel/cpu_errata.c   |  6 ++++++
 arch/arm64/kernel/cpufeature.c   |  6 ++++++
 3 files changed, 28 insertions(+)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.46.0

