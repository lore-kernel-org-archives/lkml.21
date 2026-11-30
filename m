Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072831;
	b=ckHHoEp31AI9mXlmR13KJFI2S+kqjVVqaJB0hc2UrE2KIwu8pHR/49yTaRrAbD7P0dtQ
	 54xKzeFUfNmbEwLmC3qKd+KTrBmu4c9VXIoRYicJoP/fKsFJUzMIW4kvE1h0dtw3vk0Jj
	 HzE8hFITJzShj/9uymF4ciRH06XySZfpwxskSLPdBKUn9c4K6zrtXtSKLHJnBix0I9uO4
	 WIFQubrQjfXeHZPSyj1DviodSpjvPGZUf5A0C8Nng3POGcUeekHNiDJtJLbRtjhEVPyLg
	 WVUwLGj2O9bYYu9h1AVhYK5qEAxlvuKcIs8ItZxyXI8rH7QaVDqYKyRjb5n9iiSWScg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072831;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=NzkpZKud1ZsIpV8hoIBAlBtFSJczCNh3VtBG7nOL2VQ=;
	b=qchqox5eA3kj65hc3Loccl0HogB+EuDmQl65PTp2zqq+alDirheoPBKS9+pOv11+jcMT
	 vuYmLUZ8eyYRjTQLCG8UDAn6TIyBOgpd5D4kxdrBtFlyk8DRrn8xPUMG3SAilZg+lwQpb
	 hpM6LYvZJfiD15pZE4aI+7UC26PanQVejqjHE78scscauTN1hxbf6BLMGmdjglkc+TFvO
	 X8Xd27+5LbClyo9t8C1+hh8YwqKY107gc13r6p1C/JB100XMuJ/UNdSwB0gsirlmWhllF
	 c6MJ1nHsUtPrLcjrlTAQAG99ybjtCAuAb4rs4FsCWdoTfj7Ie+cbuetpYG5PYyJXiug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OgAHeqlL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lV0HMDLz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35576606A32A;
	Mon, 30 Nov 2026 21:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35576606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OgAHeqlL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lV0HMDLz
Date: Mon, 30 Nov 2026 21:07:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796072828;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NzkpZKud1ZsIpV8hoIBAlBtFSJczCNh3VtBG7nOL2VQ=;
	b=OgAHeqlL8KAkAJiINjJ7dlHSPXBn/mH6VvoQb8zYruj7LEyriRYvsQ3g1K9yLAnZ2ta1/Y
	ubpSYd77Bh7aAPHUczUFjB/ShPiWlO2EkwrNR3c31ANht6WcLGF4tiy48be/3sXq701Z25
	eGPa5XJgE4UInM/lhLTZXdPsb4NYnWyI0a1GOUGfzL3fwbDZVdUhv2mR9pCbcaqEwJReYQ
	UdTzr7iT3iJU53+QgQWG0BR7phoDuAtKbwjp8Maho/IULY45C2jxLuyByG4qNj5OTTOimg
	/h21AtDRJj2+UMbt5dzMvDU9mPo+zKiP1UCuB1y9YVfYrCWBsxFhH7ZYlBqPdw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796072828;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NzkpZKud1ZsIpV8hoIBAlBtFSJczCNh3VtBG7nOL2VQ=;
	b=lV0HMDLz5ibpVW7kmz3TYDYDa1r8SyQfrXC3nOJLUqknyx/9MkI5G1ukg0rKOKQUgqpOYJ
	YN0M41weo9Z4X8BQ==
From: "tip-bot2 for Sasha Levin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/futex] selftests/futex: Report failures of the
 functional subdirectory
Cc: Sasha Levin <sashal@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261014200115.1363363-4-sashal@kernel.org>
References: <20261014200115.1363363-4-sashal@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607282613.1190409.377669917140175791.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/futex branch of tip:

Commit-ID:     5b11eb8eb218d19a723e77c78e8d80949d20b97a
Gitweb:        https://git.kernel.org/tip/5b11eb8eb218d19a723e77c78e8d80949d2=
0b97a
Author:        Sasha Levin <sashal@kernel.org>
AuthorDate:    Wed, 14 Oct 2026 16:01:11 -04:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 22:03:34 +01:00

selftests/futex: Report failures of the functional subdirectory

The futex suite builds its tests in the functional subdirectory and then
copies run.sh into the output directory. The copy is the last command of
the loop, so its status replaces that of the build, and "make all"
succeeds even when the functional tests fail to compile.

Fold the copy into the status of the subdirectory, count a failure to
create the output directory as well, and let the build and installation
loops return failure when no subdirectory succeeds, which matches how the
top-level selftests Makefile treats its targets, or as soon as one fails
when FORCE_TARGETS is set. When a build report is requested, record each
subdirectory as futex/<subdir> so that a failure is visible even when
make itself succeeds.

Fixes: 9c3340ea7f5d ("selftests: futex: copy sub-dir test scripts for make O=
=3Ddir run")
Fixes: 9705315b7562 ("selftests/futex: Update Makefile to use lib.mk")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261014200115.1363363-4-sashal@kernel.org
---
 tools/testing/selftests/futex/Makefile | 32 ++++++++++++++++---------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/futex/Makefile b/tools/testing/selftests=
/futex/Makefile
index 78ab2cd..d692377 100644
--- a/tools/testing/selftests/futex/Makefile
+++ b/tools/testing/selftests/futex/Makefile
@@ -4,26 +4,36 @@ SUBDIRS :=3D functional
 TEST_PROGS :=3D run.sh
=20
 include ../lib.mk
+include $(selfdir)/build_report.mk
=20
 all:
-	@for DIR in $(SUBDIRS); do		\
-		BUILD_TARGET=3D$(OUTPUT)/$$DIR;	\
-		mkdir $$BUILD_TARGET  -p;	\
-		$(MAKE) OUTPUT=3D$$BUILD_TARGET -C $$DIR $@;\
-		if [ -e $$DIR/$(TEST_PROGS) ]; then \
-			rsync -a $$DIR/$(TEST_PROGS) $$BUILD_TARGET/; \
-		fi \
-	done
+	@ret=3D$(if $(SUBDIRS),1,0); for DIR in $(SUBDIRS); do	\
+		BUILD_TARGET=3D$(OUTPUT)/$$DIR;			\
+		mkdir -p $$BUILD_TARGET &&			\
+		$(MAKE) OUTPUT=3D$$BUILD_TARGET -C $$DIR $@;	\
+		status=3D$$?;					\
+		if [ -e $$DIR/$(TEST_PROGS) ]; then		\
+			rsync -a $$DIR/$(TEST_PROGS) $$BUILD_TARGET/ || \
+				[ $$status -ne 0 ] || status=3D1;	\
+		fi;						\
+		$(call ksft_record_build_status,all,futex/$$DIR); \
+		$(if $(FORCE_TARGETS),[ $$status -eq 0 ] || exit $$status;) \
+		[ $$status -eq 0 ] && ret=3D0;			\
+	done; exit $$ret
=20
 override define INSTALL_RULE
 	mkdir -p $(INSTALL_PATH)
 	install -t $(INSTALL_PATH) $(TEST_PROGS) $(TEST_PROGS_EXTENDED) $(TEST_FILE=
S)
=20
-	@for SUBDIR in $(SUBDIRS); do \
+	@ret=3D$(if $(SUBDIRS),1,0); for SUBDIR in $(SUBDIRS); do \
 		BUILD_TARGET=3D$(OUTPUT)/$$SUBDIR;	\
-		mkdir $$BUILD_TARGET  -p;	\
+		mkdir -p $$BUILD_TARGET &&		\
 		$(MAKE) OUTPUT=3D$$BUILD_TARGET -C $$SUBDIR INSTALL_PATH=3D$(INSTALL_PATH)=
/$$SUBDIR install; \
-	done;
+		status=3D$$?;				\
+		$(call ksft_record_build_status,install,futex/$$SUBDIR); \
+		$(if $(FORCE_TARGETS),[ $$status -eq 0 ] || exit $$status;) \
+		[ $$status -eq 0 ] && ret=3D0;		\
+	done; exit $$ret
 endef
=20
 override define CLEAN
