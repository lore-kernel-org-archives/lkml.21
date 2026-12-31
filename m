Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743637;
	b=dNkn4R92MkAm15tcMDU1HzkJdddV6PVlq5t4PktwP/gtQqu92PT+/CmQqdseWal4E1jJ
	 asa35B923oM6Tpt7J2M1UZYz06VBI8Z3WGgC3Rs+pwY5LdOVYB3y5gK+VuDe3IuLonHmK
	 v6rl6n2aAM0PxGy07nhqb8l4+oQLvyFYjGoFBm7b7j/eRKI3si5log5S8A4io2W+T537L
	 qeQqL3Is49hB7X6QlJdiyEMkg5oxAkUT9M1lVkbO//5h5xtllYTS1u2q4HnrF+sVXpawq
	 rQUhOjYBHr8XlggL2o0+8Nw6hqsyQOEwSZoVqDoq72YEe5/gKknpNfhwFIfeZou/YNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
	b=mgKl2FuHd+2YYXp3kfA5e0TQmLQZwuOsCfwtKupMArxTaGItu836c3es5qlV0Er0aaa2
	 sOBkZ6RoZUUj3NV0GtutVaN9tJ1sdQpWM1HlRxWtRVQ+Y/8ZD7dEcOSzg8NffUeGLBjyy
	 Oeenqum0rAkt0rvdPBHu3CuV9i8pLrhq2bETdikvdWd6KDKQk74OZfGVBsYGn+MlGJsQQ
	 r82v4v4tSV3C8p0vK5Nz1WvUiUNT+QtKR4Ju+Hl1ZwTVQr+NJsoDMHth6xQtyNVoLIq8Z
	 3ckBEOGPU0cna2Ezit7tQVqV4pIpVHkyO6VetDNNF/UafY8Gz7Tb+jxxn4uk8I7ekjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fW4DouGX;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA675606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA675606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fW4DouGX
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-721201be263so4246165eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743636; x=1799348436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=fW4DouGXtOIFaQAO2xJzDVoh/ymom9qhJKkCIaenWz3DSiFqswgVnyCgjb4hu8KT0H
         OKrqh4O1SSu92zAnMvDtYkMu4U2IJ2CscQ9q8Woo7HUbom+ieljAc9dao+p85Hhf1BcR
         hf76dNuZ+Qmw0jtMBxpUe9hfKvSwOLe+3WTO6Y1A/Xd/BJJLJksem3wkgCk8G/sVH6mL
         RXmyZf0RN/nGNX13Hqwji0s8p9/N9+1uc217Ka9SDB8YTrbfOrx5PoTAiOJJtGIzSoqy
         xxBVpux+gCFFW1rrXJG6WAODTD4eQ9MtzvCmDjwPCFAWfO4eNdeyg5lyL3BwnCu5Pcjg
         v3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743636; x=1799348436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=kEHFZT1DV3RKAdy2Waea/eEpOE9NjVj0vudSnG+qNksFy+PNmi2JvEQNaowVIxR4x6
         WyMRXWRMQ3Whegt03p32xr3M0/nfMJWB+4od8Gd0c8EXtZcdvgICW2OeMZxG5rnN9rPX
         KDRIVkhALaQNGoDvrb537lFIJ4qZF9wyy7xjbvg95goFG+NGubx1mIzOVF1hizOx4ubr
         IyTvhSO0ByR28s3ojikZoKoIQ741/9yhlbdl/O95n0yZJdZ/WvPi+rFKiw+urDz+qbrA
         23IVgUK4nZEkdyY8NjXpdoa1jzoUnK02sVzgQWyp7i6/aaS/7TBMnEXwfbXErqUI6ZTG
         jblg==
X-Forwarded-Encrypted: i=1; AL+hErHvYmP8M/zuHbKgb2h0VyeW52zOuYhPpgD1oNdn1nxTGDfW58JbzqTLN4l0jchO6EjLeKKrLYSZGT3dnUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhMtO9pwe6Qge2fACJVSlHyXAWQUii327lX4QdCa2TOiZrNaO1
	vp9MBlxhEREMI9IfY2EwYGm/iQeNO9xqXzIwGKqMNQDJcr42MMjef5+g
X-Gm-Gg: AZFdTZe7mqmCzIoghJNPvVbsSJo4XfnGfuoDiSXeSHYiUNdTOI4B9SZ6kFnggPTto1C
	6834duoZk1kUROgCE+EqBTCHNAetoUEfdEIrjVBmhCbvuc5GWQfDEJFTmmUqZ9rXe/evJSjwTyu
	WtCe+ydORIZLZLgEhPZ0FikDQYzQRPtQTNkCLXoPFoYRT2ekZIxyg6lR2T5IZzg8ABpMmN8oN0g
	37SDUuZus1Ua6Srzg3n6TEYkHDOC9ojosObdlVTbiqMiCpNQjZTYWQwcHxcJ6jcuAPaO/XHAyJK
	PC82XYWAzRe/g87Z4isRlgsyQWDFWn6UAKnN3kvYp1j1XCTTxCtaHnZEzpjU3JBOi/pYNShKr7v
	53n3HA77CnQiqathlJ4Yp7ozM4IJ2lKmsUE0MfmP+Ru/I2XMMQzDDoB3Kbz3OBW6t4tP1Xqxu4C
	oVXoA+W7dPH43nNqcvctrvDTqQ+Dn4L92kNjmSNZ6nlKU39qH6z6cSRGPEE4psNza4FiDfTGryw
	KuSuj8cWtGNtAzKkNrMPz+DFzgu8K2/LwHbrQbH3n3k0LZvNv8lr+7t3WfIaAb3UUQ1mHqNMNcx
	KDgpg82Q2bp1rFi+Rvm2oYOjDVOV8W3a9Cm6DICDkqhEvKwTlSfoMMTdZE0k5r3RlTqWA9XGZJb
	jWiGTEE0Fdosokvlz+g==
X-Received: by 2002:a4a:ee0a:0:b0:750:d75d:c46a with SMTP id 006d021491bc7-750d75dca0dmr12792475eaf.37.1798743635565;
        Thu, 31 Dec 2026 11:00:35 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:34 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0"
Date: Thu, 31 Dec 2026 13:00:23 -0600
Message-ID: <20261231190023.147890-3-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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

This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.

That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
created, and if they deny it, the namespace can't map uid 0. Existing
policies never had to allow that. In Fedora, xdm_t can create user
namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
two of them, fails there:

  bwrap: setting up uid map: Operation not permitted

GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
there is no login screen.

This reopens the gap that the commit closed. As in v7.4, a task can map
uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
Fixing that needs a way that doesn't break existing policies.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Suggested-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
    
                                          before    after
      Fedora 45, SELinux enforcing:
        lightdm login screen              missing   shown
        in xdm_t, as user lightdm:
          bwrap --unshare-all --dev       EPERM     ok
          unshare -r unshare -r           EPERM     ok
        in xdm_t, as root:
          unshare -r                      EPERM     ok
      AppArmor, profile without setfcap:
        bwrap --unshare-all --dev         EPERM     ok
        unshare -r unshare -r             EPERM     ok
      Landlock without CAP_SETFCAP:
        mapping uid 0                     EPERM     ok
    
    The root and Landlock lines are the gap that this reopens. The namespaces
    setfcap_test selftest passes, and the results of Landlock's cap_test are
    the same before and after.
    
    An LLM was used to help with this patch.

 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 8 +-------
 2 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 370961fde45f..91232053775d 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -86,9 +86,8 @@ struct user_namespace {
 	kgid_t			group;
 	struct ns_common	ns;
 	unsigned long		flags;
-	/* parent_could_setfcap: true if the creator of this ns could use
-	 * CAP_SETFCAP in the parent ns at the child ns creation time.
-	 */
+	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
+	 * in its effective capability set at the child ns creation time. */
 	bool			parent_could_setfcap;
 
 #ifdef CONFIG_KEYS
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 46e0ea2bcad0..7491dc4c05b2 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
 	if (!ns)
 		goto fail_dec;
 
-	/*
-	 * verify_root_map() relies on this once the creator only has
-	 * capabilities in the new namespace.  Let LSMs deny it, but do not
-	 * audit: the creator may never map uid 0.
-	 */
-	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
+	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

