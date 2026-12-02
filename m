Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211531;
	b=uA07MMwqACLCg3+/JIp0D8puiN3ZgUyKSJ5tOI1TTf1pfzBOty2Hg3Eep8nKYE8k2FzB
	 MTgegro4UpCcsLjjTSAM61ZIqWEHJEwd4rQDQKHg7jNXTyjFsmZv3XI/Aa4X3/Gg20vvr
	 7VKYDKlYWeioklFl2fwhtFOj2hfP/GbElO7YPz2Z9CpJRSaIxOGCfvwSorcq5C2dMZO8v
	 b0MdEhM0eGBrZgRdsQ9zSeBauN7ylDcenVSUyJrke0sOVRS0Zr60dAnBn0CMoOAYBRUB1
	 M+k9VOTfB1zEvcbqaHNqMIV4uCkiWLgYmzf0Ns8n9vh5b2SqjTFL+WbgdGTOuXu3AVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0swxwOFCTMDWpdLFvXd64eAD8C9Jn+ERRmZtX5+HrmU=;
	b=op1SYFxabdYFC6ykQeT6b5BNRppUinHCnUIysxKxGjdMFcXWsCT5XlOqYcL9YXpPBqal
	 I25VVZdA8oV03ArnTgXnCfccI+uqCIGnAOjgM12k648PJKo/1hywpKa2wymHE2W/FleCZ
	 pnyxL4cdhbaKsUZR/3jhgevQ9cr4ltK2jcQidu53SiA2SASfnT6sL9n4ZiTLaVbr26j1q
	 4GXBGeBiAhNH8J6h4UFhyUKNjQL/p8C/AMN4/DzWtFHXq3Z+GDifubBJPUXbEpmELAh4N
	 Kv7+7JDPfaI+U6NELjQi+EtGbrlV/IVVr4JZX/zBC66qMHxfyWDoEHDxA35SlCoSzhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/KVn8iN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62DC606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/KVn8iN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791C91F000C1;
	Wed,  2 Dec 2026 11:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211531;
	bh=0swxwOFCTMDWpdLFvXd64eAD8C9Jn+ERRmZtX5+HrmU=;
	h=From:To:Cc:Subject:Date;
	b=P/KVn8iNlwc9N04nqG7wkqp0N+ZsbIws0bJDV1YrH6HNsiiEDjHCQNAbxl7cw/KSC
	 RiiytYL3VP2rZF0srUqznO02PbuUFthGrRJ83GN2t46pCbcGacb/+UlRItqCPZ3tB2
	 osJf3VrYED/yYJHap1H2g9m99kG8d7jrNvOI+N/MDCRrexos2yRZ3+KarvN3jGQXuB
	 Spnj/orlLFBSTevqEmcErfmmRrVIcE+76PaMQBuSiyOVZqUFYl2D/HqO+sgEHK3B33
	 aJU+Biu1jalnUL3y88d60zg6Vu/OHTomhS+Y9oMtvY2mwp9FABwZZIX3EtR+wewau8
	 HBQNt6K4J9khA==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] mm/secretmem: disable memfd_secret() if secretmem_init() fails
Date: Wed,  2 Dec 2026 13:38:46 +0200
Message-ID: <20261202113847.1412019-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>

If kern_mount() fails in secretmem_init(), secretmem_mnt holds an error
pointer, but secretmem_enable remains set. A later memfd_secret() call
then dereferences secretmem_mnt in secretmem_file_create() and oopses.

At fs_initcall time kern_mount() of a pseudo filesystem realistically
fails only when a memory allocation fails, so this is unlikely to happen
in practice.

Clear secretmem_enable when kern_mount() fails, so that memfd_secret()
returns -ENOSYS as if secretmem was disabled.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ad411cd2-f343-445a-b61d-9fb3eb712762
Fixes: 4eb5bbde3ccb ("mm: fix dereferencing possible ERR_PTR")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/secretmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56790a..2eef8415d70f5 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -358,8 +358,10 @@ static int __init secretmem_init(void)
 		return 0;
 
 	secretmem_mnt = kern_mount(&secretmem_fs);
-	if (IS_ERR(secretmem_mnt))
+	if (IS_ERR(secretmem_mnt)) {
+		secretmem_enable = false;
 		return PTR_ERR(secretmem_mnt);
+	}
 
 	return 0;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

