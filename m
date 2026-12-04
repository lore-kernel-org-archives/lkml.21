Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358101;
	b=qYMcQK7VX4epBy0fM1BrvW+sxtAWz7wdlXRPByjM+9+eO61BjUOz9ofKXUNMXwwgOzBH
	 4PzCzXckjf3wmU5H/CNXnNK/jlnZgXdn69KsiKsMsYQ3LIWg1Y45Z7rmkBhUV6S+HrpxZ
	 sa6Mh5HWjBrkRaE/W3JdkKZa8SPHr5sPGp3T9jDJqokJ8KKHym1FECAvTPJgeyC4hpRhd
	 TceBaBEMg0BgKAw1jJyKXMYYAz6Upu+xiw1X1Va/ESlvlO8mI/gbOiSA+SR8z+PRhLiOe
	 5K8/8yxB7gmFqDf6jsr4fwLgDZ/6WBxLyCjk14C/ThKgIrchbM8Uyn5cNcftmd7KAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358101;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:X-Mailer:
	 References:To:Mime-Version:In-Reply-To:Cc:From:Subject:Date:
	 X-Original-From:X-Lms-Return-Path:Message-Id:Received:Content-Type;
	bh=D1gQBL25dFSV+ASGA4UzZTXSCoOFWNj1U2zsQ4BDgSE=;
	b=3yD7OM1xA4HkiK/D2HTi3LEljOWBX4v2UjnFKmAmolsUDTf6wgeEsKq5cXRB2Z5woz9n
	 FuZuy7YTxLvKDUYKMyMasGDNenJBes7xEap5hm/VAR//rucefjGglMK6LlwMjv1RvXMK4
	 yN06FzzpG/8JbTlUFfcQxU4E3TPXPutEyCKToCE8myHgxyGLMzvENg3t7Dw5s1pLl561Y
	 SRYgFRG38Dzv6SDrybhjmJUlCEuyeOIfzD3XyVsUrJtI1aoBOsd4pBSz1zQ4WgXcaE6l5
	 oA7JeIj4JTxIYqtv72GhQWtmyOjBgEqL+vZJ6/LuOEWRG1avB/6wf6dJOPFihKNJcSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=NG9IQp1O;
	arc=none smtp.remote-ip=209.127.231.29
Received: from va-2-29.ptr.blmpb.com (va-2-29.ptr.blmpb.com [209.127.231.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D012F606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D012F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=NG9IQp1O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358095;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=D1gQBL25dFSV+ASGA4UzZTXSCoOFWNj1U2zsQ4BDgSE=;
 b=NG9IQp1OI0tc9qm36MnORddKjF88FS4UhPIRAzMSyu5JSfbpDYvLX811xyfeSy5troW6rs
 WMRHQrB0jjmwj/m8BzLVLv6E7mSuceum6BXhZrjHlKUw3DltwVm6AN0nHNlzDc7kUrpTZ0
 S51anOlbna6eQHlYleNFHoHJUqj73UVZWeXmbohj8UdpP+jF4xTVesO1WYAdA8PYqt1KuA
 sYw6VL5FrFGYeKgpDdqQFNDX+7HKHgIZ/HP5uTYV2qANm4J560FJ0w/+0tavTj9e6a0527
 x+KB9SW/NY0eLPmDkK1C1PXNDIg3LhgoJ3lKnG8MWq6y7Dey6vHlzZEw2gguMw==
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.43.0
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
To: <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Cc: "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, <chrome-platform@lists.linux.dev>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: [PATCH v2 08/13] platform/chrome: Allow ChromeOS platform support on RISC-V
Date: Fri,  4 Dec 2026 12:21:06 +0800
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fce+7df8c0+vger.kernel.org+yang.wang@deepcomputing.io>
Message-Id: <20261204042112.2985112-9-yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:33 +0800
Content-Type: text/plain; charset=UTF-8

Allow RISC-V boards to enable ChromeOS EC and its child drivers
without selecting COMPILE_TEST.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 drivers/platform/chrome/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/Kconfig b/drivers/platform/chrome/Kconfig
index 2c11eb4ec95d..2e4fec3820f5 100644
--- a/drivers/platform/chrome/Kconfig
+++ b/drivers/platform/chrome/Kconfig
@@ -5,7 +5,7 @@
 
 menuconfig CHROME_PLATFORMS
 	bool "Platform support for Chrome hardware"
-	depends on X86 || ARM || ARM64 || COMPILE_TEST
+	depends on X86 || ARM || ARM64 || RISCV || COMPILE_TEST
 	depends on !CPU_BIG_ENDIAN || COMPILE_TEST
 	help
 	  Say Y here to get to see options for platform support for
-- 
2.43.0
