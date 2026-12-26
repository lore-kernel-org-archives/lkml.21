Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292937;
	b=bxGMjlWb02PvTAchXt0q4P9MxqBsZr56mKFrOCJVo26X6irMbobfAn5j1BD3KKljDxti
	 wxjd92AwrzZksF/+4p1a7OspmKDXrba0i01SyWinoGpUwdpik3ZArXR67nCjVjLFlK7lr
	 fNHEKd+/PigfQb1RRYacZE4d5PRYOEnGXg3YBVl07FWno5FAYLctKhP0E1gn4YZwvyVqA
	 +Qa5StteDz/DxTmEISVUOcUTpUdc/U6zWmFzEVstZmqzFTkH+9JBqN4roUBuOh3Q78mpf
	 3RlWe4PQWSzFmuIcnjZdjg77CCypkxqiG0cuce1eBiJbWH9u1JAN+NewKrUYEeC0Meg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PbKz5hHyrrqHJaKrIM7vAIvS/dvxcxcFVCtKZqlL860=;
	b=zpZptch25lUCfO2seGsHEA10W+HYzonTQBoflbOPxiIYs4Q/sNxYH2Qhg3m6kzmSaowz
	 fIpbFEY+srhrV1clHXrs42uucU3Nyij1efvTDlpWS4Fg3gtZ9XpNg5+2Lf+C+6LzM5KUi
	 zdkCYthiW7W4qlSyTtdZiYtuFoDciOH2wNhdBy/w8X3Oj9ousxOfPrV4KmqNneFrSwWxS
	 BQbNz6GewfOhNwqfJQC5Mo20EFTGdVCgTQz9C90Rxk6Tm6dK7pY6SuwZshP5Ls4aaot27
	 tdFguI1sVQgrgXKUKIrnHh2JE5TdQOkFEgPcJ8UwQOI5/21UFqiLIjGoNz4FkzTtGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x41uptav;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E05F606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E05F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x41uptav
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so5454053eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292936; x=1798897736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbKz5hHyrrqHJaKrIM7vAIvS/dvxcxcFVCtKZqlL860=;
        b=x41uptavIsOeN/PTv5HK7NW/QJiNmrSwXOIlD7a1qmu0z+qMUl00r/RgkX807K6oex
         hKD4n3vD0k2HPv2Tu4GB818T3ygYbiyjG2uZ5aznE7IGFFHX9lD4jYAkJaU64NvCCMzS
         R4sdIHXBDNrfqbJvTj2sFNr8H0xbbk6H4yvmqkuE/wYQLxsm/JCPlQT8yFElNbwsS+xW
         xENkWui1NFjNBOg7suddl3zBIprvloPSCmwT4m7k1sf4Z/MxM28dPysuKgyXwh7C1KyO
         gXN3i1FRMmW9xwbHg+t4LmsAF1ji7dzB95fwPMtlS3HuCKbdUrh+R/nZivOAdj0+lxrc
         2cTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292936; x=1798897736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbKz5hHyrrqHJaKrIM7vAIvS/dvxcxcFVCtKZqlL860=;
        b=ZOYlo3F9HoqGFQyOk+h17mQq9C5EIz/MEdQfvLKZXn4k+ATDZS1AuB7tTAeX2sB+PC
         IjX2nK4D561cHmIxgPevc2uNw8pPfvu6g22g8XZ+Eoz58AiccYfpDaDVHnIjpmnZ6tVT
         nkWFZ4e9KEU4xCNT8T3Q1kCWWRInv+Ggo/kj8/aQb51dllUotyVT8RQcYE4JFhgLuMV2
         geDFGtWXwe1TI+GddbO+ayC4f5zExX1njn6TnoAJfh13L/OvPHYwbG0NSRlPtMmN4oXN
         svXhr2wFrBuGhLEPr2d3yl/qKNldnNXPb1B9lw0419+7oKFe6MOZH28Kb9qSdkgBgGHW
         MYGA==
X-Forwarded-Encrypted: i=1; AL+hErEtgZf4Eb2lcIKV+adOf04xxgb3+YqFWsYGm4Q+4wnmR9VjBBN1xvhJ76IQAAGYR8YQYynxAcoK9e9gHlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaQQNZGNUIVp+g07tylOCIp/QJbMr2XMPGn9jBwI2WMl2GMlOn
	nYqcMP7B1G2JUrjR19EUQzi/1MjpeLIul/3E9H1X/vaQPOAfFI5UfWmN
X-Gm-Gg: AZFdTZdOFhei0iO5FUJbL1678rv7X65nxcRVWvoEN2c7fhoWljNmYksLd9SNPbo1Djv
	oqUPcVVJpswsZ1nsfmNnIJkYaEN6tVNaM/UhVOpZJxK25VErkq2scTC2xr6K5woCtg0z3xM91Xc
	kQ8v7+XJ3IiPxUD97dyzboKS6LHQYAmtjEtkVXpHo92F+lxwlOK4CDvYkSmJ4Og22kpqUDw+lcW
	MWg2hQtw3IR2gvLD2J6/sMo3J/8Fu2SUukX+YVqyLLs08hzGNOigmtbPjlzq+ucMQKBdiFagGut
	GnsdXFBBFzqeuPT43pPps1ZfUu/rx7uItQWPdiakl5sFnPwckxp+3jweoR2L+EZ+fe4DUgWnurc
	Ac6vuZrwQU+p1KAR05NBnY0vPeu6L8rdGn7Trsw8YEY+vRdYqnLhg71DjM92D1rJv2m5pmLcjRC
	uG5mUBxQoeIDdRjaDUEalHbMPBSueC1r9Ta1HfmT1P7+JEWqGlfTXMKUqIt8lwbM7Bx4AHSkjJF
	p25l2HZ608StLqOHEIYjrGxw+0HXEESRsCEuE0ZhMUy4oSCb1F6DeP+tVQN6i1c5/Ba7+R+vFGW
	hvT3AkaW9ktd7kYOCoqxj9C0kP4h4vofi1x7LZhPgeFzBA==
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr21199061eec.23.1798292936049;
        Sat, 26 Dec 2026 05:48:56 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm36922618eec.29.2026.12.26.05.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:48:55 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yu Kuai <yukuai3@huawei.com>,
	Coly Li <colyli@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] badblocks: assign rounded sector bounds in set, clear, and check
Date: Sat, 26 Dec 2026 20:48:50 +0700
Message-Id: <20261226134850.905415-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

_badblocks_set(), _badblocks_clear(), and badblocks_check() call
rounddown() and roundup() as standalone statements without assigning
their return values, so sector alignment when bb->shift > 0 is a no-op.

Assign the rounded start and end bounds back using round_down() and
round_up() with 1ULL << bb->shift (avoiding 64-bit division and 32-bit
signed shift UB). In _badblocks_clear(), return true when target <= s
after rounding to avoid unsigned underflow in target - s when the range
does not cover a full aligned block.

Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple ranges handling")
Fixes: db448eb68629 ("badblocks: improve badblocks_clear() for multiple ranges handling")
Fixes: 3ea3354cb9f0 ("badblocks: improve badblocks_check() for multiple ranges handling")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 block/badblocks.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 1d7f14c1d747..58d3d6579c08 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -857,8 +857,8 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 		/* round the start down, and the end up */
 		sector_t next = s + sectors;
 
-		rounddown(s, 1 << bb->shift);
-		roundup(next, 1 << bb->shift);
+		s = round_down(s, 1ULL << bb->shift);
+		next = round_up(next, 1ULL << bb->shift);
 		sectors = next - s;
 	}
 
@@ -1072,8 +1072,10 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		 * isn't than to think a block is not bad when it is.
 		 */
 		target = s + sectors;
-		roundup(s, 1 << bb->shift);
-		rounddown(target, 1 << bb->shift);
+		s = round_up(s, 1ULL << bb->shift);
+		target = round_down(target, 1ULL << bb->shift);
+		if (target <= s)
+			return true;
 		sectors = target - s;
 	}
 
@@ -1309,8 +1311,8 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 		/* round the start down, and the end up */
 		sector_t target = s + sectors;
 
-		rounddown(s, 1 << bb->shift);
-		roundup(target, 1 << bb->shift);
+		s = round_down(s, 1ULL << bb->shift);
+		target = round_up(target, 1ULL << bb->shift);
 		sectors = target - s;
 	}
 
-- 
2.25.1

