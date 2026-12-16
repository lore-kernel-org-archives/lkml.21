Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442707;
	b=Gv5BPS1GVuEqdX39GQ/JV2byoxp/9eFjHMOrQspe2yhLR8oGqOgkxKTXd426dfeHfI8h
	 qJWL7pNNKGvsdtsz8kSWMfgv1JIcBhhvOu2JqzHpBlUTQvaLwnRcoD6PdrLjEmGWJbMLH
	 rhvE42s1I9SK7cIIGJPu3uohvRpEawve9mjSJwAWHeSkIi0P7KqSz/VvRGMp5QdWuxSYJ
	 bu4TgcD8EhSYklT+XonrdvpkJ4pAeXDiTl1hzZJ6XJ4SH0tWn2/YLyTm7L9XxpDgJXnu4
	 wG3Oo3GL8VjxRbp+P0fQfS2j4Vl0B4ixaPMO5fbNp85AZ5OoT++U8NCu7SGqd9yOFog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
	b=SuozwpibXe7gS6ATTrpxczXQ7Qa3DhGwIZ814i9xTrDjfzISoVr9O+cTEeW7IxxTUSF4
	 3hIkM11dLd3MI6C5u21V9QhpQUr9NoU6P3XsW1cGTNbh7CUfUWy7mdGGXk0mD/BSQ2Beh
	 P7DSwOpK9uD9PzQfMiyRGJmnILd9EZMzxJidp0mJaXRbpQKjNxLo20RNYgyND1+AQGKiL
	 PlJ6c503ratS0u80YUNpJcAiu/QxuqUg2iwXrNR4NIh6zUB4yqwkOHRDtfngu5VZZKACi
	 lCCQDvt+XqbyY3oYzloPf04WhKjH+PD6QUXC+HtQkBYodXtzAQktUdTffrHzBX05cug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hy68IDkF;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDF1606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDF1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hy68IDkF
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-865ea80ea82so2399055a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442705; x=1798047505; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
        b=hy68IDkFAbMGjo4DCgetU74FOAx/wp7s6jpm/+0NKx1stUHRQkhga8rQhxA6ILM+WP
         b8hvFj3QiHfYlkUNl/pW2v/llTEZfyvWba3IziU+NbJW/nsocjp8nU4+1yLhX9ugijnM
         GNsB6KZsdChZ0q3itYq4Cunw2HAf0DIoD5IboajKgHa4LN2zTXKX6UDeNu8J7FVRlhXo
         A3CQYEaX2zQL9apQjblAMgmKxp/ZVkkxD8F0aP+XhzzQuor9JaiO29lkgBPB6sLOqrQG
         h5foDPAm5K7RSUcwHgFzIKvWNkBjtO48E0ANUDnpNQQm/roJVus/KHExC9icc3iyn3i6
         qfpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442705; x=1798047505;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
        b=11U8O8WRFqhF8sF2WWnadiUD4kG4kGlcpIzCGqz6rQro7ZXCiXS8ENHigOwbdAv5Tb
         nCV3S/5HRz0z4Cab4eurW/7vLUXVuucEJI2hI0zzBSUneteh7QCDWIE3NpVaoe0vCCtx
         RnLZ7HRuLyVmw4+nwy6c/Yk+hGVGHUMBkeMBpGgDFbDU8xTsW3/BvPnJ+gI0PcnUvPmS
         JI6p9lg0bPyXxIVZPQ7aRnw/MtUosk5G/3aISBqbwEk8iwVCgb+q8xkErGcnz4AORNyz
         teKFkL20S84mM57JsHK25LG/aDj+eH0T/6+foS24odFaO/7t5vqmOOXR4CGNsW9TFpgM
         CwJA==
X-Forwarded-Encrypted: i=1; AL+hErGAqfdRU56DFS5zVtSkqujB+k5PwUBwVB1gye7sWaPggkN5oW0l2atj+k7SLbKxiSuYNXt3BIdf7JF8JbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbUKyl7Y6KJuoyBZUhltRW79Qvdd4Svi4BCidP7eHrYbMn5YMJ
	DbwPRTGQ+ffDXO4m3NP2s3Zyvf712zBKWlW4uEpL7QDgqlzlE0kxa8Xu/XKisArOjM5u7zHlQiw
	2tQ==
X-Received: from jacp6-n2.prod.google.com ([2002:a05:6638:e186:20b0:622:24d6:7d27])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c8c:b0:703:10f3:89e4
 with SMTP id 006d021491bc7-71f6815154fmr2699889eaf.42.1797442705051; Wed, 16
 Dec 2026 09:38:25 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:18 +0000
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
Message-ID: <20261216173820.59433-2-elkin@google.com>
Subject: [PATCH v2 1/3] media: amlogic: c3-mipi-csi2: clear src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

When media_pad_remote_pad_unique() fails in c3_mipi_csi_enable_streams(),
csi->src_pad is left holding an ERR_PTR() value. Although the V4L2
subdev core currently prevents c3_mipi_csi_disable_streams() from
running when enable_streams() fails on a single-pad subdev, storing an
ERR_PTR() in csi->src_pad leaves a poisoned pointer in device state
where disable_streams() checks `if (csi->src_pad)`.

Reset csi->src_pad to NULL before returning -EPIPE as defensive cleanup.

Reviewed-by: Keke Li <keke.li@amlogic.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
index b5e59e810e13..c261daef15b3 100644
--- a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
+++ b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
@@ -426,6 +426,7 @@ static int c3_mipi_csi_enable_streams(struct v4l2_subdev *sd,
 	csi->src_pad = media_pad_remote_pad_unique(sink_pad);
 	if (IS_ERR(csi->src_pad)) {
 		dev_dbg(csi->dev, "Failed to get source pad for MIPI CSI-2\n");
+		csi->src_pad = NULL;
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

