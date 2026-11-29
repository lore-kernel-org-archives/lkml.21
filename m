Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964492;
	b=OmBpLbmRyMxqwOY4jfqzagiipItzCQ8Tg0uqObe42z86d38O1H15wXay0t5zt6ymwar8
	 8tB+mvDccgmz2bl+5zOub7eyuvXTWMPzPSX63mcW+qapQvtFd2CptyjzAJXH+lvjeoNK0
	 pdTUTdrgKGG7cpcceoCyi+IUvl/qzOTL0vZndh1x8y3WfDxvRfmt+wsutzoMIoyARyBOt
	 sml9/pOhIhXEtqNhPsaPioG2+IzkrniNv5/AK/cwQL3BBSWxZBqrr6/5hjQYPEcC1JePQ
	 0RjuLh83jCfnboDhCl7kRzpr6F+LBJE7EOiWq67nSxGE4bx5k9X4zb4+unmkgsFSq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVt/ltbCykrQt7u4Sgu+58RwrpvGY3+nqT26Luzj6rk=;
	b=jVptcVzolCI0s0o5LBRATKEShp9b1Za+C5c0gFhszdRAs8oaa4K/3mWIacmNsZ5WtgfG
	 9gD7lz3QZPL7cuwGk761lqG+Ablc8pnQVDFOBIy9lDVMA1ssI4f64xOzedlAxnxHoG0Cv
	 baZ3o6bK89IeaqfiCXz7LjTZFib2DV/OsvEG4f6MLWeSwdw46gOB32Z8lCpGtgHW8FOh1
	 4sOQuPZAx7k11l2ncUXb8tbIgmvI2/Fq1nwuobxQk352L2WIeh18nYgTyzDZn4VFtRI0G
	 Wm2hzOlWMnl2mV1slkaLnsK3TsudBCya+KA+k2BFjZ1+NOKxrtR+v82/666IJc6jxZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=va0CaorM;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B27606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B27606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=va0CaorM
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso5486748b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795964491; x=1796569291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVt/ltbCykrQt7u4Sgu+58RwrpvGY3+nqT26Luzj6rk=;
        b=va0CaorM6dvaFH/hR1R8a3uSz6fmiFWgpGxZ6e8Ckryp/EUM1ltMfWqBfDADWqUGYb
         s+Y8Nxm75MNF6hL8Ls8SxIY0kveCrbBmTsC0ucAwtNC/Kdpbsk4fCp7WGmAto7LhI759
         vBwnGcmcJOvMp+oGREq+f28020nTkk9Pyq22TNo2ZMDwhnPrT9b0/v35aiwpsRqqlaKM
         g6Vf7rSSreeIoECnPYRlZXq2ufB2td7kIHC6kUxYHouTp/d+ynldfiVOkEAU6Dc8f+PA
         7oTwlUoZ8Xaq+4A9Ookjh7YY9bMgBIgKCzjJQQ1oaxFjG0Y1zQLV2atn5fNLG9LQRAOY
         kH5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964491; x=1796569291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fVt/ltbCykrQt7u4Sgu+58RwrpvGY3+nqT26Luzj6rk=;
        b=JiR6HakdxM/T772JgryyENYcRO9oNDZRKjxUubFFKydRGp2Dt3+mk/SH+xYZ9cSg5b
         Eh2jVa99agfyz3UIFZ2stjKAcxkvvICB8RHxACtFpr+czW4kcLOwsQZX4vEBiOliup8y
         txpLUwPvXvm02TchonSoJHxqjhRY4v2kdDX2kExx5gP9/gyZrs+yf+PZvqcqW/TThg7N
         udkpMnnRHqp7AG+gqgdEXxEM4SEGoIP3CqyDu5g9sI73395f85a+V9ljhnusDW/DYsrn
         S4Qn2sv+OS1wi0lHqjHvObtoPF6XuhLPjmebFDeUeTwwtDjKSYzO6MgmMU5PVHawcwpN
         d3Hg==
X-Forwarded-Encrypted: i=1; AL+hErG8nQGKtIUoZEzWN2QUdIL1qPDySoRleQtlFuN4c25wh2Q9xoGTetABPE8ZVwCaFkCq8mAMN50+O4aWJRo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uUaTQ366A46EpaOwd++wbS9d61NhIakWuJuJmDx1+weo8g5SV
	uxd//1EU1mZlR+4hp6s0P5AVCUhBm4/yCU1SriVnGj/yDIvhKPbtkYY8xRbVM34p
X-Gm-Gg: AZFdTZcJOt3J3CTp4Yn6lHrHr3x23AbHVKgP1ev8BuVoKsgN7xAoYt+6LC5zYoCZTZl
	uKHWH/+eOT9/qx3DEf1lTfWJnZ+TsjKyyQI2X/YqhQSZ/EVqFncl+0Euanqnvl6WHN7yYPa7k7n
	pQe0Kl8ej0BVGIVa7+RDun+XqflFJwrx9mgAc1kWpO/6sewvwBqxPn7mma3paLZ5FPTzsycrtLn
	S5qjYiyyZfxxR2CxQXTLqysmfdIGe1qJCgm2hxQD1ZLQ+tPNF8rITqVuhMPAADBKsswS2I2H4FT
	WzFSVzPguDTErSxk6SN+jYBjWMp4t5VWkBC455R+W9hK7iM5ZeYRv9T5HCMcSt8N76ML6AiZSV5
	zvKOkhJZ4Us3uTAFZg+AA6LItWxmDiBgO3f5PcWr247J6ZzXmriK02EoYNn7ZVhCYK3G3bH0pP6
	RApgdTDTWvg3ib5yDHk716T1SBtxg3cRy2Ow44QxsRuod8DvH0Rn/enD06Jmwe3vKJPRbCzjJ/d
	XG5HebimsTw815sg2Pj+NCpmlR7xxtPT+yLGBKZQbVdC9xKAv3rNJ8ibb54Yi9etzMjbPcO56MY
	jCiNP+N6yrqShIh85nmTJTUq0E1YoLcRQqAGCPMbhYtX4pqa0jhJXA5A7giUOeNFTPIeUXT/LSw
	aqO2jb2Tfc0Q34l2VlJD/p3F8
X-Received: by 2002:a05:6a21:3986:b0:40a:4e99:5aae with SMTP id adf61e73a8af0-40a4e995d4fmr9321281637.27.1795964490966;
        Sun, 29 Nov 2026 07:01:30 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c29sm15981938a12.1.2026.11.29.07.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:01:28 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2] cgroup: Preserve sign for fractional input
Date: Sun, 29 Nov 2026 23:01:17 +0800
Message-ID: <20261129150117.67061-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126065958.89207-1-zhiqizhangg@gmail.com>
References: <20261126065958.89207-1-zhiqizhangg@gmail.com>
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

cgroup_parse_float() parses the whole part with sscanf() and accumulates
and rounds the fractional digits separately. The sign is only carried by
the whole part, so "-0.5" is composed as 0.5 and "-1.5" as -0.5. If the
fraction rounds up to a whole unit, "-1.999" at two decimal places is
composed as zero.

Callers such as cpu.uclamp.* and io.cost.qos reject negative parsed
values. Losing the sign lets negative fractional input bypass those
checks and be accepted as a nonnegative value.

Use the leading sign of the input, after skipping whitespace, to negate
the rounded fractional part before adding it to the scaled whole part.
This also handles negative input whose whole part is zero, while keeping
the bounded fractional parsing and rounding unchanged.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero and long negative
fractions.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
Changes since v1:
- Rebase onto cgroup/for-7.4-fixes at 05afa0c55015, which includes
  4ac4766e93f3 ("cgroup: Fix divide error on long fractions in
  cgroup_parse_float()"), as requested by Tejun.
- Negate the rounded fractional part before composing the result, keeping
  the new bounded digit-by-digit parsing unchanged.
- Extend the existing cpu.uclamp.min parsing selftest with six cases for
  negative fractions, rounding and long fractional input.

Validation:
- arm64 defconfig and W=1 kernel/cgroup/cgroup.o with GCC 16.2.0.
- Built tools/testing/selftests/cgroup/test_cpu.
- Ran 195,068 userspace cases against extracted kernel parser code,
  including the kernel sscanf implementation, with ASan and UBSan.
  All matched an independent integer oracle; 80,320 cases reproduced
  incorrect negative results on the unpatched base.
- scripts/checkpatch.pl --strict: clean.

I have not booted the patched kernel to run the cgroup interface selftest.

AI assistance: I used Codex to adapt the fix to the new parser, prepare
regression tests, and draft this revision's description.

 kernel/cgroup/cgroup.c                    | 4 ++++
 tools/testing/selftests/cgroup/test_cpu.c | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df192417..f0f329eca5 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -7565,6 +7565,10 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 			frac++;
 	}
 
+	/* The whole part does not retain the sign of "-0". */
+	if (*skip_spaces(input) == '-')
+		frac = -frac;
+
 	*v = whole * power_of_ten(dec_shift) + frac;
 	return 0;
 }
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 369d4930c1..f1f91ab588 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,12 @@ static int test_cpucg_uclamp_parse(const char *root)
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },

base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.54.0 (Apple Git-157)

