Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273022;
	b=d6uLM0IuolzU612oGXTgF/uacUaOxfRA3ZXFYnS31+p7OOcrvVqIkknLmNA6Bhbri4yw
	 76sGvVpo98UxS3pqLyaVaeP1WVFnNxbkDsjcrZ8tArNaplAzLLXMGBogcEEMKbupPWFpO
	 zZ/yAt6PugcFJAVjVpyKjibUSX/IJi5sG86ToHeS3xv4RmQLBVPx/PR9qKzyMt9JIjGpQ
	 /kX9Lrgx4JvkUQsZ53YmhLJfPxYau1GEpjl8+HD6/sY11PNQmickfBWO38hkCnMuBcqZ3
	 BA8rQqSGotNOcsivnCzV91XObh+434YJJl7yC4tu4nBeksHmKykGVYrRHqLRUJRcN+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
	b=iDF/yaqxyESWLXKy1EW0Z+G1YSd9F+xY0pFuT6ivLUgviUQTgdbRg5nmUicadIwu897L
	 TujbXePl6OxeT+rZIkZFY7gyTsgYMxgU/GnV7Z7rgyiAMFrmdW4IRpuZM29Nfhv0j2Fa9
	 laXkBhWjFXqK1A3aqFKP9wevOaZ16D1WdDOjkr1RgpiAgY/ivA28nF57vjStOpd9Aq9bw
	 /qhiq++iUsGoX8S+F4jA5X6Hs571vNXoOg082CDaVzO649i8df6LpjVg23Py98YZdl4Fj
	 IK3YjUFVIr+qxFr1agQe3UiKA3K/nW18MabPh5gVqtuwVZ+6+9XGnPC62OlRQhrX/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aTBQDh3R;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB9A606A6AD
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB9A606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aTBQDh3R
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4c89a0f0972so1832641fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273021; x=1797877821; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=aTBQDh3Rd+x9elFRZo/xVwEX6gIAkUkNnYregtq1Am1vLDzJMYhjuOtu0jyLWCUfW/
         jnHnW62Hb8itafX/aCYJhqyIpUzjzoxB3FvJijAEccCAVrU3JMU2F8rhaM54t7lNMRtz
         og4rX2fDyCgmgaeeCJiLc8Nqt+b2Q4p5xPPL/WJG0B+4rfSfxJzEkrIIX1YS1zwnjN3C
         Ftg7vQa7rwe+5yJ4Pe6+18h6T1P7QNZT57a29VRXJnp4KE1JAW5IxSio5ily800MeOz6
         2WFpNyM/17z68Ue0CdJfrqp1tRY7mmnSiWWPCKrO2gtHWGcNEL+8x3yKnn+5Y0xqL/Xe
         85MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273021; x=1797877821;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oORGCqsMn6RkvxkMgPbggScwPZzfsG9agiUtbYbL2hU=;
        b=IvOYHkj+tqEEXdZJFPudHUY42fxQygKyRyDJcnkQUr3XEXm852Os/K+QP0uI6atPJ7
         sOFgo7nkJBnCH2K0y08cO42r58Tz3YU3YqTXwpYKV2xHSsZQInOy0Qi+WKl35oGBu9sO
         bb/DDmcrEsEO8wUjCic/XudJjVQu8fCBJXoxIsLEfTMZq8ySEGcHGXxTt2uOyuiZ/Sss
         euf+aYWrC7IPeivFztlmusRCmw+zLt/iucp0CVue4Nuue0t21ScmhCFrV889JpSZeEJB
         zzEF+a8VOaADOnmHoFJmPqEMmrEJFbGW8l3SQx/9SHqaUSc9E0kqNg86brWZatvyUyxD
         KIFA==
X-Gm-Message-State: APuU4Z9sDv8mWOSheGrXoEAcS68wx4E+evVlB4b5PqZ/7zIApqQg8n0Y
	IC/W88bE/GF5KtjoS7MTBNinN2PKrWey6bmF4Ksa+sGn55WBmFTtiHQnUdEeai8hIRHBj0kb0Wv
	rGfv9ffO9Fe17OdmBZhPuUrCYWRyJssl1TvoSvQ76sKTKxZhXYTTcPY5YRIBBwpqnZUzGD/DTHa
	zK27PlN8tyc5PtfYmmnE3JtUeOodfw3UoerxcbPQuJLphkmBWInGcABk4=
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:6ae1:b0:71b:7a3f:4afb with SMTP id 006d021491bc7-71c623f6943mr6488548eaf.71.1797273020234;
 Mon, 14 Dec 2026 10:30:20 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:22 +0000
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
Message-ID: <20261214182938.3188494-4-dmatlack@google.com>
Subject: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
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

Build the objects of the test programs in $(OUTPUT), next to the
programs, rather than in the source directory.

The programs depend on %.o, which is relative to the source directory,
so make builds the objects there with its implicit rule even when
building with O= or OUTPUT=. Make the programs depend on
$(OUTPUT)/%.o instead, and add an explicit rule for it that also
creates the object's directory, so that programs can live in
subdirectories.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/Makefile | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..31517a07f531 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -23,7 +23,11 @@ TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O))
 TEST_DEP_FILES += $(patsubst %.o, %.d, $(TEST_O))
 -include $(TEST_DEP_FILES)
 
-$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: %.o $(LIBLIVEUPDATE_O)
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(Q)mkdir -p $(@D)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
-- 
2.56.1.987.g2ec0ab4260-goog

