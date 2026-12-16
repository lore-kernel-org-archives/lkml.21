Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384607;
	b=tjeH99yZaTRFUuF5yEL+d0onSLe6FXnh+8dGElFsSuNzjiAoSCf1jk6g9GaCPEtdMyFi
	 ZRUpA3B2RlzL86oH7VBJc6QEkqons5qguIM5QxXuEOH67ieua6SKEaVLYnERnKyS56mUu
	 gBYSxCW+Jq9fMuOOo/aSfgBH9qX1ufpH+RRcSiUFo9nSWSJQd5Um/br1ZREahtCOQKhkO
	 2SV0zdYs/oaEJi8WllTsRWg32VZMume9wyJnmlb5C217slXnikirfddhojRgyY/ZCrYy/
	 L1P6XRy6tKXLRW+e4SPjpeDZZL9Ra9mwStcdPm+iZNpP5n7tdkasjOxU8sHfAWc49TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RBoEIvqx2kzhr6HGBmnT2L1cKmae1c82kbn+de4c6pI=;
	b=f5CRCA5dGCQm/IdNVxGRDPljL6lr0ciV/7jLJKDWswpki/i4SAGJLDMem3485q03sczy
	 rI74pataF+YlSIMxehcmgvSDvpxdv+U+BA9D6nCVPtjFCUcKz04JT9Uwd11HtxmcLejXC
	 pvknveuCyUJgQEXy9eB9G4f5FfKbLjIaj996pfgNRidrHs0FH2j/fiRYTGSYYJ56eMK2e
	 UZ6B3s9pO14VqN4sw8UQfm5zkzNPfJpScFyChneAtO1uCfOK7g0UdG3dSfd1yzJmB9ZCp
	 SnCFQbFMKDiuYIZfTVcd/H3iD5CWYLu43xVpb2E+amFWUX43xDffirwM+FSiSX1SoTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Az/ei6qj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467AC606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az/ei6qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB21F1F00936;
	Wed, 16 Dec 2026 01:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384607;
	bh=RBoEIvqx2kzhr6HGBmnT2L1cKmae1c82kbn+de4c6pI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Az/ei6qjy28Tp/jV9NpWNirSIEz5y5Q/SOjL6fCwzv9qzXeWSY2buzieUG4U/967u
	 KeZzZXyCufAEtZ3ClCRNgdZjM7naKnlXZxIXrlgKC55+Lk+ZIuDbj36ZAMUgbMqj8i
	 FLoKi1LuSnA4ybQ/x/7fUFN4V3rUB8gSUQvLrGqCpIcWGj7+18M++0xlnkygUIcx/U
	 0pxYQZhBOFpopgatIzb2CxaOExqhjLb1k958h9XtqJmaZxVxCWWFPQ0mgQ+7dSAZXr
	 k39DxhBpIziLbG8UWWSwYNZiv0JxdPdtqY6UsrVPJH3c6r4JJK8csrgrMndjXPDL46
	 iAxMJTM0SBNVg==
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
Subject: [PATCH 1/8] char: misc: factor out device lookup
Date: Wed, 16 Dec 2026 02:29:42 +0100
Message-ID: <20261216012953.2904373-2-dakr@kernel.org>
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

Both misc_open() and misc_register() look up a misc device by minor
number. Factor out the common code into misc_find_device().

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c | 44 +++++++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 726516fb0a3b..532bb93bd8c1 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -115,22 +115,31 @@ static const struct seq_operations misc_seq_ops = {
 };
 #endif
 
+static struct miscdevice *misc_find_device(int minor)
+{
+	struct miscdevice *misc;
+
+	lockdep_assert_held(&misc_mtx);
+
+	list_for_each_entry(misc, &misc_list, list) {
+		if (misc->minor == minor)
+			return misc;
+	}
+	return NULL;
+}
+
 static int misc_open(struct inode *inode, struct file *file)
 {
 	int minor = iminor(inode);
-	struct miscdevice *c = NULL, *iter;
+	struct miscdevice *c;
 	int err = -ENODEV;
 	const struct file_operations *new_fops = NULL;
 
 	mutex_lock(&misc_mtx);
 
-	list_for_each_entry(iter, &misc_list, list) {
-		if (iter->minor != minor)
-			continue;
-		c = iter;
-		new_fops = fops_get(iter->fops);
-		break;
-	}
+	c = misc_find_device(minor);
+	if (c)
+		new_fops = fops_get(c->fops);
 
 	/* Only request module for fixed minor code */
 	if (!new_fops && minor < MISC_DYNAMIC_MINOR) {
@@ -138,13 +147,9 @@ static int misc_open(struct inode *inode, struct file *file)
 		request_module("char-major-%d-%d", MISC_MAJOR, minor);
 		mutex_lock(&misc_mtx);
 
-		list_for_each_entry(iter, &misc_list, list) {
-			if (iter->minor != minor)
-				continue;
-			c = iter;
-			new_fops = fops_get(iter->fops);
-			break;
-		}
+		c = misc_find_device(minor);
+		if (c)
+			new_fops = fops_get(c->fops);
 	}
 
 	if (!new_fops)
@@ -231,14 +236,11 @@ int misc_register(struct miscdevice *misc)
 		}
 		misc->minor = i;
 	} else {
-		struct miscdevice *c;
 		int i;
 
-		list_for_each_entry(c, &misc_list, list) {
-			if (c->minor == misc->minor) {
-				err = -EBUSY;
-				goto out;
-			}
+		if (misc_find_device(misc->minor)) {
+			err = -EBUSY;
+			goto out;
 		}
 
 		i = misc_minor_alloc(misc->minor);
-- 
2.56.1

