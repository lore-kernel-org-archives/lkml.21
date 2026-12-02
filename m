Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200806;
	b=2F3sj0H7BCYFEMHzD7VyxbDXDXdcYv8Z74roRVf8nhsOxSB4fevUBMjQl1WSu9/4a9gv
	 fklB3KyhNYuqJWYXGLlo5GsLl7Y+EAJjN2YX9vYI9eZ4JI4ztKhuSXyXyJ2cYOQ3uXiDF
	 8PIjwvctyZvmEB2W6vmibPaPPxpcT6Hp76ldHH6vfJJ3CmDNfnkJROHv8AknyHGENeTIN
	 N/yF/7G7H8tpXqFtgYx5rCwNgN8HZfkphsgatdYgJ3DFZjjmHpTlg2tyOP1YMWYKQV4hK
	 UCz7UhwyjqhhcFmSFRfOjY5fza5A0c7kwjC2oGZ/EsJ3EwhMcevny6eQyRhgDXUiZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gJjiuO7pW8DgS6eHXfVlAu0sOhy1aTABUewxbKzL6cU=;
	b=4+7DvAFxRyPZp7wjwLmHm8YIQBWsMoO+X1NFKsTRBTuKVFNBrbaAhWjME4VZ9H9ol9mE
	 5hSGIMwBdJ1hlzl0EhKI8/+/Psv3OWk0Tgc28QLHAqZ6BY7EaveDdYLAz+MgtH45moCSc
	 3MmMBJDFsVyRQXMiWBE9yS6nY8EwgMq6Rn4e4gR4Z7AH4KyUDRVDXgH9wG+eASawHwxfb
	 78p8qv/u9d17I8iFZgfYrjHlvLwrfNpVyNX7VxIqZR6zBVGpt7DlR6T+SXWJU/7uUQb3Q
	 teCCJ6vIl++gVuU8QbLka0fBhL3R2tOLL6E4WOibhgHDWRTR5Le7Hw7T76J84iilWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHlHuWej;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021C6606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHlHuWej
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so22062778eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200805; x=1796805605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gJjiuO7pW8DgS6eHXfVlAu0sOhy1aTABUewxbKzL6cU=;
        b=sHlHuWejzmmDerhRwtREBKiz02EWNJoLoeFaGS0BOFgXDgXV8O41usT+VtMKyzkJem
         IVjzIMCG1HnJvyHf2T5Hc1MatAnK3/y6D1nol18+9vuTa9DpI6TYtjbYv6j2bpry8QgU
         weZ/XIhnx6N/Q+kngSs29nRKyt8ik+OsInVGD70jcwxR43BWyXa60CxcWlLh1Dt19B0p
         U0M+3bhLEnsg/8sw0M5snno3gAdk1a+3WNOiE3rep8Adjb2hwUpEnaeNxPK0HU2Q7Lu5
         My3mIoO3RhM66pq1GYk/fieRlVkX1nUmBFjE/B2NTVrV4UuLFI9qhRBdC6PAAAJttgGO
         KUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200805; x=1796805605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJjiuO7pW8DgS6eHXfVlAu0sOhy1aTABUewxbKzL6cU=;
        b=BKuJMfTgaXa0DMsPNqqiiJznd25AVL/55tWUvjSku7LNFK98Kv03WICv7Bmrlbd+Lp
         8456itBnN61/lb6Lw8pvUaSLZ2D7Jl5GZQCfSdhFF/Y87GTz8mDq5PrbJuq9fCwFATmT
         W9yDEL+lD2d6/cLFZXPEsRzpNuK7hGxH48ze2po/QYCFqQYl6rdAZEyqCVk59NuJinM2
         pyNBTXlN7h+xZKNf0X7h8oOEhHSbVmgAH3JJJHfn+arb1HZoRu8K9Iu2cpaXySYq4WPE
         wqQ1kMU5OnIjTBLQq3F1VHvLSmN3/xqQ6pfrIeDKDaxxIZZDzBlyiaAUCi452lITBBUg
         UQ5w==
X-Gm-Message-State: APuU4Z/v7RreQCnAWBnIXfXrWCQKxKFRG77fy3+Vdcli9+H7QykXsr2B
	4UrtfpsTieWX8pzVT9we1Qv8wxpyzfdhOZPJ72yqLt56AKOPTJCibTC7
X-Gm-Gg: AZFdTZehWANty+zXzQFgcez02QuKaThB8EKHNR4FusEhNvLkF9hk1k4FluUT37wy6rd
	vMnhE4cwwHFdtr3auplLC5AGtyodEp4f/M9pJt11KzCaT0M4k7yST97JjzEdQELyomOna7P55az
	/V1Gj4nIeFXvn0qlODb/59QmwlEBhaEcFTYWeJxE+F8JHi3oHao4iH0Uadwuc4lE+xAoV0K2aZ7
	cDSWrdl5/nYoA8sk16Gt4dYy4cH0N/1e7L+jJgoqYMbH5GensJYLM0bMIuYMEdh3JH+qHQRvzfY
	cblVBry3GxjNBceJBxw85koyPyQE6GlW/x93KT4Q3qFKdxkqx3Ui84IsEODZ4Euc9aHmHoZfkyV
	94T2H1JhFGZa0GMsdBcm+kFOQKR/fCXmxoyCsN1IL2J7TzyXntLzdG8m5eUdh3N2yBA0hUrifFg
	7WsVMibPKsYYWhAXJF/lbRMHA3D25ceu8p8Eb/SrMUDMZGwtLQcLpkLCM1gFy4JSTWCUWu/Y52H
	wR5VQE2zN3tYPR/TmNiXG8z7xvtSRT/8zObrGPQU6X88JJdgDqe0luWE/SUYDosSZ1waio6uOGR
	cgeYPpMcXUv7Sj/9JIMHmF++zZd9yKKv8Tah7uX5cqq1AFbrWIt6Ht4FVHmEQggUhf3rAwEuQg=
	=
X-Received: by 2002:a05:693c:65ca:b0:386:b826:407 with SMTP id 5a478bee46e88-386b826061cmr30112374eec.20.1796200804950;
        Wed, 02 Dec 2026 00:40:04 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm81144479eec.18.2026.12.02.00.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:40:04 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 08:39:16 +0000
Message-ID: <20261202083916.3399-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The shortname truncation check uses '>' instead of '>='.
As a result, the warning is skipped when the source string
length exactly matches the destination buffer size.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/acpi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/acpi.c b/sound/hda/controllers/acpi.c
index 8ec7728ae81e..957577bb6566 100644
--- a/sound/hda/controllers/acpi.c
+++ b/sound/hda/controllers/acpi.c
@@ -136,7 +136,7 @@ static int hda_acpi_init(struct hda_acpi *hda)
 
 	sname = hda->data->short_name ? hda->data->short_name : KBUILD_MODNAME;
 
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_info(dev, "truncating shortname for card %s\n", sname);
 	strscpy(card->shortname, sname);
 
-- 
2.55.0

