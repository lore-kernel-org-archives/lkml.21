Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836850;
	b=lAvGFgNWiFuQyzPjLknJib3yfO7dmc7o5g2ZUTUje5uJueNUISkNllGDZEfB9FkILSn6
	 buehgtj7U4XEpZXG5+ngz5z/o2NBYZI0UAIniWWwxvQi3BlLOnCqKg7T3z/RCroYuAu6d
	 VynTvgjXAzxTTRevc6BDCPKyhoQZzLwY4A99pfGnYLIoslObVlxeG88cSLWZxVTHT6Fj2
	 Uhx/QVXTOnJwX1HspVr2285RbgAmF5CW+knmEeOB5NrsnlSmuSPcK4XCBPATWum69TWRz
	 pqj1tnCBOBxHf1geGiQj14vD0+f3qOtdZWq9zakAp7e8ITs5DsLGgYHnDMMC+xB2oqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836850;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eD0xj83XND3QKtDk0qrSO6wflmfDdiuNjxS3bA9jdrA=;
	b=upbEK2LM3b9qTb+vcgCwo+jrLyvT80MNIWevI0r9+uKhusN6lbKD8o4tXXuYlCLE524G
	 3qow1eIXny0Bf3M/fowEhWl79m+vpLJ4GtKSubBbgDGzWp5nTYmsaEbMCjO636nZkCLwx
	 rJbDYIEfOcTW64rw0etGYY5iHxItf5DgaDZLsVmCHLAFZn3GIJEPX18I59ifN/NtbLS2q
	 3SlOT8psBzih0zohlakzUSEAt2rvjrdLIl1tSa3irCI9544Hy820dA5cg7xmGvqCZbU/0
	 wQa0nsZQxwEkFsaqP61OR9kzgbihshOIn00Qw9yxULrM0DHEEpm+mB5v4XSqZapbEvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iidQdrpo;
	arc=none smtp.remote-ip=203.205.221.252
Received: from out203-205-221-252.mail.qq.com (out203-205-221-252.mail.qq.com [203.205.221.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE0D606A31A;
	Mon, 21 Dec 2026 07:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iidQdrpo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797836839; bh=eD0xj83XND3QKtDk0qrSO6wflmfDdiuNjxS3bA9jdrA=;
	h=From:To:Cc:Subject:Date;
	b=iidQdrpo6fKAmRFW4CKKkU9s9ssoVb0TarBk6w1jGil3zKJUvHPU+eoWXeq008l3x
	 rGW3HKxMW5j5UBcYVOnNus52/0SHd9G6WUJGS1JaoJV1sXfxX5vZSPZi4649tA5phV
	 sfng3SyFTFLaD5s8dKmyhNcrmdbwv+CsAiUjMQ44=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 1C712CA0; Mon, 21 Dec 2026 15:07:07 +0800
X-QQ-mid: xmsmtpt1797836827t5hwi0de1
Message-ID: <tencent_152B6AD0BA874997C201B85F61F6E1C4350A@qq.com>
X-QQ-XMAILINFO: NC4p7XQIBeahP2SlqTu8KP56laAkadObpLpeXtaVtJlm7ufDzhY2bCu2UvHhOs
	 E3I8/wCNZfw8VYibua3RSqSl7GHvIt7vmP2XJhdBtvwwYOi3E20eQ/FPxpJvXUHIRS2RInYrYU5k
	 8KgfPLSaNp3xJddnoREKfueKaTujKlxKu1FtCr0hwCsNeFp9Jy6EbqMuwCHPRkOI4VCKS9qrXMDI
	 w3+m8nUNU4RN9uM7wmNF4lJxembg9BkcNbUauwiJh1kmnEsOAquGeuzFPuvJQa1HnKeli1v5bVE4
	 Wo5unmRIkPuOz232Ks3R2Q3/VfcccU5Dn6/4KJ7Y6xw1qgN0xEnqaapSVxlLogTjHK4v0KsRG8aw
	 7N695xlxu73P804YdDkJeLK57IMv55jlwD3LsdM7vDkn9psh/0mSRxOGJuv45GYoh8g13KPbyhel
	 r+T3/EMm1QPv5eM5bklJDF33qJCVrpxPYay99FpotxocO7xcANwNmexMEAIIbm/H0WqJawuwlQtb
	 CPYlKjgzK1TZfwQHz+Wh/qVt0izg7k9xBUhQ3VVzLWxwmx4xlFbFBbedMfBq7oqeEQIDb5RjuAGd
	 K1FjSSBy1C9xJ+5VQ2M+m41OrcCHM7BsajfSM5QF04pUD3fzAQTCWUm6/0qyiOAuNhLPYNjJW4Yy
	 end/tsySzqG34ffmy+O5odmfN4bFO8AET6T9g3S78laO/ajHnO1FpA3A1KVxlkPhyNFhvhQ7t7Hr
	 ntPHeFc6AO2aJRqEfsQjmR/XNjE5Bgeb8qQeyezgGl+i+JUA4fzBOSRviXx0ydP7IwK2MPm8Gm8O
	 jeP5lROt87Xo1Myf9edOVLA2wDubsRlXzEJVNWN87pudSG+JRipil71HTjypx7HPoSFTAqehoGX1
	 NkRSPhLYF9hJec4yTF30MIyupcwkN6D+9oTP4jxOd02Yh6deWyxYia4VaTH4QTEa5pvKaVJ9tKl2
	 Ho4+ZY+uhkK71uYttW1dQEA/cKAtN4oFVkdzhj/i9q/xuDXc/Y5XSzu61QUe55shQtwHmtjIcV3s
	 6aLwU4qIXj6Sm7jGyArXFplQCqjTIEPG/iK/c/H6S7YCLWqydJpneTJRP1bznCFsSL4oza85C3d8
	 4K8y8dSakyWDm1dL5tc2+tyIMooQ==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yi Dongquan <1050663363@qq.com>
To: linux-doc@vger.kernel.org
Cc: Yi Dongquan <2206114165@stu.xjtu.edu.cn>,
	Chao Liu <chao.liu@processmission.com>,
	Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
Date: Mon, 21 Dec 2026 15:05:19 +0800
X-OQ-MSGID: <20261221070619.198650-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Yi Dongquan <2206114165@stu.xjtu.edu.cn>

Translate Documentation/security/keys/ecryptfs.rst into Chinese.
Add it to the security keys index.

Update the translation through commit ff348763775e
("doc: Fix acronym "FEKEK" in ecryptfs").

OpenAI Codex was used to prepare an initial translation draft.
The submitter reviewed and revised it and verified the HTML build.

Co-developed-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
---
 .../zh_CN/security/keys/ecryptfs.rst          | 76 +++++++++++++++++++
 .../zh_CN/security/keys/index.rst             |  2 +-
 2 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/security/keys/ecryptfs.rst

diff --git a/Documentation/translations/zh_CN/security/keys/ecryptfs.rst b/Documentation/translations/zh_CN/security/keys/ecryptfs.rst
new file mode 100644
index 000000000000..e3caae7a2822
--- /dev/null
+++ b/Documentation/translations/zh_CN/security/keys/ecryptfs.rst
@@ -0,0 +1,76 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/security/keys/ecryptfs.rst
+
+===========================
+eCryptfs 文件系统的加密密钥
+===========================
+
+eCryptfs 是一种堆栈式（stacked）文件系统，它使用随机生成的文件
+加密密钥（File Encryption Key，FEK）透明地加密和解密每个文件。
+
+每个 FEK 随后还会由另一个密钥加密。这个用于加密 FEK 的密钥称为
+FEKEK（File Encryption Key Encryption Key，即用于加密文件加密
+密钥的密钥）。该操作既可以在内核空间中完成，也可以在用户空间中
+由名为 ``ecryptfsd`` 的守护进程完成。在前一种情况下，内核
+CryptoAPI 直接使用 FEKEK 加密 FEK；该 FEKEK 根据用户按提示输入的
+口令派生得到。在后一种情况下，``ecryptfsd`` 借助外部库加密 FEK，
+以支持公钥密码学、PKCS#11 和基于 TPM 的操作等其他机制。
+
+eCryptfs 定义了一种名为认证令牌（authentication token）的数据
+结构，用于保存解密 FEK 所需的信息。目前，认证令牌可以存储在
+``user`` 类型的内核密钥中。``ecryptfs-utils`` 软件包提供的用户
+空间工具 ``mount.ecryptfs`` 会将该密钥添加到用户的会话密钥环中。
+
+随着新格式 ``ecryptfs`` 的引入，``encrypted`` 密钥类型得到了扩展，
+以便与 eCryptfs 文件系统配合使用。采用这种新格式时，加密密钥中会
+保存一个认证令牌。该令牌包含一个由内核随机生成、并受上级主密钥
+保护的 FEKEK。
+
+为防范已知明文攻击，通过 ``keyctl print`` 或 ``keyctl pipe`` 命令
+获取的数据块不会包含完整的认证令牌。由于认证令牌的内容是已知的，
+该数据块只包含加密后的 FEKEK。
+
+使用加密密钥能为 eCryptfs 文件系统带来以下好处：管理员可以安全地
+生成挂载所需的密钥；在系统启动时，待 ``trusted`` 密钥解封后，再向
+eCryptfs 提供该挂载密钥，从而确保挂载操作在受控环境中进行。另一个
+优点是，密钥只在内核层以明文形式存在，因此不会暴露于恶意软件的
+威胁之下。
+
+用法::
+
+   keyctl add encrypted name "new ecryptfs key-type:master-key-name keylen" ring
+   keyctl add encrypted name "load hex_blob" ring
+   keyctl update keyid "update key-type:master-key-name"
+
+其中::
+
+	name:= '<16 hexadecimal characters>'
+	key-type:= 'trusted' | 'user'
+	keylen:= 64
+
+``name`` 由 16 个十六进制字符组成；``key-type`` 可以是 ``trusted``
+或 ``user``；``keylen`` 固定为 64。
+
+在 eCryptfs 文件系统中使用加密密钥的示例：
+
+创建一个名为 ``1000100010001000``、长度为 64 字节、格式为
+``ecryptfs`` 的加密密钥，并使用先前加载的用户密钥 ``test`` 保存它::
+
+    $ keyctl add encrypted 1000100010001000 "new ecryptfs user:test 64" @u
+    19184530
+
+    $ keyctl print 19184530
+    ecryptfs user:test 64 490045d4bfe48c99f0d465fbbbb79e7500da954178e2de0697
+    dd85091f5450a0511219e9f7cd70dcd498038181466f78ac8d4c19504fcc72402bfc41c2
+    f253a41b7507ccaa4b2b03fff19a69d1cc0b16e71746473f023a95488b6edfd86f7fdd40
+    9d292e4bacded1258880122dd553a661
+
+    $ keyctl pipe 19184530 > ecryptfs.blob
+
+使用已创建的加密密钥 ``1000100010001000``，将一个 eCryptfs 文件系统
+挂载到 ``/secret`` 目录::
+
+    $ mount -i -t ecryptfs -oecryptfs_sig=1000100010001000,\
+      ecryptfs_cipher=aes,ecryptfs_key_bytes=32 /secret /secret
diff --git a/Documentation/translations/zh_CN/security/keys/index.rst b/Documentation/translations/zh_CN/security/keys/index.rst
index 7c28d003fb0a..6c6bd3517b34 100644
--- a/Documentation/translations/zh_CN/security/keys/index.rst
+++ b/Documentation/translations/zh_CN/security/keys/index.rst
@@ -14,9 +14,9 @@
 .. toctree::
    :maxdepth: 1
 
+   ecryptfs
 
 TODOLIST:
 * core
-* ecryptfs
 * request-key
 * trusted-encrypted
-- 
2.54.0.windows.1

