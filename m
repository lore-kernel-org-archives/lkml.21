Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404341;
	b=vGScBxQU/RLrUVWCwb+s6XKxx3T/mXrjgIGUDAYShgiMpyDlnTuLD6YW/ru3Ux88WX9i
	 Zms/t6ibRxShBrIM43CpqkyHeiYaZY+1xjC7dfBu3XC/GNvqBDdFVGTKoi+XS5XSORZ0W
	 gP2klS3DwRdYOh0R6iU0AQxDQxZKW47ZWcTCh7RI1K7S5/1GNxBQDFi2JQWKCg1vMRHJ+
	 24zxVRGr76MMoUSJNosHPn2ufZG4QnUCprMvg6mNakRIssqV/OmHdjplfbxEmVlkpxsRi
	 RWsnMOYsZ6dD7XWrfKoHFPrjvR7f0UgtYxZOo+cKn9FdAVFdq46qBNziRVwEsXq1z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404341;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=L1kYTbyhah7e3ConWsTuLn9SKUqC0sdDgYlxOTImgJs=;
	b=LL+ElIBtdorffho/uM+64xXQVss1GBLMofTXH9HU8e5QE8iLFbOOw7PDlW9RMRLmaRhS
	 tyUsvgy1X4/zwRlSEhL+MHEWHX8ZFheIsh/bb34G1JuCXKFjTQ5SJN8xO3H8N7q0Km4Qs
	 LyDWLm3QVgapOw8AJQLRUloa0iRNwlXwqUdihr+lQNZAz2HFWscthtvpXra8ukRJOTLOz
	 7b8EBq16YPp+XGSqUYWIvXZK1JzDxrqf35HbEADOGvf5W7/fTaDR7/8wW2UXGuy/SaVke
	 I6kttSls5c2lZVgbUOqFVxKn0XL60nBW8yvfuvgYkmMCzBLvWePE66J+xzcV7cLn7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZ6q5SbM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C029606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C029606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZ6q5SbM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797404340;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L1kYTbyhah7e3ConWsTuLn9SKUqC0sdDgYlxOTImgJs=;
	b=VZ6q5SbM8FgSbE58w+hNY2yv2JdB8Ak+YtQl8WL9JOxzUXCFvPqQGox6LLxwPMjK106s+L
	Rdfl0bRvT79EIbOqqlFq0khH9yRncfem4TT2LVhc+NO/W38+20okhjDFoPJ7pUCk1FB5HZ
	9q/Y44O96HXqYUiJvqbdTyjMO+GbCdk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-101-lJcJ8jnfPlWrYBk1Bn3Gkg-1; Wed,
 16 Dec 2026 06:58:56 +0000
X-MC-Unique: lJcJ8jnfPlWrYBk1Bn3Gkg-1
X-Mimecast-MFC-AGG-ID: lJcJ8jnfPlWrYBk1Bn3Gkg_1797404335
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 304521800353;
	Wed, 16 Dec 2026 06:58:55 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 042E9421;
	Wed, 16 Dec 2026 06:58:52 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Costa Shulyupin <costa.shul@redhat.com>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/build: Fix ldflags check for libcheck
Date: Wed, 16 Dec 2026 07:58:11 +0100
Message-ID: <20261216065809.74085-5-gmonaco@redhat.com>
In-Reply-To: <20261216065809.74085-4-gmonaco@redhat.com>
References: <20261216065809.74085-4-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

The libcheck in the feature check uses the hardcoded -lcheck, which
works fine on distros like Fedora but not on Ubuntu.

Dynamically get the correct ldflags using PKG_CONFIG to have the check
succeed also on Ubuntu and other Debian derivatives.

Reported-by: Steven Rostedt <rostedt@goodmis.org>
Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
Tested-by: Steven Rostedt <rostedt@goodmis.org>
Fixes: 153e211fc74a ("tools/build: Add feature test for libcheck")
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

