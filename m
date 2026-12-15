Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349278;
	b=lLWlkY08qqkHeMvH20j6+c4uB0GQg7ICZEfY5sh4sUJdM9aWUiMC+BfqjV91ERLU95pY
	 eh2B6dVBUw2bSd4LKUn7yyrhAzzb9mIVxuQChvQnfgiz/wpy3hVaWJfknuNa98Kwy5o7f
	 9ng7cFv+KMN+6Ebg8QajaygSfm4QbYi4nuPwmD1XbOUgTsYGYUKhuaiahsaUphjX7hFEo
	 FzBNW+OwIY8q6/foNFDqY6q19oVzBeLDh28OpVJ3m8Mrt/aHSSzEGzqmhIz62Kf5TutRF
	 6GCrlMuQme7jCfel4ms1QEtIMNd2St9+NSuoEJYmD6TYWImZC8Lxa/6DtZy/mDgpZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
	b=tqVwF7Q4+NzJbAGEeVJGn3R1j0fF4uhr8bVMiXISD1Q+98hjzO4trpHGG7WuukLXJktW
	 KgDnB6Hb+fRgHGlzD65Pd6dLyvYixjAFfcyZpM7d22EvsEaJRZMJEnlfWvqxHIeExRF2B
	 UvpZr1AX/w9cC1+he6Ty4LOvWGYSb0qXMVedVjQvRwvjCVwaPnRCrXd/iA7qSkEWWEvwW
	 j1bgd8ObGn8ve1NHr+Qm2Q2H2S4PqMZkrQcppDWaG+ICfq8/NmcMbsOASxwqzDO6vmg5L
	 GSBhITYmGVp9/HB6VJDhza92MxlQ8RaK935tM1tfWE2GXBoRbWMrMKHJiT6W+hu1ToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6ZqSQWu;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EB5606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EB5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6ZqSQWu
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86588998470so585265a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349277; x=1797954077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
        b=P6ZqSQWu+UYYZFxac1ycEDQqkIPq2RQWgsHiqf/n61U0Cg04D2fHNWyAOdf8OHWj85
         NYFr703VyaJlwP1eGaooPPfOgtIZEBemtR2L3h5CFhKZFOsKWYEcFCqNf/1fE5mlSXJ1
         uvbMinR5tZu3VE3TpXTPkTh/57ebS0xJcT7e9D73hdYmAMZg7/QtLb5yp1CP4kP2YpB1
         RLHSj6J1KjsV31rhRzor4SMAKZnm/N/5C/L4MZU+tqYF0De1AEneTruaAYlMdIlWrhNj
         mlb7L3Fu49ZFz74LppnxXMqtKVJiJ74pAnA0oI6rQhwwH8G93aLKrqx2p7CA/FF+Z3NH
         pcrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349277; x=1797954077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
        b=YUxY0He+eBsL3b8/XE9oK/BZHIAMDfaZ6xRfMKr7ZSpNglwvHzELViilSowYD15Tid
         nIgqPxJvp2XUYmUrtjcS8GE/TULe/DtgZBgTpEun5jlLhmop/ctBtG0hfP2Ik0sT1M4I
         esWlmU6I0t34XTULnxkIuOoU98nbVQX+jmKXHFHOE1dDaVKq7WQf3I/qMwIs2VFCH5hS
         omWjQ8xMGHvzrhy48aXNMOt1+u0Mghq111o2spQrhdISBzZgGDQu5jZwjDxfvgIJVcLr
         eGF55F4BK1fJAwvDkQqieF2b3aS9pdMPJd+8vlMl7rpFExY+fTzND40E1eVN1gqr40m3
         NOpg==
X-Forwarded-Encrypted: i=1; AL+hErH932VA2WK6DjJw8dcNSKio4uY87TtCEJ4Eun0EP1tuocGSKGPuroFmANGzseY+QxihFvNZDIfdCNFkJbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5K+YhLOnBhFb+91o+DwoleNmA+qvFO0OVVCJ+FFrqtY3FJBgZ
	j/hcsNb+g3nUfXvsmNG+QnDUetUCypJ7Lq0poMnas0oSZ7w3WzcHniaj
X-Gm-Gg: AZFdTZd/AKSb0Y4R0HFlvfms0DsZbFkblOn64p6hZ1Vu1x2zA4nxOiuQjXBKU/yE+CG
	dc2VQ+WG5re5TvjjyYuZBzHEaDkGenuMoul/bUTqJQKzSEiXSY89qm58R+CXY1sTvqjDAB5SQyX
	dcbfrw35zMD/QglP4NXs0hplk68g/WRzIhXtm4bkbgO6vrTHjYXDUAVWU0YK20SGj7pJfv4OdA0
	duiDUf0YYjFBv6nytgCCf0p9j0sPqKMeIuIgxVnAKtPO7sMapFmVa50AgAqA8XryOoB43mVmNsE
	RxtF7U+3cv6FaHepeVLNoKwscfvaClVEjpNzAhzqsUfhNfPMuwL6MLu7Kjr8QMUrsVVE+re8rBo
	0uTRHTj+2mZm6eFBZx9qwM4k4iijhG9DrMxf0K0noZXn/XbUHo9a/41g5Hv97WMRbWp9TL4zbAw
	DTI9bMDIcnSVbDXJn3pe7CadJWcGQBfBTmzUHzVxMEhAwoqXXPAzcOzdNPTclh3KUWfStWEDFHO
	/KD2/KgJxat/eMyv4mDafAz5jq+HsBUoYeZbEJvgiOXeYJk6nEb2IJ5vOCKUdcxSfB/m4H3CLs7
	0onbfWDOlpvx/f2FcK6wHzl0AAUghsJht9CP5hgnkmk64QaCgCVRpchh80EtZMMCdsoei5RKepz
	ZbB0jXF2XAgCy1VQJj5I+smsxWlJQhPT4EzzJ9r70QtK1BP7+BR9ELFt4rCQXJc+ckGsgd3/hxh
	OGyQgoUihpKesa
X-Received: by 2002:a05:6830:2305:b0:863:f069:4b86 with SMTP id 46e09a7af769-8657990d49fmr2271039a34.16.1797349276857;
        Tue, 15 Dec 2026 07:41:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614673bsm2272961a34.6.2026.12.15.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:41:16 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Tero Kristo <kristo@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] clk: ti: dra7-atl: Disable runtime PM when probe fails
Date: Tue, 15 Dec 2026 15:41:01 +0000
Message-ID: <20261215154113.2974085-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

of_dra7_atl_clk_probe() enables runtime PM, but its error path only
drops the usage count, so runtime PM stays enabled after a failed probe.
When the probe is retried after -EPROBE_DEFER from
of_clk_get_from_provider(), pm_runtime_enable() then warns about an
unbalanced enable.

Disable runtime PM on the error path.

Fixes: 9ac33b0ce81f ("CLK: TI: Driver for DRA7 ATL (Audio Tracking Logic)")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on clk-fixes 65cf6d500df2 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). Two test "ti,dra7-atl" nodes were added to
the DT, with their registers in an unused MMIO area: one whose ATL clock
has no provider, so the probe is deferred and retried, and one that
lists only one of the four clocks (-EINVAL). Before the patch, each
retry printed

  dra7-atl a003a00.atl: Unbalanced pm_runtime_enable!

(three times in one boot), and both devices still read
power/runtime_enabled = "enabled" after the failed probes. With the
patch there is no warning and both read "disabled". A W=1 build of the
file shows no warnings.

 drivers/clk/ti/clk-dra7-atl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/ti/clk-dra7-atl.c b/drivers/clk/ti/clk-dra7-atl.c
index fb41f55d44e7..9762c128958f 100644
--- a/drivers/clk/ti/clk-dra7-atl.c
+++ b/drivers/clk/ti/clk-dra7-atl.c
@@ -283,6 +283,8 @@ static int of_dra7_atl_clk_probe(struct platform_device *pdev)
 
 pm_put:
 	pm_runtime_put_sync(cinfo->dev);
+	if (ret)
+		pm_runtime_disable(cinfo->dev);
 	return ret;
 }
 

base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
-- 
2.56.1

