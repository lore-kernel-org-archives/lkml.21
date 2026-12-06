Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571819;
	b=t78+iSaLYSB/nZ1nGSJDrNOwG8imMUGUjq9rU2nQsDPEvE8kA+6ooz0j6LCxE8RNEMfF
	 lDVHJgNnvTGBIuj4hNXw+2xx5O6/DA95BfTH371O2QSO0WAlrwrhsMfibkxVM5jeiwrXy
	 IRc63DaS1LXiTVJrgXDgy9DXdEqsD1L1mAFnldJy2jru6bN3rQGTKDxIOtEF72hX8BgAu
	 tTR9dhzp9xizWIkIIFC2iNi5buGbQ6HNEH8lwFoaFMzvMcRYzS3ICL3PlaZjOKx64rm0t
	 rjLrTKfXBhAutEw2h87oKlyslxGt1WdrumGYVoDpShK+I0tnc07beSDErg00fz/wteA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
	b=kmLukyn+O6+9N/196F2C6yFG7xfx+schGdBkar99/9B1nrcNMIG1Jxa76tF+VbNjRXCx
	 yNr3MzblRdOApkyl3txyyjWXlOUcy2ai4wp5k4WI3boSpVzxDirC2expeaoUjVUAbvwL/
	 Z7H+X/Ix/BF9gejduas1kMuRVpweuXZxReK+AZ/IJ3CbAtMpcj+zA97aLvYxKCnVB/hKc
	 9an5JcJtUbDjlPIGvB2QAX/3a2Ul0kmmV+QWPZkaS+GrtJLXsiRE5PpZJw0FYoihOBA48
	 QswOeq9Zaa/A0OfL+QZNkqjdxtbDVzmsS+O15/wD54VpeJ+1o+joIhmDiJCDfIxwYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Q6gzEyCf;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E707606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E707606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Q6gzEyCf
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1381703a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796571818; x=1797176618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
        b=Q6gzEyCfqqVj9+zqmY2NzeGY7M2mP+r69kbKbP31atHzKo4i2oL0aaY48lCBjaKJ9D
         eEIykRMEfCHx5T20SbK44EMCYJrhkIHNAl9Y2OaEQA+a8mmHockqbmBqQbDKDBptvjw8
         hojTvvm/0f+US+ZzK7e9oVajEjvTupNErBvzuGWA2aHGKqrhddegqEaM/6tuIsmvNmR4
         4bmdpMB4mElXqA2ntyxC/nJyatXkhoFAiI2K6q+uoNQ5gD7zAjKVNZIyB6hgo/jG4imf
         nLJlluZZPYo8uXRP2BhdjJGovq77y6nf5bDyro+vLrJqR6GMhZQtoKZLFt2hXpFNT/NJ
         6png==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571818; x=1797176618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
        b=ArP8hnT20rOT+VLjs4BRc4yFfZAhrBfa9ZVN9g27OEC+xXAGfhYuvp5qZbKs6HWVJh
         OGtLKgtgjGKc1idzyVr9c9SeVSwHKKm1/RyCJAN94f7dGBh5bNdJFG0Bp1mE3dd5Uupd
         R3RyM4fhFXDYj7QH3s0Nkg52UXKh0g+haHPwW1oO8nJKVIgdrcYGlcdJ4KHbupi6D+3r
         bCvX/3BPoNBcKBTTEb4sjpjIDRiuv0l7VnXry5DiXJE+blGBEWjKLOaGgluJ6VYeFkHG
         m00LP8hizhhZ5OG9dUOhzYeBGGIczTebNEyEp16eR6KuNTBNH79/peWgiktyC6aHdlOH
         I9Ew==
X-Forwarded-Encrypted: i=1; AL+hErEObknacMmFaN9MWy+fhZHXtGYeATn6OnnEN4BGfwAKrnM1Mr7R16nkvp3AYhplezYIg6b7eO13savhEOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3YZTJyLScATHVHTHLnAcT/fvgdrm1Jb4x/8vZR+Qt32x0EAis
	aidH8w1aMqymSb8sDvTfdg7IqJmjWcifCxLWFrQ1LvCDEMHrh0jPr/G4KNoel2w74xXF51mIJT0
	WQeit9s9jMKiVNZsWzcdVjZI972k06OSS+7EL
X-Gm-Gg: AZFdTZfOMY1yeXgrvxTwnTyH0vTBzOHPE9pBbTWpuFYk3Cv/xojlCHJzyX/tm/sqrdw
	7+Bs/BsWR4+OAgzbnPeMR/33FtjRsnijfJJkf8SxXCZTVOkm51KpCb2LkBZtHju75ym4gaY/60T
	5K4MN6LFGBjZkSg8JXUpoCy1I6VFoEbe3T3iA9kCdh4G26N0VvpaRLD1VhVxjwVt9MrzpzqDNcC
	tsCtzi0Ypd7BToOZIgcLPJOvmfs+tMkcSLob76CdChRksrV9Wna5G5HofWWdYwiM2P7ovdVfG0s
	lZAKGUg3kWaP8syPV1ENHeXWRUYelYjVYb1XwidFeNnC16XAgfiq19swrTb/+TPIbVzAPc7+/XE
	k8DZ7bUieD6QCRiJZ5Yd5FvhmhFcTUND+4A3uDKM=
X-Received: by 2002:a17:90b:4b86:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b5e06392f9mr6622780a91.36.1796571817634;
        Sun, 06 Dec 2026 07:43:37 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6166d6b8asm1607377a91.2.2026.12.06.07.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:43:37 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D9B2934067E;
	Sun,  6 Dec 2026 07:43:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid neighbor tests
Date: Sun,  6 Dec 2026 15:43:25 +0000
Message-ID: <20261206154325.791727-1-tmenninger@everpuredata.com>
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

The "Multipath selection with no valid neighbor" tests in
ipv4_mpath_select() and ipv6_mpath_select() don't set rc themselves,
so they report the result of the test before them. Reset rc first.

Fixes: c7e95bbda822 ("selftests: net: Add test cases for nexthop groups with invalid neighbors")
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
 tools/testing/selftests/net/fib_nexthops.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..264ac202d188 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -814,6 +814,7 @@ ipv4_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	rc=0
 	run_cmd "$IP neigh add 172.16.1.2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 172.16.2.2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 172.16.101.1"
@@ -867,6 +868,7 @@ ipv6_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	rc=0
 	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 2001:db8:101::1"
-- 
2.53.0

