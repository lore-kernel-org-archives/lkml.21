Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181441;
	b=mQqrHf+Xe9N1tQ//1OF9EsAE0ugWu3j1aMMBpKV2X0LKwZqrfttxGsHGkzHleBignLqz
	 oYSiQKLEHq9OdnhjIOyUcX5xYDlUWUHCMG87RqSwH5EmOmJnOeOjSF9AHz4YQosvSqvF0
	 qbaCPwGrD6HUd4LtpaJCT20KfMaY8uc0TOumWdJqG6/ZrL1RZX1HNJX05wKHIqGpsuFz5
	 zEJpHbY7HYQ/NV4LFjwEEm6oo+7Y7F4icxk1W2Rmp39l5rfJjUWWhBS9G0SexKTsQ0/8U
	 9wEObu+/6G5Lr1DdvrEYOuTKKMCsUkHifhng0x0r00ALYG+V9GcjWuIyijeGTSvnOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qgiP4k6BjedDifTzWKwOPNUd0hCoyCU7pgJRsc4ljjc=;
	b=TwmD1qE0q1WWGNXgYaSvoJbmkRTAgRXL1LOx258EsG57OL64nhg48ObtO6KWWC1XZrIh
	 Ok5jZkpOTEijxy+/oe8jOudPt3GlPLm/rwiilfrZbDSc/LSg3t6GS1/6e9C6yw0fn3ogV
	 DhHtvO6u8Y/UKUUbg9pUx1zk9aaFnezFOG3gR9v0VHfI/5UhnPI9guudbmRU9ME/fkfMP
	 CRvzpk7JuUhltOItauwuSdfENK9hkpnkPMQmBHXkb/5sS+rv4neiFYa9BcwQdXSVKX1Rq
	 Or8V4xxCnEug5cl/GPEASy9BQh246jdt/0YfELrHh6p6dIiE0DFeqJ1Y401DU1CYyaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELIT4fYc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA33060A261D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA33060A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELIT4fYc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so103257405e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181439; x=1796786239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgiP4k6BjedDifTzWKwOPNUd0hCoyCU7pgJRsc4ljjc=;
        b=ELIT4fYcyZPIOLBQtNxOEcrTQNTspxBRAgPUd4lV//QeqKePRnUz7i5jVkORzjmaXc
         eExuHvT/LeRW+4/G3HXJy5zaUItbR1tk8hJY4k/m8EU0shCECQIImI8gYiJJwKGX2YVj
         Z6trri3dWB48cAkZ3bqxKEV2COj4IR28LsnkTZ4DK6IWSZE8ENzzR6+X02UD8poCbNXl
         aTCairrUcw3UN0AhgO2SHPJE+utDbf68hbg4hTgdEnGAf5Efo9QPDoWToBLNGZrEDg/1
         tiv7WoghAtx+CdHXCJQtwfN2P3SjYwGOKJkpp5yYe4eNCat7GhoDpp1x70FD3NfjPdAp
         DJyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181439; x=1796786239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgiP4k6BjedDifTzWKwOPNUd0hCoyCU7pgJRsc4ljjc=;
        b=Fmw+zw0P1J3BtLzuZ7bp7WqcjdP6b3YuyXDQ5SQES3VZQC1vyLu1ItjVvoz7jl+W7a
         inajuepiD0QLeNXQ9qse09pD0VqgoA5HijuEqizhlMC3Qn/WerJEGWU5cT2JGlWF6Kgq
         8/E7MaNsS+23bkfccR68+W9BItwE6ZyqHGXzMk0aQsB1qG2pC7bdNE/QaktV8MK+K4/x
         7t0tK7hnYPEohnpQXOno5RPy/lCujmM0i16XHsIIU3QIOkC/8UQ7QxrCEmcVwGk9XvVZ
         3Wg+SqiArsXZM5bqzuNkYplSOQdfJ3q8DgBBg5Ot7prQjl9QW+1Xh+2BJRfb5coqULHB
         QVXQ==
X-Gm-Message-State: APuU4Z9nq1cYkM0SHKtLJtKelSvzK9/gZn63duuvftExVZ/PCMd8Punj
	jclKV0STF7H3R0rCLbsaA6EImzfbwNC8EAhRMaCxWRvEYpkLTMGThV/N2XqrPJy62ghuq610
X-Gm-Gg: AZFdTZc9v58Gv8+4IdVlKImRJTG3ozOzeN5c6J8LgugRNc4EZx1qQAwuBmLRjfnT8ZM
	C1olBpVvRD5qjBngM9y9xgclCXNhNGag8Zg/eC32bxB+hgQA/PMmlanKQnBNK+HOr8QP1HmYJJB
	+U46ib5sMZTM0vKAApItoJlirG4NsfHeNy/UxJVn8HPLyhjXqdSPVrH6KBiyJHJnCemIw2j6aaD
	RxNQTNaAUx1LQCo8cTLxVVAnlpgO3HkzOAChkx3GKqVZQtC7F05UEeN0xuMhCBfiwFSB/HA8E66
	4+6yBSMdRyWXrTNnb/ZWbrccKT6oQMuFKwaVUgCtYk3ePlzdvXMubLUpLZEtoYnHKBT1eEUXDq+
	JMu+CzCyM/BthP9fIR+hhQBTY9uk2z+SktmSIIOP3OY7EblSdONWftApTQdzup6QdEgYKk5dcUq
	NmxjajmeYFaUaEAAqrhQux9UuZQcwhtbTCKBCWuAOOPtL0nZ0nmNImHOAshW6BCTzBdkoiHS+LO
	KvjKUFCheyFIuf5omCpIWQ7Uj/AXXR7b/20URq/PpCMCqofmu6N61u8zU7FwdBSzGA4oXh3DsNw
	Rf8vs4724oh4+oPNgUQlNORHh5hg6Jrux+Cg2Q==
X-Received: by 2002:a05:600c:848d:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bb8880fd0amr768523365e9.16.1796181439158;
        Tue, 01 Dec 2026 19:17:19 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:18 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	dm-devel@lists.linux.dev
Subject: [RFC PATCH v2 10/13] dm: Initialise swap_bios from the runtime PAGE_SIZE
Date: Wed,  2 Dec 2026 03:16:31 +0000
Message-ID: <20261202031647.1690622-11-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

DEFAULT_SWAP_BIOS is computed from PAGE_SIZE, so with arm64 boot-time
page size selection it is not a compile-time constant and cannot be used
as a static initialiser for swap_bios.

Define swap_bios with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps a
plain initialiser for a fixed page size and otherwise assigns the
default once the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/md/dm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 38eaae8ac9b4..d47412e0b957 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -126,7 +126,7 @@ EXPORT_SYMBOL_GPL(dm_bio_get_target_bio_nr);
 static int dm_numa_node = DM_NUMA_NODE;
 
 #define DEFAULT_SWAP_BIOS	(8 * 1048576 / PAGE_SIZE)
-static int swap_bios = DEFAULT_SWAP_BIOS;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(int, swap_bios, DEFAULT_SWAP_BIOS);
 static int get_swap_bios(void)
 {
 	int latch = READ_ONCE(swap_bios);
