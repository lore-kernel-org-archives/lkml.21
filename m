Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181351;
	b=xVHpMxX4u/nP5pOSxzKwJUe2oeg6DYJ4Llr8ZNYq8Y+/r936tQ1Z5sY2szkmmunlKbw6
	 H6vs18Y9vY4pTseEs5FKXnrwkjVlDRmZMurRZiGrAlIC2vVjx2fSYTaH94rVrdrgfuj+y
	 g2H/8iiXP3gVi5i8SaZm7UnQYSWnK7FxrvPIy2GbfKIPA/f84E++Ny1UbCtNgrOChVnmz
	 VGqB3C843dUwO4lmQ65uiemOs7e/tGyQR3RxyPHvzkiEv3xFUNa6OY5rNw5GLEtCEvB9F
	 n7lGeQKtctKj8dF5G408hK4TbREgXYKaVeO11yuDICDrir9bAO6PpfsCukzSatovHPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=At7tvDXmVNHT4nQtwfNy7uub+yeJ6UWkCburROXmDtc=;
	b=DKP71LdgX0MyMis2wZE+AlRlN5XfFy8r1T/H++eYI6gZZrP4E0k1VhhaAJhxOQ2Ii6iO
	 nP+HOOPya5oDEv/G30P2neVcB+S2UePcoqN+2Vf5oTmdMnkvKF9oos/j9hO7rMB+kr4s1
	 OoL1mryHTWlfMyhS1wUapbqZ/RKVwsnTyDl10eAIHGBITulQ80ed5/p7piZDDrrTjXcP8
	 dReFVlMT4oc1OHL4cYspUPKbA/nG1jjyuLRQFYXdiBp24jYB0IFcL88+UbjRqt1tuPTxF
	 e18veRuLJbrvNp9pmt20NCocb1aJNW2vrEAX6eG00lqJXFIvbzbJMEOzLKTkzJuP4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quU7FOZv;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1835606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1835606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quU7FOZv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7252452f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181349; x=1796786149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=At7tvDXmVNHT4nQtwfNy7uub+yeJ6UWkCburROXmDtc=;
        b=quU7FOZvwUf/VvPogIssWxxjUDW0H+65X+0AscK9/RbxbQrlvpE3AyirPSaJi73A7f
         1khZACbkbjB41AdniGry5606YLojs2v19x0A+6tXJIwz/hJ+g9Em/x2y2Be3FXDTIDnM
         8xCJsKeLt0ECVbD74pq9g5P1C9MfgCCowvjLXL7ntqmo/iSkg/YId3t7CGTUSrtBsPlc
         PY43ZqgMV0fFikpYub9eiKEskjjFRqb9KfmqZrFNpoZZ7BTV6VzTfQXD60QuyMjExPJt
         1Cerr5hzNuY8omBoGCm7z3UcXLbzYEm8wMiabq3QG7Ayckq6k7ztH0Ihl9Sa7updZO4i
         qKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181349; x=1796786149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=At7tvDXmVNHT4nQtwfNy7uub+yeJ6UWkCburROXmDtc=;
        b=2YT22Hlyn95Rf87/BxfvIkqPsqlOZgqbnJn9ga0vYL5W+ihHQjhhNGw2vbC833XraY
         8/NkFoJfd4ofMTjlhDjQFgzb7c0AupnzRS8W8qYJvXK6bfg0OQ24maQ5k0E+v7E2g+xM
         U6ZOs21iHfc6Nm7weNqWBiMDjCNljSFeAhcMXYsAX3K4FVvj/e7zpug7XxHGhNEmU2I2
         ofCRUX9A1b0YzyAVhInJzZfwrrn2w/0nTIs+IjZ/ITGnfWyIFelpkVWJ++fY1GvVtjpH
         LDPsiZ8A5Sl9dTQABLtwyxFgsSYNtVUFE0p8A6sqYMBFXPcPyixmt38Mhh2YoE/u/++Z
         BzbQ==
X-Gm-Message-State: APuU4Z+TRmBdJn5VAsdEbp8+m5AEPbS4SEdOz9NdWVUWrLLFCFc4zncM
	pMu9PEAhHQI4kLmQeeklgTTA2cZ8rDOpXVfp1ecafqvsy/nESIHQ3YqWTqHspVLdjmYnpWRh
X-Gm-Gg: AZFdTZdZlj4UbQlZ5Amo0SeGo0s754hajJOnNPhsydr8TwwoTGCy2utI0tD0BkM4ogm
	p2giKOCo7MIpF22Fty6DIPFGrTDSMhca8dYQoLh4EozJm/wd2eAV1UdWRhOCkezGK/id/IhuW0z
	iDK+YfF7HHRPkIU2yK5H5hmYhFvBmK9EhLpgjGnvuk+H/J+lY55FoxendX32D3DQO/oqOAcCCqn
	UOvA8JNbRVJ6rKAo/oDgVBswzaPbC6dDHjSt5GiGcJx4PJimph7XCcilLnAkXPXwFfPXa/YZk/8
	oWLwguZY52Uc3Ig46uV9kdHzNOcZ0CGqxMqNBXeinyD/L7bsKPiF+c8ODPzYZhk+MPihijLWt4g
	qEOj1Pbhyb1epd+nx65DZasB4rkFiSfydRdEVgTvu6x5eGyIw6k7nWBtxGpPn7vt9fEPBd/58Jp
	FQ7ZeVuNFO5GUx+QyM/eRK6zXR46a28ak3HrkhRRl+lIPuaXLEDDOcrrVC1yT2XXG0rtnRdkLJh
	bgef3JeuK7owL81u53D3ysMsHa55oZZhwOdPx71xtaNRuCWaJifsMZR5AeF/WvJL8i+Qo7QUOw4
	bcePeDCDrCDUPQu4bt5H9ENcgE8p5UW2QxAYiQ==
X-Received: by 2002:a05:6000:4812:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4abb5db5c7fmr69821715f8f.52.1796181349335;
        Tue, 01 Dec 2026 19:15:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:48 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Subject: [RFC PATCH v2 05/22] ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
Date: Wed,  2 Dec 2026 03:15:08 +0000
Message-ID: <20261202031533.1665444-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, but NTFS_WOF_MAX_PAGES sizes the folios[] and pages[] arrays.

Compute NTFS_WOF_MAX_PAGES with PAGE_SIZE_MIN, since the smallest page
size needs the most pages to hold a compression unit.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ntfs/wof.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/wof.c b/fs/ntfs/wof.c
index 294dbe5d711f..708a0b71895d 100644
--- a/fs/ntfs/wof.c
+++ b/fs/ntfs/wof.c
@@ -33,7 +33,7 @@ static const __le16 WOF_NAME[] = {
 
 #define NTFS_WOF_MAX_COMP_UNIT (1U << 15)
 #define NTFS_WOF_MAX_PAGES \
-	DIV_ROUND_UP(NTFS_WOF_MAX_COMP_UNIT + PAGE_SIZE - 1, PAGE_SIZE)
+	DIV_ROUND_UP(NTFS_WOF_MAX_COMP_UNIT + PAGE_SIZE_MIN - 1, PAGE_SIZE_MIN)
 
 struct ntfs_wof_workspace {
 	struct mutex *lock;
