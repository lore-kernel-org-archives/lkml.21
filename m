Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747078;
	b=xqhXJRkse4akH79h4Ft7OvMvuJ3SAHE1HvH78ON4lX8K2P0aszuczQ06j14EVZX9Ej5N
	 zF7y7EK1X6g7zrUnd1krM9INeS0Jxf+++sb3K0J9n66U670qPxlZYk48oDhus/uAfYhAZ
	 t68bxIz9YPAdQEFy0jmawUKL2p5+lugEURzfljUwCpatVm+KK/VuQjYbSPrAGh8ZTx8im
	 YtTTq68HEUDhHZ+Hf2tnbPB/VwhH6p3GkMVdOfJXdYdov1oLgcpQNE7N8F2zi1GzQbpHi
	 LwkhQia3Dq1L1sF0SfMfo7q/tMJS8A0NrWBrayThFJWgJyptmS2i2YiQdLAj3T+mSrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F2BQ9YS7ocDe1aftZb40UFIvwXidxzIZoQbZA4MIaE8=;
	b=3x/JnsMgZ9xW9lwthAEgyMdWxSbWGrvuJXb0viClgaRAZ65dQV8/1Jw466YvhTmPVL+p
	 GE3+eOozoYQmZp66hQckJrOcl8VXLDn8NHCPIzvqvJDVA5YHPlOCHOhNlH527+CiyOP3U
	 hfB+rRTTRAlaiBriBcSL3fxqu8ZdJmlYAcFA7XpD1/zyZ5fP+IyTLvCBtlEr9NfxPajWl
	 QeVbhzhoQszaygnBWJplDMyWES8q0v3IbGszWmQCF/2mJOYk6+cINxW6uM39w6HUE6SGU
	 KuhT+FPlF307ni42VQK1NGaPQG3iumzu00V+yWl9xUzZ+BnW1zqFgzCXgy0kZJmnHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRI3Gf4l;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B042606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B042606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRI3Gf4l
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5adf7eacdso120115c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747077; x=1797351877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F2BQ9YS7ocDe1aftZb40UFIvwXidxzIZoQbZA4MIaE8=;
        b=bRI3Gf4laJA++pKD2t05s7LEPsbfunae/NZaHH3vplrHk4SUQqhcHDH6IeN33/xCyG
         w+hd+BnFh5cSskaWfEu94sKmzvSFTRVqlozyMCdLVBmqV1TU4OZw5w54N1srHgQlRhbZ
         OgiA/n7hZVqajYux5bKuKtERfbfQefRcwpk0kzwuhHBy5fKhytZaBTd1ooAOMqhH+Ffi
         F6QEa1yhr2eV/I5R/mn3XDjouxtMZO+OezISp/3NYccgX6xZOLUvBrHIAfkzrsa+AKlo
         bVysG01y1tAVc86ezWPpIUMfABJkNkzphgr/35GgEuAfvuKXfwXPUkMUhla/Ux8ujUoy
         F7eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747077; x=1797351877;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F2BQ9YS7ocDe1aftZb40UFIvwXidxzIZoQbZA4MIaE8=;
        b=mF8ZUWNxbXFAbaATBnR5yPKUHZ8vAxUuWNlGXOSRCOFfB/G5l++DKI+mFnBCJGB8Tc
         6EKd2LpRnpklp+NnbXQ3lvywLii694WMSbOtlNCvVHq1r/Q5arJsJkQU6xsqCuSn89VP
         4vqhIEviI9gZzOG2is4JBArJdQDLrFC1oSiI4ZdwZravy5EgbGRm+vxyjLoanPkxhjFQ
         j2ULLonjNE2IS/M4QN5CfyqAV9e4GpnKpzkXKtqB590I2Zwdpd0UWJDmgKB1IAfocYZ+
         jxxTBAVCJN7RncPPrzAgjkDyokdqHo2mMI2+Cvlv+U+aXouyxxhQU6e5JCcj+TU26KTa
         VMZg==
X-Forwarded-Encrypted: i=1; AL+hErFXURxF1bz+sSftqvq+t89AHvxs3QxPns7gUFEf7Wg/JgNHy/EY+NrcND4y/asweYnHbKYX815ZWVwN4VU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H/mfU2zf1PkAiMFThlGUQbikV7OeZqzhZuxmG+O7/Ro7hXeqV
	X3xEFOWiEyrru5kHcSOM4cPzI5tikP69MkoXYYRZnfrS5SRCIEgNhNt8
X-Gm-Gg: AZFdTZee5+uLiO6UeKtWwtgnXzMw2Yy387PHRt9ZfMNxqXS3EnbhekM39nHheGBg/YY
	tBo23uiMnUUEeR+aALYIVqlleksbeYB+GXFaDeII6TcmL5+YjSJXdmVoh5EaqUfkVLZeUkk5ROg
	JLd6qHL9fHefQbNqIGcecr5znqS8fQbKSFTdmjiDVnqQUTGi38Bbjod7wUr0zb0Y5MWrCPQNK8d
	vuA7IkeWn839NdrisD1y2hczpc+4WeJGx++EwJWrNDC/H7/La7v33P2pwR5jqHUX9uv8Xlmt5hP
	md4SsPVbvewKNsBvwU+uBXvCEn9VMV3/2Uwn1ZUxsL8FO+TpY9wPxtFwOYxl5EczkS+941ODEh4
	1k96r7SgGYEBgkm6LADBZ3BGz1PgUE/qv81QWJSHm+0UNhaTGo9rktmZVcHWO49n/SIWOmebB3Z
	xxRBYIZGnKeq/qnZpNlyl36NlXtH2s718TbQo96hyhTPVhJgLM9tpp4sGuA/8xz/j4w/iX2z1gD
	dbG6zeQoqZqxWMpQkbTS1Gbo9MxpxLBWbu0O+hFrQA8LUbPYgTMpArDNGfpcDZR7TiYBPNLkIV1
	2Ltq1DU11XvYAUroQPek/EmtdQldIKQ=
X-Received: by 2002:a05:7022:b162:10b0:1a2:2da2:b278 with SMTP id a92af1059eb24-1b5d70f6af1mr14392560c88.14.1796747076442;
        Tue, 08 Dec 2026 08:24:36 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm46527699c88.6.2026.12.08.08.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:36 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: Dan Williams <djbw@kernel.org>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] configfs-tsm: Reset cached report blob lengths on free
Date: Tue,  8 Dec 2026 11:24:32 -0500
Message-ID: <20261208162432.76497-1-kh05ifr4nd98@gmail.com>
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

When regenerating a TSM report in tsm_report_read(), the cached
outblob, auxblob, and manifestblob buffers are freed and cleared to
NULL, but their corresponding *_len fields retain the previous
generation's lengths.

If a provider succeeds without populating an optional blob (for example,
sev_report_new() or sev_svsm_report_new() returning 0 when a subsequent
request receives an empty certificate table), report->auxblob remains
NULL while report->auxblob_len stays non-zero. A subsequent read of
auxblob then passes a NULL source pointer with a non-zero length to
memory_read_from_buffer() in __read_report(), triggering a kernel NULL
pointer dereference.

Zero outblob_len, auxblob_len, and manifestblob_len when clearing the
cached pointers in tsm_report_read().

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v2:
- Resend via git send-email without line wrapping (v1 diff/hunk headers
  were line-wrapped by the mail client) and update recipient addresses.

Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error").

Reproduced the NULL pointer dereference live on an AMD EPYC 9474F SEV-SNP
guest (6.8 kernel, unmodified tsm/sev-guest) by populating a 4096-byte
certificate table on generation 1 and returning an empty certificate table
on generation 2, then reading auxblob (Oops in memcpy+0x8/0x10 <-
memory_read_from_buffer <- read_cached_report <- tsm_report_auxblob_read,
RSI=0, RDX=0x1000, CR2=0).

Found during AI-assisted code review; root cause, bare-metal Oops
reproduction, and fix were manually verified.

 drivers/virt/coco/guest/report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
index ad400fbe53f0..ff3dd6065b5a 100644
--- a/drivers/virt/coco/guest/report.c
+++ b/drivers/virt/coco/guest/report.c
@@ -308,8 +308,11 @@ static ssize_t tsm_report_read(struct tsm_report *report, void *buf,
 	kvfree(report->auxblob);
 	kvfree(report->manifestblob);
 	report->outblob = NULL;
+	report->outblob_len = 0;
 	report->auxblob = NULL;
+	report->auxblob_len = 0;
 	report->manifestblob = NULL;
+	report->manifestblob_len = 0;
 	rc = ops->report_new(report, provider.data);
 	if (rc < 0)
 		return rc;
-- 
2.56.1
