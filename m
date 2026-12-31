Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743633;
	b=vAfwS1WiwH2y+gdSu96i1JPQVCBMN/0yJYhyqSuRvm+eFVb1lVfDykaCSXVYSBuqWMrn
	 WeJ0LN7RRDj7r1iMZ2h9p1PoXfVZgNxmKZVTME3KxxVUZpMimOCnzQaXWChjuW9IqZv5x
	 rMuMny6EUVEiSDNDDLp/eIFMljfFXgNT0j8yPXqr7K3bZ4uf5kyiuO/oIGj3fxXXu/DyN
	 HkEmwe9sPrx1aHGKxcd1RIFkruOZTE15ORhP1Dt5TweJ1792J735QmJhLZCLdfWqdb0zw
	 WzlXt5OQP0hOK0kRYBLQeIPpauRhhIBE85QF9Gi96GNSdVH+qzXfg1vp/Z1/g+9KY3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
	b=KP7nREdT1Q7B9KG9ag0jvK8rae7bh7uajzSM8J5zQ16IisOM5LRDfAqiVqHpoCkNMo1k
	 xrH4QnOPfCBCOU8PW4AkluATG7qbX8BFJwoLkTqIISQNrU+IJGxfzebmx58vbE+Wx40t7
	 JRcRDBpP1BRIs7eSIegjZ3obKeaQ9IaKEe2xjsyPxYsJUbOkno1y+ZZE8ALoHVBfkZtsD
	 sMuhrsnHX9GjmtM8nmXE0+Na8ExDKGdnbSlteZg96ZvjT6hW/aNAfEEXzjeHK9Op6uY2q
	 TojTgKs9syIlR6A/rNZEsmwfrKbwxW7wEPPhWaqW4vwFlx4zEZymmFcHu5Hi+n43AwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF777606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF777606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86882c3d721so1775171a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743632; x=1799348432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=ZWQarWHI8+nSxTUVFwj6NpPxcWbDPdS6XyOyFCCjJRNadtqcUnDfY7qcWhGhhxC8z4
         EJn4MHKVTl9EP08CUkeL1iDeophrmE3gUr8vtCAtIcvxW1PGgOR9+VeeuwchNdxOIR+6
         20XHnOEho/wpKEEW8xqKpc2QtO188oBHyh8TFtTurUJaNETkDiFny8ejswbytO+LKqq6
         0fKPr+KM7GYA22Qd5bqsKtWp0++8gPZWLkzQJ6dETImKjj/bRMi44Qf2RYPIroggU6sI
         QsspjIIGDS8j1NoKfTrGim//5lwqxwOBccpp0bKxQX1kXuQIRMsUPnxXXmBDeY26QiRS
         hJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743632; x=1799348432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=WdPlIm/i4iOBl3mQfWh0n8HukBOVspMcG5c+fiGlwZOl3BN4NpZDAVtNMeOb2LFVyc
         t1n+e8xgJs5n1aLOqwQA4nOUAK/mqCUFv577Ay2h7T5+ZB5hx8BouOAK5Muy4BUFQmKB
         7yplNvFZnesAkBDRRQaB7qKk3KrJiG0+EXIBf2eEAjjSalkZ5JyWwsGYAhWQenifbJqz
         NUmLglO3Z482Lj49f8rRDoaPn4FIQvZGU19rqBjWCX2KQE5wu6UT5XwcmwaJ3s9R/8tp
         seQ+XgckbesmqqRA5EfC7uKRwhuuFBOd5jogvPBnsiFWXg9CL/TWQNsOvBIEsVrQzemN
         iSmQ==
X-Forwarded-Encrypted: i=1; AL+hErGYyRJBgMA0xvvTnqheYaEwZQ0KQ+0CCroNcWvXoBG2F4OU8F6mEILjouoVbbqViSo2KHpTHLk+yuyduEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdFOKPD+BmkLShrpSrFeZ/5lJi2JcnNArwYXRgCjIGWx6GTPpl
	J3d8YieGMCHZ22SLd8mudGooA+p5IZTCjuKnSSTW8tepUkJ3H1563WRm
X-Gm-Gg: AZFdTZcSCG2i5yoN1FKc+E9m8uiv26tH8y6fe4meJIMk6MQahZ+cdoMmcwist/8/qRx
	435/0iAc3Fez2G39RZyrZG4OUhOOpxfVCp9JCxR3aBODBaIPVBKDKAkeOvFBZUYKXs+C8/+DeTI
	PZ7fanOQAPgdxNT3LKMCsdEsoaN7XON3ITMTfDVW5uyKHD2huNkdCtUvroUqI4hwZ1GXWdKihWL
	VXFHuOQLbFIQjQjq9T4CwR3SZGX6DUCT6Nw3RYGHAhqqr6e7lwWVWL5pjQiZ4IrUzyoD1x3FpM0
	+iBS23gznKegBKs4mUZdQfDc3Z0dCum55BuQpm04NcHrdVEwqrS3slKLPJHu1m6X1f53asA4YM4
	GR7qWRqeEdtX+nT49M22jc4gispsBOmkQYrRpOrbA44z62zGNZGugXGT/SRz9bApGc8ikYtv8os
	fvp2NLBBtWF3jsGFaYvypIo30U3LOlWwf2XKFA5lWkBvRtVoMUXqRt5KJBH5SaZLEpe3Kpr192c
	tGUoPFKvVCovqfNG6TKJKMZ3Hqu9swoPTxd/16tlc5Wm6aBFAyGcS4S8e3omQIArXjy0BFtN0h/
	EPbgz8YpVTUWFL7Zwldukrm78OgTgwi3MjCyxf/aitZjAjqMSfKpuzhzC7cK9KVdNzZjJpJAmGJ
	42HQzv4/IWVAdALlzVQ==
X-Received: by 2002:a05:6820:200a:b0:735:90de:a0fb with SMTP id 006d021491bc7-73abcd62dc6mr21297318eaf.3.1798743631846;
        Thu, 31 Dec 2026 11:00:31 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:30 -0800 (PST)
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
Subject: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 13:00:22 -0600
Message-ID: <20261231190023.147890-2-danishkhateeb03@gmail.com>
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

This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.

The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
and no LSM looks at it.

Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 include/linux/security.h | 2 --
 kernel/user_namespace.c  | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/include/linux/security.h b/include/linux/security.h
index 16483d552be6..1b58f53cce16 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -75,8 +75,6 @@ struct nsset;
 #define CAP_OPT_NOAUDIT BIT(1)
 /* If capable is being called by a setid function */
 #define CAP_OPT_INSETID BIT(2)
-/* Is capable being called from the user namespace creation path? */
-#define CAP_OPT_USERNS_CREATE BIT(3)
 
 /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
 #define SECURITY_LSM_NATIVE_LABELS	1
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 2a5ae7f338f9..46e0ea2bcad0 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
 	 * audit: the creator may never map uid 0.
 	 */
 	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP,
-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

