Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822514;
	b=iHnQeYf+KxYCdfEkXUptL4H+MRytcZGZr5FQ6WYTheJGj+w/2Nl0xWuI50ZIl/V3aPr9
	 pJeFwYwuTRqA9PNeUtfBasSjFR69iDzIZfwLTNa9hPcC3Yz3iZ8h1qb4piG/wb/G4kuDv
	 0lbD0Q3GP9IXeIGJJ6e14CBzjX2/CFKdarzb3ZnbEhOoSI8VIvGMN3jJfwFqkevQf6Sr3
	 5P5dQ71E7WrPfNdaLccDqLIiOrKW+/An9BYHMIpT4mXIIhCH+h1gLgnl6+nQRyAsQ22KQ
	 UDVFFklZbBuS/4w7puab1A58atdsiZWaxqvgZyH87UeaiMQb++/78NlngCxwygAGhMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=raXL7dhcGpmQaPhfXDrMGIQcTh0bj1P8XvnfLVeXzt0=;
	b=WbPbV3QxvBB471e8M1OotrShu/9cKQzPUoKhCN9F0MaFQf2jx9xDyp5EfE13VftLQs0s
	 wC685OmIIkE7poyl5UoKpAZnATl9vjDO6PQ6Ky+0jKKI1mLi9nAAUCZKdiRnITvhmNSe5
	 IHff8aFtdRwpAlP5pr7FgUKpSjxhkF8Q4tNbsDANiFiK5ZkoLiCR51voSiqRsckvY9kb3
	 rzbKsMdCFhM17U9TUy3Hot6wf167hA8g3Csk2+NvVZ6Luuju/UkH9TUX6e7cqIOcFf8Fe
	 CaWuf5qBZuuPC0v9tQWbaHR/zSPwAC78K8Tdt/LkD2gGgYtKpdgVcEbfhVmvO5nTjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1zWWVlP;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D6C60A2603
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D6C60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1zWWVlP
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e04eda5aso27021637b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822513; x=1798427313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raXL7dhcGpmQaPhfXDrMGIQcTh0bj1P8XvnfLVeXzt0=;
        b=g1zWWVlPTMTM7du8sfsWVTBT1sF2TckXCTVFOlyfK44vpY6BsqyaaRm7ECGGpMURac
         LT2ARd78rxM/Cvdfv+1ZuEWiys4SU1JJmfKAnd9I/sr4XjjIbeOT9xeT38KOxFD46sqB
         fhx/6Fqw3SG6ovI2zWjWIWkYa6O7uqmwAaUlWZcRJvn+G7QtjogDmTf0bdEeowqx4pvo
         mecftQAIr9/qstgeORdIj8S0yszZgF/fEerXzx4b6vrOUnd6ICfb+odpGiR9L+as2khp
         /3Uq3FdfUO4mnzFtNCvUvfNVyLYSOh6D9ok0mM584sLVriZoswB0drpBDfcZVyMzo4aM
         K3HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822513; x=1798427313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raXL7dhcGpmQaPhfXDrMGIQcTh0bj1P8XvnfLVeXzt0=;
        b=IIVJ2hRZWA/h/m6MDydWt2+XcpNPbGxPxQ343U4O/CAolHQ/UwGntNw/GihpDUaL8y
         6YuF/rljkrqe6xIWgNN1dIZ951L9VGUy3iCYh3GqZT2z06Goi8lS7fSryJfcD9Zdi2pp
         g567Ayv1xPjdMXq8tvsjeFiGkpHCWBOyKBdqTS8vyQV6cVek57KJqfRX9gHPwaJcRgkT
         rz4nKno3fcIxVae0uS/+c9O2YoPTpAasdDYB27hbfJMp6Nj03wXzYd2gjJtiVI/AzDYX
         G/K5sdgq2dazW2fJc+jGxk7IRu1ZqAQhycoqmvHXhiuqagGMUOcQM/E2eFt1BqDJEygR
         X79w==
X-Forwarded-Encrypted: i=1; AL+hErEcZUtSD+9G6qWNyy7Sd5WLpWLrHrfK6zh5GIUClbVeR3ne++NRwhkeaZ+w6AzKGkVivIBIce6o4w6BINY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8wDNydoi1NIVUIcwXy+K/HsXqX2TVAd2zoQXyj5Ex0IekKUEd
	QRvadUpCCW8E+B5oI59vfakk79RpZu4fQrWVUb7ATYdLi3kebXR6Tq9BlLRPkvuq
X-Gm-Gg: AZFdTZeX1DMhnIKqEYQP8jkpVyNhyO/1zYJ8tYbROCDjKrQMxZtRqGo8wLF+k6cqucr
	uWCA6FbSI18sOItYx3H4U269HopNmWtX/3iejnKOfl9Kp8txND8BapV/lYSUGa2J3VVfEz9jxF5
	GesvNieaHuesyIs6g2r0rYnU5PKI5EotZkc1tAbhL6C4bp8FXeHu8N6hXVHdii9Bc3nH/r9/x3m
	YXHuT9FLk4pVSqT1rMaURLjdrj0DNzz86U35Uk04MjwDGv9Akq4MQPq41d7/pze+cUjOR12FNAu
	M2968xrXnntOn46CZuy4hC7jkptS49ymad3Fu/0Qt6YNpBshty5qvA9WKSh1UO47Cf9MZUOAtmP
	CgBhDfLs7aUIGGTV/dux76kYvTM21EeOTZNEJP0XQy6mX+R8apIDsqGGChXBOJohd5ZKRzLrWx4
	2/W24l058mxmjHVIq8tuKFa+Vf0OdvPiHtHDevC4SXBsSpLu2Hbdv22SU9+0EDZfQwZw5n1Lrt3
	xeTA1M+tPUWPbUFjsxXGn2VhEGfDMB9+2Z4tT+yY/ABaPrdbu57mVgMImUAkXRM84KJ3Qy1XH7y
	3t8dqvTP/UOa3rFCTwQ6vkmVPlzPzTgXdXsA62rnu2CKDQtCtotKmi9Ni6El86XeT5k+i9VIwZu
	iuwZDDg==
X-Received: by 2002:a05:690c:45c9:b0:8b7:cd4f:ada0 with SMTP id 00721157ae682-8b8e339e59cmr18530617b3.23.1797822513313;
        Sun, 20 Dec 2026 19:08:33 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:32 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 4/5] crypto: qat - do not dump past the migration preamble
Date: Mon, 21 Dec 2026 03:08:25 +0000
Message-ID: <20261221030826.2625330-5-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030826.2625330-1-jameswidner2@gmail.com>
References: <20261221030826.2625330-1-jameswidner2@gmail.com>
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

adf_mstate_mgr_init_from_remote() hex dumps the remote preamble before it
has been checked and takes the length of the dump from the remote
preh_len, a 16-bit field. When the dump is enabled through dynamic debug,
a preh_len larger than the buffer makes print_hex_dump_debug() read up to
64 KiB, starting at the preamble in the 4096-byte state buffer, and write
it to the kernel log.

Dump the fixed part of the preamble instead. A version 1 preamble has
nothing else. This relies on the size check added by "crypto: qat -
reject a migration state too short for a preamble", which returns before
the dump when the buffer cannot hold a preamble.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware, or in a kernel built with DEBUG defined for
adf_mstate_mgr.c.

 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
index 61c61a711..b261a0017 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c
@@ -275,7 +275,7 @@ int adf_mstate_mgr_init_from_remote(struct adf_mstate_mgr *mgr, u8 *buf, u32 siz
 	pre = (struct adf_mstate_preh *)(mgr->buf);
 
 	pr_debug("QAT: LM - Dump state preambles\n");
-	print_hex_dump_debug("", DUMP_PREFIX_OFFSET, 16, 2, pre, pre->preh_len, 0);
+	print_hex_dump_debug("", DUMP_PREFIX_OFFSET, 16, 2, pre, sizeof(*pre), 0);
 
 	if (pre_checker)
 		ret = (*pre_checker)(pre, opaque);
-- 
2.43.0

