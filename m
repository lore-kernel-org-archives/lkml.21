Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172010;
	b=WjeDynRGqC10H2dnMVnga+JLWhCKMlV5SNVcackVaDxhOdF9weeMl1AvVjQAinvzqfyO
	 Lu+AShzRl9pIOtH2ML7OxJQ/z1GoMst1VF9loxl1oLjL2+64IZ6K8f4D6ATuSgs9F388w
	 rIdg9IfFToXsWlUFCo2CGUa1UzL+zwRvPsTEZkhyPEv5qHnlF1hBcXbvXx7GuaM4zugjz
	 SrD+DLSpsQuORl9UjwPatfITCUvXHPFhIr0zOV2fh5SmJeLWbph+A0L48cAowh48ZPS5p
	 fELZtuW/u4Q6Jo3YfJfndYykn+TOy/UKHvffhPdYk9RZWtfOZNcPCSW/ZNeOXF807hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
	b=rk5DXMTiZ/I/X2QR7t6TQO2pzRDOfSQwMuFp23oO5bAwal3MGnFleZQ1q6xaJhf+Qyrr
	 XKI/G38+5DEODFEI/gAmH6numWaIYmnBzQQo7/NoKGvRgzVR/zO3s6Sj3TD4wrP+U+SL+
	 Xw0FSihm8dsJItV8TAlmTvVBwCfEsT0lx3HzCJC1uC8JEu2EWV/LoN9jxLnuNibi+oH7o
	 YZbxch1FQw2L5grW7B0Vk7tF+zdHih7LP+Lz7fyl5uzOSQGt32HLFjhvAlSR8rrrx2MJq
	 osqJSDymDcE+NmSf91+TV+GwnMPA4y11gOHV9hsCD6mMfxwUcfmip8Vs/knvKrgyPaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okKndrvP;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121CD60A380A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121CD60A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okKndrvP
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8520e83f715so12312461a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172009; x=1796776809; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=okKndrvPZ4Feya0N1Fh5bhsDwuAcWHHQm9t4jQgSiPCEgLWUue2h6L2FSgc0iyHAo9
         kwHtbsNWmEAKujssoWGrAtetsS2h5gIL1W9g6RM+mFEV4/6P5lBEgpxn/i3pGkAhIASc
         aeVM7ecU6BhttfRl2Fm+unU+Bb80emclG8jjFxV98O0We4eGKttZefM9CBKo1FjRlCck
         yU/qJF5u+eB5HIQYI5KRQhTSZcQqpL7a3e9NRb11/3CXgtDSFU+BZLrpNRHclYFoML3H
         elEpLGBQo4gO+3j0YY6q2M+ezoeCEuGil5iF5oiP3LN/EvdW1zex06DrFEmDTyihm3R8
         5v3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172009; x=1796776809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=TClj3KEkOUTO8LiqfKrAEAU45qMbJgjr69OSQOxdESCIIiQZhCLru7AjF52/TVosuJ
         a49FEqMMLKMFzKGvbmGK22QWubEcA1rW7aN71/vk6rkgNNRLISJ+pHE3ex4E9IBnTrw5
         ykAotGGcnW6O1uRczz/LGmr1IKKfv4YnVc7/JkXKzHv7SwCzjPJ8Cv+yhNTphsX4aLR/
         bvPmN1vfYROjfr7qCliprZrOrAJP3dqhGVFSYIhbSN0GM3fpMCYKNFbztwFgWiCQEULT
         51+JlG3P0mLDKmSb6hifqvgtbSMK5lm6djnDBd7JgeMkQOtJrQu9IKFGv9/3Uk6oatPF
         mqwA==
X-Forwarded-Encrypted: i=1; AL+hErHKNo+u1M/Mtu4d+C6IqrGTK5H15Rt4ptznoAOWIG+0BkMu6YXkU/aCX6MqTpSMtWMNfgaA7dV120IQHdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dj9xGjqeDj9ztLk0mr+D53c1RmxTMueZe8o7dewc/e9PUiEz2
	d6CJ+/I4ydb6AV0ozRD30IoreaHkfH8gDKPJdepKYk6LeXHuTtd1StbrQ8N5rUF5iYosWyLkrQw
	PTIeCKgC9010Yiw==
X-Received: from jahd12.prod.google.com ([2002:a05:6638:86cc:b0:61b:3a7f:4e5e])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fe3:b0:4b9:e6ab:d07a with SMTP id 5614622812f47-57a0a503358mr41224205b6e.26.1796172008690;
 Tue, 01 Dec 2026 16:40:08 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:46 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-10-dmatlack@google.com>
Subject: [PATCH 09/18] selftests/liveupdate: Run tests in subdirectories from run-vmtests.sh
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index c3d828cfd63b..2460ac955511 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.911.g883d8bcb20-goog

