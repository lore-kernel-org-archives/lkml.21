Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318894;
	b=XJxu9WM74zdFHNaIarAooM2kf/bPV7XYHiPAHioR2isc8W/z63Kwyg8/GcaOOocS9Hrj
	 LEVFwZ12rSd59aYOAnVufrlTjyXYgI/w1ns3KohoDdTY6Y+sSNMKGjZIljOsEs8HLr69p
	 3iSkaYU2ubMeOSSSGZBUtdMnrBE9omMnVepwbgf6unZebB96HPI+IBmH41sf5FD1SSUNd
	 PZXciuB/UUDjx8eHrOwV6NIiSQziIDpjHzqhvvfxHTwOaZUS+Ok+L6sw8NKKQsl13jiJ5
	 wrGJSgAFrlxTuO3DHPhfL6EamC2yA+nhtwphiaYi4wYqP2j8NVWo76qXV5tY+xBRL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
	b=TKYZoGe44QUSZKQGHtS5QC56SEqhxjXpLhS2ug+3mlacpbzmQzhOygFYqlhEGG08nURz
	 vDdOEuvaQpxXUw+B0ZBAccr94kmnxPejLTG9vIEkrq0j2GvuzNLJbFLYVKRhp3njId/tq
	 kGVAKY7N2LAqQlRohSdt9ZsLUX7l3mWCm6zS+oJu+/qrcLrmqewOY307vevaxWVNisE/i
	 4V7H1FwQIgI0M1945zLq6y0nlHeAwu5xdsMoyrrK6uMIP+K3GsW5UJKPEAmR2HmrExVR4
	 k7NbGonMosQMZBZiUJdBng+c8Q1cSx05pKkfGbCppNFOU87hBjjg+nUxWNmM5kXtQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjAVKU0I;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBC1606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBC1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjAVKU0I
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so7215c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318893; x=1796923693; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
        b=DjAVKU0IcohQ+NTc5CPTSj1cMMU+3EFIeY66Y1QuiDrwJSDb0K+pdZnsYYATvBToJ3
         JQJLASXLwc6ucJiAK0Itak5RlSpy7uo2E+huex/6+8YSoo+xQdtO4R9rMBTh6ZzGFcvP
         Y1AwJFQQPFtjDbA6VY0x83LSO8xymVGO58TiYMFrE4Ys6mD4fe6aVNao7Fi/pyFPsNC7
         uyYdce1luG1plRY3p4gjvb+Psw3xe8D6AclcZMFIGzO/5cPMwLnuP3goUuQhYYkdZ6hp
         UFhgJ4bblVC3xL6pGccLj67qCN2uX3pEqxmCa4KpeZqIYjBXRKLj2VGM3O7MCyu+Svst
         ravw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318893; x=1796923693;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
        b=Sg+FS62g5N1BlBR35Hg/X3nNnJxzee+QMVOfY+Ukf2XAiJAREK3/LCBM7khUkfs9En
         v91YORzVo+MuqFdsFxt6iOA6M/ld/284IPwls0esQMNbgul9QZxIHwkXd8UXovzSb/Xy
         QLZRokPFx4XCVTOQHwN4yAwPTTq750CKU67zXsrrPQEKx+5B4Xw28RamC8uq2SueiZ5v
         PsuW+sp4WgwNJNLT9NSy/xHu6YD4+r5eT0iz0yo73Vdp6eOmStJwYGACmzDCZw7VLWer
         cHUCUkqs2T/bfZxy1hwuyXIbvPdnqhjDtsDdh5E3wQevWtpaj2Y9uWn8KKpjP7OHCVH4
         XKCw==
X-Forwarded-Encrypted: i=1; AL+hErEvobFCtoZUES9+DhSEz0iyEbq23nYQe5NyIg3dH39kf/JB8USVegxdOBq9cfyHktAxQRDzDzj5e2c1x4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8t+8RicmOQ8eqaK8oI/yMkolUPIz/eJpKlZAZxqOIntliD5zmk
	q+AdloH8AQMJxrZ7VMKsUTwD5TfBU/xpIhky2DO/GJvNVboCzWlt8TYT2seW6qEvRxKPRzcj5nO
	8mcvgi7vHNg==
X-Received: from dybme3.prod.google.com ([2002:a05:7301:1883:b0:381:fb4c:34e1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d941:b0:381:3a24:1be2
 with SMTP id 5a478bee46e88-3856fd5d566mr45504725eec.13.1796318875089; Thu, 03
 Dec 2026 09:27:55 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:41 -0800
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
Message-ID: <20261203172742.470932-3-irogers@google.com>
Subject: [PATCH v2 2/3] drm/nouveau: Fix error cleanup in nouveau_connector_create()
 default case
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In nouveau_connector_create(), the default branch of the connector-type
switch returns NULL without destroying nv_connector->conn or freeing
nv_connector. Both callers (nv50_display_create() and
nv04_display_create()) only check IS_ERR(connector) and immediately
dereference connector on a NULL return.

Clean up nv_connector->conn and free nv_connector before returning
ERR_PTR(-EINVAL).

Found by code inspection while reviewing Clang's -Wswitch-enum warning
in nouveau_connector_create(); Gemini helped draft the patch and commit
message. Compile-tested on nouveau_connector.o with LLVM=1 W=1
(-Werror); not runtime-tested on NVIDIA GPU hardware.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split out from v1 patch 1/2 (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index d71a920f0a3d..1e2ce2b46ad4 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1404,7 +1404,9 @@ nouveau_connector_create(struct drm_device *dev, int index)
 		case NVIF_CONN_HDMI     : type = DCB_CONNECTOR_HDMI_0; break;
 		default:
 			WARN_ON(1);
-			return NULL;
+			nvif_conn_dtor(&nv_connector->conn);
+			kfree(nv_connector);
+			return ERR_PTR(-EINVAL);
 		}
 
 		nv_connector->type = type;
-- 
2.56.1.911.g883d8bcb20-goog

