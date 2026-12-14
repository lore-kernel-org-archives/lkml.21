Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273023;
	b=DR3DKink2hgpcaEiTiJtZEfwbBcFHz8ILXKI0npDhSlqJbKg06TxXdywwZxXJyU2stLh
	 Czx3q2Fx0lSb0gkFMIOBOZdXVFTz+UYtRiNdWn8B+GuBvI1auhTlEV6ukCep/7CLQfIo9
	 a8BIdicY68q3btDQUk7Zw+4e/0bZ5Up0Gpi3MAdOvurCquXDO76ZwKyEYk4V/Clurstxb
	 87GtVEO9LeN9I9V0F3Hj0uttJjbl6odi8IMn4nF511bRL3mPLVsmVlpII6/YScTudiwlg
	 OexB5Kp4aehtMIeifdkFijijfuRkUXiObcGej78CNfkfIaCXAKYIfcTTwlCv77FZLPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
	b=kT2ppuePfpw8k3YFgThzWhbc6hkjIe8xqA+jDr8QKdGL6KUabw+pUe+YNHRhNE2IjiMA
	 AszwvDVvEqWvOtiHkDIKG2w9jZTw2+DXXn78cSn+WLDljlLWuV77HdYs067qfwNA6o1Hk
	 HR16KW8Oq8XezqJLflAohhigxl4GTbDu5hkXMWYgdcr1EAMCu1l1TEpWF3oaWdStRjfLN
	 beZvaNRE9YhwM/w4svE12z5USwvudqjf0wTOvQnUNCdk3HCP2zLKPzaW0FW3UKpLbBjS0
	 /6nhPrvJVgogia6oy3v059ivgLFPQToGsJemTGZqJJN7SkT6LFflcjjUvRVYYigfymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gzhpDzA3;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9832606A6BE
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9832606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gzhpDzA3
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c7a86f81bso816926eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273022; x=1797877822; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=gzhpDzA3ORRZLccmTn39TJCmIR83CnmaH369lMkWrbT/hTDs3nGtj/3wQs87u3iNCU
         7iLIOuqjOTkorckexzt38gtZsPQOFpuiS0tmrFrgR1AiDVbaV8LSxBUCXgEKYqPyOV6Z
         zS75nhLBY1oF09l1It/9y4rMA/kSqBkmqSGFC9TB2OVOJc6LANcKKJHiFuMmhYws5Rye
         oGPbgMXFs62hQfVShktr01vo0OVvAPZ4sP8duI+loPP5LdUm+Bj1wSUNPV7PdzR3Cgy7
         Me6kpfkvvYsOQ3ccucERRvpdn85Bi+wJChmKp3R0hJinY7sg1OiSJ2pg6jJlNQmGC2ES
         vVnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273022; x=1797877822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=BitdakiJa+91QApMQdnKeL2j2ifS4MrvAIIBwRKTxRK/Tcqf9gMyLepYomap7LISGK
         0D8jk9lmKynBc5d1E0NEg5oHiOr7QsazjZAIOVHGYXDtbICYZo0gwoFd6DLqQEYpTuQh
         V0avXJ4mfEANWpxoqlLWSH9DB92P0uK9V75sk9ZWo5HKhY/05YQ5FUr45ci40qagfKfu
         Pft0ZXE6FmzMux2lDSP+PPNIF9TPfVl7C/dWPiRqouUXqhYg7/zYdOq7tDiDGeZjGJ52
         POVwM/g436/9YJiiCTVogC6tbDfy1ukp/sBCBBnFlEqywozH62yCHWx3EaFU4/QILeVN
         7CIQ==
X-Gm-Message-State: APuU4Z8TQ4YHfmkJtTEH4IUiSXhINAzfHctE7Zf4e+eXbtU6nVUnbo1s
	PiRczsWODxoXH/6jiarlSpQml8mk/RytGKPVswEzs1VTqC2wy9acTec/AtLvAD5VCXW0djnZRv4
	NTo4pJthx5Umt7dDDBJOlYnKAK85LkAc36livHM5rnP8IEq4NXrIk6qrpXNYQAm7Nkzkt9bno7y
	rdfAfkD73PNueix+RfK81ldopPU9saijF/OeQ8cZGNLmTcfQrJ2nsajH0=
X-Received: from japv23.prod.google.com ([2002:a02:cbb7:0:b0:60b:77aa:12a3])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3084:b0:71a:cf47:2b68 with SMTP id 006d021491bc7-71c5fb50e51mr6688955eaf.20.1797273021396;
 Mon, 14 Dec 2026 10:30:21 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:23 +0000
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
Message-ID: <20261214182938.3188494-5-dmatlack@google.com>
Subject: [PATCH v2 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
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

Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
the tests that run across kexec, and the init process that runs them in
vmtest.sh's VMs, as static binaries against nolibc.

vmtest.sh builds these binaries with its own compiler invocations
today, and this mode will let it use the Makefile instead. The
liveupdate test is not built in this mode since it uses the kselftest
harness, which requires libc. make clean removes the binaries of both
modes.

Build with -fno-stack-protector in this mode, since nolibc does not set
up the thread pointer that the stack protector reads its canary from.
With compilers that enable the stack protector by default, e.g. on
Ubuntu, the binaries would otherwise crash.

Fix two warnings in init.c that show up now that it is built with -Wall:
an unused variable, and status possibly being used uninitialized if
waitpid() fails.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
 tools/testing/selftests/liveupdate/init.c   |  4 ++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 31517a07f531..98982cd236a4 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+# With NOLIBC=1, build the tests that run across kexec, and the init process
+# that runs them, as static binaries against nolibc. vmtest.sh uses this to
+# build the initrds for its VMs.
+ifeq ($(NOLIBC),)
 TEST_GEN_PROGS += liveupdate
+else
+TEST_GEN_FILES += init
+endif
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
@@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
 include ../lib.mk
 include lib/libliveupdate.mk
 
+ifneq ($(NOLIBC),)
+CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
+# nolibc does not set up the thread pointer that the stack protector
+# reads its canary from.
+CFLAGS += -fno-stack-protector
+endif
 CFLAGS += $(KHDR_INCLUDES)
 CFLAGS += -Wall -O2 -Wno-unused-function
 CFLAGS += -MD
@@ -31,4 +44,7 @@ $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLI
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
+# Clean up the binaries of both modes regardless of NOLIBC.
+EXTRA_CLEAN += $(OUTPUT)/liveupdate $(OUTPUT)/liveupdate.o $(OUTPUT)/liveupdate.d
+EXTRA_CLEAN += $(OUTPUT)/init $(OUTPUT)/init.d
 EXTRA_CLEAN += $(TEST_DEP_FILES)
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..824c9da2facf 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -115,7 +115,8 @@ static int run_test(int stage)
 		_exit(1);
 	}
 
-	waitpid(pid, &status, 0);
+	if (waitpid(pid, &status, 0) < 0)
+		return -1;
 
 	return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 0 : -1;
 }
@@ -144,7 +145,6 @@ static int get_current_stage(void)
 int main(int argc, char *argv[])
 {
 	int current_stage;
-	int err;
 
 	if (mount_filesystems())
 		goto err_reboot;
-- 
2.56.1.987.g2ec0ab4260-goog

