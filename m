Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563018;
	b=AJrmimSQRzJGrIo9XT0z88FcghCNV/C1E9Uh/hoIPo3cVfIJ8wFit82s+/glEw2gHwMA
	 6LGwBVZL3OQAJwPktmOrVlxQ9TZTHBHy/TKqudHnbt9mKXsmM4brTUjY0LgzJ/T0CvaYt
	 t5d5E17v55GYdbkMCGfFRiNfxpl6BPdU4NIFjqNAHsB0MWZ223mEMdZxHikGTzuBDeYLe
	 SYgNGpOU2RFGdwlX5nFngqgcdYF/+txOp2sP3feHtwWu8gJ89T/q3wksPNbAq4k4G0z9I
	 ftTSr73ekzAdeg9umO9v1Ry0xQvx3EiVYEHLYOhGLS8JOG+JPFVSpjPtXh4Ispc/Jqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
	b=NuhyuIdVooFmKcI9lx7HfIWU71pSuYlbyJVvgh7CT0JpXUSx/ImiZsam01wnzRFAEqSX
	 aY5N3dPpQ/oXn1r06ABaeDIrizgCOXNUi4thjh/KWR34a2xySHPtuPt61ZvCGuG7ScjAw
	 Ce8tspzg7lmyrSFY54LaShCorvdE36mgWbJeA1mLWIS+bIA113mQM3svTkN2vLG/vsXL5
	 br8+ZXXmMEkyu6V9K5yG/270h/Hjfg1Xc2rkW7LoGcKS/fIhe9eKKZRkSI3KutiTZM9GB
	 zb+kNudJ93IvNp6SP37wYp+SzZyrEXhnYMcRoxZX61rd9qaj5mSz467QcVFfh0kYtSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70145606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70145606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFLMh1Vl
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso12636660c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563016; x=1799167816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=dFLMh1Vl9BUcyoEk/1oxIZuvhkIk4+eumD/zwbnCQfgHm6VirVzcidIvGrhVSli3O9
         L2WyTwxlVgxYkgAZTpVSEgfzxGKjwqUgxfUye+JEajgHbiA0Shns492W1cIh+DrMBOLA
         B4Lug/+nXNS7cIgjogvD2XZ6fUDODhoGsdWT3JpZyHOn20dHT1Y3f7qMjxBTFJeAFAqX
         hoM+757OmbBaHnhtuiz8ntgKMBAleE9yzNcwm3l18Fdougw3LsKSsrAWR590j1RCXD0w
         LHGSu0zS0Vk5TqE8bty4LICvEAFa5FBeKXlbIEXiuB85i/Yc7bxb5Z28IcLlol/PkcNP
         ztyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563016; x=1799167816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBM0jrHsld87+AGsgXDzyKUM2St9b2WQZl2t/CpTPOk=;
        b=X9smRJkUkOo+I8SjbUMtaDU7OlQPAYH/JI79F2TbOY99RAtuwcGNNh3awToK5D3FfZ
         2yAW1ya6Z3L5pjpdxKRGiqFHYVkIP1WFzZ6ZlAiUrEtdiE9QO+lq4YsrUyUMMGrowW+Y
         YAtI11LrMOCa4HEKDR2kmZtwqhcIeG58LXpAhFwCM/wxlIE/eznd/eUqimM+S14bVkfv
         NxYhl9c2Rz0BO83QB4+R7eAWloHZem3AKaZ88oyyCp66gJTWnHpTHqv9JO0WouHN+HJr
         0YZwbt2iVQJGIYK65KM4PhmyE0ZMNtf3MtkhgDrzK9bCFqv3oIDLPBxMcEwhDtaK4Wwt
         3wXA==
X-Forwarded-Encrypted: i=1; AL+hErGTUU1SYIaSaWxVloIlKmaMiBtF+g+jXXcJg9h7Br5Gk4eL08Ehq6DSzkqhZglaTknHJxkbMoVFjJAHTq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGQaAmjBfoYy7vrkgxy3U93CVGn2BolQYFeap9Qv2KlEVwlaGE
	OejUYrp5bDrU7cl+2ApSBAUycwYK7T8MCBevuC9MiwOIy18G1TtbUymh3BFVBA==
X-Gm-Gg: AZFdTZeVO31/zabH2E7Rzf44IZLxWXrdKVvhPKDZTdTaWr2tSp9Wiw0Ji5bQw9ZPofK
	S/a3D/xLuDUf7KfIzRGJCxjK0UvEcU5QIfxSIFBvcWd+wEukCzn59QH6gKDnHTlMvz1Z3S7MWpR
	1wR4LJdYABCsAW/AFmESKzG82pd+tHDfbvi7G91gnWMDnIeJAXgcmz9KUy5hvEVuYgBQsUyklAG
	CH6jKybbhgLFjWenaYznoTKbWmPSsKWB/iX1leD11n6rVY0JvRjQC2prjXQ5wLb9Gd+2IpO1NgT
	mpASKlpKjVyWtqQFoHRmGq3B8xPR9vIdHy5kf9e9C7IKG2kyvm5RAXq0X3YUpRc0Gb9AgbHkk4/
	1ZkmB5OfjFrOPaoCKUquXLhwt+zElwbOn9BTIAMbhy8uDF2vsdCxs6x+cKF/wRAh0wn8Ua9KakF
	/tpYXnrm5uXvp/RUYAev4waiEZUSqkMr0mmk+c77IEcqbO3Ni7wu9ql1joVSpLBGajGmGnbQ1cY
	qGPyN95mO5j3W5FjjxvXMZmYyGZ0b6GBYWIW6L65M2X29vqFOSbDYiN4q+PEy2W6f4L7iShj8f9
	GG2PFxygJhnuEtUm40J+69+h/zpeN5mBmg45V0OuwCY7CobzhKB9io/6P8QQbFdxsXLwqjmA7Wo
	JgX9ieHwUmjz1BkSoJfXvYqYbnoEvoWEi2s7Gbm+A0lKGhoSlZViJdhq7c0IQxNx7OCg7tLDFnL
	LbCRTy
X-Received: by 2002:a05:7022:b18b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c9b8753fb9mr22972052c88.28.1798563016320;
        Tue, 29 Dec 2026 08:50:16 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm92518313c88.1.2026.12.29.08.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:50:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: bound the number of keyrings visited by a nested search
Date: Tue, 29 Dec 2026 23:49:16 +0700
Message-ID: <20261229164916.46379-1-ihopenre@gmail.com>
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

search_keyring_tree() limits the depth of a nested search, but not the
number of keyrings it visits. A keyring that is linked from several parents
is searched again through each path, so the amount of work can grow
exponentially with the depth. The whole search runs under rcu_read_lock()
and does not check for signals.

An unprivileged user can stay within the default key quota and still make a
single system call search for tens of seconds. In a VM with 2 vCPUs this
took about 25 s and triggered an RCU stall on 7.4.0+ (ec4bfec84). On
6.12.123 it took about 73 s and also triggered a soft lockup. The task did
not react to SIGKILL and another task bound to the same CPU did not run
until the search ended.

Count the visited keyrings and fail the search with -ELOOP after 2^18. A
search that reaches every keyring through one path only needs that many
distinct keyrings to hit the limit, which is far above the default quota
for non-root users.

With the limit the same call returns -ELOOP in less than 10 ms. Finding a
key in deeply nested and in 150 sibling keyrings, searching for a missing
key and refusing a cycle give the same results as before.

The problem was found with the help of Claude (claude-opus-5-6), an AI
assistant, which also wrote the fix, the tests and this description. A
reproducer is available to the maintainers on request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/internal.h |  1 +
 security/keys/keyring.c  | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070..6009eb9df 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -134,6 +134,7 @@ struct keyring_search_context {
 
 	/* Internal stuff */
 	int			skipped_ret;
+	unsigned int		nr_visited;
 	bool			possessed;
 	key_ref_t		result;
 	time64_t		now;
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..092280854 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -31,6 +31,12 @@
  */
 #define KEYRING_SEARCH_MAX_DEPTH 6
 
+/*
+ * A keyring can be reached through many paths, so the depth limit alone does
+ * not bound the search.  Bound the number of keyrings visited as well.
+ */
+#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
+
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -638,6 +644,11 @@ static int search_keyring_tree(struct key *keyring,
 			      (1 << KEY_FLAG_REVOKED)))
 		return 0;
 
+	if (++ctx->nr_visited > KEYRING_SEARCH_MAX_VISITS) {
+		ctx->result = ERR_PTR(-ELOOP);
+		return -ELOOP;
+	}
+
 	if (search_keyring(keyring, ctx))
 		goto found;
 
@@ -717,6 +728,7 @@ static bool search_nested_keyrings(struct key *keyring,
 	}
 
 	ctx->skipped_ret = 0;
+	ctx->nr_visited = 0;
 
 	if (search_keyring_tree(keyring, ctx, 0) <= 0) {
 		kleave(" = false");

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

