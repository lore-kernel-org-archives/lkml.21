Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561265;
	b=QWGZNdsqJuOtxi+zzcFNEXxnGS3zwTHP8DJyU5j2rIx8mK6fMwo7rBBuAfVe7SDxfJn0
	 1+Y0+ZmrvDEnzxx6tDCqXWEcY/C17a2VJXxuyoLrp7dRal+Q+EtqEcFsNVdOQ4xJY+zGr
	 KQYmZpP3QARiQQq8eUxfXtAD3o/7RMPUQVgmzA8A/3D4V7RDSViprCxi78La+9cT2wxYq
	 IodxVNPNinaTTAmsMLZR/XjvsYz1T/GHmDVCoegDcZGlgT8jKSRhKMGzy0kScSmk2jL7A
	 Cuv17afLJfx4m3mze8r6Tx+oDrq6+J0SCd0Ar3x3F8mEYV69fv4aim8s6TGMdz5USkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
	b=y/xGDMEUBek+m3cAGTgE/6w3CxMQYFvWY484yNmnRIIjD1Pii0MuLwaGK4CYnSIfEdOm
	 TGwdbujMJlintlJbY8+zFGXfQPcucYAHFvnpx/Lc9Z/I7O2qKH3Y8fPb6NdKBvi5Pogfe
	 1kiaJrtkX5TMyPW74zcebDGAzkHDscOMZQ/qJ33rzp2GBxf9bdkRYpcbyXfsymdihBv4s
	 JNv7JZscqKcEJjCiDEc9wkSVOLrFHuPxsC/7s1Q90rkD+G0Ujp9r5KE2Aq+mrS4RMgegV
	 nFQQYjY0wAyKAbqeiq0CyPVLmw1uIL0m8t+fv1HWdIno1+YL+VGc6tHEZ2GwoAdY+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fMxfQdmx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E937606D652
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E937606D652
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fMxfQdmx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so57788875e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561262; x=1799166062; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=fMxfQdmx48Ibktm9easWEm1wVPQakrDPKvrryi1Ihh0geSF5GyD29VRXr9lLsZbWIH
         KV0EcuUWoksGotP5sHyfVCSW7oWZgslv5exHJxwfqRT1XS2AUKjh+av8AqBP3TlInsCj
         XQRqOQXnaI1q22shgQKomghqMc8QULajyyAQQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561262; x=1799166062;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=o6wbOb5OxNvqhDM3uvQ+WnewypXV2Z9EutpRzIbHV7Uk5lRwosIIcuntMoagBVxcBY
         SAyMusilOfojwwXkPlLaFXWixT3dO2PmLZ0B0TS6DM5hUPWg3z9x6EmiI0FvRsBfhgk0
         8JxbSoyVO16faQnoxBudF19zXNUrSFgggL1bp8BrFKs5JlmLiLM10DOEYqtbRomBC1Fg
         dWwPMc8d2j3dwryWOu7xq6byepoMkxQFRMjACE7tTBcqcOGoAxNpMbT4bDR9tvOwG0IA
         4+58kMKI/zXvbJVzMOOTUgKdkCKBYU8eQf9Q7kdxsatgnJfExd1OsnTzD+qCB9XWfKeG
         g+ng==
X-Forwarded-Encrypted: i=1; AL+hErGjtqHjjHH6fU9GA3/oUiMIhBLlmFPtGNnTWe9S80LryrlAvaqFvSe2xDzKX8Xp8AH7Nzglr6ukpDvz31I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwVgv79ti5P9YjwiPExNAAfi//IVS6Fel/w5Vj0+FFYZBg9gv6
	4m1/5Xtk2FFJXHyrb/2jsHooflAj/P8gd5HIW0i91z3ANDC13B4/+SFHaMNPtHF954M=
X-Gm-Gg: AZFdTZdSZg6sJ3tolPSpIQo+iqTiafDk7zsfN/BPhfU81hhWniE07xlLHuVd5G55+3H
	FM8j0lirnEfBTupiOvbA2Y/OlbBEihAtHenckmx49ega00iFUpXHQnhKcqDkFGMIDwZQrqu+txF
	JysBh+pUJej8ADlEIxUB91Jkjx/Jlt4yvuuOBMjzUjydqQI160pE5ieWbLxwKPCgTLYD6fLB/5N
	9fKMjKCAjENRpJRlSFufqAqgQaTJPQMdYbrxKsVSdOgyR8rn+iAYV6gvgNj6PhY9mU2YHyh8NX3
	vlrysRBiAaF6vdkS0rJWHXQlHUxWkQ25g43lPNaAzx/+XsTtxBtoI5m84un/WB+jokw877oENk3
	XMBisUBl6t5phBssTEDDJJq4jv2lftwfiSbjPQRWsBrj9PllUSlNNcV0xgZEmHfiKULl3NHS5h/
	xWlg0lwKERX/gjddap3Wwhf62v+zGgKap+AuXzik3VgS4GgUJeGHSyJiWjyWoKtTlUaLKnZE2hH
	Cu480anN52bxXCLWmVywAP/QJc/jyi4zZeoTNwShIvmpXsvVAYxrzz9Qa0ThOM4v/bHNKNWiGgH
	1O3RoGyDE4TUbD79Y9Vs6cb18K677bRkj3kI4pONAfJEkxdM9Ssu3Tf5LwaFZwOYOkC6VQQJ4zp
	3ja4YjTGBEoY18MEc+1WNKf+7NExTq2xDS1Cbs05LSpETz4N6tYkG/AyletGbAX0dTpK8DCOx9P
	F2fmu9BHp4kTAatQAl8BTqo5PPWklqofjARja4975Pp9DIHtJZYTQh14LVOwEO3XE15/UYsqHct
	Mrjv/J6XKow
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr373949515e9.19.1798561262598;
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm541907015e9.3.2026.12.29.08.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:53 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 26f27c94990b..3d222c49d1f7 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/kernel/liveupdate/incoming/liveupdate_num
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/kernel/liveupdate/incoming/sessions/count
 What:		/sys/kernel/liveupdate/incoming/files/count
 Date:		Dec 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index d9d7b5f9a39b..1093406743d5 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,8 @@ Monitoring
 
 ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
 and file retrievals without opening ``/dev/liveupdate``.
+``incoming/liveupdate_num`` gives the LUO sequence number for the current
+boot.
 See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 27289ad969d2..1f526b445453 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
 }
 late_initcall(luo_late_startup);
 
+u64 luo_liveupdate_num(void)
+{
+	return luo_global.liveupdate_num;
+}
+
 /* Public Functions */
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index d25ea4be76b9..24e488d0614e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -118,6 +118,8 @@ struct luo_incoming {
 
 extern struct luo_incoming luo_incoming;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index ab3f0f84b49a..a3adb3a7aa5a 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
+}
+static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&liveupdate_num_attr.attr,
 	NULL
 };
 
-- 
2.98.0

