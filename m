Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384612;
	b=HTVjq02YBrte9nY3VJkyFQNw3wLk7E97SWjySITgcLWnR7E0Yu98wifeNSPHIS6PWR7B
	 xRqojW6eJldUOb1RtqMtBxKupoIvcn/0wPqiOPAai7Dy9vL8PqrJS+NmYZWYhranYeOkB
	 w8p2gmaYRuQDK97qjHpKd20GtZ5/NaK/QC0F3ZGuSkDlpXv76Ji5BmCDvUBpE7rb4Okoe
	 XfVfYi1QzZ1cDE1DYnsYwOkV5uLdXQN4TLwjbS1RiGd+3gRw1Mt8ATIVDgWlYDs4wqOXG
	 QYJlFSrPpj5gNlg4jgWYHbSdlyk9jpRw+fJaN1YoIhoEDt7EihN1ukhauv+9wHock3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hgULxr07D6OPDr9oSqs87SlV4D/raNaHZRCDQ6DmUF8=;
	b=X5RuryfD3BottZgVgYWS7tkWB9ITRszN5oa4QSlJ1OhitZiogD8kBEwQSwP/j83PO6Lm
	 KqPIOKaTI22Fqy7+8R6S3/ycMFm3VuBANt8xgiRE+OWsyTlfZMPB4HLNUvnbtoPCaTFxf
	 CNGWddJg321uQkhyGWmH/nyUrpFasuHQHuQdZeeAFzLZ3XYudD7+6tflgTUBZNA7Qqi2U
	 PlyXR/el4+BIjkTbYttjryHBRsBs8XOP61w3j/HMezBsPkijFdoN41aeVJ2GG8aue3cvo
	 LKUUKD7N2woe1dZy5HOnsyIQGoyoBKteC3yNaM4hTUUGLONITtRevpRPcpPkkOg6rSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clhKnJtk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF01606A684
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clhKnJtk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1381F01562;
	Wed, 16 Dec 2026 01:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384612;
	bh=hgULxr07D6OPDr9oSqs87SlV4D/raNaHZRCDQ6DmUF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=clhKnJtkLL5tm4k72Oiba9hPNdmW3vVv17WTaQWo2Sd7DSSWq3Dzcd8mY7aO1qxKn
	 hc2ZiwQhOlV1oweIi9ZNn+RMWCexGBWndY6kh56EXiRMLNvdSZiyIEXDdvJap0JBZS
	 zOB3K/EcnYPIX8B6TmkzNgyt+nu+ZHGA0rCFVtzKfxy0HSEWREgZKD/YCmsFA5SBCu
	 Vj1vL5Dw9ylDMB6RoPvW1eUVyMIq0vr5QzmiEettAM8tYS7NLVzPKRfOXaXXN5wsqK
	 Jm1e2TYJGSQ8rQldHGVk48yRSRQPqX4Vg5WNDUXTIt+9+Nw+1et5YIsF4HaXr55IjG
	 Le8ZCwuqEITYw==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 3/8] char: misc: factor out minor cleanup
Date: Wed, 16 Dec 2026 02:29:44 +0100
Message-ID: <20261216012953.2904373-4-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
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

Use misc_minor_free_and_reset() on registration failure and during
deregistration. Dynamic minors are always above MISC_DYNAMIC_MINOR, so
the allocated minor tells us whether to reset it.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 0d91539c11d5..c95fbdeb85ed 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -87,9 +87,11 @@ static int misc_minor_alloc(int minor)
 	return ret;
 }
 
-static void misc_minor_free(int minor)
+static void misc_minor_free_and_reset(struct miscdevice *misc)
 {
-	ida_free(&misc_minors_ida, minor);
+	ida_free(&misc_minors_ida, misc->minor);
+	if (misc->minor > MISC_DYNAMIC_MINOR)
+		misc->minor = MISC_DYNAMIC_MINOR;
 }
 
 #ifdef CONFIG_PROC_FS
@@ -270,7 +272,6 @@ static const struct file_operations misc_fops = {
 int misc_register(struct miscdevice *misc)
 {
 	int err = 0;
-	bool is_dynamic = (misc->minor == MISC_DYNAMIC_MINOR);
 
 	if (misc->minor > MISC_DYNAMIC_MINOR) {
 		pr_err("Invalid fixed minor %d for miscdevice '%s'\n",
@@ -282,7 +283,7 @@ int misc_register(struct miscdevice *misc)
 
 	mutex_lock(&misc_mtx);
 
-	if (is_dynamic) {
+	if (misc->minor == MISC_DYNAMIC_MINOR) {
 		int i = misc_minor_alloc(misc->minor);
 
 		if (i < 0) {
@@ -307,10 +308,7 @@ int misc_register(struct miscdevice *misc)
 
 	misc->this_device = misc_device_create(misc);
 	if (IS_ERR(misc->this_device)) {
-		misc_minor_free(misc->minor);
-		if (is_dynamic) {
-			misc->minor = MISC_DYNAMIC_MINOR;
-		}
+		misc_minor_free_and_reset(misc);
 		err = PTR_ERR(misc->this_device);
 		goto out;
 	}
@@ -339,9 +337,7 @@ void misc_deregister(struct miscdevice *misc)
 	mutex_lock(&misc_mtx);
 	list_del_init(&misc->list);
 	device_unregister(misc->this_device);
-	misc_minor_free(misc->minor);
-	if (misc->minor > MISC_DYNAMIC_MINOR)
-		misc->minor = MISC_DYNAMIC_MINOR;
+	misc_minor_free_and_reset(misc);
 	mutex_unlock(&misc_mtx);
 }
 EXPORT_SYMBOL(misc_deregister);
-- 
2.56.1

