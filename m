Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693417;
	b=FAFkuyqQH6jyTHsXPsWsTowpwncqckeM5GEXUVMDe+HEL9O4S5FP9pnxMNKIjGhCatZY
	 JH065n67bpdx6yflmGkL6UrdxTEVMq29/MDBSNBWSOR8xdgexPqTVyzotYG8+6WIvoS2i
	 lB9yisemBhsuR8OjBggXifaLWnN3xoh7n5ZuRZoIUtOh7wGUZNjQstJQJ2sQq6zJhqzf4
	 mpD1/qCbNzXP0f5PCFNwJxZW0Qu8abqlAtKHDUKe97sb2QNZRF+rDtXi004e14KE9Z1r7
	 dtFnok0IS9oGzswtKR79LEyd+WGb31gtSZ2mV8Uasc4FCm3PZVw7IPqqL9/6bT0amhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
	b=GPdNEyRkxIYmZnZb+Jz67cyutQmeKcCNP7Ln52lVf/4Wmr2B7rsVshleEJ3KR6KqK7Wo
	 nxz1FhV4xYrv9sxncNHH1C/uWMi0aiy0iQ2hK+POS3h5WTZ+AJq+n1+OfD4x/dAe1MfSw
	 ncSOw7tWz+NmF3IBpjthdBZgJD1p/jLdSd3l+7e+JGkPuDf/P57r78cDTuhHmuSsvkd8m
	 m8mAArYBeh9eCyoeFSUSeUSoy2ZzIWmaH4/vZ0lHO/0IdYeU6mW2wJadtMnWVhp1JNMIn
	 jVVTh3OAzewHXi+5ZvjvQ43rVBr9HCDPVGMhQKOxfZqbachGpSaGICETSQ4Q803pQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAPd07Lh;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04847606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04847606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAPd07Lh
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bd0f5f2336so189737a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693415; x=1799298215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
        b=bAPd07Lh3erO/rbD3C0OBT8D+QwGA3LePjq6kqGajUyxGONnIoZ2WDeKINFbEmeqQn
         /UQdwCFj6eqftuOjvUYUbNzAPqjp1rx3RvdlhkedhSFIlSe1O+l5GmJT0nLE6JdG/bQN
         LCAHY748dnQXipt4HSDyh9Q6GP4F56XI8GSlwe3NHP5Zr25sKe4PLyLmkw/gwNa9WBk2
         njKGLKelgHmWwi5opqsxCFxqRL9XbyCvLxm3KaeM0lm0B15HU9bFeZLLk4aCltUiTN44
         9Rmxq0CKEmvnE3wlz0vO1gNzNvqNF1NFF8lVjgnLuuqWceXAs5Srge5TxgTtoBENQJML
         8/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693415; x=1799298215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
        b=PlCDLEwSxBE1a33R+VM62xckEyVgZNpuBBCRtcP813T8Oideehk95uDbdykWSEXFGI
         CZPisKyEujEfi+UgFEyWdjLTVFIFqHgYu7M19cr7VYhohJbxpWrBrXpmubuCiCx8Dbay
         iiH6RpBo4zhgTEq5bri+awRedyh66c0pSh7Wg0up2qciiA79S5QC425Yw079hZmVfZ0A
         sT8fMuImy3tjH8R8vg96sTumtvmZ29ntVVM4Pdt3/RGs3MF7/8o9VN9BziSMkFPY6VAE
         aM8da2IRZKIYpbhshGSsAMoYUz+Drx2ZdYMeiZRowC0b4KRNUd65v7KirKEEadjmDeGQ
         UkBg==
X-Forwarded-Encrypted: i=1; AL+hErHuQXfrYdSQbMQVWebT4viIPpsgniqu3GEYpb9zCeBidrkjsRuG/HR2xMKM4rM1Pc/JLLAMnytDSYPEWjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Bi3B7noAthWxdhTQXLLzKewemCDvdUEAPdpjJ3a9BiYdU4qt
	wjurlkW5dJIyqhuyoj9mAAP3maxnlk3elrkHBcJ39iI3qidi42XA7UZN
X-Gm-Gg: AZFdTZd+IAskyApWJNjcTR53SZyaLfoHrnTxDyclh/PG+QenwLRVykvPwhQ/RYN6ADB
	xzgqElCfVqWklMQmpt6xU20eHBha9polbGSnLYzbAes4uTnfCO3V6p4r7lM+xmIXo/fA+azYMug
	PEZAlWRgT6RGrXE5htUgEd5h+ejYw/fe8fdXiWRfinXOHyS7o9iqOnzwXOHApudntVn/ibLaiF/
	jU3UVGA/xuYxvIrazr5x6Fl9jg2LhJanrODOHJkxjVeL52uWQB2+f9zRgX9GZP18xScVsiZoFav
	T/y3VsZ/suhKBUAn1jfxt4XDZl9JdNzv8Nupy9r26UEum/8qyPVzcJuOnJvRGQ6h8556lb56xiL
	HQxraNNYlDmHH661tV1ZXrBI9c49Q6Ex8XrvdgiL3m87wyr0IPWtf4Ml7cNKenkcgQuGhmRzu6b
	IGNDYkUw8shJUjthJt9eHZ3zkJFL67+jR7fytk5yHKP/gnujxfkAg5Y+m+4u6iK0UfjPhFTHzou
	cI2thUNvflsUyXerR76vM1xGODkQb95th5/aeBWRsPiDGeXaQFNigziDEymdXlmF8EI3fxI7F9r
	9F8I/hqdJEiOE5UU+C7zwzB3HUYfpVYOz26MA+2ccOCjTomOAzf38x6monRKsJu8hw+ZXSlrj5S
	WOGY2pJW7tQ1BAOWgKzXtm+g1008OKW3gOti6/zKKvzaYMzBc8FabqYCghnIivST08coJQ60odF
	IQLd4luI5JcOJZm27BT0HyefUlDiQQrulvGk9tKmJs4gAyr1YIIE25x/jA5hDAsRkmCqnodRjT8
	P24uDfM3GwGOodTmYM4WYo5J7SEtn3xpg==
X-Received: by 2002:a17:90b:2d87:b0:3bb:c80a:b76f with SMTP id 98e67ed59e1d1-3bbc80ab94fmr22314069a91.45.1798693415191;
        Wed, 30 Dec 2026 21:03:35 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:34 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] net/handshake: pin consumer module across TLS handshake callbacks
Date: Thu, 31 Dec 2026 13:03:16 +0800
Message-ID: <20261231050317.452-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231050317.452-1-luob87709@gmail.com>
References: <20261231050317.452-1-luob87709@gmail.com>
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

TLS handshake completion callbacks (args->ta_done) run in tlshd's
preemptible netlink syscall context.  When a consumer is a loadable
module (such as nvmet_tcp, nvme_tcp, or sunrpc), unloading the module
after completing or draining handshakes can race with tlshd returning
out of the completion callback and unmap module text while it is still
executing.

Capture THIS_MODULE automatically via macro wrappers around the
tls_*_hello_*() submission entry points and add an hp_cancel hook to
struct handshake_proto.  When the caller is a loadable module, take a
module reference on submission (returning -ENODEV if the module is
already unloading) and release it from built-in net/handshake code only
after ta_done() returns, on successful cancellation, or on
error/destruction.  Update the handshake documentation and KUnit tests
to cover the new hp_cancel and early-error hp_destroy paths.

Fixes: 2fd5532044a8 ("net/handshake: Add a kernel API for requesting a TLSv1.3 handshake")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 Documentation/networking/tls-handshake.rst |  7 +-
 include/net/handshake.h                    | 29 +++++--
 net/handshake/handshake-test.c             | 55 ++++++++-----
 net/handshake/handshake.h                  |  1 +
 net/handshake/request.c                    |  6 ++
 net/handshake/tlshd.c                      | 93 +++++++++++++++++-----
 6 files changed, 145 insertions(+), 46 deletions(-)

diff --git a/Documentation/networking/tls-handshake.rst b/Documentation/networking/tls-handshake.rst
index 4f7bc10..2deda6d 100644
--- a/Documentation/networking/tls-handshake.rst
+++ b/Documentation/networking/tls-handshake.rst
@@ -100,8 +100,11 @@ certificate. Then, it invokes this function:
 The function returns zero when the handshake request is under way. A
 zero return guarantees the callback function @ta_done will be invoked
 for this socket. The function returns a negative errno if the handshake
-could not be started. A negative errno guarantees the callback function
-@ta_done will not be invoked on this socket.
+could not be started (including -ENODEV if the calling module is being
+unloaded). A negative errno guarantees the callback function @ta_done
+will not be invoked on this socket. For modular consumers, the
+tls_*_hello_*() helpers automatically pin THIS_MODULE until @ta_done
+returns, cancellation succeeds, or socket teardown destroys the request.
 
 
 To initiate a client-side TLS handshake with a pre-shared key, use:
diff --git a/include/net/handshake.h b/include/net/handshake.h
index 8ebd4f9..d7758b1 100644
--- a/include/net/handshake.h
+++ b/include/net/handshake.h
@@ -20,6 +20,8 @@ enum {
 typedef void	(*tls_done_func_t)(void *data, int status,
 				   key_serial_t peerid);
 
+struct module;
+
 struct tls_handshake_args {
 	struct socket		*ta_sock;
 	tls_done_func_t		ta_done;
@@ -33,11 +35,28 @@ struct tls_handshake_args {
 	key_serial_t		ta_my_peerids[5];
 };
 
-int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags);
-int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags);
-int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags);
-int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags);
-int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags);
+int __tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner);
+int __tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner);
+
+/* Use macros to avoid include chaining to get THIS_MODULE */
+#define tls_client_hello_anon(args, flags) \
+	__tls_client_hello_anon(args, flags, THIS_MODULE)
+#define tls_client_hello_x509(args, flags) \
+	__tls_client_hello_x509(args, flags, THIS_MODULE)
+#define tls_client_hello_psk(args, flags) \
+	__tls_client_hello_psk(args, flags, THIS_MODULE)
+#define tls_server_hello_x509(args, flags) \
+	__tls_server_hello_x509(args, flags, THIS_MODULE)
+#define tls_server_hello_psk(args, flags) \
+	__tls_server_hello_psk(args, flags, THIS_MODULE)
 
 bool tls_handshake_cancel(struct sock *sk);
 void tls_handshake_close(struct socket *sock);
diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-test.c
index 4b99acd..a9ebb2e 100644
--- a/net/handshake/handshake-test.c
+++ b/net/handshake/handshake-test.c
@@ -143,6 +143,27 @@ static void handshake_req_alloc_case(struct kunit *test)
 	kfree(result);
 }
 
+static struct handshake_req *handshake_req_cancel_test;
+static struct handshake_req *handshake_req_destroy_test;
+
+static void test_cancel_func(struct handshake_req *req)
+{
+	handshake_req_cancel_test = req;
+}
+
+static void test_destroy_func(struct handshake_req *req)
+{
+	handshake_req_destroy_test = req;
+}
+
+static struct handshake_proto handshake_req_alloc_proto_destroy = {
+	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
+	.hp_accept		= test_accept_func,
+	.hp_done		= test_done_func,
+	.hp_cancel		= test_cancel_func,
+	.hp_destroy		= test_destroy_func,
+};
+
 static void handshake_req_submit_test1(struct kunit *test)
 {
 	struct socket *sock;
@@ -168,7 +189,8 @@ static void handshake_req_submit_test2(struct kunit *test)
 	int result;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_destroy_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	/* Act */
@@ -176,6 +198,7 @@ static void handshake_req_submit_test2(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_EQ(test, result, -EINVAL);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_destroy_test, req);
 
 	/* handshake_req_submit() destroys @req on error */
 }
@@ -187,7 +210,8 @@ static void handshake_req_submit_test3(struct kunit *test)
 	int err, result;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_destroy_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -200,6 +224,7 @@ static void handshake_req_submit_test3(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_EQ(test, result, -EINVAL);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_destroy_test, req);
 
 	/* handshake_req_submit() destroys @req on error */
 	sock_release(sock);
@@ -331,7 +356,8 @@ static void handshake_req_cancel_test1(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -354,6 +380,7 @@ static void handshake_req_cancel_test1(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_TRUE(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_cancel_test, req);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
@@ -371,7 +398,8 @@ static void handshake_req_cancel_test2(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -404,6 +432,7 @@ static void handshake_req_cancel_test2(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_TRUE(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_cancel_test, req);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
@@ -421,7 +450,8 @@ static void handshake_req_cancel_test3(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -458,25 +488,12 @@ static void handshake_req_cancel_test3(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_FALSE(test, result);
+	KUNIT_EXPECT_NULL(test, handshake_req_cancel_test);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
 }
 
-static struct handshake_req *handshake_req_destroy_test;
-
-static void test_destroy_func(struct handshake_req *req)
-{
-	handshake_req_destroy_test = req;
-}
-
-static struct handshake_proto handshake_req_alloc_proto_destroy = {
-	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
-	.hp_accept		= test_accept_func,
-	.hp_done		= test_done_func,
-	.hp_destroy		= test_destroy_func,
-};
-
 static void handshake_req_destroy_test1(struct kunit *test)
 {
 	unsigned long fcount_before;
diff --git a/net/handshake/handshake.h b/net/handshake/handshake.h
index da61cad..1c6b16e 100644
--- a/net/handshake/handshake.h
+++ b/net/handshake/handshake.h
@@ -61,6 +61,7 @@ struct handshake_proto {
 	void			(*hp_done)(struct handshake_req *req,
 					   int status,
 					   struct genl_info *info);
+	void			(*hp_cancel)(struct handshake_req *req);
 	void			(*hp_destroy)(struct handshake_req *req);
 };
 
diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee..fc660ae 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -256,12 +256,16 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	int ret;
 
 	if (!sock || !req || !sock->file) {
+		if (req && req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
 
 	req->hr_sk = sock->sk;
 	if (!req->hr_sk) {
+		if (req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
@@ -380,6 +384,8 @@ bool handshake_req_cancel(struct sock *sk)
 out_true:
 	trace_handshake_cancel(net, req, sk);
 
+	if (req->hr_proto->hp_cancel)
+		req->hr_proto->hp_cancel(req);
 	fput(req->hr_file);
 	return true;
 }
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150..733acf5 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -28,6 +28,7 @@ struct tls_handshake_req {
 	void			(*th_consumer_done)(void *data, int status,
 						    key_serial_t peerid);
 	void			*th_consumer_data;
+	struct module		*th_owner;
 
 	int			th_type;
 	unsigned int		th_timeout_ms;
@@ -85,6 +86,40 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,
 	}
 }
 
+static void tls_handshake_put_owner(struct tls_handshake_req *treq)
+{
+	struct module *owner = xchg(&treq->th_owner, NULL);
+
+	module_put(owner);
+}
+
+static void tls_handshake_cancel_req(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static int tls_handshake_submit(const struct tls_handshake_args *args,
+				struct handshake_req *req, gfp_t flags,
+				struct module *owner)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	if (owner) {
+		if (!try_module_get(owner)) {
+			kfree(req);
+			return -ENODEV;
+		}
+		treq->th_owner = owner;
+	}
+
+	return handshake_req_submit(args->ta_sock, req, flags);
+}
+
 /**
  * tls_handshake_done - callback to handle a CMD_DONE request
  * @req: socket on which the handshake was performed
@@ -106,6 +141,7 @@ static void tls_handshake_done(struct handshake_req *req,
 
 	treq->th_consumer_done(treq->th_consumer_data, status,
 			       treq->th_peerid[0]);
+	tls_handshake_put_owner(treq);
 }
 
 #if IS_ENABLED(CONFIG_KEYS)
@@ -271,19 +307,24 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_cancel		= tls_handshake_cancel_req,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
- * tls_client_hello_anon - request an anonymous TLS handshake on a socket
+ * __tls_client_hello_anon - request an anonymous TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -295,21 +336,24 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_anon);
+EXPORT_SYMBOL(__tls_client_hello_anon);
 
 /**
- * tls_client_hello_x509 - request an x.509-based TLS handshake on a socket
+ * __tls_client_hello_x509 - request an x.509-based TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -323,22 +367,25 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_x509);
+EXPORT_SYMBOL(__tls_client_hello_x509);
 
 /**
- * tls_client_hello_psk - request a PSK-based TLS handshake on a socket
+ * __tls_client_hello_psk - request a PSK-based TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
  *   %-EINVAL: Wrong number of local peer IDs
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -358,21 +405,24 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	for (i = 0; i < args->ta_num_peerids; i++)
 		treq->th_peerid[i] = args->ta_my_peerids[i];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_psk);
+EXPORT_SYMBOL(__tls_client_hello_psk);
 
 /**
- * tls_server_hello_x509 - request a server TLS handshake on a socket
+ * __tls_server_hello_x509 - request a server TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -386,21 +436,24 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_server_hello_x509);
+EXPORT_SYMBOL(__tls_server_hello_x509);
 
 /**
- * tls_server_hello_psk - request a server TLS handshake on a socket
+ * __tls_server_hello_psk - request a server TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -414,9 +467,9 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_num_peerids = 1;
 	treq->th_peerid[0] = args->ta_my_peerids[0];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_server_hello_psk);
+EXPORT_SYMBOL(__tls_server_hello_psk);
 
 /**
  * tls_handshake_cancel - cancel a pending handshake
-- 
2.43.0

