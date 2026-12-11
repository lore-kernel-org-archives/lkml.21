Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979580;
	b=W5xK1zojj85zOFM+EnoSVim0NZL0Q4QMbfn7uIG1Jqt5P1MAC4PNjCK53VKIrd3RhMQ6
	 UqHnkfTKqyxHOMQ3+rV6E0WqW8eb2jseIeHt4MboUH2816QWKmAQp4artSj/2g/5E5Px8
	 nFxW+iKFmA7YwNtp/4VoC1e67espzRqkF9sAig0+HNydFty1alluYLf2+rHhfaZb/xdo2
	 yENk37ret5mYmnCP0lC5GXtPzw1/A0uZNBJSyHCTlm5jKfzF7IIVyCG3Tb9iV2Ee/0W39
	 gKoIUtBdea9ZTuRC3n7eTpCfJWkzl1UWrEcea0GU1roxEZchMw+fVcIy0UoqRsZNR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/PanXgjJuZ7by+E4voiHEqYz4XLaRVEWvCn8BSYGNI=;
	b=BrrBuYdjA39g7Qb1xzCfjKPIRT0ZdPAnh9abAGJbyvIidzIzqkahAt4ys34Fd0omvGfa
	 JVJft4hBWdGfE5vAz/E7LSl81VUwi5rR9gBEKwjo36miMhFZJmcdWzAZR9fEc95ARwrVm
	 h7ecPadBOWnjeR3QzdgTOoxvu3pBm4nNU7sApcQjIwQmtFdV/OrcTMGhKw3Cfg43w984p
	 HcEV7B9HyDjjAuNSNftz/thcYpSvyNtop8XQT16IkfaM6PNNJVGdjeT9WVZqsGgj52iMh
	 s5MvT4wCMeKp143MGbZAnkDd6QlyNV5Vsf968mmWhAORnC3EUehrizOGn7/sSbPtPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsdDBMjC;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79E8606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79E8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsdDBMjC
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so294912b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979579; x=1797584379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/PanXgjJuZ7by+E4voiHEqYz4XLaRVEWvCn8BSYGNI=;
        b=AsdDBMjC8kJPg6LNF0ahz7lTJbddhFAOFAkzjNJEUOkuiPs6d0k2tzRKv9Mc1kIPZz
         NsAGgpfINPHOjVUi/EmNkXNbUQ4FkqegpdzlyLwRRyjrXpFy38qs1ldgQG2HJRFlgj6N
         3K0wuOaYUv5/4DZm0rFvvCjIZCACy/3BxTESf4V4YYCRxa9l9vo/iHAC84MHk/8gHqeU
         F6FHy2PD86KgVcPpWTJsiFui9wE7AhRYshaWdVxW3tVVS6DO45oYYt03cODpAAifOLxj
         uCRdUX1cQiy0bYL3lRfFRK6dMfLQKClF3fO+Y2ZLMms2GahoTj6qKE+8iWpapFoRtcsv
         ZQ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979579; x=1797584379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/PanXgjJuZ7by+E4voiHEqYz4XLaRVEWvCn8BSYGNI=;
        b=VdbgY2d4EeCqDrEELjbMSrPSxvb2Dzp4U+6In43IfdE4prLjlqCRXUWGYQCXto49/W
         mbIla5ykyWhxJZNO0cMX2zqJi8bLWOdDet5wPa6UDN1ewHKF1cVGBfpuvnJdAGC7x1sf
         GoDocFHXagJhJ1n9/8/JjXUqpAnjW41YPoHUqWRjgvPVgMbXWUX0ADFDyZySPGs0IcAr
         oPXYPHhg6ArAfooYpmopdxuBU9be2aSqRMR6ooKDyZFuLysza6QZihnTlMTr+Ce2PIig
         5Vk3pn/buNm7yi8Npu9rh2KutNoDFI6P12uAL5dVhc4ycWsoi+DBLBNQqUE7qggBrUEv
         gnLA==
X-Forwarded-Encrypted: i=1; AL+hErE40KB+rdR8I5VdrUDTqceHDhWlWlI7BPacufK0jvfNAw9rB2C6E8eqkWFDNEsaXee7RBSgRCWQA9+yAdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYM6ODhQzP8NTXhGiK+4SX0uJPZuZCDk3gYj8yWA+c2reoPFX7
	jzARdGzXOB6loQuTmWCukW/aS7rj4xPLFVxtXLMNMmWaVnRU1eXtKQHx
X-Gm-Gg: AZFdTZefppQlrSpwJoQ9eR7QVoTDsRbMGuIAeyuUcvcZ71tA5ux0ZYFQ8cT+1OeXU2h
	dluU0qYmOkMe1hgVQt1xueY1aOYUjqzHcb/4jg3IARk8T1xYP2IGSfTc8saeddaBoCp7ehXzp2V
	w52sF31a/UlvPYejhaF2FNruJEkid/R3WvHv/XN2Z8iOfk2+yCQo9ssJX/TyMGRCqoan7OjINaZ
	jY30ttDacuxCJv8mBz6H1VBUYAHSVmWkDEFa5TKFtZPp9F7PZbktnpgx5rhljqkliPTDsAXNNuV
	XPpxEyKwhy2eSrUV541er0dE7iKSxQEZmkyVbbaOWU8JKbN7mLGtN9EHTFCeY3HOm3I2QOO5InY
	kT6Vu5x3BQsgjnDLWcXCwkJQlSpIvopsZYVEYty+R9gJbnNO9xKNYCf1JCBOvghvZDo0tP4Cb+T
	FbeL2k48Adq/j8yjcWrmbKZDHc9Ydw/owNfK4V52KIkBEGIgp7KztTn5PSAeuBxgosg//XQVshc
	7cpVLCX12to9xBQDty3YkmC7VbGwEn8nRv9nQ+SEPEBlzjKvnGzH9OBwT1p9peyT/I8W2w887xW
	kLQatO/H4ANMoHSnU8zydjEnuoX694uH41aanWxAo22p
X-Received: by 2002:a17:90b:2f8c:b0:3b8:9cbd:355c with SMTP id 98e67ed59e1d1-3b8ba7fed66mr1475719a91.52.1796979579112;
        Fri, 11 Dec 2026 00:59:39 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm2481963a91.16.2026.12.11.00.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:59:38 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: irenic.rajneesh@gmail.com,
	xi.pardee@linux.intel.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86/intel/pmc: Fix empty substate_requirements on TGL and ADL-L
Date: Fri, 11 Dec 2026 17:59:22 +0900
Message-ID: <20261211085922.12014-1-26rote@gmail.com>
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

Since commit a22bc8643889 ("platform/x86:intel/pmc: Show substate
requirement for S0ix blockers"), the file operations of the
substate_requirements debugfs file come from the sub_req_show member of
struct pmc_dev_info. That commit set it for the platforms that read the
requirements through PMT, but not for tgl_l_pmc_dev and tgl_pmc_dev,
which read them through the ACPI _DSM. On those platforms the file is
created without file operations and always reads back empty.

Point sub_req_show at pmc_core_substate_req_regs_fops, which the file
used on these platforms before.

Fixes: a22bc8643889 ("platform/x86:intel/pmc: Show substate requirement for S0ix blockers")
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 (Core i5-1235U) with next-20261210: the file is
empty without the patch and lists the requirements with it. Not tested on
Tiger Lake.

Claude Code helped find the problem and write the patch
and the changelog.

 drivers/platform/x86/intel/pmc/tgl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/intel/pmc/tgl.c b/drivers/platform/x86/intel/pmc/tgl.c
index c657ed20e..82dc6f1aa 100644
--- a/drivers/platform/x86/intel/pmc/tgl.c
+++ b/drivers/platform/x86/intel/pmc/tgl.c
@@ -298,6 +298,7 @@ static int tgl_core_init(struct pmc_dev *pmcdev, struct pmc_dev_info *pmc_dev_in
 
 struct pmc_dev_info tgl_l_pmc_dev = {
 	.map = &tgl_reg_map,
+	.sub_req_show = &pmc_core_substate_req_regs_fops,
 	.suspend = cnl_suspend,
 	.resume = cnl_resume,
 	.init = tgl_core_init,
@@ -305,6 +306,7 @@ struct pmc_dev_info tgl_l_pmc_dev = {
 
 struct pmc_dev_info tgl_pmc_dev = {
 	.map = &tgl_h_reg_map,
+	.sub_req_show = &pmc_core_substate_req_regs_fops,
 	.suspend = cnl_suspend,
 	.resume = cnl_resume,
 	.init = tgl_core_init,

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

