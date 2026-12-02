Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181395;
	b=fy0ETG7K9RQtuEzMhtkn1ISa1drknsx3eqEon3adhjdW0lri3B8o995kGNfs4/qWSy6B
	 XDKNyQ/k1GVvn+0k7nza+PvfnXOZwPQZ/VQdpGNKTgG4g/qczC0saOEuuprbcRBN4JKkA
	 MX+fXJo+XYWCcfngrIKG6CyJZS4UhcEAm5o8gM3qtu7XTHChID9Lkxlf7hep8YtDXnA5X
	 s6Eu7K6oIZr77fWObNN1ioXmgyslhSTuiiyJ9d4B/bX6EdwA8TySLlZj3hgQlpRsext66
	 uiLKiGUdGKuThsV56e0XMD1fWA8Ag+yNID9q6hRDLD9jF7ap8dClaLP0P+oOXg7koIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
	b=3VxT2k2IZgne93nUCVrtWVfm3JjyjLAKNrl4MgmGbUVnYHcDjLCDuWAx8woG6BAO62B+
	 5aXxhZ1wuz5CUix1vfZvZ5ibQVOzvr1NXqDCOy6RgowurEpMEJt5OG3CxniqD87v/WqeZ
	 kXo0Vu4RGJmwEgrcev1uFBeuRMYCsFpihcA45OBgtwoZcgj6sMefl3MzaBnTyh2cr7jSX
	 VQI6w87gSuDa4POZhEgupDIA67DKyGR/3bBv/cHDKtXEyM8XeTxS1sf+C1DrmwBnlqsn4
	 Snj13BhzX1vcctEA/6VIOyNId+T3W4EYFOZZ9Y1/ubnef7sUpeB3/JQeAyhLBLlqnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yH9IB64k;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049C760A2612
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049C760A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yH9IB64k
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7450732f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181393; x=1796786193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
        b=yH9IB64k57Sb+/Ur9LE4is9Tp9Ro8YXIR/iCBzXcsrX2sNXgtRKYYV5NASomoep7u+
         Ap7wbZGaWdp+R9WhgRNwDaIbyBTsL7BqkDmxsExyKKhCrWGrGWoEjRb6J1QZ3t6LL7zC
         0O4LFB8rLJF1tYV3SQX7w4o7X2MqJOqAfP5/F9ZibdSHgVXSjTbHf/SM4Ny7HNtbYmNa
         qKrahbqnqWA2VH/WSSFkwrTaaQu11fSo/Z1R8io6p3AL66J96Ekia+ur76iDH1qC/DXy
         EWekc8Twl3YSBwblxIv2X+JuH9vxNNZV2Ru8pvmQtaHaP0CG6EEUj/Qu2wjRxvvK3ncC
         GwxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181393; x=1796786193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
        b=PFQNjDQuZaTyFBte7wPUQ6LJUTktBFESGEJu001kJnJZhYVowq8emZsEiFk8cJsNKA
         uB5gVTLDZoVH96TJqfezZpmOpgdG11PqkodTO7dEyfh53Gc6g+7xI+fNJy5c67yuXle6
         5uNTh2okmgwOZdM+YQqMCngcmFz4IU8iX1fPkRG9nuMmn6b5E8S6wikXP3DhZv9aOOxO
         7X45PEHubB03OktkL7RjdZK+06dy4fqBhX9HamDiB1yEmgAnt20YCPMI4uLnZ2hSqofn
         GtysZsFpg1EiMuZuHz3PDXVKwDvVt4p5/F6WUVx1aaTbPKNg8BZQH7jY5q1O8P4hjbOg
         vozA==
X-Gm-Message-State: APuU4Z//0XFGLpF6Z6hgf3Z9i5LabPuIJihexNzRc6uaJMCHgMplWDrB
	H8TQDSEdSevWO6JhdFoMKITrotcoPm3oADPS2tiJpr6gyRIEm6Nyk1xO6SgBSM+DoKzk5dfg
X-Gm-Gg: AZFdTZfBsjCoj5KuVCALL9L7CQp+R63dwuy7cxO6NwaNMGvC40UJ/NhVJYODK0q1QDV
	+/TQDaT0BR0oeVHOygcar/rrWJBeu/EXoNOE1S/oSbWeDI/RPnslM03GBmn3iZkEkfWmLl6OVxJ
	UfLqL5bcSGBsyFB5iX74VoGJ8klTnP1IKYf5AYC2qmFpYUk8CbOGWOvCTndegVvYB7HrtTLrt7W
	rQv1J3xnfF482b7Hkon/AZdTIqdaZto7FRciaU9uIK7tZMCEgdlHDFlR7h03VHzlLlEH+E1cPy2
	SrKxPvzNuDlXnh41ta0QjxwSXu9PHAF8BsGoRbqRotYUfuqpZYzf1c/cS9Z1GKKoX3rpkkeuovT
	bgaPirebhjtycz3m7elQmbPYDAf0pb2NJaGeWq6TPQyq0AEdC16NA7wIZUrIKPGVYV1nyWfAAnn
	9hzPpKU0j4gLXJOOVDBjAB4ss3Eu9YKSFoHRPLpl61/d5ML03IdJty6yzM2XU7SFhom0hQLU49f
	jKVtWTsOEYgyErkqduTdQWfz9LVFlcc9Bhqh1+kehPHG7KhY/pSjlR9WePN81H1izrkcnP7NiUy
	jtd0575K/Hjv1svpXroRfeF7bO8JVCCNAmpZ9g==
X-Received: by 2002:a05:6000:2883:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4abb3678d88mr66997220f8f.13.1796181393265;
        Tue, 01 Dec 2026 19:16:33 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:32 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Kees Cook <kees@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 21/22] coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
Date: Wed,  2 Dec 2026 03:15:24 +0000
Message-ID: <20261202031533.1665444-22-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot size the static zeroes[] buffer in
__dump_skip(), and some fs code must be reworked as well.

In __dump_skip(), size zeroes[] and the chunk length with
PAGE_SIZE_MIN. This is the old PAGE_SIZE when the page size is fixed;
PAGE_SIZE_MIN is preferred over PAGE_SIZE_MAX to save memory.

In binfmt_elf, turn the #if choosing ELF_MIN_ALIGN into a ternary
expression that evaluates at run time, and define elf_format with
DEFINE_GLOBAL_PAGE_SIZE_VAR() so that its ELF_EXEC_PAGESIZE based
initialiser can be deferred to boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/binfmt_elf.c | 11 ++++-------
 fs/coredump.c   |  4 ++--
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
index bf7f8f47548d..9adec104a211 100644
--- a/fs/binfmt_elf.c
+++ b/fs/binfmt_elf.c
@@ -79,11 +79,8 @@ static bool elf_core_dump(struct coredump_params *cprm);
 #define elf_core_dump	NULL
 #endif
 
-#if ELF_EXEC_PAGESIZE > PAGE_SIZE
-#define ELF_MIN_ALIGN	ELF_EXEC_PAGESIZE
-#else
-#define ELF_MIN_ALIGN	PAGE_SIZE
-#endif
+#define ELF_MIN_ALIGN							\
+	(ELF_EXEC_PAGESIZE > PAGE_SIZE ? ELF_EXEC_PAGESIZE : PAGE_SIZE)
 
 #ifndef ELF_CORE_EFLAGS
 #define ELF_CORE_EFLAGS	0
@@ -93,14 +90,14 @@ static bool elf_core_dump(struct coredump_params *cprm);
 #define ELF_PAGEOFFSET(_v) ((_v) & (ELF_MIN_ALIGN-1))
 #define ELF_PAGEALIGN(_v) (((_v) + ELF_MIN_ALIGN - 1) & ~(ELF_MIN_ALIGN - 1))
 
-static struct linux_binfmt elf_format = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct linux_binfmt, elf_format, {
 	.module		= THIS_MODULE,
 	.load_binary	= load_elf_binary,
 #ifdef CONFIG_COREDUMP
 	.core_dump	= elf_core_dump,
 	.min_coredump	= ELF_EXEC_PAGESIZE,
 #endif
-};
+});
 
 #define BAD_ADDR(x) (unlikely((unsigned long)(x) >= TASK_SIZE))
 
diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d115999..e9658771c217 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -1442,7 +1442,7 @@ static void dump_end_record(struct coredump_params *cprm)
 
 static bool __dump_skip(struct coredump_params *cprm, size_t nr)
 {
-	static char zeroes[PAGE_SIZE];
+	static char zeroes[PAGE_SIZE_MIN];
 	struct file *file = cprm->file;
 
 	if (dump_sparse(cprm)) {
@@ -1460,7 +1460,7 @@ static bool __dump_skip(struct coredump_params *cprm, size_t nr)
 	}
 
 	while (nr) {
-		size_t chunk = min_t(size_t, nr, PAGE_SIZE);
+		size_t chunk = min_t(size_t, nr, PAGE_SIZE_MIN);
 
 		if (!__dump_emit(cprm, zeroes, chunk))
 			return false;
