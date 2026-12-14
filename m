Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219668;
	b=0cOjSjv72OsLljGOnIFH5Sa6/V73GTv029EJVeSlMKqzfXGvjhEHBVYqalzhISTv6Ov9
	 OgrBs2VjcyypWoW8Sr09DFO/5b/nJ7WZadbmMk5UPKsCwhiju8L7Dw3DJ2VthMshxN7eB
	 1CcV2XieYKKdT+ARgtAmN+rztyIwdtpe2bgmhA7Iw6YjpX6/PA6pEeq2vLY3tOgTdS+M6
	 dYurRYMjB42FXTt0JHiiR9zPtqkaY5H+4LIvParGKVv0wh3KNec/O2x1FBezrvgJ2i6HB
	 dg3JwI9kkF35y9pJ6J5/8SMB40lRDpc9pU6bpFz3aRx2xqjCy4p+Vhq5SGZSViPeELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
	b=lWW1VTbR1utKmPI7RMX1DjnmPsxP3O6cqsL8e5Sru6oveH0C/EV+93MgTbOSsftsAseI
	 C6JBEUCzQ4HARUHbBcua3bU9gttmEaOzVI/uJxLdR3NcGOcWxCUf9R2jdID9sxuovpWph
	 EH6VRI9mBMfXb3WH5/FUgoXEivAnRJoElGlH5g4kCrA3C6OJtsumg+IwLTBLILKCZRGD5
	 bB+PM0D2G3wL5T0o1fd+Z/6uyuEaLNS7Ud57YHBI3OLTSXXOFnHL0KQ+AQF/WqFN6lbgN
	 +oyM63kXNFLL2VPKPGYZnh3OHVhd7vipQriPz65ah9QaDm7gWT9VZyuBp8QanG6+F9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2C4bkaU;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70802606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70802606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2C4bkaU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f037bc348dso23102595ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219668; x=1797824468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
        b=H2C4bkaU+vFXLi1A5vT5K50sFWzoxC5DsRu/92zMiWFCyYUdR4YYoQtDq48epOBNyh
         0qSbDPcJKg1btxpaBIesibdWUz8UebMXz1izd1kSuo1WlOdSJPdCpp2DSYuDgr9aGMon
         Ry12MwLj/JOL67AWpUeWRaP1I44YVusXrW2GKplkBGdBNNmsNccCQXeycHCEdUFu64iP
         zuYeVx40thXd1CghEZ5stMG2lY219e+tKiYtBVpaE+9k2KVCCWozUrWqPqR1u8ERH0GA
         phOcEh8AeOHZJirUSFvtGHulTAhHK0hslI0SQ/Q+kNDk+HHym4cEXhY6VI7sneTPWTJh
         hYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219668; x=1797824468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
        b=Ie5/DqJa2AnLokHWF0Xtv7iL6u7ITCRCX6sf19kXI1GleH6k0fYHMSluBcQSuCBlU5
         fi6Efdl3148W8v/oIpG6hwXk1TJfAEyktbU04dDSCQqiAxMmt6WxqT7Kzl2T+qp2MhNr
         QfitVgsGW3NF/CZ8zVxx2YMl5bpne+pAV8b2mNkJQBijzklgXsVfHCQQOpl1wHRdJqGM
         IoEOsWrLqF6P1+u+ClNCIc+H/BSrObFaoO6lPUGnqgEq3+Qv1UqhP//6KD/o/YMRuf0S
         22pHTKjqOogL9NHmrXMMNdneCdvMOr7ZksZcfJytTTgJVL+1KKcgoC1s+XpDrPainyx4
         Tihw==
X-Forwarded-Encrypted: i=1; AL+hErHJzVLQp/XlwZ9F0p4JJ9cYrYEWc1MBL0oSoWFdZnuqGe5BqFWq+ke/xKUSjTz6XNKgywuCFLz7UxZHxlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MHKxnQG68wI4XwZsZOv4Dy+/2j0+HLgkK7x4AcWEMlIpqvWha
	caoc6GaEcHZPHoNcAHjihtHAqTa1ttjOdMxxwL3tMMHC4Ikizx5RGp2z
X-Gm-Gg: AZFdTZfKP/nBqRe0VaKSM0DT/MqsZ1KXCe+0N92X6ZjglLXXPlydwr5NmoeZm+MInlY
	qGYE+mnVsEU/LNyeWboHQPs7qLw9ihPNXQSjpfmqhfetJYq3woKieNvxMgIsO90XlzNcvwO/IB/
	LON6gI9pDc/5NULzC+AeEMZMLSicJV0j3LZN09GWHJ8mK/RRYLZ4k1HkF6gpGzumf4AwMAdY3QZ
	vQHEH+IJAGmIxJxTF2bR03QoS/l1uQ9VXYCDlnDT00jtfaBD8zid5xAr6M8BOmJm0PV6+rS3Yk2
	iO0z0FHX5NwIbwgjQIzZF9mzY5prX816O2vFImd4CW2kIRYCOSVyknOCcMjmSgqsd0HGIFP2bug
	GfuZ80A9bK0HkOae0KkJlwzDlX7PMImx2fF0iTBGScxNjS49Z7Hml+V8mdgy/I9ZiKNMwpN+C0w
	eOEsrWW5tsZgUg0eVykyxzf0JPhzaqFnNDob0Ni+2H3z9aIEEPSSBpPY2KaVvJ+i4Ia8apT4y3m
	4D321xAn7KCEzw59sMlSXjNsW2GbwUQvKS11kjJ93UIo6CbnUxYd8DXjdVvpTFRTora6JqZmK9J
	p2nNlIAXggZHb9KJZE9jRH5YjSeaWDsHKG6c5NTbeO9APiBV/Nc=
X-Received: by 2002:a17:902:f607:b0:2ef:f2b9:d1ea with SMTP id d9443c01a7336-2f49f558e0fmr43727475ad.39.1797219667672;
        Sun, 13 Dec 2026 19:41:07 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:20d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71ef2sm27994105ad.55.2026.12.13.19.41.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 19:41:07 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Mon, 14 Dec 2026 11:40:52 +0800
Message-ID: <20261214034052.28465-1-dingf3ng@gmail.com>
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

search_nested_keyrings() scans the slots of a keyring's root node for
nested keyrings. When a slot holds a shortcut, it descends into it. On the
way back up to the root it assumes that it came from slot 0 and that
nothing is left to scan, so it ignores the slots after the shortcut. Nested
keyrings in those slots are missed, and so are their keys.

About 17 links to keys with similar index hashes are enough to create such
a shortcut. KEYCTL_SEARCH then does not find the keys in a missed keyring,
and operations that need possession of them can fail with EACCES.

Keyrings are either in the root node itself or below its slot 0, which is
followed before the scan starts. Skip any other shortcut or node that the
root points to.

Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v2: Reworded the commit message and dropped its last two paragraphs, as Jarkko
asked. No change to the code.
v1: https://lore.kernel.org/all/20261213005534.9426-1-dingf3ng@gmail.com/

This is for v7.4 and stable only. Commit 75b037b3eb6d ("KEYS: Replace
assoc_array with rhashtable") in linux-next removes this loop.

Tested on v7.4-rc6 in QEMU with 200 keyrings that each hold a nested keyring
and 17 such links. In three runs the search missed the key in 8, 3 and 13 of
the 200 keyrings without the patch, and in none with it.

Our verification tool and the AI coding assistant Claude helped to find this.
Claude was also used to write the patch, the test and this text.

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

