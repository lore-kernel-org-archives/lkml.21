Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770221;
	b=OUKgvFOwwnu/bRXpdU0SLyDh3rrTtoOTTdE9EvuO/tsHcOwg5ETmSx1UODw9V5XXGMJo
	 TuiL8TrGHVshZPrAeVT3FutvqEtYuHVdNcbmi6yjb5e3WsZtUViyV41lMzvk8OI2WrIN5
	 Xtt1tx4GJNWOQYMd/1ln648fcdBVc1WIKt+v8F+jeAHvLWoFQQq9CBqanw6GVL0nRdU4b
	 EC/atT+J1ZtAJiTZBlyePXbaltBt+chgxlvHZutv3838sCml5bUuhfwlMhaK2BTYizups
	 gWGBCguote6RAvhSxOq2lGM9hYBALy8wWL2lINml2OzV/dg3xgifN0C6gypmfwZDfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yYScgUJOidqmHPUvGiRy+njnBaQSCit7kOdo/iBgRPA=;
	b=uiltqRAmEoeIPT8ePFwvvlKpP7pN4y2M+DWlT3hSQow6UOsD45hn3A1iV+NxeTFSPsGZ
	 AOtFXnq3f6cUDpgAVMIePT33bQSeJOdUDDzgcpgA2rlZgBgsWytm2SP0M0Ho0B6ZRsBzY
	 ryHhnHDAeUuD/jtFRKQPhGsaOh7L++0d4L67OUFQ8vxkKhSoGIBxuWbGeuIPPn09Zq82D
	 TW1GoXD25y+VJySBZeQoyHC3nVu2lQ7GRbrR1q5zNufv/IkyxxzH4qaJwMkEsxQIBLXhL
	 3hPcagiqLVr0FPDjrVSjIOo6QsIU6WtABOKA3zqRcOvLC6lIqeU0bd0PyGdhz9BqLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuddqW;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE18606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuddqW
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1957329241.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770220; x=1798375020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYScgUJOidqmHPUvGiRy+njnBaQSCit7kOdo/iBgRPA=;
        b=NCxuddqWZIdrr4F7xQW9M2JUxYdyKPnVz0z9S04ih3XnR/KVOpBCEzV2WRaFk9QUba
         QMtFg/N7rUG4KkiH+DQ81v6AtoKTgrDp2JygZvyIoQF21IAiKGJ/A2Qo1SsoGfYWFUqV
         ZtDwS7thUe2xLEVmVYA1QIJxj5ozm5AZ8tzVMu50/M+CIC377eA1PcGotp7RyBlYONcr
         KnuxZQqOZrJnSY6SpKi7g3aDhS5HOgCwx36EbHOHIjXsB5qFeXBxllOA8T8/GRtOqxwh
         iROXL2BJrYQjWQ07nqoalFGe/1Uq3nPVXd3dlST7N3Px1z/H8XdzKBDE31TmzA+dwTUL
         sFDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770220; x=1798375020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYScgUJOidqmHPUvGiRy+njnBaQSCit7kOdo/iBgRPA=;
        b=pl9pajA/k9v5rcqCiJY3nM1kMiDHWt1caHDa820B5cwqCuZDEKgBA75uwF4ibFtOwP
         bNVmfqCJfJlm3DQ2FOohiZ3gjb08aht4JS4lyq5kXvzSXIF0qhoLq5Jar9wNw+AegSf8
         ze/V/n5OTZDeYZNhprKWtV3v3OlavEyLKRNIsmoM0eWL7E6lnSvZkcEgxhm+7zoJo+Wo
         H4kebYDfci3qpJeN8LCMnfpOsiXoxJnseA4yYukFKOUn/2uXN4g3cVF+5ocLPNmsGqqy
         PVXQTLBjRxTgk770kxKx9elIcQD6RwTknYMY+65KRLl/cJFg+pC+XwK/P+XtTwMIMos+
         kr9A==
X-Forwarded-Encrypted: i=1; AL+hErFTpZSNVd3ZhtyJ6/fMo5SABKlUmB1g2ZveVyIfkYdHW+lGAD8GIZoADCB5PbpV/sHNpisFYsj47BKjTO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpyvuIf441pjpaV9rXk3Er1Z7/kcrd++ZdErsH6FM3CXjs7C51
	iVSzlyMqVX0pwyf6vZNtehKHO7xpVnAPMQc77Y8kGc8CZB7fdUdfmpyA
X-Gm-Gg: AZFdTZeQubRCYD95TsENpgeEYSBsGwM8dSBO1+zAFEa6l7fEnzbkzlYRMUuw8CP8XtR
	yTIoiVTrwNI/zlnV3XwYb6YKgPa0BVqFImASNltiAIuYii9bL59lbAa9gNIA2kr9nIHbT7Exnuk
	2yhpGUEOYQ3Ydw/ySco/TGEvxBWVIimxcsuzwp+HEsHynHK70dAq29X7qEQNuK3BGkGcLU7+3AH
	0vjCdncL7p9Fg2cK+OBQ9kScm7J+D0ArKjRKC7MVH3p5n2aLuwZYbRQEVhx5WtKh3rEtYr7LuAs
	vHZS7EuoQDJ6u9uyf9p9URFL/tEdpy5EUfsXGsY/pr3s//QQ0Ge6qpk9ww1G14WIRMLBMZw2Cgo
	mQE8UtNkXbiXk3ABeaTrlDja8BxTq0zRGiEZy4foqiJY9lM3bPSIHY1Qi4mJZVi5wVL5RV+O1H4
	5+wQkccKrp4c5RKphGw/vNT0/cN9gjIV5wEgp4Nz7LkfY5ItZWpdcYuWNyYZQ7RQHe68rNDROYX
	OaHMRVi8BPY0vCaV58UDn0MG+J2Zv0vFIB3chax/haWMEYu5x+GSZ96WfVSoOXRY1fuH3wES9MZ
	HgfDzT9ItRiS/Qb2VN8r1pnTBrSznLu8qNct52qYN+E/Vweaz1e4Fouaxl/vWrTkwLb7SM1N4bP
	UyDtGHvM7qqR5Di40nAJQ5BZZ2wrZLS/3vmLkhvkiqjSj8GBmB1xyTmp71SHzbTjppQvXtXCMFo
	lZ9OzZXHXvULm/vYaXA7xSgQ==
X-Received: by 2002:a05:6102:580d:b0:7db:56a:eb07 with SMTP id ada2fe7eead31-7dd9094e56fmr1131899137.36.1797770219934;
        Sun, 20 Dec 2026 04:36:59 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm1391167137.1.2026.12.20.04.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:36:59 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: bhe@redhat.com,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coxu@redhat.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 1/2] crash_dump: clear keys_header on error to prevent UAF and leak
Date: Sun, 20 Dec 2026 12:36:42 +0000
Message-ID: <20261220123643.5039-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
(which points to the global keys_header) is freed via kvfree(), but
keys_header is not reset to NULL. This leaves a dangling pointer that
can trigger a double-free on a subsequent build_keys_header() call or a
use-after-free if reuse is enabled and get_keys_from_kdump_reserved_memory()
copies into keys_header.

Additionally, in build_keys_header(), returning early when a key lacks a
description or when read_key_from_user_keyring() fails leaves the newly
allocated, partially populated keys_header unfreed.

Reset keys_header to NULL after freeing it in crash_load_dm_crypt_keys(),
and free and clear keys_header on the error paths in build_keys_header().

Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 kernel/crash_dump_dm_crypt.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
index c685497..f8d3b50 100644
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -388,7 +388,8 @@ static int build_keys_header(void)
 
 		if (!key->description) {
 			pr_warn("No key description for key %s\n", item->ci_name);
-			return -EINVAL;
+			r = -EINVAL;
+			goto err_free;
 		}
 
 		strscpy(keys_header->keys[i].key_desc, key->description,
@@ -397,13 +398,18 @@ static int build_keys_header(void)
 		if (r != 0) {
 			kexec_dprintk("Failed to read key %s\n",
 				      keys_header->keys[i].key_desc);
-			return r;
+			goto err_free;
 		}
 		i++;
 		kexec_dprintk("Found key: %s\n", item->ci_name);
 	}
 
 	return 0;
+
+err_free:
+	kvfree(keys_header);
+	keys_header = NULL;
+	return r;
 }
 
 int crash_load_dm_crypt_keys(struct kimage *image)
@@ -442,6 +448,7 @@ int crash_load_dm_crypt_keys(struct kimage *image)
 	if (r) {
 		pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
 		kvfree((void *)kbuf.buffer);
+		keys_header = NULL;
 		return r;
 	}
 	image->dm_crypt_keys_addr = kbuf.mem;
-- 
2.39.5

