Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442708;
	b=RJLwSGAxUoEBxTubc3Hcw6+0qTQNPQt91k04EjOJ/CTbvmy64KJveiuQ+lDhiDZl3RDx
	 cE9PSDqdfbSYoAR8UN1GBRzR07ytjHxedJs7/8up07j2KhDYPx6akj+IEh8oyshQDG2A2
	 NcCkRVK6LzE+lCXKv4lZhXVg7sboL2mPI4vAF4JvEkgMsZ4VpzSBbWKl8CjQnE8xWrWMG
	 58RSLCS4lrDlr1XNRWdk3sL8HUjvWPct+lkWvZEYo3HM9qj8TTZiZnotU4AS+7HEy3lZR
	 G6rVHk6erSmrmTBHSs1fWuqTmPhk96k+LPzDA93TWpFo2kiwewnuyebP4/3eAZYGwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
	b=n02AFJK1uhk0LCE4kGf8lt3W01ofeyMXrjworoByjsNo3Uug1uaVp3v3lsw1Bw5HLuzF
	 Xz75suFKut9Ed8gkVMcwQ9wm4kRZv60lj/jQsk/wb9M4sKPGwfL7IC14PnBfcan4Ez+IP
	 lS9SLJKw3iYI5bW7f1x75NRBVjaOGL1jLouW5lL0b8Y+zdHiDw4TU4I6YVPbImWWOPBh0
	 5aE03xEvVbiRbGYgxNgfKbqaJSFQADZPm1BDO9qd5NSltCMR9RvNOwDncqVTDgiPC9+bU
	 Pol/6OKO9FM8rs+vnwRJvFtGx/wqoDdMKu/E9eGAnIebyHj3BVKfvMNH8UgYHWRlNIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhMqd8h2;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12F2606A689
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12F2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhMqd8h2
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2565495eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442707; x=1798047507; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
        b=FhMqd8h2f6hNqavovW9LByuL/TBUxYly+531C1ss2roupUFoYgRMl/b6OrAxMebSYa
         1tqnpyLb3SVQSozbBivjBRrGRyxKffzGLB+69keFG0bGBqphN00sdkBnOTsDb8KYVO9f
         6w21rS9Z4tGhH69M2tZRWqMKYggc+SIymkXnBPyeME0AKmm5CvXlIpv0DQLMmk4K4yEh
         /FuQpNOZBZWS5gJD+34E4LUDVJO/an08bW7jf8V2PBHIudviBT8M8e3rgqBlYdy9UMrt
         8qMAiI0Hv4Rx+15Vmp24X+wDDujCesHLBBtf3AUyBwd9TQHBazALSQOv3cTZg1cjaDiq
         gpsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442707; x=1798047507;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
        b=Khi0NXMjAT3ZeiuevgQyhCO866aSoO7qK7uHaPRrtQMgEFsTiUA1m4qL7DEtWCt7vg
         2FTtZGF2fM+8Cp067aVRU4DN8Jt8sMPyR/9QgmML6CN1tR2mWklhXnWD8dC0thLLWqB/
         01lrAwsT7y2c1CN1z2IwYb7l3ps15rOpgOstMzYx3I/IYMd0gv/aD7w7PToClgYv6DzB
         VgCI1fptpaut+aJi+8L1+9pzmJIYBijrRjCWJsOxoyyBN1P5xUd4+/on+vNaBfhjhdbK
         GuF4yISSNpaGxAIfgEf8FaFEIXP7JyD10wBDUCES/qj6XZI37TSpqAkP1Rj46/gi5z5b
         rRHA==
X-Forwarded-Encrypted: i=1; AL+hErEKchGULfikA0VbYH6TjOlXoxKvQOWo46pn9wWE1K1sfWqNAak3vvbbIVPl9gUsVxOSLbYZxPx90gEOMrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpYf+eZigtVDwNRsNHM7h1xhf4bKZVJzxIFRwl+Ztbg40Py73V
	yCJX6Dq0oUuHBRkzvUG+6U3a3I+PBNoXQyYIys/h0OpBloxEgNxQUz2nLjloywjcWxFuBtYJHcG
	LsQ==
X-Received: from dycpz3.prod.google.com ([2002:a05:7300:fe03:b0:387:4a1a:cd69])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1913:b0:386:9ba8:2864
 with SMTP id 5a478bee46e88-38a53bcb67cmr4796591eec.0.1797442706613; Wed, 16
 Dec 2026 09:38:26 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:19 +0000
In-Reply-To: <20261216173820.59433-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216173820.59433-1-elkin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-3-elkin@google.com>
Subject: [PATCH v2 2/3] media: amlogic: c3-mipi-adap: clear src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

When media_pad_remote_pad_unique() fails in
c3_mipi_adap_enable_streams(), adap->src_pad is left holding an
ERR_PTR() value. Although the V4L2 subdev core currently prevents
c3_mipi_adap_disable_streams() from running when enable_streams() fails
on a single-pad subdev, storing an ERR_PTR() in adap->src_pad leaves a
poisoned pointer in device state where disable_streams() checks
`if (adap->src_pad)`.

Reset adap->src_pad to NULL before returning -EPIPE as defensive cleanup.

Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
index 1ffb54221b5a..ec8d3e7ef967 100644
--- a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
+++ b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
@@ -450,6 +450,7 @@ static int c3_mipi_adap_enable_streams(struct v4l2_subdev *sd,
 	adap->src_pad = media_pad_remote_pad_unique(sink_pad);
 	if (IS_ERR(adap->src_pad)) {
 		dev_dbg(adap->dev, "Failed to get source pad for MIPI adap\n");
+		adap->src_pad = NULL;
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

