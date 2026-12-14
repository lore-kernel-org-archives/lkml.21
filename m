Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273020;
	b=D4DkAUtnNfRyjohlW20v3SsvBCHzzNM5Xr/yaoXrWEWUgdB93+LB7Au6KmFQZYUTi45h
	 TFRYS6KO5fXSTV7s5IBRfTqV5XloAb99pgp61ZVwxRKj7MRaJ7gyJZW88yozXaex+YbpB
	 KhkaWpl9LpkBrcpF46MoPf5fJnqcI4Zb9xMmeQzRMQi4un5sxMIDN1lo11svFQN4mzvPq
	 x0Hv4OqJzPsQl5kYcBOdkel9zZUzMh1x4aW6mTSmC5zIY6PRwcPn46pPnsZFG6bwvuES2
	 7URh4Z0mIEApyt3kXTkNHjFFg5XibQ5OP8jy1isAzqkSGt+Us8QCKjgHqhO/eM3Vbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
	b=ANkOECbW/OHL1A9ZsTdK3loKZ8ojg67Hl8ZL/kzHFeJ3UGNSfoNNNrISYBK2CLeoH2ro
	 REJVZExCsJAk26fXN4es9E3eW8wkgG+26WGvjqARzJor/NTL693aHT4lMQ61hBCqrW5WE
	 1R7hpLqffcFzb2OvKBd1EBxZaP9n/FPIVwsGsIdOXUJPpJEXo9KcIBvJ8Nst2AhYdzYbF
	 Cr1r7TurlTrl3R1wBfvf1Rx7PS2E/EXcpa17kFumf/Zfd2XmxiWvv5CrcOZlnl+WKQMqy
	 3FCYyNCvIG+skyUdqkmdfPz1KV5FvMfEFkK8frU7QCGBjTDu6CRFrFDXYzNqO1D7wxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oaFTKl3Y;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2FA606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2FA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oaFTKl3Y
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be335b7b9so4303916eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273019; x=1797877819; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=oaFTKl3Y0Ej+e2ujvvuNQ1/oIledcmAks/oKmkE6nC+SLN3ZMt8yFPycvJ5oNjJaqO
         DJ3uSo7MQj/6GwkqOjO9NqDFOfWaENV7pi7880nw1kLFXVWQBJMIW45q/0fuRXC4Djzi
         7lKO0mrzBFa20NhVEAYncEtIvioZZlP4F/7ZpYUtEq5NXk8HDErvkQWfV/M/r8e6LGfT
         gC6GUFtG5SACl9EWJFTfaHcl2CR5VEQ8Cl7FudVWPrKg8Z6NLdjv7D5QO64kCdM5fTKF
         /K9+IiVVbx80qxGsBPh3cATvpmgySdaEbaxpz79YhXJFhR1bkba+efhSSUfYvR1kUL/J
         XFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273019; x=1797877819;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq87xFdEs3/WbNEyfx8WlWUghz/IL8dTZ2gtPa9j4nU=;
        b=NOVjmcZI+xSBMHQLTf8dvep+AmJewA3+qabTyj2FNcjX31THLfdENau+m7BToz36++
         0kYGqj8VhMo4DAwLFJH0UKYSQ+s/xSJyyPFIKH1IACoR2080Kqpxk3ZdtRzrWr/dPWA5
         4mAAiGWWq4yP0Y9XSPhV6JrAXoHJ0kl4CeMGedYOT5TQePxpBxLIybGw6aDr3sBkwKsE
         0IZ4P4WRMQhEJGqOWClC+lwE7W/72/r4tvu/6v4+jnybW0VXNJ+mmdv3y7iKZ/Z+9ADr
         S569j+fHh4nqigSS7BJ0X3c0Bc3r7Xob96enCwqqKTjasCFqNSFS1Zsnzk096dQYdLmR
         5lSQ==
X-Gm-Message-State: APuU4Z9PSaD2Ca2HOFdUwHf3+orT413Gqni+MCcKQ9THIVr+VxHI8veG
	p/xGfUkxRYtf/9P45VKzE6hmI86lKJ1iSq7WiWLrb+2FhGgRD+Acn9N0zP+pGNyFgD41oTjaXcg
	mK/sMPZkgPjB8586EetMgDD2xISf4fLHRLJu7AR9+nJ/WC7Jm0luxtMEkQNePTfRfAlISsD3t71
	aLaL/gfjs6JI1yfmbyNklWAavE6QYRNllI1/+ZHA+b29DCLon4rRwPSEg=
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1693:b0:71a:e0bd:ad07 with SMTP id 006d021491bc7-71c623d2cbbmr7093668eaf.42.1797273019010;
 Mon, 14 Dec 2026 10:30:19 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:21 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-3-dmatlack@google.com>
Subject: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..6cbee44cd27e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -50,12 +50,20 @@ EOF
 }
 
 function cleanup() {
+	local exit_code=$?
+
 	if [ "$KEEP_WORKSPACE" -eq 1 ]; then
 		echo "# Workspace preserved at: $workspace_dir"
 	else
 		rm -fr "$workspace_dir"
 	fi
 
+	# ktap_finished() exits with KSFT_PASS for skipped tests
+	if [ "$exit_code" -eq "$KSFT_SKIP" ]; then
+		ktap_print_totals
+		exit "$KSFT_SKIP"
+	fi
+
 	ktap_finished
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

