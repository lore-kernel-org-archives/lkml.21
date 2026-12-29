Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547915;
	b=dqIrSwNzEnqMthHsuGGYEE38ffj6WnxjC0Wh/jpu3YmdM30nudEhn9YUunbdtDu6jSk9
	 nEn4F+qnlddJ9fotjKZBhY4G1Ujq4OZCZzpMzo7g36Pv5EPpxWpJy9wyBqG09P94zo6/6
	 yb4Enj1soddHr5tuddqdBgqt9AN647xZSbVyNwaUBe46wUdEN+3OmxUfjS8ouhJC7tMhG
	 n7YWpw6xw6rxTlLcRtrv5V2kxurkn6MbE1IOLDXVeGinPdLGGE8uLWwNX1q+/C6R1Nm49
	 DgTA8qi5L70jVrwEHWL/IiyS3t2Bvt+q0Y2JkBXKPkikZlYC93Nh5wXJyDHGCsOdktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bG8lYBAq22hNsK3RaIHJzfxpqnXU5em+KG/1FXTrI40=;
	b=pYyTWizwqI16MIHeWmFhgMdEWWYfgWsYefV/Jg8NyczYzBqS4qwBwvxPaliVucRGbAfx
	 stp7iTjKDNEFG8E/xAlRxZic+eNu7Q73XJ6LttmGsOddsOe4bgwvjdeXeW3DZ31CwTW9/
	 6tRvsQ9DBGAZe7rKTPBIogjLywIJITQWFRsW8ahQJ3S+SRsO+xts58O+E9YaU+gHAUzpe
	 I7x8jj6MCjzs3ejHR4sZy/sUcujGz/FhLfdIKM1BgoVUWUkODhdQ5R+FPUb26UGsvnaQG
	 z7P9NmBlj0VrTR72dkGDBmVmQyYFmNPx5M8G/bkeOIdWAGJQO4xaJMaIgy2bHg6iCaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTpjBPss;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F999606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F999606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aTpjBPss
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso51441815e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798547913; x=1799152713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bG8lYBAq22hNsK3RaIHJzfxpqnXU5em+KG/1FXTrI40=;
        b=aTpjBPssSEDrfWIdjUKcXejMEpyIDJk4mPDE9gDQaI8diOYbj/TGV139bpe3QH6k3K
         0y3f1GCnh7HTpEUmQyRMZ1o+1r8ew77DoY7Fnq/+q5wQmFDroI4XyMRaUA2MfCd7OcqH
         iSv2YA+9St6WUM4d3I6k2imAispY9+uOMMh5q/weqUPH+VVYyA+XzKeo7WCrYXX2Z2Qn
         eSKdE/SlNdNtEZmEL2mA7LyWw6BhKmfzfNBf6yzdFBErikPWsAJTld4EgW9cunOjgApV
         OEHltHKDS/jVF9DTm3dQe0to97nJ6goQADOBwZKq4rHfqxps8wSznsbBfFj28nDhtfMe
         6M5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547913; x=1799152713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bG8lYBAq22hNsK3RaIHJzfxpqnXU5em+KG/1FXTrI40=;
        b=FPN5KPW08DzmBshzly6v2gI9MMy0Ds3L2Ve+QfCm9WYlxyVax9MtTgehfEZB6lV99s
         ay+GgDOeuKo6MJCZEGaEa23WMTEYuW3Ixay1OHi3UJQAr1MWwtQ4yEoMIJ2f19+3h5kO
         Sd5CG1d/KqzM6XRbvhqWTzYR4+ISg7RMuIFG/PvvnkedhdylGYYw4gYAPs6ncrl5kNT/
         j7fPFxdBuqvvTJ1CV8buIHsPdKGQ64NFXwsnOZV+fAY7V8Y8f5w+XI0u7ATS62YpLOYJ
         R1mZHKvXS/hXpzIuODeN0iBlNeQRwXmBBfsJiTMMe86DJKSO+8++5KjnkzW8KuLlqCrQ
         S4aQ==
X-Forwarded-Encrypted: i=1; AL+hErGdUM4E7wcQC0pyB74nbKlfzJb41+6/50pYrIqYdr6EXkcysJkDl5M0bE6uK+q6qcpuODAH05GoIweXFy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVnq6Pil7nUvBE55duMIjqbVD4B2/R+v1/OdDitdSC+bFKFq0S
	Bhy/O3GIEd2RRIYonuJOet1edY+NQ7wzlrhhGpYb3fR/jqyuYpu1BOx/MZBgA2AiPHM=
X-Gm-Gg: AZFdTZfP753UjZkoQ3q4Nhwb/1Jd7XNl11zN+mVAkMWfoRls8wjhgIKXGxdRiHp8xmN
	TH5R6j0tG0TP90v4zE+PiBhbBdoS7FM3mi9AdBhhMy4t4lPrjmqGRPvBtlQ7YEuCSSczd+4MzFW
	l5ZW8HzrXTpTHypUhq6BqDinUSzGbg/rF36exQaP4KuD+x2G6kRuX/mMDJLZY7ivj9qAA94x1mJ
	E70UJzVczeUd5AFokUjMWeP0iAc8xp0j6MEaq3oHxviEA8VmzsFiWeWcrd0m5PaOCKWenUEggbH
	Wya9dOU8S/kuGzhLIHoa+/lntoKWwwJZP5v7lfiup8yH5ptdwZPcNWs4RZxXZ9bjXg+uLbNKUai
	eZSOCfSSwG6tepswQ2yizP0kyLjD9Og7TfWP+Zk2IiuP6bj0xr326T8uP84ApORCwJgJz7mfWKn
	R3IEV/CbXXs2rfw/2bVttKmicZZ6Q+fijqyZXrftiiv6abpEsvhinvUxPWCXRS0FhTQtFmHnulq
	EZ2JclsGyInYi/JGo7fpit7JdpQ2+RYv+URQNzL6JaQIPWatunCIBzyl6OpPr37SoFHEx2XsxvI
	pw2QWlS/x9p2qMGNPOZ56VjI1/XbButfrQGa2uMdcU2NSTpKvkTkA4CwVg==
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr374589605e9.16.1798547913477;
        Tue, 29 Dec 2026 04:38:33 -0800 (PST)
Received: from localhost.localdomain ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm796920085e9.6.2026.12.29.04.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:38:33 -0800 (PST)
From: Petr Pavlu <petr.pavlu@suse.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] params: Fix a module_kobject leak when lookup_or_create_module_kobject() fails
Date: Tue, 29 Dec 2026 13:37:18 +0100
Message-ID: <20261229123803.622158-1-petr.pavlu@suse.com>
X-Mailer: git-send-email 2.56.1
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

If lookup_or_create_module_kobject() fails to create a standalone
module_kobject for a built-in module, it calls kobject_put() to release the
allocated object, which eventually invokes module_kobj_release(). However,
module_kobj_release() assumes that the object is embedded in a module
struct. It only signals the module loader waiting in mod_kobject_put() that
the module can now be freed. For a standalone module_kobject, the function
does nothing and the object is leaked.

Fix this by freeing the module_kobject in module_kobj_release() when it is
a standalone object belonging to a built-in module.

Fixes: 74c5b597e9c2 ("modules: better error messages when modules fail to load due to a sysfs problem.")
Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
---
 kernel/params.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/params.c b/kernel/params.c
index 8b25133fed24..49d825278252 100644
--- a/kernel/params.c
+++ b/kernel/params.c
@@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
 {
 	struct module_kobject *mk = to_module_kobject(kobj);
 
+	/*
+	 * Loadable modules embed the module_kobject in struct module, so signal
+	 * mod_kobject_put() that the module can now be freed. Built-in modules
+	 * allocate it separately, so free it directly.
+	 */
 	if (mk->kobj_completion)
 		complete(mk->kobj_completion);
+	else
+		kfree(mk);
 }
 
 const struct kobj_type module_ktype = {

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

