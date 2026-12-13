Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123348;
	b=X8zMbdxO9xGhEuzYKEYxxINLa5Dc8vgQeEFhZkwR4C2hW360b9IwIuOzilK+KwVeTeFW
	 xxQjX/3CoeCEbmoT5g/h/cAcWVYXsioA1yMQ8lyFOLAQh3sDVciO1ei7vZ2I3CSJ9B6a0
	 vEB8onA7t5dL5VpYY0Vlew77gv++R3NNgF4D4N759I3Xe7jifppIXI4Xbl83WZoeaP7UP
	 4iolushOOzimd2k/8uKuckJvOL/6EK/QXciEMy9CI4T5UUYSIMzQBIeCpq8tJ8ksazKlY
	 GOTx7sywHYpc8P2MDiHMt9zxQ+tfvgt9kZzSqx8K8ZQe41Q6XJKom2D7C1iNoWxnShw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
	b=DGxhU6w+sOBnNzrfBHupq+1xSS1sXpofGf4hu/wf9goVZNI+RfQvqkZOWhoezFr173NH
	 NBY0w+k0cci4Wg58fNfuyx3QgPqknBENQzLbDE14Rh1KLWMOReWbsuJR7yHHkcUE+8a6a
	 VBpfmhqr/yQW8mPzLwNIoE74YPctEagzfpnii/ZGraODk6KpctBOZn5hQl649CEhaWY+C
	 kEnHPUiSSVFgr9GjeNnFW26mzByCR5OozhzvGJsDoyXQKOvGfAaqdfTWI7u+UrmlxHh35
	 NIPsBok9b6Szh0SHqC55GpoVPAfvCuk4p8XLfJiE12pTUoCL8AaRk/qEdR9Inqnak/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IykgPkn;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D1B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IykgPkn
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1019828a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123348; x=1797728148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
        b=0IykgPkn6A/pfX4y3o7KCJ05/0ZGiVIyU5AsdUDn57YqcZ6y5NJq/37/wNK5j2ENrB
         BQm6uUs0XY0pAW0pv9hs+gquGwzP87e/Ez79Nm2AQeNEmmzKvgpxrch88CdQkh94/v+Y
         DAg5FesaVezbKGlqsMyzVpREvuzGqIa52Uee8bOAGtlPdNiV+uDCea2mBgTGd5pOZatU
         1aL4Y2Jhr5c6w2UBK76XAzVPPN/nLCGCmQIbHasLgAt004vkRX4NBTAi7z0dMNJEJ95k
         wxt7qa7OpKW2dYpeAnjIdyJbNIGfhtBMWQF9DJqQiK3M7OZgiMq144hT26tjYlojvpeZ
         6bSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123348; x=1797728148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
        b=JdoPZ76fMnqx13f92awoyU3lrJpP0sxENlkeLBATxxtQHCQhlst/tLmRmeDrvv6cdp
         wwpqi2qrvc7TgGQxBLG6BWyAx/wIYXqt94IXUuI+a3tR0kIHtGcO2NRZ2KYbpAisxPdR
         lLPaaDw/panJN9MHe3rIOx0Vs/4CAZKeGOgCNmapnsZWICmgofNpoe0dD8mZ5iAhKASE
         O9f+mCqeSjoCe7Uyk6jSMDNnYdJCIwN4V4PplQ2g7louavFhmTo3pG7MbRrOHWDh/1h4
         aq2D11rKXFPJB9T4kllmzRbf4w1p+CZjf59dNUPhTKurPYnSgNR4icPN2XNg3jClHJ1l
         1KNg==
X-Forwarded-Encrypted: i=1; AL+hErETWQM/DWt1eGVu5LmUfJ6svcwVJVgPFc9yzlHUog6SyewB1XMuV1YHVlY89XpuYtfoiRfduWzv2GF+rjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMSgGbDZvYxFW+zhoG9ryauAP07jHJehhTwRUvtnnPKh0/wZBb
	KSFc3oh9nzkZwRnKVq2pP+shbFlthq0JN11WXKVK/ORIlt+NtP4j/fZv
X-Gm-Gg: AZFdTZd3K9nC8Nh5vsMvEK1BDvYYHMGWfNvbBW5+WhNhgdMcRxyDLR5uWmHbceU7pLZ
	ZZLqZ7hx+6bn1CpUYZnrp5nsBQiDUq4q2H6ZgPPNPwdcJFA6mwXH2si7crRSGLqJ4GYSn1fu3iD
	WG28IC5xjc+qJRlVDDv2H+H+hmdSQi2miB4vdjoV5uS7w2NSFxtKFjO6tVlM/XQEwN+2fUYKJEo
	lqKmFzX90LiV/Xw7liIJcwKIjndPPTkn0Hn2K813P8QnPoh7o7Vv/ziX2cwUPCkQ4r8yHWl2u4S
	L+jtrYCOw0si7BffQ+Tas3XBgL5AMfSD9Bwdg+6yQ60Dso0bGuIwhcxkpilC3FUs6rpOKA3MnoW
	iuC5I69U7VCRoin0iKwEcqJ3Gy/cJnsoGpcJ1cRe+CkgBfBIX+CXVKsqER1bCV8KpZNypf/egfj
	BE+rxc3t6EnkrfnYitzxr1mtCqdz+/lJhlwGOOsksyzFSwYglD2M66DmUeRYMyrXSD8+kUxkjab
	jzW+Xptoi9enyDj1FQ7ILp1wYrm2mfkDSJDsdCZjrkwwNggJVE9+BRbxLMb358nasSSLnPeQV6U
	euzTaMfcOUtKkVf8ijUYNEuFPI+0eB3Pnnqulw7wEUxPKVSaqA==
X-Received: by 2002:a17:90b:2809:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8e9fed126mr1479380a91.28.1797123347655;
        Sat, 12 Dec 2026 16:55:47 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm5672652a91.2.2026.12.12.16.55.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:55:47 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>
Cc: Chen Ridong <chenridong@huawei.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Sun, 13 Dec 2026 08:55:34 +0800
Message-ID: <20261213005534.9426-1-dingf3ng@gmail.com>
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

search_nested_keyrings() goes through the slots of a keyring's root node to
find the keyrings linked there. If a slot holds a shortcut, it descends. When
it comes back up to the root, it assumes that it was below slot 0 and that
there is nothing left to look at, so it ignores the slots after the shortcut.
A nested keyring in one of them is missed, and so are the keys in it.

It takes about 17 links to keys whose index hashes are similar to get such a
shortcut. From then on KEYCTL_SEARCH does not find the key in the nested
keyring, and operations that need possession of it can fail with EACCES.

Keyrings are either in the root node itself or below its slot 0, and slot 0
is followed before this loop starts. Anything else that the root points to
holds no keyrings, so skip it.

The loop descends since commit 4a74da044ec9 ("security/keys: fix
slab-out-of-bounds in key_task_permission"), because it used to mistake a
shortcut for a key. Skipping the shortcut avoids that as well.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the test and this text.

Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
linux-next no longer has this loop. Commit 75b037b3eb6d ("KEYS: Replace
assoc_array with rhashtable"), which is in the pull request for v7.5,
replaces it with a list walk that looks at every nested keyring. So this
patch is only for v7.4 and stable, and there is no upstream commit to
backport instead. If v7.4 is too late for it, I can send it to stable only.

Tested on v7.4-rc6 in QEMU. The test makes 200 keyrings, each with a nested
keyring, links 17 such keys to each and then searches for the key in the
nested one. In three runs the key was lost in 8, 3 and 13 of the 200
keyrings without the patch, and in none with it.

With randomly named keys I did not see the problem in 24000 searches, so I
don't expect many people to run into it. I can send the test to the
maintainers. I have not run the keyutils test suite.

 security/keys/keyring.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f563..7ed2016 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -785,9 +785,10 @@ ascend_to_node:
 		ptr = READ_ONCE(node->slots[slot]);
 
 		if (assoc_array_ptr_is_meta(ptr)) {
-			if (node->back_pointer ||
-			    assoc_array_ptr_is_shortcut(ptr))
+			if (node->back_pointer)
 				goto descend_to_node;
+			/* Only root slot 0 can lead to keyrings. */
+			continue;
 		}
 
 		if (!keyring_ptr_is_keyring(ptr))
-- 
2.56.1

