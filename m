Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776534;
	b=lDMHuQbRewP42fTkRZTUO8d0cWhu4WYC2NpjnyAnfZt5F2CDwR8BEgTutv1BRWwXFOE3
	 lPsazv3POoCMm/DA46ZhKygz2vNxixEi/3mqyLT43VBzXUWsAa7fu7DsoXUDvvn3o5r72
	 vh6/Xp56DxnI50v/tWk7bXJK/JgMFjfAlnqvLFnVGwz4ZOs+de+NyvdweBKX2SNygf9KO
	 uht4+0I7FUjoxU6cb//a7QPo1eZzpWzjBQD64oDbE7n9UWBgQA0dkc+mOeZo7GsmfhcgV
	 9xSAzHMbvEH+JnubOqNAF1+rLRM2Fa018oAnmE/cfKolIN7ZVkulYk00DtLnGH0QX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pWWELzgmUO5TFCnTRydeBKDgi/sWaAtoQ9A1yJOTGL0=;
	b=KmeBjG+uWtB0ZUJHyWzUGzGyrg99LPUGsCeE4uWNDn98NW9DlL+rjlI52eK5405yZhxh
	 aQfz0YyKhyARyRSptQrV8pAe0J0KzEp2akw+/PQlqf2Lt0zXQ9NszWdZxp7A+Zs+kmDNR
	 Ynchq9NPSKgCokM00v2UWRdCESTII4zL7a+zRbE19fyQOMyBicJFEXBF85uMCWsH0d0sR
	 /JxMssVVNab5mt+xmB4VEeedxuiVN/q+TqsTfmUamTeTZZ3XMSjOmG5RQi3/jcxO73MzV
	 57pmBFPpThl27NL6GH2xbDaiLiISlVHasDetBh9Kqp184L9jpz7Y4szA04H4vDEPftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dbQyOOAI;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A547F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A547F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dbQyOOAI
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923f3cc84f5so23836026d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776532; x=1798381332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pWWELzgmUO5TFCnTRydeBKDgi/sWaAtoQ9A1yJOTGL0=;
        b=dbQyOOAIICSA4uUOHnbgUP8OQqXfhR2rFozIZsrO3KRGNvNhedyvUk1fGkhuMgzBns
         xE7YQ3Tewy96Zy9DuRPZtuQEAmWUwRrQ7p2pEk5Jd7AMagUrMvPdcr5CU5cyril8357D
         5qhBu0WttaueK2xephqkYp3z9JSnWE/qhNjFzmhqCjDaWc17XRZ5KEcD5Rny8D4CfcEQ
         bJFMp/ZfT5smDBlRm8zgf4POXqQ7cYjJwv3nnr/syM2DUYH0D4+RBtcmIp74oiJzpFza
         Vwd3g5bAgZDuCC6SpTlRIzEMdJRZ5DVx0THICT/EH2cm4Lg3MBTa3LU8bX06Fh2pofp7
         a++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776532; x=1798381332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWWELzgmUO5TFCnTRydeBKDgi/sWaAtoQ9A1yJOTGL0=;
        b=eIVYSPYP8jXE4U9Ju8pnPegCf7KdlFT0lYE763qBwzFodz90vfH+U5cFXgqNQUeZ6K
         70Ckzk+c+JgnH7I0yRu9EljBZ1n8XKMcxq1IzyveQnRO07LMtqFx0oDe3F6pwYeAX/ae
         W52qv4o0hIGZ5Ctii2dgc0+zBSP6c1iDorVIZOD19fiazhxCev5FXHKnMf/QVe1bbQ6F
         gh6V3EWrWZt/3QbC3SkaCecSNVdyRRl4itZCi9D7G2hsCWM/7W3hvJQ4dAqiYN7dwn0i
         MwmIWYY6jJtzKGpjbPKYggjAB3rJnpNT4rFCSSWSJbdh1ELuX4CXblIIhYj7irfmxiSs
         rYwQ==
X-Forwarded-Encrypted: i=1; AL+hErHLZqquUNXe2ogjJn6S+WBj7p914PPsENazoHnmNLm2j9+yXfdZpep9WmfD9WKkyax+IrohcuwO9/jw8Gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRdOsBkbfUTsO3Gvv2DqSWqmVaRjpfSJBMOzFtyC1v5hPL7LPQ
	a3Dv07JQFnKOPjsaBooPZnxoM9GcsFDEZV+4TvGIBr6pq5kIee0V3Z3Z79R3+INE4DI=
X-Gm-Gg: AZFdTZfkBD8Qp7QGf3GCkXn6ZL96TeIBUHNoAUfyCKlxLIygW9YApn1vSrTY6Rn8W7m
	LrOU/7HgZdDeiw3Imy8N2nmD7zbaCid85a1NFN9Zwumwr0tUlR2QO/CflUibIMGzyEW62MZSwmE
	9YV6fe7p0cXt42oPgIsEKt3rRGtmtA/QBk5MhiSonPa+lrzUot3NlT4IRcv0Tv6ejN9rzXoijWm
	JTOoiyzqKrNjAtco9kuDxImPMo+LU5Nc/kqtycAqpLHX5MuuRImf1hECZCa1ZxA1tHAp/NUos86
	4Pz3cEk92E9x/bxMzbzKIn1cVWVS9Jf7BMgjQNfr2z2DOJTj5AVZtbo2ApFLGFUWMuu+IwFngKD
	bitB8QzorhC2toQuxv0BKQO12rPn+OBblq78wRbEayEo8XM6pMPpI/s8Afe6PsT2IlUBsfBNvMc
	rgw28UkXPdQ8jqO6Eik+Y5Wm3A0mxDcGB0o42c1FCMCkOplnmz6990KspJrbAj8C9WS9vzmDiZF
	CDkAUkk1zSpVsKYKKJxfQ400ThkyTsgSS7ttQpxm5bCaKiFLUsS1d6apX3kQGz3jBUSXTM0RSuU
	BG6EI70cxDN1xzoG/mPnTnADfW1bAdsexpP6QJmYT/KOkrGZSqvrariplH3H+0rie622hwdzDb+
	eNDRbQMCt1xr9J8VWsbw6r/Y=
X-Received: by 2002:a05:6214:3284:b0:924:12ac:d9af with SMTP id 6a1803df08f44-9246eb18f1dmr71026906d6.2.1797776532545;
        Sun, 20 Dec 2026 06:22:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm27853186d6.14.2026.12.20.06.22.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:12 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Hou Pu <houpu.main@gmail.com>,
	Guixin Liu <kanie@linux.alibaba.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: trace the Set Features Save bit from the right position
Date: Sun, 20 Dec 2026 09:22:11 -0500
Message-ID: <20261220142211.17706-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_trace_admin_set_features() masks byte 3 of CDW10 with 0x8, which
checks bit 27 instead of bit 31. As a result, the nvmet_req_init trace
event reports sv=0x0 when the Save bit is set. Use 0x80 to check the
Save bit.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 8d84f9de69ca ("nvmet: add set feature tracing support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 21eda3ea57c5 in arm64 QEMU with KASAN: CDW10
0x80000007 traced sv=0x0 before and sv=0x80 after.
A reproducer is available on request.

 drivers/nvme/target/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/trace.c b/drivers/nvme/target/trace.c
index 6dbc7036f..5f83825be 100644
--- a/drivers/nvme/target/trace.c
+++ b/drivers/nvme/target/trace.c
@@ -54,7 +54,7 @@ static const char *nvmet_trace_admin_set_features(struct trace_seq *p,
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);
-- 
2.53.0

