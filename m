Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963535;
	b=gb8f1e1i47KnafmB3LGDe+CYqe+p259B9Bb44ZRgTT5NgDd9zchubNlSYpdKMimbo9du
	 15ecou3MX3eJQQ1GmOODOBTwtfNgl1hZkaqXvPsVQnfO41L1z0N/G96QhoNIlqMVPM6nd
	 i7elr1Xf8/o3SfPziDdh73Jy5nQ+B+EB5RzQQYkYe+JfpJhJpyUnlBuWGd0Ei/NrQMBBC
	 sRhwt+fKmmkJJX6hqa9RnpSqPHr1LIkw6Buv2kjUNlH9jnHgeuMu+mFPiZHTJ38TTQo6S
	 0VQT3wK/aE9eho/nuJdl5eiSMuruX8yXyB04LT1AQuWNnooUvSOO5VHWPTnYdFF4LNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963535;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dlkM5wUM8ljtCAcswlTXFZX0fozRkuGDM/jH+1GdaDo=;
	b=V6sseigl2s3SIvHiRhPn5swZFErbdjEE+Cw8JlANicTTfNcbg+Y+qk7/erzQ0wDDUDmX
	 HLlam9ZCIoD+C3vxali//PD/9/QtMcZ4XQ/yJG9VSUHDSdsEPnTyrloBW22GQeDxLr9HA
	 RPekUArLykKQh1vcQzDM/QBJJPiOEMbkBkncGkryg+d+otf45rL8lrGr0M8P/b3W32+bN
	 lYHQiYu7qpFABo+Q0+PS1/17GXH5wmvAzLMFu6pd5soLJa4dA0fpxJpqip3zths2lc8lN
	 V8rVNIn1bMfwYm/Op4nA9Q02M9NMYUl/7K5GxIKeEqfw+2nrh8odopxfw1pFPHMiHWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=K11GKxei;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9781606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9781606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=K11GKxei
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795963523; bh=dlkM5wUM8ljtCAcswlTXFZX0fozRkuGDM/jH+1GdaDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K11GKxei9vzwK8e/OLmT2OJIZAA5mtuBQx7qL4+pBVaausOTxfJ4SXSod+fi3gnX0
	 QwTKGacSOy2I6D4Mvneq32RMA5wHQBBNEnVvXEevnE0VG9fUQmoys7P6FmzSnmzYjg
	 mOVH/pXMQiHEukw9mZJcWmXaanPptev3DgjXnV48=
Received: from localhost.localdomain ([220.202.195.191])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id B5407A6E; Sun, 29 Nov 2026 22:45:20 +0800
X-QQ-mid: xmsmtpt1795963520tew3naczj
Message-ID: <tencent_1A58B9876E7CB92D87222EF73098C40AAF05@qq.com>
X-QQ-XMAILINFO: ONqno3yV0+zdbl/7azZObxt40BZXzvn64FwC3AOCrup5dOFcWTisTTVYxj03sp
	 QRVfhuJayup0zVYwS01S/zmVPHxIYOfJiVPsGUHGWGfbWSaO7T/NTegFIrbvwtLPsQtWOBvmwQqD
	 dMloLnGMlGvvITT53r17rUg0sUuT8o5UtE3yVwXprj2o8q+gV980xNuzI+F87RDaZ5V7PlikYRlb
	 dX0Z8q/fEFAzihtMc29TkZfK8PeZcldX9szYnLyI9jpJ6JOGAJglpKPLaBVFXAbufrbSNTq6sNSO
	 myDYoKerusfmPngrZzQfdmIsjE27GLKdTQ5P9ZVx8O+wSdLVHCjJaic9dl166TnzGhpU1nysiAyc
	 qp0Zo9egaptNAcP0a1DZU5KVseuqIgaC245hRrWoLoo0415jJqtVntCgGsF8r1MNWc4rzNR6u6Cx
	 xTkygNbgyctXC7E18lQqDxDRa9g9To+zdqMbLl+t68VVFliWbyAgB7C4cvQPF7y+7T1nTMvCA2i9
	 hJZXqg0AUUIOk23+3K9gT2lUIOfk4d5lruh4vh1szMCWs9+LB8jvgd2PnPu7TJKZh3JdOQ7D+aVc
	 AQduafFmxvpn/nZ3m0FFGadb+dMwiw1pQnidteCWYhAhuGHUo5Mzr2fbMLc8YIs9Tff0v6wJC6AH
	 5GZliFb/oKRPRHi0zOGZN0IzLGsDh6JnlXFFxdoYbB36kxw4Vy19h159qEivXqV8BAT+V4GN8ndG
	 wP6SfAjv59APz3Rz8a7NnwizQSZl5BlYiXFm4LyFCzua9jhjFHzXgetAvWHFtqPy5YBdEZv84fhc
	 ckOpq65rxx+VF9iEviD+p7rf0oI0Bz5NMxr1ZmskKaBgnaY6iAdy3Q2LrhCdFKG5749HCLEzikv/
	 uk8D0ZfKaRZg/+LEdP3oW9YXkn/KTqEwy6rm1llz5YcIR63Hu3Tg4ZdUQlcNQuDhlWGzGeEG0vg5
	 yMSiF6yws4mAhdq6hhfU6EpW2aekFJYjzFwFBkVFzL8YrKHBUrPKMsGu4eLPmXS0rW+bpErTj00Q
	 Lu6bizrZyjZrLaLu+sZGdIZ4jwBya3Ap6qp/bOtJ2Ui4ZOjUnkhjIfCT0OcPRtucsAmWpJx9Yk+N
	 fM7FQulZj1jWP0xag72ThIQ75Bag==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Chao Huang <958028483@qq.com>
To: gregkh@linuxfoundation.org,
	cmllamas@google.com
Cc: aliceryhl@google.com,
	arve@android.com,
	tkjos@android.com,
	brauner@kernel.org,
	linux-kernel@vger.kernel.org,
	Chao Huang <huangchao@kylinos.cn>
Subject: [PATCH v5] rust_binder: free minor on binder-control creation failure
Date: Sun, 29 Nov 2026 22:45:19 +0800
X-OQ-MSGID: <20261129144519.37810-1-958028483@qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <2026112915-cyclic-cadet-1924@gregkh>
References: <2026112915-cyclic-cadet-1924@gregkh>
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

From: Chao Huang <huangchao@kylinos.cn>

The binderfs_binder_ctl_create() implementation in rust_binderfs.c
allocates a minor before creating the binder-control dentry. If
d_alloc_name() fails, the error path frees the device and drops the
inode, but leaves the minor allocated in binderfs_minors. Repeated
failures can therefore exhaust the global minor IDA.

Release the minor from a dedicated error path after a successful
allocation.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Chao Huang <huangchao@kylinos.cn>
---
v4 -> v5:
- Change the subject prefix to rust_binder and include the complete
  revision history.

v3 -> v4:
- Update only rust_binderfs.c because drivers/android/binderfs.c has been
  removed from the current tree.

v2 -> v3:
- Use a dedicated out_with_minor error path instead of an -ENOSPC sentinel.

v1 -> v2:
- Apply the same fix to drivers/android/binder/rust_binderfs.c.

 drivers/android/binder/rust_binderfs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..47c4ca9ea74d 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -427,7 +427,7 @@ static int binderfs_binder_ctl_create(struct super_block *sb)
 
 	dentry = d_alloc_name(root, "binder-control");
 	if (!dentry)
-		goto out;
+		goto out_with_minor;
 
 	inode->i_private = device;
 	info->control_dentry = dentry;
@@ -436,6 +436,11 @@ static int binderfs_binder_ctl_create(struct super_block *sb)
 
 	return 0;
 
+out_with_minor:
+	mutex_lock(&binderfs_minors_mutex);
+	ida_free(&binderfs_minors, minor);
+	mutex_unlock(&binderfs_minors_mutex);
+
 out:
 	kfree(device);
 	iput(inode);
-- 
2.54.0 (Apple Git-157)

