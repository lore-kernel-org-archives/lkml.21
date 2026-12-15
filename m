Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371884;
	b=f/hJtvq97o+hyz133MdzhihEU+iKfNl2LvfFzKOR7y2UrGTbZuXQ85gDag1fET7wjwVl
	 wqTzCVGGn8BU8hsPWGaUMn3cBjdlVfJESb2inBF1anYAbvXfxPZkMTTHAfZRr9kAKh1mx
	 wU5CQ33mE8L83XoJAHKSAwSF3WRal2cXk8+E331q9Q5691SR2TS6ud4nRB63UaRVjaxNc
	 GI9j8OVcpZfF/0U5qZ0AX3F7GGsnRqhd/96tQXfXpkhA15srZeQfAls2qe/n6CRtEGISD
	 uKtf+OXzQ2hDn1kOlFnd63unadstMkSBn6ImNWcZp3NxSQCfHLyK+D35daGRt0Cmq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=1PMAuMqu+lD6i/taafhT9p9lx40l1HNdn7GQBjK2x8A=;
	b=hIvUP8EBY4NAxtyg965uy+kwZmGrWi299qK2if31CYrvwQzScROttxa1xMjJe4QEr+zt
	 dY6Y50I7tBTu3c+2G07I/kWrBSMbS4CpROJGze3ppF88JyFkBpPFo1nSnUNhK8EJB9qXw
	 d67YDJFLoIlJYswqdCGQDKiLCDetUL8Ss31wvWeFqFowKO4jY8p4a9EvQkTxdoANCUtsA
	 th7GmjByS41DMZbYuYVig1bof+otrk8+IG2ntji7+pRfq+h4xzYlJG81HdMcUGH58lkBR
	 wkgF9lXLDN1vcNUnuB+Dapa+CgYWlvykpqMk5nq0BkiRmggovMMcNtsprMmHNQnlpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NUiVcUGz;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C05606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NUiVcUGz
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so800366f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797371882; x=1797976682; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1PMAuMqu+lD6i/taafhT9p9lx40l1HNdn7GQBjK2x8A=;
        b=NUiVcUGzBVkJ0uCe8Y/Faxl5JqHBQw8FdpNONCyg/XT5ZPkZunhIo7YUtjCnbFGnkZ
         SWCm32qT8MOdI/nzUHmDc540QOXtlIlzDWgc8ZbQvP6nfqyBR/MCXHIov3tKlnN1ib8d
         RkVPu1IjU4EbdoyH4v4AEZRny816gY3S/z2aM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371882; x=1797976682;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1PMAuMqu+lD6i/taafhT9p9lx40l1HNdn7GQBjK2x8A=;
        b=ZOwUU7aiwkLP6OPsiUyKO9jGm/Kp99crxV7occHXnIocF+wP7r7qMSv7Roo88ivD81
         vyrsZfs0JhJivoP/TeZAaoM/da21BJGI2T6PnGEIPJfTDHDfzGdOeUOk8I8inTBAW4Th
         50F/j2PHanDyMfqfKJLdBk1EXC6QISiwMHTSNhkMWXcFWt4BaEOFw+acO72NK5aDhz4+
         +jXyRhNrnYN48elpKunkK83DEUN/PKb84CkMLCDSexf+DAw4eHwrRG0NqL0B126CiAav
         2Q9yaRBMqR7ktSNKKGl+BKnS1MckpS898fIl4e70oNWyK9Y2/Ni+O5KPb/bTcliVUU6m
         I99g==
X-Forwarded-Encrypted: i=1; AL+hErEu6KDwSrI4GKY/IZYFyuN7H8CLQSEQcC6c0i4PPxZR2Fo8sK6NfvCZCrIxCjBStEaJtGKIgMW97RAajck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPtUqFMo5u+9x5bTMVIIJbD8FO/st1hWcE1dXJF80AywRqCY07
	FOrSkNVBjBCSL3u7ZV3V//TcbKcdjGEGNOneXkxYFLBfQkHxM6VMnjV9imNQ5JLY61I=
X-Gm-Gg: AZFdTZf7VXMKpdK0NpAkcvATc9Xlw7csl3URLV+eC6rWtODBXVB1y70B3wepr6fPvl/
	QEBX1sc1Nw3YtWdi10jtvvHP943saSP7H8M1lWdIyzJp7P3RaLh+f92C1aeNUthehctVC5gepVm
	bWQnbG8gJykCC6EnFikPuJnhvFJcuNBt1OFBo+9PBfTLorOkjfgSC17kK4I8gXRgZpaX+9v7jqY
	OILKN/QDIf85yvnhXIyw0I0NlufCp2k79xxWINMCMImkWYLCRhBlhvBbVsIuCVH8+b/vHK+pOJn
	2y6UCCz4vR97uolItjudoBWMVzFX62/zDRHM/dZqH5lSoZ8lMk8chi/thlr7I08ftL5iSud0pmI
	wC0h7SkltI61S6R9Byo9ENATZtLWdcDBXzoxkf742FcOxrkF1Bsls1sBnTmOKwTkDlWRm/LPPDn
	RMTWKeNqRxsbFypPhzyoH9xqbwPEYOn66erDo7MMDYqssFIHJdW62xu7iGjy5qaiz2ZgfISehKE
	MGYJJwAJAcobb4GsUw+WzdDnYkb86ID4Nc/+wOsuYc4Mrg3udcXsjl1nfmTHrNAy4a/lzMtkp/e
	KZwgZ8Fd95k2nfllfN2J+WjgGY20t/Z+LuRk2sjdlHfRy589BuaGSTKYv+vBZDB0/K1OvV6r0+s
	iQjEjItkHp+idpLE4rAJ/5Fj1Y6M2FU5xu3aIhB1BYCgxFLTS2oiUENOvCaMvDZIzPfbhQJ9ktZ
	rt6FbARMtzC+WLj9eWPe4YnszoG+6n9TfciawECNWilAAHwdsErGpjwKgCgG9YCrK0IfvEuAR4n
	oIN4RptZN8iiCQmWM1ax72uBa+wCItoKDpcln0l+tlZ7g==
X-Received: by 2002:a05:6000:2c05:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4ea5bb7e1c1mr1213768f8f.10.1797371882294;
        Tue, 15 Dec 2026 13:58:02 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e8c5sm1127198f8f.18.2026.12.15.13.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:58:01 -0800 (PST)
Date: Tue, 15 Dec 2026 21:58:00 +0000
Message-ID: <244851da347beddfa2ec6523df9e3ceacf5e5146.1797371809.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] kdb: Stop kdb_setenv() allocating memory inside the debugger
To: Jason Wessel <jason.wessel@windriver.com>,
    Daniel Thompson <danielt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>,
    kgdb-bugreport@lists.sourceforge.net,
    linux-kernel@vger.kernel.org,
    Nir Lichtman <nir@lichtman.org>,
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

While working on my printk per-console loglevel series [0] I was
debugging with kdb with lockdep and ran:

    # echo ttyS1 > /sys/module/kgdboc/parameters/kgdboc
    # echo g > /proc/sysrq-trigger
    kdb> set LINES 10000
    kdb> go

This resulted in:

    WARNING: inconsistent lock state
    inconsistent {INITIAL USE} -> {IN-NMI} usage.
    sh/96 [HC1[1]:SC0[0]:HE0:SE1] takes:
    (&n->list_lock){..-.}-{3:3}, at: get_from_partial_node+0x7e/0x4c0
      __kmalloc_noprof+0x575/0x7e0
      kdb_set+0x162/0x610
      kdb_parse+0xd7c/0x1120

...followed by a hang.

The reason is that on x86 the other CPUs are stopped by an NMI, but one
of them can hold the list_lock of the kmalloc cache, and then "set"
spins on that lock forever.

Before commit a30d4ff8193e ("kdb: remove usage of static environment
buffer") the strings came from a 512 byte static buffer.

Let's go back to static storage, but with a buffer for each entry of
__env[], so that setting a variable again reuses the space.

KDB_KMALLOCFAILED also has no users left, so I have changed it to become
KDB_ENVTOOLONG.

Link: https://lore.kernel.org/r/cover.1796617059.git.chris@chrisdown.name [0]
Fixes: a30d4ff8193e ("kdb: remove usage of static environment buffer")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/kdb.h         |  2 +-
 kernel/debug/kdb/kdb_main.c | 28 +++++++++++++++++-----------
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/include/linux/kdb.h b/include/linux/kdb.h
index 26fe4ab81b42..baa918c9147d 100644
--- a/include/linux/kdb.h
+++ b/include/linux/kdb.h
@@ -102,7 +102,7 @@ extern int kdb_initial_cpu;
 #define KDB_NOENVVALUE	(-6)
 #define KDB_NOTIMP	(-7)
 #define KDB_ENVFULL	(-8)
-#define KDB_KMALLOCFAILED	(-9)
+#define KDB_ENVTOOLONG	(-9)
 #define KDB_TOOMANYBPT	(-10)
 #define KDB_TOOMANYDBREGS (-11)
 #define KDB_DUPBPT	(-12)
diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d..75c30cf56268 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -101,7 +101,7 @@ static kdbmsg_t kdbmsgs[] = {
 	KDBMSG(NOENVVALUE, "Environment variable should have value"),
 	KDBMSG(NOTIMP, "Command not implemented"),
 	KDBMSG(ENVFULL, "Environment full"),
-	KDBMSG(KMALLOCFAILED, "Failed to allocate memory"),
+	KDBMSG(ENVTOOLONG, "Environment variable too long"),
 	KDBMSG(TOOMANYBPT, "Too many breakpoints defined"),
 #ifdef CONFIG_CPU_XSCALE
 	KDBMSG(TOOMANYDBREGS, "More breakpoints than ibcr registers defined"),
@@ -147,6 +147,12 @@ static char *__env[31] = {
 
 static const int __nenv = ARRAY_SIZE(__env);
 
+/*
+ * kdb_setenv() must not allocate since it may run with the system stopped or
+ * otherwise borked
+ */
+static char kdb_envbuf[ARRAY_SIZE(__env)][CMD_BUFLEN];
+
 /*
  * Update the permissions flags (kdb_cmd_enabled) to match the
  * current lockdown state.
@@ -296,6 +302,12 @@ int kdbgetintenv(const char *match, int *value)
 	return diag;
 }
 
+static void kdb_setenv_slot(int i, const char *var, const char *val)
+{
+	scnprintf(kdb_envbuf[i], sizeof(kdb_envbuf[i]), "%s=%s", var, val);
+	__env[i] = kdb_envbuf[i];
+}
+
 /*
  * kdb_setenv() - Alter an existing environment variable or create a new one.
  * @var: Name of the variable
@@ -306,24 +318,19 @@ int kdbgetintenv(const char *match, int *value)
 static int kdb_setenv(const char *var, const char *val)
 {
 	int i;
-	char *ep;
 	size_t varlen, vallen;
 
 	varlen = strlen(var);
 	vallen = strlen(val);
-	ep = kmalloc(varlen + vallen + 2, GFP_KDB);
-	if (!ep)
-		return KDB_KMALLOCFAILED;
-
-	sprintf(ep, "%s=%s", var, val);
+	if (varlen + vallen + 2 > sizeof(kdb_envbuf[0]))
+		return KDB_ENVTOOLONG;
 
 	for (i = 0; i < __nenv; i++) {
 		if (__env[i]
 		 && ((strncmp(__env[i], var, varlen) == 0)
 		   && ((__env[i][varlen] == '\0')
 		    || (__env[i][varlen] == '=')))) {
-			kfree_const(__env[i]);
-			__env[i] = ep;
+			kdb_setenv_slot(i, var, val);
 			return 0;
 		}
 	}
@@ -333,12 +340,11 @@ static int kdb_setenv(const char *var, const char *val)
 	 */
 	for (i = 0; i < __nenv-1; i++) {
 		if (__env[i] == (char *)0) {
-			__env[i] = ep;
+			kdb_setenv_slot(i, var, val);
 			return 0;
 		}
 	}
 
-	kfree(ep);
 	return KDB_ENVFULL;
 }
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

