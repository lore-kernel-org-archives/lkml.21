Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383120;
	b=paWrQ0X/aLOYpV+nggWN4vpUS0qXOeCVubeQLJXY0JUZf+FLWFccKe5DK5ea3xKvM6hu
	 TztL8/HhQpImRWtB1cjr/ZhCmwlS3Rnr2jww0hCBpcDahpKkp6s5sHXryW5P6dojX+7pQ
	 r8cWPAvHfxX+4mk/ngnRWpeFZ1ibwTC9/lhwZKdi4K63PfpXXy3CDqki67MqjQvV5hN80
	 1KudQSVwtag3C6Vp3tvhdse8sHSYb0JSTivAJQDFgxAZ8fO3HslGXGcehRaOtE/7kKyqu
	 5SU7dQqbnTAKqCATsfLb/TK07ASohgyWmzRHXCj7WdHDr5MvCKTP9svSZ2i/robJbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mnb9NQRApmg0sBsCryqzFW6hGJMJ5MEwvgASQRaiimQ=;
	b=V7F/VQ5lEWGCuPWWZdUkIT+nGIzBgGptUhm3FX4AuypKVUn2/plKU17dJe1Q9IEpWmn0
	 jkckLRHmsI/Oy2j8VHgpKIhskHzjCmxmKQt4p2uNIP+UDUQiAeOw0MadymqAwK68TPtFc
	 aWlz+cGzxiAMvpEU/QFfB6NH/VVARQQafb11BnZ/PLI8nmrjNf85MD95aHvuC+2GOmCYk
	 snnKJrzPZuuOPX4G3u5MxJDUm1tt7qxCK8QDxZx55oysW1Ocs3+gqeXVqpGfrzCKjz4N9
	 H0aBGrO28oAtIlofrJUS4kCL5qlCxkgGKxx2uNsIvnuhUHHwnVILgCw0I1h/o3cq3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFC3izyQ;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2C6606A337
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2C6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFC3izyQ
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924a08243a5so30424646d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383119; x=1798987919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnb9NQRApmg0sBsCryqzFW6hGJMJ5MEwvgASQRaiimQ=;
        b=UFC3izyQsGZ6vxM5q67UThe+ruoeyL6hQSAwXhA4QbabI6DyyUq6AkQA99gJYwoZLL
         D15+d6RTTDtaJJvuXUnXXn6iE1jTIDo37wuu+fHpqrrf7wqs8W/1DlGPxFdQ9e0ppa8D
         WoU1h8S0pn7B2L9NGtilRZhokKK7hEGBiQ2lMN6Z8tT4Sa6K5ZfugpOXEgkObJgTJEgQ
         nggHWjGfU7JbJjOnXaAD48gGJqYaxjJvhwviWEtbj9SPM8FUWyBBc1MmBNlxp0jUDpwO
         aapYxX+LOO6gf6lAPZjl2gmChyq5LVNYQCplnBuLDhBXA1qSBPQCVhWaJW/cvM63h6j+
         t+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383119; x=1798987919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnb9NQRApmg0sBsCryqzFW6hGJMJ5MEwvgASQRaiimQ=;
        b=ia3azwsX78bGAyE9gWWFBoPZtElZQz4ekCM8e9ORT106g1NOr3oODiuWTsfmsfflBE
         4aUN/A+G1525w8tfg8lNdjB8MfbTSrjY+gpmqXK+KeUJxQkJ9RynRal5iIJR4GnyyF8r
         CGbJWnoGXlEi9WcasltDcazKLWC0NORDWidvN/VGJ7JkLmdymXHthIihsBgIBlQ6Cefq
         U9rf7uqfohS44+Wlk3oi4VViR14RvOxcmQP4CY5gYe5+H42O4AlyCEtV54kiO1R1cFhz
         ewkXYHqts7ZJGS+nO2z1OAUIo5zwFnMev0hU6xamRVkiFRYzwHVhAoJ6GxqcTZs+s3ab
         WYwQ==
X-Forwarded-Encrypted: i=1; AL+hErG3ATXMbsGGkqg9qKIdeHhmYqfkGVn10hecjPE2Oz97biS1xVTA+TbBaHlpLnA+oczrUELp4S6lXI5JeZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGujOpQDyKWnLl1NwTl5bsCEUrlZm8Kzir74G7/tHpSLUyFvv0S
	Tuuc1Tn6GVSOqaTNnmXYFSpKkBJNE0Zw2khrgQRKFaShd7+1wQEmW2V5
X-Gm-Gg: AZFdTZcECUM1PIElW5ho79iHfcU8t1/vddAWWYiZudGNPDToT4ee/pCGdBC+2Z1zZXG
	iqLX+GXJYEORApFpETi8xeEM0FlwA6My6IjOspnfolRZr3fJxBfkd8Rv1EPTT9n9I50L0DnTB78
	23iRCL9fO3KHXkxif27hIWkeTGpZx4SEqxlSyeT/ivJEP7Q+0upDC1CNZ4WdAxoHYUoABtJb4UY
	QWmS41obmyxGV7rsjzK9oFWaFpeEzwVawmL6b6IZIzptjMFytk3AoZhufGxuWCWDUQIe3STbwv7
	VlDpoT7ezP54QVwm2Vi0La2iqR52o9tybjZs+AAhD9KZocTfNh6PttuBdIyf/+mtQHtIz+sgBTz
	y8/8kDto0+65ndAbK8tZp2675Q1lBGHHjJzmOADAOb0VamgTNiJTr3lBegS4anDAeJLZfhNQbxe
	Dr1wLgl16m66fnXezqiJlhAgQBrePevmNi6UVW/aolZBjhnHY+JIffgkEjIoK7sx5Bg5WeMR4zR
	F9kzXyO3EEiRgzpMVAbSnOIhV2zxE3gieE3cDPmjDTQdXnEnllK0YmrKCDsAC8oKav9yUIBMU3l
	TmEH0EgwyF7uZeUDaO/uWIANHNWAG7KSO8gQaQwkF7MK1BKfRTLKstMdmDyCbTffOKD1mNGf1lg
	0YApYgtmGw7zZbAbfRi+kCcKAwgrlwRDMp2ijy9Y3/+gs89sFqeQ=
X-Received: by 2002:a05:6214:628c:b0:926:4709:48cf with SMTP id 6a1803df08f44-92647094ad9mr191961686d6.29.1798383118659;
        Sun, 27 Dec 2026 06:51:58 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:58 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 2/6] of: Fix NULL pointer dereference after a failed safe_name()
Date: Sun, 27 Dec 2026 09:51:51 -0500
Message-ID: <20261227145155.70808-3-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

safe_name() returns NULL when it cannot allocate the name of the sysfs
file of a property. __of_add_property_sysfs() does not check that. The
file is not created then, but the property is added to the node and
keeps NULL as the name of its file. When the property is updated or
removed, or the node is detached, the NULL name is passed on to kernfs:

  WARNING: drivers/of/kobj.c:86 at __of_add_property_sysfs+0x214/0x2bc
  ...
  Unable to handle kernel paging request at virtual address dfff800000000000
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  ...
   kernfs_name_hash+0x24/0x128 (P)
   kernfs_find_ns+0xd4/0x3c0
   kernfs_remove_by_name_ns+0x58/0xe0
   sysfs_remove_bin_file+0x54/0x88
   __of_update_property_sysfs+0x58/0xb8
   __of_update_property+0x1c8/0x308
   of_update_property+0xb4/0x128

This was seen on v7.4 on arm64 with failslab failing the allocation in
safe_name() while a test module added a property, and the module
updating the property afterwards.

safe_name() itself has the same problem when the name is taken: if the
kasprintf() of the next name to try fails, the loop passes NULL to
sysfs_get_dirent().

Return -ENOMEM from __of_add_property_sysfs() when there is no name, do
not try to remove a file without a name, and leave the loop in
safe_name() when kasprintf() fails.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 0eec394e0..a7386ddd3 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -52,6 +52,8 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 		if (name != orig_name)
 			kfree(name);
 		name = kasprintf(GFP_KERNEL, "%s#%i", orig_name, ++i);
+		if (!name)
+			return NULL;
 	}
 
 	if (name == orig_name) {
@@ -78,6 +80,8 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 
 	sysfs_bin_attr_init(&pp->attr);
 	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
+	if (!pp->attr.attr.name)
+		return -ENOMEM;
 	pp->attr.attr.mode = secure ? 0400 : 0444;
 	pp->attr.size = secure ? 0 : pp->length;
 	pp->attr.read = of_node_property_read;
@@ -92,6 +96,10 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
+	/* safe_name() failed, there is no file */
+	if (!prop->attr.attr.name)
+		return;
+
 	sysfs_remove_bin_file(&np->kobj, &prop->attr);
 	kfree(prop->attr.attr.name);
 }
-- 
2.47.3

