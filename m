Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802900;
	b=FgMgJ+bqD51ZEJhbJ76yWXk78YJl/AT1lByxL8Ohm2+px6aFIcfTH1jD8Ax9nRH1ppvL
	 p95HfA+cWXtCmjrWpTPSHWYOPKT955elaNCybN7bYd7t02UAzs/z4tHD+F0XnJWR04N8D
	 T1vY7/EhMq00NEny/fe3LrHQnlIlx2o515h0zuUZs7RBAd+BKmft2nzyWJQY+1xw+7Y2H
	 AYyOQINSR/31iMc0w9TI+kXQVA/9szIAM3l7DyaDjWDkBgwbm5cUZknVuye4vfKrcV9u0
	 jgHQUejQJocOPk2rkalDNzcB8XGo9omdk5oespAfxn763S+X8bOhsEsk56OBkj8KFzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
	b=hS80jiihpaNS1/3MyUwMd2IJpRYZcfcoY/EbT1uYOSZdibV19CIHV8ukitfSW3HmpCWO
	 lJ4HsanANJ2LpysFz64mLHtN8+wmhUM3YYNy3LcaWg0hz6J6e8oa/a/8djqBrxLV55GOc
	 liAl+P2mzxezp5oVs9CeWyJ3nIa674gnhVOa243pkZPMsEZnlVxVUeFWQJ7fUEft1gfHP
	 JkoLcxcGfQEMedG+ZwOf7MZHJWR/28YZQHJTH4utZ2q/urw/j8vOLTmkmYYk+VCEzeEXJ
	 NaPd7pihbtl8Jl4B/U9gNk4Rpc1uFyZ841ehALRSXS9OyrVcKEVFvP/7FYS5Rgl3a9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Vk22P4sP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930C2606A699
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930C2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Vk22P4sP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so28125255e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802899; x=1798407699; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=Vk22P4sPXH9zngxBBZTbIJadW3b4nskr+bqRSmYSB0YKYus2aPDRLZex4TypTMNdQO
         I8ZON6WbhsKsxR3/PpCFWcMmTwVA/Xl1XpGGmzC7bSmrtSK1dzmKmzSHUmu1cZ5+qNhk
         buQeuy2DToBhkZJvxMaHLkMIGzlbK7ddog/kY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802899; x=1798407699;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=Szzt/ME2rpjd+u97JE9U/pbYaZyf/n45TEY2tbX8Wpx+LR97iEWYt1dUk6797qD/xk
         PyQxFlRef0yb3Esjuf39YIhilreGEx3iahIj9/6BzL52j2Cx3RyIHc6HYy5E4R2Qq/eN
         0MsJApgDWcYquWFfm0m7N8CjFCdWloGyNhQRABBqkhsI1aQx60ilUxXTw3wm/2KMAsrn
         7NQYjgi0gE9Zgs72wdIrNMaX9J7Zi9dLynNLsjCKRgqftLyFJtPFmSM4X/WxJKbAivsT
         iPCr4dZW9DYswuQRU3+glPlYs/IfGpjFW7od2La16BXdaWdqrz9oEPnbbs3LA+E/bk1u
         FFLQ==
X-Forwarded-Encrypted: i=1; AL+hErFx6bQWdSAXN82/011Pdq/6+zdB/iL2rTyCrhb37syGIhokbLNv5P1qAsCR7TzKvN0UJ+n0IXwChfbZUzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7wtXvCIMQjMeCduL5plurq8jUZqj/1XWLYt3+0sStTDrrGi2B
	vE7ZLZAUW6RvbWrQrMMmQXEHUadxJYv2JKWAhIBbkw6hlLibtD6CIzgh6V0LCK98Lxw=
X-Gm-Gg: AZFdTZf6gZ92EsE/38NtF6FAbhdI1V5p4PYZTzQAeVLNtqLKVFRW8dAfZ2kRnectqXs
	e8L7DQUfUxLcM8cbDqB2zBaXkLv6McMCSAs7Psebq8HGMx1Dsp7tFvkQTnIvhqp18WBVxu2CIcr
	KVS5UuuzreKNaTSuD/Cj1oI4N2xfvumQT+Txca+P4UYQklI0hlT2OW93PWImRl/PSnso1PIK5em
	P9xiHOcRfMzyf551LzDWPvmg7IqcyWnixTWmW3sM1LrlGPCAaS97PlkxBGRgUdqyDNX9QzBV3PU
	I4IVSATha4BwvssWkNb2fTxT8JUDPsiF49nWWf2IeswEhiLczQNAERXe1JBeNHEmgJ75XYcyvxf
	UZeGD18flXn/9QR+a6inHyEIGUrN0dnr57gA9UznPi9xIqWM3Pw+HE3BoTEOAzjjPBlawuG9ulr
	Rs/ZZyjihOJiTwzlJbm0dyQ1AU1Ut7Ph+9bH9TD/gyevvk3acinLtAzVi0ne+Rg3Wj+C00c2a2m
	sVKcYx9jR/se6EBPO6svIyW8UY0Ugej/tMXZg3DVIJHkLmC6zlOmOgkULfpfc4jn1YEAWHjI/il
	g5JyBrEcE9lYuzPxppMQ3uS2w0c9ELbd5GiWbPuxDXPEZI+hWRCvfHnglKRpKbt5H3HHrZlxvUR
	pzkOb7kUQKUdZbrSrirhLDPrMn0lyUX22BBo8EnuPTf591BRUMBYn6sIxF6oQDhiFVp2s0WdOPK
	7I9MFWFqNbCMCG8EGCt488LTggL0BgFW6zRJKCdCMqqsXH4V68p4vZuZcJWQRzv/gw3OpFtvZjP
	kxnd4CGbsb2PTL1vizXu4fHqTMJ4lVtHU8kzBB6VD6b178TdzlZFMwVwiCi+e0B
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr82319675e9.22.1797802899040;
        Sun, 20 Dec 2026 13:41:39 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm6428608f8f.12.2026.12.20.13.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:37 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:35 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 886e8a8e155c..938a90e634f9 100644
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
index 3519ee3fa201..bd1a7793e86c 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -207,6 +207,11 @@ static int __init luo_late_startup(void)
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
index 41bc1a312d8e..53a65adca8eb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -117,6 +117,8 @@ struct luo_incoming_stats {
 
 extern struct luo_incoming_stats luo_incoming_stats;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index e64c9993d8cc..427899dfeb70 100644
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
2.56.1

