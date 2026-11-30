Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063231;
	b=gsJDw8OHaKQz/U7wV8Nw4AtcV6Szop4M4o45sTr7xvOskhKLGL157+C7iP+Hls0DKSj0
	 P47eTw62FKw0vdkl1nsgWz4rKASS8bRkTGA4IQwjKMzXV+Ay/mo/+XX0zE6t0PJYLkJN2
	 dv20XJVpRheSDxfRNW3ILWgGTBRbIE7xXLta+Kab1En0NwTJNVtl8/OLROZg2WueQcTLp
	 k4baltVW7e1senkxgDMTnWxwT4jw1c1HJe10YaxScBAP6unR8tNFyTVhT66LA+iTfjqBK
	 opqsDmbkeq1JcNe9oJEpizcr3LASOzhBp5/mDeOkAlBH4weMDSW0QwlaYS6jk13+7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
	b=hvrQ4fOCwpBHqw/lg9C5NXURKZ4ePm7f2QekaEuNyAQzSdB+dSFK5Ohxk0nrFvZPQins
	 qQESn0o+dh01Sg7dgxqztxYXvoH+2BKhJ18vtq3FEP1MOloHZUkop+8LzyxQufoDGoO4Z
	 cImEgJz0D90e4Qr0oy5llkMHtanRZIspGJtF7H/1kUAIMcvMU69gYSUPaBZghhVmm3+hz
	 4QhAkIzVX7gEafOT0epqS4xs336Pp3+Z8as52yGZ7yHcgLv/cUUvTtBXhm3FN0vFTvG9z
	 MIacSpyNOJ0yyNFSAkSCGtuad5MbWTc1M2fJfp+k/6JeGofbiG1lXBzdfo392yez9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=LQT9FT78;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498D8606A696
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498D8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=LQT9FT78
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so84499545e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063230; x=1796668030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
        b=LQT9FT78/ICHVDD1LC5+JzjwXw8VW483kuRiW7egBeDwmoaGUX3sH7FUwhjO6pY9Y1
         eqtRSiiMZv9SVlA/Fx2pHfixWiZZsdy+Om4eK2R+HGsnTcrsNAqiu5lFyNZlIBMpRBKd
         7q5uAZ2j46pzFQndXtIffn0dqogFqUsSsZgnZEXsPERqP85BL/vX35H0VxPOx6O+MzgR
         eswaQM+DwC95sQg1N6Yzs2+GCLyYb33Oc3wKlOXwlwuyCRxA5noAOLTJPaqPzm8ptJcg
         soZO+OWB6YRYOKZsIquODFLmIrn+g4o0W3CCTkNGZTFLCLq/e/RuOjNKinFQncq9oG8X
         UZNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063230; x=1796668030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
        b=0T5IXGev/LYvM3Zk63whYsc610cDaLjApIsPN7xqRPnKKfU/r0aXzMBzbPaQVDmjAM
         6xvb6Go5fqMQuTjFSEZnhN1Tz6OHJM5RMZf70ZNIGoK8sWOOT2KcoXOsnNZU00WB08G5
         Vy3NWlwchuYlzc8LuNM7FmgBXaWhXBGK+oG9ostSvNb2HuFzeBGtZ7Npc5wFMslBkTE7
         M/GzjawbR1b7USvWh1HQjFOxKJqg5YgfvNjGxkoKfAW+tzJDlenGRVBlFIoXM2z2iO8f
         RfqRtxGXemHhISIEcIdiZ0xuKNuu34jqCN5DYmTEdCI7OjvaKrveCK4FMsUVtzCb2jV2
         pi1A==
X-Forwarded-Encrypted: i=1; AL+hErH5rFYirUa1cD2YGQSUP0GaRrB93QIzWYcm362xFYWJx5aQNjlL4ri+SoBLG6FDJTiFW6Sa88eOdVYX03Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xN/tjsSwrcxlBOzCxQKXeP+YDAVYUWo76fFk2X3v5Kc8JaX00
	NQAPF9pH/CCrVU3gHhXaLqosb8j5tHYrtB5p4b8bPBDqWzoUksQtsmtTp5UHdScfKwg=
X-Gm-Gg: AZFdTZev4MNQugQnel9QYpS4GvXEpwrVKEUzfbKd6gLTJP2ZN/TU6P1umlV1rWGFwHG
	xKrSD5nUwphAofDhFNuUq57UyP94sfvu2Ced+GxkayKQv8R0tdH/hQevlv7oYX/utMqb/sr31qB
	MCa9y+Y1h47tGqMJVGTyiIfYtJIE/cy5/1NwTMW+/zEZo6C+zPe2dXErYznodzFjeFkZ+l+SbOz
	xC6R9aneRVI8ToZemZscWM8w6CQ4EVlWWMPdZBEitCJLFR7GlEY6dxTpTQoYlmq3MtVq7+OEX4u
	W9G7Hl1TR/MasxFNdpUxG+DXteQX3qrJIf0zQgllWQHwPdlYtwlC1k2KRsBvK5wtK7S/WRcNc4j
	nWbTrspCJ5FwW3gFFjUSRrB9NqIf/vMwdbobm69KXX8ZL2CZYtxeuW8B7twVCanHNavhDYkAACQ
	4wEWVJSz9VEFx7LognnMLt8WRfQ5TuSWIWTCXGhlfVhXpNWzeeRbdxhj4QcjLxcdneT9Zrk8C2j
	LLVz6LE4IVSGASzczvrYWGJwQ6pyVZh9WGSUhcCTJakwICeazY11J++OXF6b2PssdFhYvIZyShx
	cVelrWcFksnK2MmZiow5pg88MwgFQh1utzF4jQqB2mywgWNR
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr692948395e9.33.1796063229743;
        Mon, 30 Nov 2026 10:27:09 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:09 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 3/3] dm era: construct the target suspended
Date: Mon, 30 Nov 2026 19:27:03 +0100
Message-ID: <20261130182704.2728591-4-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

era_preresume() resizes the era array and commits the metadata in the
thread that resumes the device, and starts the worker only once that is
done. That is safe only while the worker cannot run, and nothing makes
it so: struct era is zeroed, so era->suspended reads as running from
the moment the target is constructed, and an rpc arriving before the
resume wakes the worker alongside the resize. Both allocate from the
same space map and take the same metadata block, which corrupts it:

 device-mapper: block manager: validator mismatch (old=array vs new=index)
 device-mapper: space map common: unable to decrement block
 device-mapper: era: metadata_commit: pre commit failed

Every commit after that fails the same way, the target reports "era
Error", and the writes it tracks fail, which takes the workload's
filesystem read-only.

Userspace gets there without trying. multipathd asks every
device-mapper target appearing on the node for its status, over its own
uevent socket, to learn whether the target is a multipath map, so a
target is asked exactly while it resumes.

Mark the target suspended when it is constructed, which is the state
start_worker() already assumes it is leaving. The resize and the commit
then run with the worker held back, as they must, and a status query in
that window is reported busy rather than served beside them.

Fixes: cca2c6aebe86 ("dm era: only resize metadata in preresume")
Cc: stable@vger.kernel.org # v5.12+
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/dm-era-target.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/md/dm-era-target.c b/drivers/md/dm-era-target.c
index 29b0602e7849..d40a98169b04 100644
--- a/drivers/md/dm-era-target.c
+++ b/drivers/md/dm-era-target.c
@@ -1557,6 +1557,7 @@ static int era_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 
 	spin_lock_init(&era->rpc_lock);
 	INIT_LIST_HEAD(&era->rpc_calls);
+	atomic_set(&era->suspended, 1);
 
 	ti->private = era;
 	ti->num_flush_bios = 1;
-- 
2.55.0

