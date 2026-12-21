Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836984;
	b=EV2NpFNOvcmbeAxipf2Yd48VLkp7SZCwb3kzZqeUT8NRxauuFLyfmLj4oD1ftXU+ZV3w
	 dNM9dTi0e6wLinEIXYzrZOpZc1e9zV7M3J0m6nNnQNycZ2vPoZfk269IF99jfF832A8zk
	 d9mohtiAv4vGln2LYbAp8Xx50vVKvqM2WjVREUvTLNlfeavnqIgM3s0c9cRana97QcYi9
	 Z4L4vbZdtxRFKkg4cQFqr5V4psG3EqrTGTB+QyEEhO9MvcRBC0EmIzpSK5DSHKdP9egGY
	 lIjfNZzHJbaFnM8FoE5gEP/WsSdkgc5DFJT9eSiGASNzMBKGBwpPlukRb//kYGZwlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836984;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VCAnw6WtIbzHPUh3rqyRmlvGvtoFamp2Sec5aacv0Wg=;
	b=0f1SP1BNYDzAicQ5JllFns3rAAwAdviE1DXq+MjJMhTA8Dn6GCi21/m0ikwvuz1X1oqp
	 +DabpTQ4x7jFSw3ciAUMN9ivhe4PTeomjItnvU5uTNkbYFQD2zfaleOwzD3BCBOCEdIdJ
	 YVfGrFcbTdUjbZwfdSUgJqZQC6SblR5sLAwcsd6eyuaHZ6KdlShn4P2D9CD58k2R2dY0E
	 d6pChzshb1/CQwl+bV1L8ZQNuXSmejFeEkDDG3qeBI7UDDj4xNbjD1AnUwSrVaQ2TOtdf
	 6KrEVKTJ7Ap50CUrc6qo4/Y+mAtncKSp7JhkHBz40byTok1Q3uEa5B8LGYGJ6Wwe+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oLv9f4oP;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327F3606A31A;
	Mon, 21 Dec 2026 07:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oLv9f4oP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797836974; bh=VCAnw6WtIbzHPUh3rqyRmlvGvtoFamp2Sec5aacv0Wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oLv9f4oPWC1dAt0VYm7SrG+WvCQo5LiCABiN8uhEwF5o7N5cFI9gXr4gcpHz+bQZF
	 TGWLGj4ZJ+/InjEKHcT/INpvZW6GeTvPrH582CUUTfzwnr+A24PKrJqn1VnxPrMO2x
	 rqKL44DINmteUDf+jvv3OwfHGoRdFp9D+zjyo7T4=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 1C712CA0; Mon, 21 Dec 2026 15:07:07 +0800
X-QQ-mid: xmsmtpt1797836882tgslzgl0l
Message-ID: <tencent_53B6D945A3DEDD4CBA136ECE7D0C73130705@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XUSqhS2PB+hUO2DmJ5SPXcEIsA01QViX6hw4PF4Ops3wrHznYj0
	 NoGHzG5WtGi0JgB1b67f4lf9fCIgR+IfCF+96p00QpY9XMje+Si8BZjMsNqIjG6szW0dpSatpVsh
	 RpCtuOFe7wVANFOvJzWKK/Z97fSf4GnDuCciuHfb9u5S38f9oHNLp2ANgf6FeEOIAqO2VSr7vdDf
	 8hiXn6Pf46PcqxuE5+ySrPkHndAtHsp+ICsHUSALr6KlIVvyWv+ZSrHj+5zn5aPRweByLJ4da+w/
	 i061KfBWWXb3zucI8/K1+Y0zSWs2r3Um8wpzhb6ZniwU4sXKnz57yUUrk8fU49XZAQNs0yrQXrat
	 3smrmWzvhnGX8ir1MFNhTpR0V82rIkaM7d5oDppmBFIJMrptE/BZDFCrEIszH/ROv3aySWlDk2BD
	 nWPfdRopZO7oPeqhPALKlKBzIMrAYrBgCHZtvgtIOR9nd5HFqUIkqkRpQS+UpnRlP4jFVyLqA0wV
	 +23jjZVZORDY0wqMMJXFMTB8+sB63JXsZz1GyM0KvpgilCz54Kf2nUDJkK4lUlHnpPBKR6uMjCZs
	 15BYUJ88GF1qdvXkAsrdei1q8dX+MAMJKeCoOpXYYRHcTqkpyZ72HDdBhbEaQx/07pL0q5fPw0AE
	 OufCsPCU3pC8xQvxQIP9z5ZGuAY408jekgm2KW19jzJY6zf7Np1YnvfGwOBuYu45unhNjZNhH6Mj
	 iEbasWjtB7aLUgwV5jnzqCTAby1+bezya/rdPpyv3MQCmEdhqfUVVIwL6n4WxUnMDoadoAJbQxYD
	 83uqGMbGgSs3/i/b65eYgYMXeTipt4JIV6f1HkKgaSRJ8yS2aTMhwTwhiidCvAMZucCaFo0Z9g+B
	 sMfitBVbv1o/lcUWA0ynnnykrpeDiUdJwNIlmuk9doXQMTJLliJgySpEBBvWKB/ynBsIv+CXCy0R
	 UTMloRJBgs61vWDcXxA8MXNL2fGzlX/hIxG7gCZ5YxdCMnOnQDGBcphGc9WfR6SU8VKfmWhVevkM
	 +Za139r3Y6xjfxN+rINcYHCqh+b6xBhlN+vJ++T0I9VClxY/1C0tBUgyaDy7H3M1x8S0PFRvcxG8
	 r5I9m6
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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
Subject: [PATCH 3/4] docs/zh_CN: translate key request documentation
Date: Mon, 21 Dec 2026 15:05:21 +0800
X-OQ-MSGID: <20261221070619.198650-3-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221070619.198650-1-1050663363@qq.com>
References: <20261221070619.198650-1-1050663363@qq.com>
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

Translate Documentation/security/keys/request-key.rst into Chinese.

Co-developed-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>

diff --git a/Documentation/translations/zh_CN/security/keys/request-key.rst b/Documentation/translations/zh_CN/security/keys/request-key.rst
new file mode 100644
index 0000000..3578cac
--- /dev/null
+++ b/Documentation/translations/zh_CN/security/keys/request-key.rst
@@ -0,0 +1,184 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/security/keys/request-key.rst
+
+============
+密钥请求服务
+============
+
+密钥请求服务是密钥保留服务的一部分（参见
+Documentation/security/keys/core.rst）。本文更详细地说明请求算法的工作
+方式。
+
+密钥请求可以由内核调用 ``request_key*()`` 发起::
+
+	struct key *request_key(const struct key_type *type,
+				const char *description,
+				const char *callout_info);
+
+或::
+
+	struct key *request_key_tag(const struct key_type *type,
+				    const char *description,
+				    const struct key_tag *domain_tag,
+				    const char *callout_info);
+
+或::
+
+	struct key *request_key_with_auxdata(const struct key_type *type,
+					     const char *description,
+					     const struct key_tag *domain_tag,
+					     const char *callout_info,
+					     size_t callout_len,
+					     void *aux);
+
+或::
+
+	struct key *request_key_rcu(const struct key_type *type,
+				    const char *description,
+				    const struct key_tag *domain_tag);
+
+也可以由用户空间调用 ``request_key`` 系统调用发起::
+
+	key_serial_t request_key(const char *type,
+				 const char *description,
+				 const char *callout_info,
+				 key_serial_t dest_keyring);
+
+这些入口的主要区别在于：内核接口直接返回密钥指针，调用者持有密钥引用，
+因此无须将密钥链接到密钥环来防止其立即被销毁。调用者用完后须释放该引用。
+
+``request_key_tag()`` 调用与内核中的 ``request_key()`` 类似，但前者还
+接收一个域标签，用于按命名空间隔离密钥，并将一组密钥一起撤销。
+
+``request_key_with_auxdata()`` 与 ``request_key_tag()`` 类似，但还可向
+回调的接收方传递辅助数据，默认值为 NULL。此功能仅对自行实现回调机制、
+而不使用 ``/sbin/request-key`` 的密钥类型有用。
+
+``request_key_rcu()`` 调用与 ``request_key_tag()`` 类似，但它不检查正在
+构造的密钥，也不会尝试构造缺失的密钥。
+
+用户空间接口将密钥链接到与进程关联的密钥环，以防密钥消失，并将密钥序列号
+返回给调用者。
+
+
+以下过程假定所涉及的密钥类型没有实现自己的回调机制。若已实现，则由该机制
+代替派生进程并执行 ``/sbin/request-key``。
+
+
+请求过程
+========
+
+请求按以下方式进行：
+
+  1) 进程 A 调用 ``request_key()``（用户空间系统调用会调用内核接口）。
+
+  2) ``request_key()`` 搜索该进程订阅的密钥环，查看其中是否有合适的密钥。
+     如果有，就返回该密钥。如果没有，并且未设置 ``callout_info``，则返回
+     错误；否则继续执行下一步。
+
+  3) ``request_key()`` 发现 A 尚无所需密钥，因此创建两个对象：
+
+      a) 一个具有所请求类型和描述、尚未实例化的密钥 U。
+
+      b) 一个引用密钥 U 的授权密钥 V。它记录进程 A 的上下文；密钥 U 应
+         在该上下文中完成实例化和安全处理，相关密钥请求也可由此得到满足。
+
+  4) ``request_key()`` 随后派生子进程，为其设置一个链接了授权密钥 V 的
+     新会话密钥环，并执行 ``/sbin/request-key``。
+
+  5) ``/sbin/request-key`` 取得与密钥 U 关联的授权。
+
+  6) ``/sbin/request-key`` 通过 ``exec`` 执行适当的程序，完成实际的实例化。
+
+  7) 该程序可能需要访问进程 A 上下文中的另一个密钥（例如 Kerberos TGT
+     密钥）。它只需请求相应的密钥；密钥环搜索会发现会话密钥环的最底层包含
+     授权密钥 V。
+
+     因此，该程序可以使用进程 A 的 UID、GID、所属组和安全信息搜索其
+     密钥环，就像搜索由进程 A 自己发起一样，最终找到密钥 W。
+
+  8) 随后，该程序借助密钥 W 获取实例化密钥 U 所需的数据（例如用 TGT
+     联系 Kerberos 服务器），再实例化密钥 U。
+
+  9) 密钥 U 实例化后，授权密钥 V 会被自动撤销，因而无法再次使用。
+
+  10) 随后程序以状态 0 退出，``request_key()`` 删除密钥 V，并将密钥 U
+      返回给调用者。
+
+这一过程还可以进一步延伸。如果密钥 W（上述第 7 步）不存在，就会创建尚未
+实例化的密钥 W，再创建另一个授权密钥 X（同第 3 步），并启动另一个
+``/sbin/request-key`` 实例（同第 4 步）；不过，授权密钥 X 指定的上下文仍是
+进程 A，与授权密钥 V 中的一样。
+
+这是因为不能简单地把进程 A 的密钥环挂接到 ``/sbin/request-key`` 的适当
+位置：(a) ``execve`` 会丢弃其中两个密钥环；(b) 整个过程必须始终使用相同的
+UID、GID 和组。
+
+
+负实例化和拒绝
+==============
+
+授权密钥的持有者可以对正在构造的密钥进行负实例化，而不提供密钥数据。这样
+会留下一个短期占位项；在它存在期间，再次请求该密钥会失败：负实例化返回
+ENOKEY，显式拒绝则返回指定的错误码。
+
+此机制用于防止为了一个永远无法获取的密钥而反复大量启动
+``/sbin/request-key`` 进程。
+
+如果 ``/sbin/request-key`` 进程以非 0 状态退出，或因信号而终止，正在构造
+的密钥会被自动负实例化一小段时间。
+
+
+搜索算法
+========
+
+对任一特定密钥环的搜索按以下方式进行：
+
+  1) 密钥管理代码搜索密钥时（``keyring_search_rcu``），首先对起始密钥环
+     调用 ``key_permission(SEARCH)``；如果权限被拒绝，就不再继续搜索。
+
+  2) 接着检查该密钥环中所有非密钥环类型的密钥。若某个密钥满足匹配条件，
+     则对其调用 ``key_permission(SEARCH)``，检查是否允许搜索到它。获准
+     时返回该密钥；否则继续搜索，并在错误码优先级高于当前记录时更新错误码。
+
+  3) 接着考虑当前所搜索密钥环内所有密钥环类型的密钥。对每个密钥环调用
+     ``key_permission(SEARCH)``；若获准，就递归进入该密钥环，执行步骤 (2)
+     和 (3)。
+
+一旦找到有效且获准使用的密钥，搜索过程会立即停止。此前匹配尝试产生的所有
+错误都会被丢弃，并返回该密钥。
+
+调用 ``request_key()`` 时，如果 ``CONFIG_KEYS_REQUEST_CACHE=y``，系统会先
+检查每任务单密钥缓存中是否有匹配项。
+
+调用 ``search_process_keyrings()`` 时，会按以下顺序搜索，直至一次成功：
+
+  1) 如果存在，搜索进程的线程密钥环。
+
+  2) 如果存在，搜索进程的进程密钥环。
+
+  3) 搜索进程的会话密钥环。
+
+  4) 如果进程已取得某个 ``request_key()`` 授权密钥所授予的权限，则：
+
+      a) 如果存在，搜索调用进程的线程密钥环。
+
+      b) 如果存在，搜索调用进程的进程密钥环。
+
+      c) 搜索调用进程的会话密钥环。
+
+一旦某次搜索成功，所有待处理错误都会被丢弃，并返回找到的密钥。如果
+``CONFIG_KEYS_REQUEST_CACHE=y``，该密钥会被放入每任务缓存，替换先前的密钥。
+该缓存会在进程退出时或即将恢复执行用户空间代码之前清空。
+
+只有上述搜索全部失败，整个操作才会以最高优先级的错误失败。请注意，其中若干
+错误可能来自 LSM。
+
+错误优先级为::
+
+	EKEYREVOKED > EKEYEXPIRED > ENOKEY
+
+只有直接搜索某个特定密钥环，并且基础密钥环未授予搜索权限时，才会返回
+EACCES/EPERM。

