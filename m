Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771427;
	b=FHzHcOxmPdp0KY/QN7hVzUi/iD91s8BD9iqPJLzEUBi5AiFv2BHTKJ7EsiZTmM4eiGgf
	 YzKVU8DAfSyS3cIsnhAboIl6iPJvH9oHbLs3ouZ4b3zE6bKihScLFcH6I9DaKFP/+GWat
	 gOyo7fQJohhdjElu+7At+TmuaT7H97Lk9MeTEPBKQibY4ukN/66j6201bnWy+O162VNsO
	 AlvkP7I+cqODMO90L2cTX0gx18dcnA47VjwKmzg3K/ecdSEE+QXseMmG9sJwYLZAQ88RS
	 W2Tr1tA8nrrw2PZh0I20Unl1rn5ty6wilNqd4cMLbXGe8aaxvH9LCv772UBTgH7KdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QAFNvKWlWQ+LWbDsqOPgBeRCwebEtcJy0gMDn9GqvFw=;
	b=xu/InKJaArX5/ma9ibVTqs8JtzXpKJjabExYioKQavZsRprhdNns2mKzukwtszHifVOm
	 vZb96izFMgZoHYp5z/ONC/FE/0N3JkT//dOQrCkDKvwd5XfwNCqsB0zqB5mnWYAu6bMn4
	 G4OmnX3dPfycoLvrZLTyX07rdY+kIeyY2HPggk/4IdcMl0JT/tLa3T7dF5WeUwWYqyfBp
	 Hjoi0WaMk6T2SbJg3VqHgMZVRypdzwZ3io4AapyfAXnp5M9OwkOox1czVRFWYyyE3871I
	 XNOl59TTyKlUb0Qhx/P7inihxFnxuPFWnDCddcV24VBu0sGvlazrFQ45uTLPSt4A2sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYS9CSvn;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF40E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF40E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYS9CSvn
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso1091681e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771425; x=1798376225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QAFNvKWlWQ+LWbDsqOPgBeRCwebEtcJy0gMDn9GqvFw=;
        b=SYS9CSvng4QlW2UXfNK/kG3i6B6c5x2COm+XyT5mWT/5pmMLmTeVb13Qqc0FcsSlaE
         yH87nFnK3lgk8/0dYDUVpG/DpKENPKOlh6PWYQBaHL7e4HOMmRjU3/ZaxDH7/IFXhG54
         aMQFQEowL4Z0QYkxiW/QXN1dEskUv2iv/vbSPxlZJIC3lAHWHmtHp/ZrNxf1r6k2Zh9/
         UVMVz3X/z04E2bOsFvFMSGXpWr3pR2X2yCJ8y5n6qUN+8g+g22RBVHkoCwR9NKklmAGR
         cS3giUJEpizGKAx89oOZe8RPc6lvG6dV/d9NYshFeLtWdNMb3525kT3p4oSGWy8XBlst
         KXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771425; x=1798376225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QAFNvKWlWQ+LWbDsqOPgBeRCwebEtcJy0gMDn9GqvFw=;
        b=J6tW9XEaDYT6uu5Qr63IV1c2cJGrm/5TNTYfyYn/86w5Dlw0HeoSOeQjUwMgGzkx+s
         qzwcwq8H/X7EfH4e2dPvzMTQBAY3gkSLETssWoSOmT7oi8I93hdrm+9qDCQczHkkebOZ
         +iU3bdW4sO3wN3qBBFEmBnGLStdIodh3JdQ11pcyxwYyzs2qkDJeWE9v2uWtmmOOz76J
         awHR3JjHuVzrbk+6ZxXZ3YLNLGcsjhJO7c5tiENnWOKBn83A8xkqezJsVF0RoqNUdJsh
         gAPZP44qO3gDy9b2jn8kfH9y3VpeTnfHKPb7RqrmCpGT+NUzwThe5X+Jf3FGJBNIQpqU
         Iotw==
X-Forwarded-Encrypted: i=1; AL+hErGcj6kdLx72fII6w0pzahUv96enu/VcJe6Al2wB2u6w5v1pYq7GbgyVZd6nVK3FQdhL1/L30Om8VUyxaNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtDTswoSc+PTCnqsOE/1yFW2Iaww4V8FEcfxwcEBj4I/IGQEVZ
	Tr5CJunmY39taugJb/ajIKozhFCP/I8b74GOJT5z3+/vBaZ+oKxwtMki
X-Gm-Gg: AZFdTZfl/asSQm+OYfPCqinvSvo+WvZBNzBaYNSx5M0dVessav+P83XW4h0whBQCmAR
	NtXXkC5S3c7/8A+XO2DNrWaPUUVrm38u/BmBkO9c9cUTf3Qx2GL7lzPdjG9B2I1LXhC6UY1we8o
	YEa0dvQ6Iu856iiviJpVAr13RQ7X8TmsC5XZdQhIciX5P3Wn+ILFhoqLIsdlgTNbV5IgXmtnw3N
	sTJKqMEhq7h8FvRbSafJ6g5NpFZVj+SHmCKF+ZNzhyomhADwblD/dpDZNj1wnr0+4xjzoYN+X+8
	l3mnYO3o4nMDT5ZMdXmX4aV8IJzaeUT43PK3jdHGVkn3PkpKcf4pMWwa3OH9ZRIWblHekn2M5s7
	Kn8YjakEphCe76Lc7RSD08cMW8lJaCQipkxFfziFvL6F75tOVyL8hxTsBzzv2z3PsqkGFXWfrYy
	flhgtg+oiehSDzB3t91rdO4T21l8mVAzlws+iUF+q+TIoMD4rkpvblIBCdaVt0ZBxAEo4Hh3rL2
	D4UUl5OKVvT//Dqq38Kj0Ure55GbGkxUKTz0bJv+1d36TaSvLcn/po9ko1f+KE4z7OYJFUbfpTc
	ET3qz1XbRvvXTuhrNko9/ifW1c4llI0wbY/svlyowV1hHylw/m1vHVj7peBMfTzS+x06MA3iJRD
	K6a2gb0fG2pi+LdUw6Zdb1k6zMIwaVI6DfZxhvZQDcB1E2fpYqWc2DwvNvWqsuB5LfOl5xZwy0h
	abMtLgnOeV47I1UypYNqCZvg==
X-Received: by 2002:a05:6122:d25:b0:5f0:460c:c4b4 with SMTP id 71dfb90a1353d-5f1d896391cmr987794e0c.15.1797771425428;
        Sun, 20 Dec 2026 04:57:05 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm1085512e0c.14.2026.12.20.04.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:57:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coiby.xu@gmail.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 2/2] crash_dump: do not unregister configfs subsystem on registration failure
Date: Sun, 20 Dec 2026 12:56:33 +0000
Message-ID: <20261220125633.6117-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220125633.6117-1-davemadmaxxx@gmail.com>
References: <20261220125633.6117-1-davemadmaxxx@gmail.com>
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

In configfs_dmcrypt_keys_init(), if configfs_register_subsystem() fails,
the error path jumps to out_unregister and calls
configfs_unregister_subsystem() on a subsystem that was never registered.

Return the error directly when configfs_register_subsystem() fails and
drop the unused out_unregister label.

Fixes: 180cf31af7c3 ("crash_dump: make dm crypt keys persist for the kdump kernel")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- No changes (resent as part of v2 series).

Found by static analysis; compile-tested only.

 kernel/crash_dump_dm_crypt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -476,15 +476,10 @@ static int __init configfs_dmcrypt_keys_init(void)
 	if (ret) {
 		pr_err("Error %d while registering subsystem %s\n", ret,
 		       config_keys_subsys.su_group.cg_item.ci_namebuf);
-		goto out_unregister;
+		return ret;
 	}
 
 	return 0;
-
-out_unregister:
-	configfs_unregister_subsystem(&config_keys_subsys);
-
-	return ret;
 }
 
 module_init(configfs_dmcrypt_keys_init);
-- 
2.43.0
