Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794177;
	b=WCx3AHPAixOvxUp2bmJFBIcL28uLfZkZzd7EQarkV1gQWs45g2O1F0UYYNlUnv3ZpJV6
	 SHeesAWrGvkpBzRakWQ4STjuiZHKiMEcs45VJdJydNEdCOGxUl8MWQ47tncnIRD3iqYlT
	 f43ubddG4Csr9O7wrT24NcvQ0uJ4XoXhVDnZI75sEMcBTvXU33FKgec5b56+e4zue9937
	 TxBEsfJO5PIJglV+LbvSxMdJfCOJVKLEewWMVsDQv+zRWO7uYJRnx9QR5ZdZGCsBvgwY4
	 MR93aEuQXiB2dfnAuH1oUKxNvSQKkDtOhT7Nj6olbPVctANqH1TvxBq/SMKeWJq/1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MH8euOky92ddq5m4nvOzXDdzvfXXzzrHRcwNA9DkipA=;
	b=ODLBOiCZMydD8pAurGnurgQ7Cn9cqTtxPWBIPej9T4l7EsAvvjfw+ZdgUYeYS/mt5ttH
	 c4LjJtX+fofKKHxK67qo/WV8BPJ4Ada+3ypiPe4/FqPt4uktSQnPFAAyRJczncaAAdTjh
	 YUt+TPenOQuQ7IpKkPB4E4+Tz0VM7mQrnXcbyYQxDcDRNFujTLKtr4JFW5OQeZEnw4YpI
	 t9q0En+tgLZHBOJWrsdIKL/ngOKY4+I4bLNNAGSx7os+vRGdxDeqHZyN2rQM9rAHHW/pB
	 8sDSTdSbyaSUw9Q9ZbkKHZEyHtYqdvXvZno5CKteHqz8iwHBm3olb+ltwdTGtQ4nTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0USLeuUV;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAAA606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAAA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0USLeuUV
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b45386310so276589eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794173; x=1797398973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MH8euOky92ddq5m4nvOzXDdzvfXXzzrHRcwNA9DkipA=;
        b=0USLeuUV8WTdfOWR1LSfAfDNxQS/tIV/BAsU3UBTs6d+a9D0wtUwRId2rLd5qrMPiF
         0TKVUo8MytmnT/QJX7Tf10ilWBFEyasU0O44OVGJGlHrOWTC3Xwwkg9U6GVTuL+MV90w
         9qFBDDsqGc2KFlE9tt1snvTrG07kIJNOHSZvH4lec7tYt5neA5/NtMY3Yl/u0fAib6f1
         2qGeVGXzbs1RBl/YfoIbZ+PzChjheUFKkmCKwu+4Kvr9yLu02dTDZU4xgC9ClU0ek+8M
         ulyarO22cXUXtuRaXAvlzyYn0OWOiDrHfBpAfQCSOOF7x9Mova7tPwi8XKlvMhauaxl1
         hl6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794173; x=1797398973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MH8euOky92ddq5m4nvOzXDdzvfXXzzrHRcwNA9DkipA=;
        b=oQ0dGvK+0qdK/qRaPEE8XcISx38DLLs7PXiGI9E2PHCUJ5s4TuQ6jp1kQ/vkrDwbv4
         /0SMNKpbydJK8fzDeqfRQaoXOXcAOAgxsz/YeJtfwQbaokOHac4PIL3vAi4PFv4l7GVF
         jUabjSpsr6J3NVt39hJnAfvd9RVKu4yi0IZQcDuzfFIaALPs7kRK0Jh5i5ygwriLWOf9
         nyUMv5MIMpGTq11DdEDoHInuhfnUFyXcdJ98Ra6smjogXO0zW2Onoor9g+b5lGz1p8Qr
         zua94J0vmI3Hg9Sj5XGhFPXd05deMNlu3mAIf0aGZzcu4MAQpTj0g5L9/ozOYj4rjDJ/
         KaLw==
X-Forwarded-Encrypted: i=1; AL+hErE0UyilTm+FU+Sy4d8s/1OaemRHj4AN5SUT+cVv/KfaNEjCz98taOjg8s4KYj/F4e1a2uSP7kOVghk87yI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2Mu6BBRdHaEhk02rP1j57FUxHm3riWGmBEp7ab8xLvga4LlHF
	dJiKxz7pC9LhAt9vyuk4wTEHQckHMe78RuTudiZDj+YpllfSJoi4XIdy
X-Gm-Gg: AZFdTZcWiKG3O3qbUtYVvtpcjgZzQUQ0ap6ZLklm76679M8S7ah6hsZ3tGEPGEGc8YU
	gl+fTPUeVq3bpzD6bOdaFQ3nKzpNhGhJXpyy9yHAnc4jHYB9sYowwi1WscBWcczyPfDnfXcT0yC
	zVERcApk7vgZ4K7JyzpGkB0bRKYVElPOmoE123gIac9s1rR99LjNz8HI91QkiNHTu+EHktvdRya
	UsDMA3dPm/ApSk3LzbxY1237D4CpnKA5qLKcIJ2g1XLTT+BAhtTIsPY96+GV+gVM5U6THZ9sjPb
	ZWouLbzug04j7eYazcYdneDoV8DYZqDu9iGfeF4GHwynsfSOc6HNd+mh6jtXva3ATJp1vALr03q
	cMdVuhziO3zTxSOw67Hk+xjWSc/KxaBSLaipQA7H7IQ4m2lMIb4wdBTpbDVISUaZTPj0XNKzFOz
	Z1wqG4B9eZLaj3c0yeRHUr0EoB0A1M+nVouCtnwieGBjvgmkVLSSmHNjp3UosEVdQUDd96aRDDq
	bJwdEd0o2J0NwJLbKgvWUXYD5Qn5CWe160KKrBWcRVFp2z3jtzI8Fkwpkz9g+4eFTbJEcvfeJxe
	6dNNQ8hI03TzIPuXSocw+4NcgGVLXecRg8fVcnAG59zs3ZjB60JRVGoFtrOane9yvFzj7CUW2f0
	3PVnfW/EzGh3smOicMNSAJ9dzldJTbA==
X-Received: by 2002:a05:6820:8595:20b0:71a:fb0f:810b with SMTP id 006d021491bc7-71c29b897f4mr831711eaf.29.1796794172962;
        Tue, 08 Dec 2026 21:29:32 -0800 (PST)
Received: from localhost ([2605:a601:aadf:5700:264b:feff:fe59:d7f7])
        by smtp.gmail.com with UTF8SMTPSA id 006d021491bc7-71c2ac90275sm1400321eaf.8.2026.12.08.21.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:29:32 -0800 (PST)
From: Sam Protsenko <joe.skb7@gmail.com>
X-Google-Original-From: Sam Protsenko <semen.protsenko@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexey Klimov <alexey.klimov@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Thomas Turner <tturner@lineageos.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS, mailmap: Update Sam Protsenko's email
Date: Tue,  8 Dec 2026 23:28:58 -0600
Message-ID: <20261209052858.5976-1-semen.protsenko@linaro.org>
X-Mailer: git-send-email 2.47.3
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

From: Sam Protsenko <joe.skb7@gmail.com>

Change my email in MAINTAINERS and update it correspondingly in mailmap
to stay reachable.

Signed-off-by: Sam Protsenko <joe.skb7@gmail.com>
---
 .mailmap    | 4 ++--
 MAINTAINERS | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..f1bbf2e7734d 100644
--- a/.mailmap
+++ b/.mailmap
@@ -856,8 +856,8 @@ Sachin P Sant <ssant@in.ibm.com>
 Sai Prakash Ranjan <quic_saipraka@quicinc.com> <saiprakash.ranjan@codeaurora.org>
 Sai Teja Aluvala <aluvala.sai.teja@intel.com> <quic_saluvala@quicinc.com>
 Sakari Ailus <sakari.ailus@linux.intel.com> <sakari.ailus@iki.fi>
-Sam Protsenko <semen.protsenko@linaro.org>
-Sam Protsenko <semen.protsenko@linaro.org> <semen.protsenko@globallogic.com>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@linaro.org>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@globallogic.com>
 Sam Ravnborg <sam@mars.ravnborg.org>
 Samuel Kayode <samkay014@gmail.com> <samuel.kayode@savoirfairelinux.com>
 Sankeerth Billakanti <quic_sbillaka@quicinc.com> <sbillaka@codeaurora.org>
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..2ad43a441fa8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24951,7 +24951,7 @@ F:	drivers/clk/samsung/clk-exynos2200.c
 F:	include/dt-bindings/clock/samsung,exynos2200-cmu.h
 
 SAMSUNG EXYNOS850 SoC SUPPORT
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.47.3

