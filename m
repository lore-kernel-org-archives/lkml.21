Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617542;
	b=YMPIzPyD6Sv/be5gvgiOHG5uEbfDoC3moZzCHZsgLuikRjGfmXUM4XtmsDbS00BHEtts
	 ulYv2oJIL4ksg3GYwNfvC/Ir89gR8JStIf5TdXqxXEMXNgu5a4VA8irQU10UMSSHh+HfR
	 F30O+7uCgWdC0ye7m7ANwwn9MG325uKQxWLIPrdAz25l2dZeHVAHlCEBeFzwtM28MJtiA
	 ogt4NVnjPLwDoSgKDbORYQ8WtQtEH/XSMpH4OybgNf129ndR8Tsy5wcfMzKX+Om72Qvpe
	 N/hdaUZXdwhQdJ2ljNu87ulIwDL8bYPmC0bQtXEaJI5OXWgH2n4vwVVfxnnyxCBC3Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Fed4ICLQQs1Gyau0Eyf7+Dykn3VGAK2H13hSwxd0KKQ=;
	b=khsqSji8p5noBasFANr7XbDwPxaCcKigRUbojMrEQZVZhxVaCgERRvMV40cRtx94+/f+
	 fYLwjPiLNFIWv97/3VOLxHhiv4e7zC2V3Hp4p5lr0eqDSJUSlBJ5cDkJv/qkZ9943QZw7
	 j/vDI9oRQD/WuKHhSw6Th4fLIPZ4RaydR35T3r734cCmL9ARf34bt14f1OkKwgVY4uQLk
	 uYNTclq/LW2BXDbGSMVNOy+Zx+U6MdAfpqA0gdKd4hqzsF7s6euXlQY/It2Mf6wVyZ1Wp
	 Bx5e0JVasI2cwKQxr7I5P0/VIiipmoYKvjFu79RL3JRtXewyQzTSxA1j6nMFThIZpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Df9e2vyD;
	arc=none smtp.remote-ip=209.85.128.193
Received: from mail-yw1-f193.google.com (mail-yw1-f193.google.com [209.85.128.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E0660A2600
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E0660A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Df9e2vyD
Received: by mail-yw1-f193.google.com with SMTP id 00721157ae682-8b32daac9d7so18747757b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617540; x=1797222340; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fed4ICLQQs1Gyau0Eyf7+Dykn3VGAK2H13hSwxd0KKQ=;
        b=Df9e2vyDsuizM7CogFN/Zrx3T83ImSRJrKGzun8dqg8j+to+lNbsqTr2+k2Yw/bWT1
         NpAb/V4K5ROc17TqclU1Bub8cOQjB8RsCQ/WeUoEH5pocs+y5+Dk+8IV1As7REgQBqLJ
         QcbUhVA0k12y5hy1jaSmfq5xDTRwQaKRe6uJQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617540; x=1797222340;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fed4ICLQQs1Gyau0Eyf7+Dykn3VGAK2H13hSwxd0KKQ=;
        b=g3nsEjhGfB8wXYtliDUBVkkQ5N+lBjM6d/b7KM5p4/bJ97kVFZKOq+OoM3iekK6qvi
         ekUPL1Iga/UbYxodh5DawCFticZr1CmYFNEnBeUiZEIiIcx/n2K+NT7f1xKSpsfh9cLw
         RY66upu6YaoZC/LQvfz9YbjXggGhjQRNnsXysEUQkE8Q53Gbrl8FPZe2DaFatucriBhW
         leixLpgm0IFOxcgQLaNBvM2TSZRsmS0r3z07Z/9Blpz6LgT/F9335li4DOnN0xq+Q4jf
         KoxT/8PtAX9ZpL5w/tc0PQWP4VIUK2dwqv29Lf3csT4gbajNM3t8cxPzRyEUyuC+7loh
         e+aA==
X-Gm-Message-State: AB4q+uHIEvKmHDUk4OoDj0ZuuCHhWpKUaqsYN28SCmMgiW6UHKcTQcCZ
	q0QPhWCZjGQK/q2pOno3p4edSdZXar091WYwrrfelIJY4GQESuHpDOfzZKqPhT/vSAk=
X-Gm-Gg: AZFdTZeLgNyJztiQZd31jyO3hMSHgQ/PcSrckLzfKKZmSfgN5TP2DEIv+jHkyU0Nn4p
	yAarbS7RFfFpztyrKZ6aznBSfYz/VhWsTXXq5X/Z8VJDi9M9eQdKJWOTTnWxzC3J6YCODCLAbjF
	VIdir1Fl7N4pDtAuAXNOx09oXuo1O1ZhDSwVHzs69rsQ+Ds1c9/JSTeTcAuNt9+Y4pztgKnIS50
	aNT/Lq7fZ2QX81gr7klWNr3H7XcYFeRcsyZ86xejIwb/7ADgeBgHP1XAUOUgIDIPx6Kx30uMvKn
	NocfR+mHc2fj2uCqhxpfTKHN8w8E/hpWW7k75aQ6G87hsC6GVbYL7h1OrRjBfeDHtc0LpPDPqoE
	tVjiPFL+EyEjcwhvpHmwaFm9785AnYIp07Xt1QblSQJ869GSs91slxZJN3Ot/2wMYKAqC+mVG5l
	xmNjmZeL+xFDjWMkm4llhaBCNq5aWet05FhPHwzviOCQzSanylbnq4P0zhGvJvt6vfxjhRmXqmV
	l7KYjoRNpxyWaOUdhzohdEVXHv8I1+ZfEfD6pP0EgD1eAABhoC3OkbN+EMJykxz7Nqq+0OKjjXb
	s+9Pd4kDnPCF5AaKEMbnI4lODvOqoCWkbGzfJa/8UjHIxsroUhWKHWK00f00QXvNONlrODM79pZ
	lHrhdpUJmUIKhubavZIut6Sa6rNs9FgmiLtZgeMKOh0syPV5LaQv4RW8ZfW4v3R0YC3iXt3yBV0
	sNgrPXp4iUBF6XF0Y8jp0xp+GbXS9zZHowHKz9+gWRPNzJ10MZxMW0u2GdvEcsRKR2O1CdaxT38
	usVTGCJElrrhq2DcDldvgJU
X-Received: by 2002:a05:690c:ec4:b0:8b4:cc06:285c with SMTP id 00721157ae682-8b5f5d4643bmr55821637b3.19.1796617540474;
        Sun, 06 Dec 2026 20:25:40 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm41478207b3.20.2026.12.06.20.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:39 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:37 -0800
Message-ID: <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl interface
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The kernel.printk sysctl interface is deprecated in favour of more
granular and clearer sysctl interfaces for controlling loglevels, namely
kernel.console_loglevel and kernel.default_message_loglevel.

kernel.printk has a number of fairly significant usability problems:

- It takes four values in a specific order, which is not intuitive, and
  even people working on printk sometimes need to look up that order.
- There is no validation on the input values, so users can set them to
  invalid or nonsensical values without receiving any errors or
  warnings. This can lead to unpredictable behaviour.
- One of the four values, default_console_loglevel, is not used in the
  kernel (a later patch purges it), making it redundant and potentially
  confusing.

Reading or setting kernel.printk now calls
proc_dointvec_printk_deprecated, which emits a pr_warn the first time
that happens. The warning informs users about the deprecation and
suggests using the new sysctl interfaces instead.

The third value, minimum_console_loglevel, intentionally has no
replacement. Following review [0] there is no sysctl for it, as it looks
like it was meant to be a built-in value and few people know what it
does. In future it will simply... go away.

Link: https://lore.kernel.org/r/YtarBVizQ0ImCKeP@alley [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/per-console-loglevel.rst |  9 +++++++++
 Documentation/admin-guide/sysctl/kernel.rst        |  5 +++++
 kernel/printk/sysctl.c                             | 10 +++++++++-
 3 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/per-console-loglevel.rst b/Documentation/admin-guide/per-console-loglevel.rst
index 03ed232c4661..733d72e42b55 100644
--- a/Documentation/admin-guide/per-console-loglevel.rst
+++ b/Documentation/admin-guide/per-console-loglevel.rst
@@ -251,4 +251,13 @@ the task dump from ``sysrq-t``, are not filtered by a per-console loglevel
 below the global loglevel. A console with a quiet loglevel of its own still
 gets them, and a console with a higher loglevel uses that level for them.
 
+Deprecated
+~~~~~~~~~~
+
+* ``kernel.printk`` sysctl: this takes four values, setting
+  ``kernel.console_loglevel``, ``kernel.default_message_loglevel``, the minimum
+  console loglevel, and a fourth unused value. The interface is generally
+  considered to be quite confusing, doesn't perform checks on the values given,
+  and is unaware of per-console loglevel semantics.
+
 Chris Down <chris@chrisdown.name>, 30-November-2026
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 8ee14cef12e4..8e5889c89f47 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1122,6 +1122,11 @@ Messages without an explicit priority will be printed with this priority.
 printk
 ======
 
+This sysctl is deprecated and will be removed in future. Please consider using
+``kernel.console_loglevel`` or ``kernel.default_message_loglevel`` instead.
+``minimum_console_loglevel`` has no sysctl of its own, and can only be changed
+here.
+
 The four values in printk denote: ``console_loglevel``,
 ``default_message_loglevel``, ``minimum_console_loglevel`` and
 ``default_console_loglevel`` respectively.
diff --git a/kernel/printk/sysctl.c b/kernel/printk/sysctl.c
index 7eee3715d75d..fddbb8187c72 100644
--- a/kernel/printk/sysctl.c
+++ b/kernel/printk/sysctl.c
@@ -73,13 +73,21 @@ static int proc_dointvec_console_loglevel(const struct ctl_table *table,
 				  do_proc_int_conv_console_loglevel);
 }
 
+static int proc_dointvec_printk_deprecated(const struct ctl_table *table, int dir,
+					   void *buffer, size_t *lenp, loff_t *ppos)
+{
+	pr_warn_once("printk: The kernel.printk sysctl is deprecated. Consider using kernel.console_loglevel or kernel.default_message_loglevel instead.\n");
+
+	return proc_dointvec(table, dir, buffer, lenp, ppos);
+}
+
 static const struct ctl_table printk_sysctls[] = {
 	{
 		.procname	= "printk",
 		.data		= &console_loglevel,
 		.maxlen		= 4*sizeof(int),
 		.mode		= 0644,
-		.proc_handler	= proc_dointvec,
+		.proc_handler	= proc_dointvec_printk_deprecated,
 	},
 	{
 		.procname	= "printk_ratelimit",
-- 
2.56.1

