Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318873;
	b=0zlbicnotKnL3T0TbH/eCihn4wHKzs0y7nGXzqPF9GpPQau1DAGU+2N5Pw4E84BlBEHu
	 ASpOjM+Xd4Xt77KIK2YPj5J61uDoR8kqXmRVH3jq/rjaeG9UmHL8kct1J2TtKjlhnjFSI
	 B+GdSlQ16RYHmTBNlJaub7RPlI51M5fHrPy1WO+oO4SR/EkmeWme6mymVvO45ZRja/Rs9
	 6j6Nxa5YwHGBTvy79U/fQM8cV2w1nGoDSLs8Nhn8+KL2xe9BvnV7q7lNKppvNauwxYbDr
	 5QpljTIOw4gfUy5Gko5CPIY7U0w4ssnyLs3a2nFQEZFm3j96D87RCboiK0GwYv6anVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
	b=EUGoffBLuJLJdNpNXvkdA5B5cPZQaxxNBEXP71eCMaKTxgejUGyHrS7XtucFphvAk18S
	 9LQHXsv+QY4iwu7sGOt2by7C6c2sYA+FMlp6FeZcCWGbccVgzLmcwzC3gBBjn8FJt2zUN
	 kOFwbVlaQws8LaWcd0mqTjZ0ukceDzYUgyzMKRMG91d4cD73bBqgdpQggAupRQmIC+Tza
	 iYaj3GI8ZS+R9iZiwCnoCQUAXm2xxxJ1PIdopeEDxiHSb+sfrmPkenIW3mLDr/794QBtR
	 AsPvOkZ7DpiLAZMDCoSuMHTGhtmmcgcAhB3CWbrTHxtQuEb7d+szbN75e/1dsoQ/COA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpkNIvKi;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4CA606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpkNIvKi
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so18876311eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318873; x=1796923673; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
        b=HpkNIvKiQBjQUpXpiswIQGdKJQkGvSEkQ1btvM5LFKtgLdqVDYPe99JyNdLJIC17cX
         RQgz1pAIEojioiWUXl+qDYjT5L5Xqw4xFneScORujWEgDVGTBAWYk3iPLYoIlYNIwJrk
         zR9lC/vJNqLTGtGK3nMb8zdy4cpl8LxpVjmHHzsHIfFjMHa/MBSAkCYWRhBT6/NfAlgj
         EtsnwAW3BBm8urluzpDsikY0Lc+6n+O+skRMewQwZsR9EnDj+E0M8E5wlXroT5A1xOOY
         hA7EaXBE1RMbxM2uXWaaJTQn/nH8m759yOB8pbGpp/CXjr48jX6gcaZbYyT0jvUbD1o6
         vQ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318873; x=1796923673;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
        b=kGRdlStRQZCEiXCMszIkI5Js2BhI9A8huToRZSVm0CReUWNnolBCIetwC4oGJtgPM9
         gSZoWOVi6ii4gF8O7Bzyn12/nrVSkM89zMKhogjX1IXnGUlwXObP+0YdO2V//YnucBpw
         NYkLQEBNhuW/dBoxjIM/OZNY/LV0oViH/k2KbBhy+9nfIBycHNxO6G+JEmPLihKLpkhC
         6SfFwZESrXE45Yea/z6kXIu/vJczNlQoouT7UENvW+C6+PPlc9AQotCV4JNrTPWWWan8
         cPnPP7dIGwC3uGmRamJmyOmxGIEvB4Rl4Iz+8YznO5vn7E+tchCcH2Otfh0GmXy9RFYb
         jYIQ==
X-Forwarded-Encrypted: i=1; AL+hErE0irn5aoCkbuYV4PpIpDZvy8FfsyiNhwsW8f8SMut2uj6SBAOIhh4gCIKaOr2ShZBfUeN+rqZPUum/dcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+32HMFDS+YL/GPTlANkQjCPMNGhoZZ52403keek2SaI7l8ECoJ
	DVnL8pUR645+0Gy3DaE1XHzjGGNTA2C7ikHLTOQ/7lIHj92KoM7NqyzieekCtL+SS6l2wLlwvAv
	iTPGWmwi42A==
X-Received: from dycnh8.prod.google.com ([2002:a05:7300:ce88:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65d3:b0:387:435c:c225
 with SMTP id 5a478bee46e88-387435cc4b1mr2254282eec.24.1796318872002; Thu, 03
 Dec 2026 09:27:52 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:40 -0800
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
Message-ID: <20261203172742.470932-2-irogers@google.com>
Subject: [PATCH v2 1/3] drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In nouveau_connector_create(), the switch translating nvif connector
types (nv_connector->conn.info.type) to DCB connector types omits
NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
handles DCB_CONNECTOR_TV_0.

Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, matching the surrounding case
formatting.

Found with Clang's -Wswitch-enum on an x86_64 allyesconfig build; Gemini
helped audit the warning and draft the patch and commit message.
Compile-tested on nouveau_connector.o with LLVM=1 W=1 (-Werror) and
-Wswitch-enum; not runtime-tested because NVIDIA GPU hardware with a TV
connector is not available.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split from v1 patch 1/2 and matched the surrounding switch column
        alignment (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index cc3caf8de64b..d71a920f0a3d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1394,6 +1394,7 @@ nouveau_connector_create(struct drm_device *dev, int index)
 
 		switch (nv_connector->conn.info.type) {
 		case NVIF_CONN_VGA      : type = DCB_CONNECTOR_VGA; break;
+		case NVIF_CONN_TV       : type = DCB_CONNECTOR_TV_0; break;
 		case NVIF_CONN_DVI_I    : type = DCB_CONNECTOR_DVI_I; break;
 		case NVIF_CONN_DVI_D    : type = DCB_CONNECTOR_DVI_D; break;
 		case NVIF_CONN_LVDS     : type = DCB_CONNECTOR_LVDS; break;
-- 
2.56.1.911.g883d8bcb20-goog

