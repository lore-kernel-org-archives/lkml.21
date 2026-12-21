Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839581;
	b=EJyslnk9HaxmK5lNiFG3b2jCm+3JBAHsq95Ig+ZvOMbQYKH6Ya6Zn7Jikx/Obf0fQOjY
	 ozTd0IyhPEdJG1c5vn1V3595vGVcSf/1Sjv771YWjSJszyfLurcDYsBlE2lSJI/s+yfTy
	 LpmSvbS3HUwxoQstSe2fvXamxP8Cd+CcB57qgFfsm/1+EJLljJD6+dMPYhpu7ZtlQIvCU
	 MZc3DdspfhQ58Do/+cW2oOo+b08Gjd1CNK0tsQ59ZmRL+6ywmLEH7L+x9wlZ/TNR0CY0d
	 eLPi1ja501eCEJ7Lx8IGI6M540ILNX+B+LaUY+5pGkwYTvB5ltHMjQHvhVZ/BJNSOfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
	b=mvuzhPsSNTfT7KtXRFe+aD3+1cUl/e4E4cf/FGt2P/Wy1O9MzS9PG740r2EO5cNGYkxt
	 b2bMse0Kwx3Ud+k2SRbZ51kRfLoMjqa0nsA7ELYzA1rOUHB052la01D2yrItMUtmwUvkV
	 kizFvaqv6MEoJMyEGy8UAw9jq/O48nW19BifRHDfVRtR/JpD8so35v4UHlLurDmTYt6oO
	 arOEa6SPsynSSOy7kvTLwJD3q2vQOKgZuHFJZ32F8XXsffDB9sN0D37zfxnlChwi3uhWv
	 4GQQpcER2N/bhu7cOxBssDv8xpYDuf3+GtfaAcc5W+tefHICZDfQYYOP2xh7FRK2llw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QNsGWelG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2DC60A6F6D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2DC60A6F6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QNsGWelG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2296414f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839580; x=1798444380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
        b=QNsGWelGZ2wSOHDZABNKE9YdzqPFe0eVe/WTI1SNVjjt/xHrKvN3KiO1GWNqreWemq
         Dfqwscnm3SJES+HN0Fkm6Qzo4fLTOYHGypvIj/JLf9irnpWogoHLy7d1mhxcE6KjCDhc
         guOqVvGaaMGxw4pLcqIFF/4MVM/2cQoVBp5/cbzuJwvDz3ZHRtRp/LScqyDPWtIawnPt
         o43C8c02AaJ+flv7KiMusXkFEeM8VDuMLj9kRI0AJgKNY/FyRpNpNW9j50VQIDVvpFTD
         i8dwR8VEKuF6r/mSXxqCChajUbW68B0WmNENZx58p28imP8c/UW80igsW0H0kzovkxYZ
         sN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839580; x=1798444380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
        b=zBUyROXfCvSlTyDb6UFxfxe9eQunvAW2/DoKSYHLq/ISsePVpxUlcU+QKH/fJrtMAK
         mCm9bCUQe8cpyMDY23Lp7zcIkJT44beSm1fh8eWDpZm4BdyHTTtfNsq9b7I99o0nyCFF
         JN4WpEnrldIBYxHUPAYQlG9lsL2JGRP/VFYZfLUI+tgRb9BKX2kzY5o11VyHBUV8jt7y
         zVmoZHIr94rGdHdWGkhShEkHB3hrcQPQC+tsSKHdldVZVbFGRxTLw3m5EsbeE5WDEx9D
         P0DZ+162UVZhZcjG9WKhD02VEnmj5qmqdbab0QTskbtjC5BKdGUghGIFEipTigdZANBX
         52aA==
X-Forwarded-Encrypted: i=1; AL+hErF+KMIERx+PE5dx48lmyoqaIyCCUSm5HQCotGc62m2wZxPyj7k3QpcCRijA+QyKLENOyG9KTGer8emqeWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0DqsWcof4adZqJf5ZnGwX7o4NulHTWZskLlGpiefyFBw4Kkny
	f/kMXnkYEFcgmHHwkgsJEbpBqq/F5UhfUrF5+udNorH0fvApa8N9PZ8ln+f6S1zq5xI=
X-Gm-Gg: AZFdTZfNaTTBn2c7gl3jjF80+qqtKbFdD0Nq2M72ncD0rbQXflu4ZV0vqtMfsD7Bozv
	7vLe+h4BgsAQk46gP7gWykFWbEBbSYPo6nIy5P9uupcg9K5Ob55CKn7qyEHUXi3fjzHArQvzQsf
	Is00PBUWjO0vm33JyuRQtNyrjAzw8uCU3h9LMFqcXQIw1SQmcDiQpX/HxvFUJOLV4EMZp5x3z9F
	5zi1rfL/rnWlXLTaXtKvv+blt4AaXBsaIDANJ2EpAc23oc6T3WcbjWyFDuYuVkRD0CmxFqx4aZa
	f161FyYMbszezpbhOsKSpxPVobB0SibrlM4ISsaVQcMl2qZfLV91E6uEocwKhDCjzPR4xJOs5zB
	RJp4tcjJCYHRiRUYKf6wsWjO2zftXCt4AIIsc/6nWtqp2ZVC+Ktxd+iPBXxggMQ2H1XS5tjf189
	oY2ntQcQTfkvSPsEU1/0dzVm85WmlAWZV6bfG94wCrcvsR/DJRVFbydHvokir5eu+m5YMSnEdZ3
	gVqf0GFmyhxhurUK242yCJabX3FIMC2J+FLAweMgqOGHbK5yxhAbjI9TRBuqhirlrDHp06y7SRc
	EboagMzRIblWifdJDvL1drSTOwYTCoV5+f8oWNg8eNBPQPyDzPuP8GPBNisbM3Ig2ONYvo67D6f
	giPBmBEOulB4Fds23R+AOMY6oVg2Y/RAdBbyPrC1fmbTkPvb0sQ==
X-Received: by 2002:a05:6000:22ca:b0:4ed:5611:6f99 with SMTP id ffacd0b85a97d-4eef68e7adamr9143717f8f.19.1797839579710;
        Sun, 20 Dec 2026 23:52:59 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:59 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 48/64] ceph: reject delegated inode ranges that wrap around
Date: Mon, 21 Dec 2026 08:51:53 +0100
Message-ID: <20261221075220.308494-49-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_parse_deleg_inos() rejects a delegated range that starts below
CEPH_INO_SYSTEM_BASE, but not one that wraps past U64_MAX.  A range
starting just below U64_MAX then delegates 0, 1 and the other reserved
inode numbers, and async creates with them fail.

Reject such a range, too.

Fixes: d48464878708 ("ceph: decode interval_sets for delegated inos")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c9ebdeba0595..4ea5982ccb2b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -705,7 +705,7 @@ static int ceph_parse_deleg_inos(void **p, void *end,
 		ceph_decode_64_safe(p, end, len, bad);
 
 		/* Don't accept a delegation of system inodes */
-		if (start < CEPH_INO_SYSTEM_BASE) {
+		if (start < CEPH_INO_SYSTEM_BASE || len > U64_MAX - start) {
 			pr_warn_ratelimited_client(cl,
 				"ignoring reserved inode range delegation (start=0x%llx len=0x%llx)\n",
 				start, len);
-- 
2.53.0

