Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318882;
	b=v/lzQ5QuC0H2pEPLCUANqznqi7t+uIGO+HLtxrb5+pw0wdsbzhMeAN39lnufdJJck+Lg
	 +mmmw624smi8zVywtmdpmV121c7FpiaVoBlWhYNztH7mswAQ6nYocl5hLUR56o8I18VRF
	 nOX3uqTOdFWQXBeu48eryKsBm7YVFtLC1QD4zv05l8ltHyImhb3VxdJOvBnQXzwzsgI8e
	 POw7hGSk3m3yj9Gsn7gDoJIZioFuiuNze78itsCKML8n8iMW5AYivRxObhsWeMjLCw0vc
	 /foVdrXd7W1eHdyIDukDgGQEvSVFZW26mdGG92DvM5LU6s9vH1PV6Z/xi6qHelDP9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
	b=K1m4tr0MOtyX3hFv5r8DEnmmFMTvSdHIy5TpmbSfz8QLLF7jJduwztoqnmFXfwKRabYe
	 z5asv7Byyu8cnUSWXSf4NNZcysXg9rBMIJEWMgRu3MAGoLMvH2aZ+wqqrxMzsWH/7gJU9
	 d5bNCPA8O09g+Np/7B1bC6SIIJsrGXeSdRRAlh1BFwqhRLJ0Y0bI82MYYL5BQBW47w/nb
	 6xFQFobTrV2iHOqxWREt1AfH8vma1b70SBTAdp+m7ystktkgJXhPfJ/Zho/kC45xnVN5H
	 ezU1SRetKMWoX7KeTIF3TpsSGmIToAEKHwhQ/i8kFBOa42ktBaXVWusQWi1B0cL1yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IehCGEcj;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B33606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IehCGEcj
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-7044b48537dso11894316eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318880; x=1796923680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
        b=IehCGEcjKQJZQ9x3eSXzT/f08ZA8O/0biqMIUedeL/34cBvQ+Y8j24YXdZaLyRKq2Q
         8YJDlRUM+/baM/FwvQFNGMYtiqMNFB+KovL4sBvbs54wa7UTO79FXfyp8k/oM9DtOyAR
         jIFS91R/Hf3vjbIdJim3kndL8n6BLWiAyupt7UJElxoNeNsaNa37qHQ6ajw7lLEbKH/Q
         Jb0623oWN+LAbzIJRRJeT/5cSbKyun2IKyVVXqVBDqYloGuWr2V+dbg3NbZN2T6VhUov
         jOHt5aw1C0aMhVnJaLXWq5LwUd7u5owHy+WzFTHBXcPsP61vvS8FulNkCK5DK+wiRe7G
         5TjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318880; x=1796923680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
        b=TMrjSqncvAFgES9EPKVStuA4zNxeCJTin41Ye4EUqnIkf/wkGxfQkliJX/UmJNFkIJ
         0hb3J+JnDv1rFL2uAakUwkAXkCRInRTy760GtXxESO9qiVqSvn86oTkn23o6Lz6ueCGa
         ZLQSkhU5GU7IwQeMgmxpGqpFVbMDVcMgeWFzPoEzc3Cq50ghoV3yCNjykn+7qKF50dFC
         ODIYP8JOi2FiZvozRLeWBLlBs+SDAVlXJAjGk5owiLpqnZYydVRMVyHpAuKM6schiEQO
         VzZg4jQhUUntUtTq1hCRnDUA6B11C5jjiwGv35OkaWOcXuNzY+x8IdUZTDlmdzolhOxt
         7N7A==
X-Forwarded-Encrypted: i=1; AL+hErGgmWRYtxzBAsPxr42L5KoDvJTXVjSTwY5zcevuJtz1XmNN1np5zinZ1FeKoVHUiiqId4MZfpbqsZ2J4sU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HVRsEj7m2VxJ/qYTuuypT5aogujCT9UXz6HjctEHzzBnvJYTL
	OV9t6WnHayJRWYjJwZEwo6kJ9EK7v6IH7XvveU3c5bjHhOmDXRwzbE/6FUTzCrr30HZ/NvqftHg
	T0fjnLnonGQ==
X-Received: from oabms27.prod.google.com ([2002:a05:6870:6b9b:b0:49d:e3f5:f8fa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c2cf:10b0:71a:f0cc:94e1
 with SMTP id 006d021491bc7-71b3960c59emr26502429eaf.83.1796318879885; Thu, 03
 Dec 2026 09:27:59 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:42 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-4-irogers@google.com>
Subject: [PATCH v2 3/3] drm/nouveau/kms: Initialize primary_crc for RG CRC
 capture on GB20x
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In crcca7d_set_src(), selecting the "rg" CRC source passes
NV50_CRC_SOURCE_TYPE_RG, hitting the default case without initializing
primary_crc before packing it into HEAD_SET_CRC_CONTROL's PRIMARY_CRC
field.

Initialize primary_crc to NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE
in the default branch, matching crcc37d_set_src() where RG CRC capture
leaves PRIMARY_CRC set to NONE.

Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
build; Gemini helped verify the crcc37d_set_src() counterpart and draft
the patch and commit message. Verified by building
drivers/gpu/drm/nouveau/dispnv50/crcca7d.o with LLVM=1 W=1 (-Werror) and
-Wconditional-uninitialized; not runtime-tested on NVIDIA Blackwell
(GB20x) hardware.

Fixes: 6cc6e08d4542 ("drm/nouveau/kms: add support for GB20x")
Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Unchanged from v1 patch 2/2; carried Reviewed-by from Lyude Paul.
    
    v1: https://lore.kernel.org/r/8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
index 912f59aebe87..02db81e5c8a3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
@@ -65,6 +65,7 @@ crcca7d_set_src(struct nv50_head *head, int or, enum nv50_crc_source_type source
 		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_SF;
 		break;
 	default:
+		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE;
 		break;
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

