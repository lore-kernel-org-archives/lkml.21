Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967421;
	b=S/0HHm6AkYyf1qQs5UX2K2Mv2SZakFVCVVDAT2xPQttngDWxCVPSxHo3IJ+qyaNOBnOF
	 eBfLWZPKlkvvEbt+Zkxm5vpg4RtsgpTh2xL+KsBck4seOT0PwzBHlGEtn0Bh5tbaxHzb5
	 WlzBH5M4uYxe3kJxEkCuVjwdNtIEt5f/+hYo9SjNkAaZO+emI9P0Mzdcatt0mPIw5VXy9
	 Rai1KppvuDsbuRNMHlx7XclivPQoDhyKEQvvBvyoTW75mV7SWzlS8kthZrOYEAC1o8mXD
	 sx9dYTc9w6wYRXoxNXpms2K/GoBrDuwpVKxFFChoSDNlS89WSFAPbnnKIrtuRutSytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M/ZSIORuTTaOpnp6pTjBBYgoeMv2fvaTs1c5ETvYZws=;
	b=QtOgFTFAHHB2xCQclAGCXhI2RvAbCOaNcfbOgYxILCkYg7mAfglke4KlJFRy6aaOKKoi
	 HKc+vTg3N3j1b7X/OvoDqOAPDSQrXZ3kq2dif9pCVTGhVu5khfopnGyJDK9OIqrwy0QXg
	 /h4kql4uYy3qpzvmfNJW2UL8viusH5++CRaVZAg6qUU/bj8mW+PxQ024YNoMKcX5KiYQT
	 NXpiKT2O6WIQessV7w3BA9Xo9tMwAhDfMA6FcjqzJhwRyARBYza9heKpiALjMPbFwmdnL
	 g7ZMkFsyBiXcx79oi/upCe3GKyY51T8YCUxhqRFwnLycSyf8iVEhV8i9TIQETDmrpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU2Eb6jY;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3CF606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU2Eb6jY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso1959551eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967420; x=1798572220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/ZSIORuTTaOpnp6pTjBBYgoeMv2fvaTs1c5ETvYZws=;
        b=CU2Eb6jYbdPoTl2PVUKVPc5WZ8bH7yV9g40ltF1eDwQZuwiRThfg+MGl0q3spAUvgi
         ceqdKHZ+rW5ToittTFCPqN8+MAMgAUGZ+aaqvB5g70ZdAhFRKD4afTANykPVYoCUWpAu
         ls9t3PP2SCAe45YlJbQruw6oi7PZCh0deKv5VZ60vXDiPhPyyjzYB1SHj95Li0Vl7UIo
         ixFmRPZ0lRUuO4gAhLiU3+5PFhql1hs+KSQxku4DsKi3o+xsyeJIH6BRIw/9mgDHpDd6
         GX/yJEw0VEgG+aNjHaJeq+fVGm8IGRY1RZbHacqnR8hkE1KF66Nvm8Apdn6n7+4eqtO9
         7cQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967420; x=1798572220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/ZSIORuTTaOpnp6pTjBBYgoeMv2fvaTs1c5ETvYZws=;
        b=HDZ6YBiK0aIAYFc3gvnQWKoed9DyKu1ItTr1uOwBnXP8LgMBoSpmJKVrK5JgVME4Pq
         tuW+DOw9l5wFTBiK2ycjZNqL+m22EVsCjWFGA3iLNURBNlretg2e1ZI1VQq0zanUYTwR
         5VWKCisVmBaYJ9+AEbdbPCD2SRhaAHxCyaOfIYlm78aA1Phj217aVs9JrUFt5pm0CRcl
         3RirUPkb2GhAZGjgXH5TwUKNPbxP09HeKZOnVE8xKEmnfQTHhSdIAujgfOQMbfNqHqKL
         YfFWiTaS/8F6vONqvPmgXF+vywlZcT+UHhjgVLdVgp2gnILovt1IEC7EQD4iknUqud5t
         +cbg==
X-Forwarded-Encrypted: i=1; AL+hErHOH/YVVHmijX8DtdJkQveL/2+lfHQYKADxuURIPHzAPSUcJTWUK/bZzjyZX7jn9NZURSkJZQLnScWGKcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6tl7Jrp+2tv/8AYsR0Tlgrdw/28B9jf4b0wbnkYGort3N2jgl
	BfZQ9JkdyAJqPf4MiTfCVunk7u0EobS3JU+bOU3pNSAJsgrEr77JlcBKGHHR1g==
X-Gm-Gg: AZFdTZdyDHR8qGfqTF7ptQOFAblESFThmioZHca2I6tFvoU/WW3vqyAb1TGYY4gz+3x
	20veWIbiO7mTQKrnLmKqfs+7T8k+mGF4pU12Acyb7xPqRnwivYp9cwDVpS8V4coERaRM5dgjCfB
	vVUslDU6I0x7tP9nHZRavJYXWUd4Jvq20IgdsSub7TxJa5VfRvnIl0rAONFLrCmui9VzW8KjeHB
	zRJuy32t1JGtyyH9dz7xnvSPjWThDQz3vZbP/qdyeKWvk+Bf6pJi1SjeT09CazjmQ1X4Kh4njBp
	kn4Jvl1lhuVfebHN5CkcXONCGyIR+XutzkkaD1A6sUtAMDIIHzdPZUyoARFeprD8Fd6D5bkcthK
	QG+Rfi0ewvgMwbdRBJ+jeoiExwnll0qut8djtHz7lJij1jhu+4zNywOeojnret6X5jg8Os9S2PQ
	2LcNCjqFNSuZDn291Tg8dFcyd0AXQEmPGsQRmvCtDxmjVT0eqpYTL0oSgFy7sCah7vkyn+CW4+N
	uj+NwVZmOW0GFWA0Fe1iPfTvZhiOuTAneWRpWwDRuUE+atidxWlhIauzrtPYizFmpTrgSmRoobA
	59gKTYkgPm4uTBnyIHzRRjB8KEXL46nUC6nPpEBBNTvr5TLiVW7E6TFWthEo9//rwIOdilbJ47r
	X
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38b27837dc3mr4526693eec.27.1797967420133;
        Tue, 22 Dec 2026 11:23:40 -0800 (PST)
Received: from operator.. ([202.148.63.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300b51sm35604974eec.8.2026.12.22.11.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:23:39 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ipmi: bt_sm: Replace deprecated strcpy with strscpy
Date: Wed, 23 Dec 2026 00:52:42 +0530
Message-ID: <20261222192243.67598-1-yadavxashutosh@gmail.com>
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

strcpy has been deprecated from the kernel because it does not check
destination size.

Replace it with two-argument form of strscpy with internally determines the
size of destination.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 drivers/char/ipmi/ipmi_bt_sm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/ipmi/ipmi_bt_sm.c b/drivers/char/ipmi/ipmi_bt_sm.c
index f41f78972b9c..36aa93a214b3 100644
--- a/drivers/char/ipmi/ipmi_bt_sm.c
+++ b/drivers/char/ipmi/ipmi_bt_sm.c
@@ -150,7 +150,7 @@ static char *status2txt(unsigned char status)
 	 */
 	static char buf[40];
 
-	strcpy(buf, "[ ");
+	strscpy(buf, "[ ");
 	if (status & BT_B_BUSY)
 		strcat(buf, "B_BUSY ");
 	if (status & BT_H_BUSY)
-- 
2.43.0

