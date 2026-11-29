Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958869;
	b=cErCmZNpZhB3kQrsxehfH1ChM8UBX96qWPMa+gpXT/b/p34K1n7A4rZhoZTnhSuxnt2s
	 Jxz+QhbGZJkZ+40T6rYtVY7BoMVszK24FiBa4w/Cq92Ims1qSeowYHu1Gz39J1U8KuXOn
	 MvjpdaRTReZz17KUUc9Hru2W10M9b5kQrlkT1kwfxDi0/T2iNf497ybzEct6FgFUQ4P15
	 C/CVJvLc8+c/z6X9ou/adKz+OEpUk5D4Wbqt5aYnUNsPdg/zdpefmDcWiR81+PbJsKGF7
	 9y2uAwveVqmDjuYmelU9JepBkPtToxC8nbi8NNihkROO83ljpwnP93WFBl+OPuTI4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958869;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c1huHjW5opEfthcb7vf0g5ZMoMkoYwNmrjEVG7EiTeU=;
	b=F+La1gbPrLZYsx+tD9uTkhI+g02BoL89rmWEvGQKVXMBJ/LO6efsfPrBpvg6C1H7qv05
	 LjA+IWjojUQLUQefXL9SmrPKH1hLeGBw/wtpnjjrXldc7QJIQnKumGNqT+JB/0QXmj2Z8
	 esryMwkS+g7jb7lqrOLQ/aTqNu2swSKY6NbcBHh4T7Pw3NkkAfX9N6bB0FKC+K77J3Nnw
	 9WTDQZS9Q9IsEiMXzFq8Y1vFCkDus+CNdBRMCv4rj4xXTR6dR1MgZALKDp0Wc6Q5LQgMz
	 bPZcqMzbgta5UwHhrHr7q2mR7A2n2FRPLO5FZWKUIjpzJdAH0+ZPXet0m7QLQDGFy0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TtoAwGmY;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4773B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4773B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TtoAwGmY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795958862; bh=c1huHjW5opEfthcb7vf0g5ZMoMkoYwNmrjEVG7EiTeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TtoAwGmY+nNrKjGOJqUFnRsB1GeAFwvCM1cA9whLmby82/JZSLCMdDto6lcrvnR32
	 NYLSSKAwmD5gBBrbQ81G8tLp8W8qX/31D7cxjPFNRdJEXy6X8Eh0UfPrR6Gx3AmEkS
	 ctrxqbRXeGGF3zfYT6/3FQAuDefjFeB5+SX2MqOM=
Received: from localhost.localdomain ([220.202.195.191])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 6E7B263A; Sun, 29 Nov 2026 21:27:39 +0800
X-QQ-mid: xmsmtpt1795958859tphlmsnv1
Message-ID: <tencent_A68EE0252BB862851ECA718E362D0ADBDC07@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5KC2MWy03DmYvRyrusytrAah08AjCozqzGOFHDU3I/b7OqcOj1a
	 jVI9T0BSEyrQJXtjzouD/26IGut5P/aG7p/bqsbDDi8VGaHJar61T/mpMtykqyEf6POC3bc5p8xP
	 PhRKhdznQKU5LUkhPbSUwvE4jmqbxq8FBFXU1Rt+T5C033orV0gEUvGUM6s8tcDvnfDv8jn9c4wD
	 z/oZglOjNvf4uxEzaN2AcVJ1bKZQwNYt9bEbboODrKcl3Px0/6xfAu6pO3P/lUldCEYlVNeL5846
	 NYE4km64AsNA7+1RiM0HwdU5467cWdqCQthbJ9lxL4m6Wf/m0iexzDLUX7aIn/2Q4y9ePxP9rW7M
	 582M55oHXAIJHUXNIeTYv+/kadu7NhybpWT+bM7XEPezELdRizPPmmH3BFvxMJS2J+eXWyV1+Nta
	 dXkVjiuw6+n6R0KonmxQ7veR+NoNvffFuePahJw86hgVcsVO3ZA6vsLfIpR1VT0OVXTD//oWSGNJ
	 bP41UzzdZ0HnBKk0o3UBh7E2nZNq4OnpCT/E2HzWkogHzo8jLrjzhTqDFrpyxsafJbFSL21X99JC
	 Tt+8ktC0XtQbYUVGqyyCN9+esSsuuDKSFo9HVU/TIT5g5RtcHfHq3GNRWtCbwIj90dAymGL+n39r
	 TPH/LCP27p1+A8KRC1S0Ul/HOSjU2HPCI7V6rDI0xsKrR8eRKf1rm3Eq3v/TC4LRBnO8cvm7Rj+/
	 sXWhmm6M8Ip4jhh++Ln/z2PR6PSHLq5t4HOJKGG+9r/RfwHvWCLdMIvBnrkUAn9DiwWEZR7Eax8u
	 qXNEVw6iJF0CshHWxdTOKWPpmJZTT6hvuBqeF+/9iKHTJLPinsKjM2xLQIRh2ntqEjG1+qVMC38l
	 VDAFEHP/AUOpP6Ycgpditl+QxX/z/WwuotfPjjaBqvwH3K2OP2ur7iVcK3YkakXy+zCQVTqiweD8
	 4ARcqpznSUJUsRGa1wZ2RwxFpwER0wbfz52Iefzb7aEaJC6fazqFRw5W1ymqGmkzlJeEi7o/Rq+V
	 FZxyS/N/474ZVAz5HrHDRyHk0JJrbriGnNqDb8xg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Chao Huang <958028483@qq.com>
To: cmllamas@google.com
Cc: gregkh@linuxfoundation.org,
	aliceryhl@google.com,
	arve@android.com,
	tkjos@android.com,
	brauner@kernel.org,
	linux-kernel@vger.kernel.org,
	Chao Huang <huangchao@kylinos.cn>
Subject: [PATCH v4] binderfs: free minor on binder-control creation failure
Date: Sun, 29 Nov 2026 21:27:06 +0800
X-OQ-MSGID: <20261129132706.26383-1-958028483@qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <tencent_8D7B76C623DA3A29EE73D38217ACB08AFB09@qq.com>
References: <tencent_8D7B76C623DA3A29EE73D38217ACB08AFB09@qq.com>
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
---
Changes in v4:
- Update only rust_binderfs.c because drivers/android/binderfs.c has been
  removed from the current tree.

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

