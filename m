Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349082;
	b=kqfvfYis9BCuIPg1XhJQ7haeBLlEnzBtCVsYbpQauhQW1l2YEvoTD6w0XyXN8VFS26Vh
	 GWqTiq/fGSb7xdAXsSNZcv9n2eKFvxTR45RreTUpnzUqkWe1kliMWmkZZnOg22hcNsQot
	 CZ5T43+UsaE5tLq5kQTSCgedvCrDBQdpX92QL7y/rzDa799IPmAgGV5YKDkB7aD2DI2Cd
	 HpiKS7ln6YnEShMc01vMaZcY7qX5qF/i+u0DJCEaMw9PH0D8aYlb0AlXQJmkGdcXJ1hiW
	 k+11i41XwXjnLkydnJbgaFYqEShzcDQ36qnMPB0E1HpWeIOceQJ8I6O+W5ZEMRSzazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349082;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=y+jxUvNN9i480WmHKuSdk68UelQBYXkpumyqRw8s71s=;
	b=ExJZUnSjgwDpkg6t+qA+7tgyYCP4yXAJwPmcYfwRKTflnoZgWWina+8zhEQVr39Ac+Pp
	 GvA/SQUdIF0g9i6AlQ2suyXOoriOziKk10wj97U6sJoj+ClTLuCT3Rt8DwQ9/OCfj0CT9
	 y2yHLVF6sMOpL8Ct2vAUgHtXEM9nXJIfwN6DU6/1mAYWSwZ2D3sPqscsE4jG1CN1vj5b0
	 drv+rhUprO4AM4r+b66lcuHv5YUQngKhehp25oBS7ArsgT3dtc3Q0/k9dI+IFfILJVPng
	 mI1x0F4+f0HjXSHrfKGSvSJnJaLwLkX/aGGMElhMiSL3e9XTAq6+IyL6sQzVBhQg7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=edQZqVtQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD4D606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD4D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=edQZqVtQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797349080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y+jxUvNN9i480WmHKuSdk68UelQBYXkpumyqRw8s71s=;
	b=edQZqVtQ6O3xb0KEzAhLAOymYLU1oHo0AiZ0o/e+i3HHH7bnDq+L3/+agsUv2CgWsEkYAF
	DeSB7WGbH0P2NA4cbvHc+Ksklfg6bDFz1BFb44BZA71DDD7hn8WL9IvyVBqFU10verndug
	kzhYEyMuimH1dvchnomeHFZ6ieB0ot8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-55-bfGjTMWVOsuxBQ4EaC5eTA-1; Tue,
 15 Dec 2026 15:37:56 +0000
X-MC-Unique: bfGjTMWVOsuxBQ4EaC5eTA-1
X-Mimecast-MFC-AGG-ID: bfGjTMWVOsuxBQ4EaC5eTA_1797349075
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 252BF1956088;
	Tue, 15 Dec 2026 15:37:55 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 79397180034F;
	Tue, 15 Dec 2026 15:37:53 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/build: Fix ldflags check for libcheck
Date: Tue, 15 Dec 2026 16:37:47 +0100
Message-ID: <20261215153748.520313-2-gmonaco@redhat.com>
In-Reply-To: <20261215153748.520313-1-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

The libcheck in the feature check uses the hardcoded -lcheck, which
works fine on distros like Fedora but not on Ubuntu.

Dynamically get the correct ldflags using PKG_CONFIG to have the check
succeed also on Ubuntu and other Debian derivatives.

Reported-by: Steven Rostedt <rostedt@goodmis.org>
Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 tools/build/Makefile.feature | 2 --
 tools/build/feature/Makefile | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..0aa394f8683d 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -182,8 +182,6 @@ ifneq ($(PKG_CONFIG),)
   $(foreach package,$(FEATURE_PKG_CONFIG),$(call feature_pkg_config,$(package)))
 endif
 
-FEATURE_CHECK_LDFLAGS-libcheck = -lcheck
-
 # Set FEATURE_CHECK_(C|LD)FLAGS-all for all FEATURE_TESTS features.
 # If in the future we need per-feature checks/flags for features not
 # mentioned in this list we need to refactor this ;-).
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..83b704a9fb5c 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -297,7 +297,7 @@ $(OUTPUT)test-libcapstone.bin:
 	$(BUILD) # -lcapstone provided by $(FEATURE_CHECK_LDFLAGS-libcapstone)
 
 $(OUTPUT)test-libcheck.bin:
-	$(BUILD) # -lcheck is provided by $(FEATURE_CHECK_LDFLAGS-libcheck)
+	$(BUILD) $(shell $(PKG_CONFIG) --libs --cflags check 2>/dev/null)
 
 $(OUTPUT)test-compile-32.bin:
 	$(CC) -m32 -Wall -Werror -o $@ test-compile.c
-- 
2.56.1

