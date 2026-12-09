Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839899;
	b=QdWCwp4wcvZf42tBJcZMYvX7lpw1g0+JQbY+yWxWZb3QLZoKuTbOVGQBfWApD8JgHrjw
	 Qts3u3RscucUwx7xhS4V9uMf5nXDER7QnZSzJv0tl/V0im4gr9jBh5s1BtTfeokR74KZe
	 Cau7KSCWRAhpwgezGbDvNTENxrin1Ljm6bLvfYpeiET8+LnJFlHbu0XyCOcAL4URFQVq5
	 WuUVqwJbWhoB6MED84ze4BIy+Rj02gxnBoIbjZnwXMpRGC0sRx2+rXuSNJZsFdIKZvaSO
	 A1pvbNzysXxhmVAsEjWu4GocPTaTqyBzXINn+ead++W8nx33vaNGRB/dm4paYx6Jqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839899;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y0Z/gnepBMKiV+liNYaTTG1K8FpAm1wR5uahnaXcZXs=;
	b=g4A7TzIP2L8iSr0n6N+BcgvcAtSHKTv3GO8237lGqKxdr8Zy6fCnrKNqX84zJndZzsvq
	 2vWmVHUAuROpsZYZHXC+vktsQ6LdLxNLDXeJFGUONtcplNrPrI8bKM+CR3OzZUSVNF02G
	 Dz6+3y8MbfdraeCW/4itoT/Lxt7XaIpXUZ2l2cPoUEPuJNvaiz8andZgTkfifpnRra1R8
	 9NHDhIUkM8fcQUkv/FTY5MAVNrU/YJdhkk2u0Lpryc+A+OwNC9Wxfq4R77S+msjGXk+JA
	 GLotYzdNZf/W+OJFD5Z59CwPdzu/WDFVtWMkDfU2iwNnOEWMwEnVvb0/87t0wQN7mfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LzX7krqv;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CBC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LzX7krqv
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uQcfsgPkP8zb6IfkMLQYyWpXBvOLJBwkMDAizyy7YIc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839896; v=1; x=1797444696;
 b=LzX7krqv/FkDyvvtEGCZr6y+FAJqhAA/HorU91RkjyVM6i3VW8I6cGLPFYOigyWIkrhbk20s
 AAaWiUceKSqOGtmGhz/lXzH20tRHN9E9GvAR2wptzTUPhJmt264IdvujKy2eDtZZrQMqdrWWLgx
 n121U49RovbjP+OOJPgfe0HE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 196d9c6462f60e74;
	Wed, 09 Dec 2026 18:11:36 +0000
X-Mizu-Trace-ID: 196d9c6462f60e74
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/6] parport: keep the port context out of extra1/extra2
Date: Thu, 10 Dec 2026 02:10:48 +0800
Message-Id: <d204d55b7c3fb1fb53db39101a1da0c7c455f6df.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

parport_proc_register() stores the port in extra1 of every entry of the
per-port table, including "spintime".  That entry uses
proc_dointvec_minmax() with extra1 and extra2 pointing at its minimum
and maximum, so the loop replaces the minimum bound with the port
pointer and the lower bound is read from the first bytes of struct
parport.  The entry then rejects values the driver accepts; on a
parallel port under qemu, even 1 is refused.

Keep the context in priv so the bounds are left alone.

Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 drivers/parport/procfs.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/parport/procfs.c b/drivers/parport/procfs.c
index 1bfafc2a5724..7aff35d13e36 100644
--- a/drivers/parport/procfs.c
+++ b/drivers/parport/procfs.c
@@ -36,7 +36,7 @@
 static int do_active_device(const struct ctl_table *table, int write,
 		      void *result, size_t *lenp, loff_t *ppos)
 {
-	struct parport *port = (struct parport *)table->extra1;
+	struct parport *port = table->priv;
 	char buffer[256];
 	struct pardevice *dev;
 	int len = 0;
@@ -73,7 +73,7 @@ static int do_active_device(const struct ctl_table *table, int write,
 static int do_autoprobe(const struct ctl_table *table, int write,
 			void *result, size_t *lenp, loff_t *ppos)
 {
-	struct parport_device_info *info = table->extra2;
+	struct parport_device_info *info = table->priv;
 	const char *str;
 	char buffer[256];
 	int len = 0;
@@ -116,7 +116,7 @@ static int do_autoprobe(const struct ctl_table *table, int write,
 static int do_hardware_base_addr(const struct ctl_table *table, int write,
 				 void *result, size_t *lenp, loff_t *ppos)
 {
-	struct parport *port = (struct parport *)table->extra1;
+	struct parport *port = table->priv;
 	char buffer[64];
 	int len = 0;
 
@@ -143,7 +143,7 @@ static int do_hardware_base_addr(const struct ctl_table *table, int write,
 static int do_hardware_irq(const struct ctl_table *table, int write,
 			   void *result, size_t *lenp, loff_t *ppos)
 {
-	struct parport *port = (struct parport *)table->extra1;
+	struct parport *port = table->priv;
 	char buffer[20];
 	int len = 0;
 
@@ -170,7 +170,7 @@ static int do_hardware_irq(const struct ctl_table *table, int write,
 static int do_hardware_dma(const struct ctl_table *table, int write,
 			   void *result, size_t *lenp, loff_t *ppos)
 {
-	struct parport *port = (struct parport *)table->extra1;
+	struct parport *port = table->priv;
 	char buffer[20];
 	int len = 0;
 
@@ -197,7 +197,7 @@ static int do_hardware_dma(const struct ctl_table *table, int write,
 static int do_hardware_modes(const struct ctl_table *table, int write,
 			     void *result, size_t *lenp, loff_t *ppos)
 {
-	struct parport *port = (struct parport *)table->extra1;
+	struct parport *port = table->priv;
 	char buffer[40];
 	int len = 0;
 
@@ -422,13 +422,13 @@ int parport_proc_register(struct parport *port)
 	if (t == NULL)
 		return -ENOMEM;
 
-	t->device_dir[0].extra1 = port;
+	t->device_dir[0].priv = port;
 
 	t->vars[0].data = &port->spintime;
 	for (i = 0; i < 5; i++) {
-		t->vars[i].extra1 = port;
+		t->vars[i].priv = port;
 #ifdef CONFIG_PARPORT_1284
-		t->vars[5 + i].extra2 = &port->probe_info[i];
+		t->vars[5 + i].priv = &port->probe_info[i];
 #endif /* IEEE 1284 support */
 	}
 
-- 
2.25.1

