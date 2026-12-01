Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095696;
	b=P8D5PP8gUOawpIdxc7dtKNWWcCQKOcBXs4FtHobjhWyzsx2Hn44GEQDnkugVJlkVkYS6
	 EVV9OG+ZTWMBqVE2dBzt4pxTXYlNxcaSdDy+ksdLeCKNIZqui3/eF1vSAv77tA70xO1y1
	 ZBnRp43B7FJEsH2/A2472U/DLXtLlsYeWzeVKKw/sETMNnj1X+5zixpCki83qo7bOc4VS
	 ZCdqe1tLyZOWhdl8tHLGr7plwwCIzuT+nfBv253G0qsReH8PJJftWkQRppFvXNuKQBpyv
	 fNqfkfk8rG2KjSiwwLbP04R75Hbu2DBBZwPgrDX5QavccjsIyR7L3QVzdshUtWMK9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095696;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8/MsuLeu8sQaphdBaKhqMAoLOEDLDbX+dzfCk5ky1kw=;
	b=MhSFEUt8nlRn3KQi5MDmplwjj+buU6dTQzrjyDuEnMX2JECnHzTQfwd0A5rpnbyymK11
	 psveoI0oA6EGZ3mkDw/QKxfXqDqGlLw+DMAQdNIlOOu58v2XRCo9eihKurSjKZIQsYEkg
	 53kEFdAh9vcj4JQ6pPeqsa5sWteCgX7J908Ah8DYumCMTsr7SknvLvEI7S63N08FxFBFN
	 rjnTPnKmKLD8xK/GuYgiDCh6UszGQOP5BSz3l6B1eaje5wMfgGsDbCGdQ/QDDvim9y185
	 OdT9ClO23Z4UDUK/w+056boIzhT0jNCo/J8wsB3tymqXhogsiYp73cWFdE/koTz7PnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="kY7I/WIu";
	arc=none smtp.remote-ip=95.215.58.1
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC53606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY7I/WIu
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ID+nHLWj81WvamBRIV9no8d0HA6kuIgi9SVnIsG22xU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796095693; v=1; x=1796700493;
 b=kY7I/WIuEHWmvQMo9DivefP77xkGVEjIs+2wUzEbGfA+raDAFDIGYQ3/0l94CWMiVEWMl2g7
 2eeixrcQLtpgM4XwmIhPSg6T4IDpbKK61UYgDd9kGpi5AMDJOUE8jh8jB9Rpv+gLWYNe+tTM1Rh
 LPXPV2lK1fnblkCV47lWYVME=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89cc82a2c50009bc;
	Tue, 01 Dec 2026 03:28:12 +0000
X-Mizu-Trace-ID: 89cc82a2c50009bc
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	tj@kernel.org,
	jiangshanlai@gmail.com,
	stefan.chulski@broadcom.com
Subject: [PATCH 1/4] ksmbd: keep server in RESETTING until defaults are restored
Date: Tue,  1 Dec 2026 11:27:45 +0800
Message-ID: <20261201032749.2224354-2-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201032749.2224354-1-huiwen.he@linux.dev>
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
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

From: Huiwen He <hehuiwen@kylinos.cn>

server_ctrl_handle_reset() can expose STARTING_UP before reset finishes:
a failed init leaves the server in STARTING_UP when reset clears the
mountd PID, and server_conf_init() sets STARTING_UP before restoring
defaults. Either window lets a new mountd startup race with teardown
and default restoration.

Enter RESETTING before clearing the mountd PID, and publish STARTING_UP
with release/acquire ordering only after defaults are restored.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 fs/smb/server/server.c | 6 +++---
 fs/smb/server/server.h | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 962f12e969ba..32a2201284f3 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -580,7 +580,6 @@ static void server_conf_free(void)
 
 static int server_conf_init(void)
 {
-	WRITE_ONCE(server_conf.state, SERVER_STATE_STARTING_UP);
 	server_conf.enforced_signing = 0;
 	server_conf.min_protocol = ksmbd_min_protocol();
 	server_conf.max_protocol = ksmbd_max_protocol();
@@ -592,6 +591,8 @@ static int server_conf_init(void)
 	server_conf.max_inflight_req = SMB2_MAX_CREDITS;
 	server_conf.max_sessions_per_connection =
 		KSMBD_DEFAULT_MAX_SESSIONS_PER_CONNECTION;
+	/* Publish the defaults before accepting a mountd startup event. */
+	smp_store_release(&server_conf.state, SERVER_STATE_STARTING_UP);
 	return 0;
 }
 
@@ -612,12 +613,12 @@ static void server_ctrl_handle_init(struct server_ctrl_struct *ctrl)
 
 static void server_ctrl_handle_reset(struct server_ctrl_struct *ctrl)
 {
+	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	ksmbd_ipc_soft_reset();
 	ksmbd_conn_transport_destroy();
 	ksmbd_stop_durable_scavenger();
 	server_conf_free();
 	server_conf_init();
-	WRITE_ONCE(server_conf.state, SERVER_STATE_STARTING_UP);
 }
 
 static void server_ctrl_handle_work(struct work_struct *work)
@@ -695,7 +696,6 @@ static ssize_t kill_server_store(const struct class *class,
 
 	pr_info("kill command received\n");
 	mutex_lock(&ctrl_lock);
-	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	__module_get(THIS_MODULE);
 	server_ctrl_handle_reset(NULL);
 	module_put(THIS_MODULE);
diff --git a/fs/smb/server/server.h b/fs/smb/server/server.h
index 7b7df3fafe5b..28704174d8df 100644
--- a/fs/smb/server/server.h
+++ b/fs/smb/server/server.h
@@ -72,7 +72,8 @@ static inline int ksmbd_server_running(void)
 
 static inline int ksmbd_server_configurable(void)
 {
-	return READ_ONCE(server_conf.state) < SERVER_STATE_RESETTING;
+	/* Pairs with the release in server_conf_init(). */
+	return smp_load_acquire(&server_conf.state) < SERVER_STATE_RESETTING;
 }
 
 int server_queue_ctrl_init_work(void);
