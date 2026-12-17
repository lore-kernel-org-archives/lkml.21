Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522595;
	b=zJVMA0oznunzm83eNTila7JFA6050inadMGQkGZxcEhNEYGI3F6f8Tpy6PrKqPHb8hKn
	 Oqp4iMDOpMLVqAKSRqdmQglSKy0fOOMeNEOEse/BzBLUwftyqrYsSoT/bY1pMyhq95sz2
	 +Br5MYnyDqKl7K+qQYDHdjvyaU+HYbZYLxsvuxbTjTNVR7kJ1Dw7x0tT3VBz+zCOy4Isl
	 eFA2kcWObF6Vr0NgaOU5Jnbj0gU2Mm+3vDXDVHD2ibDISBf3DLWfJCWY96UfvDQcAyhfO
	 v6Rj08f6Ksqzsj/kQEs4A5yq4Zw9/v7bGC6jDn9CffjLX1Jrn7JZPwWDTbc3kyAFy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522595;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YuzFLkWBKrJu9QD1ISEraGqT0WCLBfC/9ehrnilwh6s=;
	b=R3+TdRsYeI14ebUg0bRxevTyYNbv4gitwluEJwgnDJNnYp8kX5ha3vonpDNyZKKgOaOK
	 IxI0AI0U7ArfQQE/MuDBl3BUtlyf89GU4cmOmXl8q/hJr4xGXwQs/kgGYuZtXXN1maWih
	 pPQMZoAxzZU/Lu8Bd4agfvroRx9Ej4mwJ1NSwU5pbE1tqcW8eflXizUGHSlFvlwQERi2a
	 oHeBmbjzxJvcEpJuaAgjJWTbo6bv9um9uVez7Yj3IUfPfCvqI8X0gBC7Lxd9Ro1XMpo+V
	 NEN9rzrIs+S7GiXg1LjcjRqS8fdJJusca++eDoylQFjLJaNRe7GLvNBB5ZFATkxVqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=t92WS8wH;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA98606A32D;
	Thu, 17 Dec 2026 15:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=t92WS8wH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797522587;
	bh=YuzFLkWBKrJu9QD1ISEraGqT0WCLBfC/9ehrnilwh6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t92WS8wHM+qjBghfJa0OpjLlqXpkvQhTqSY8NHPWFks+RHvtAKZ/j2A9LAWitLVYq
	 FmBUWCyVeOvwRcbHEiUxy2W5YTn1FSvriItubZ94EekC8hxDzeItzpUeZLhOVk7fdC
	 zkXlsNSk4sCmrtd8/tMib6J+p6hXaa2v6LTxsUNs=
Received: from dDostalker ([122.224.70.37])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C6538EFE; Thu, 17 Dec 2026 23:49:37 +0800
X-QQ-mid: xmsmtpt1797522583tb7z5mdgi
Message-ID: <tencent_880E665063B7806BEEAFEA102D3671804C09@qq.com>
X-QQ-XMAILINFO: MOkRGECxX0DNWhuBqlENxS+wL+jMrinu5j4YjC1vLXioL3iyAjaUSDaJP/ws6f
	 9t/IkXJo8mz63htIWyz8526bVJJcmTkElkJQDRdIEsiyAV/CJJg3S0mUXEYoxM8dg4fF6uTgWvnD
	 UuP8S4rCy1vefTw9TLSiBgcNQpR72WfrqfZ5N8HNyYGbQU9Cq4uSifGxLgN0cjBG+rVCXA1vJ3sO
	 RZ/SyQIGiUn/FqaIJOYC+JFfluq9Xjc47X0Rb3YD7aXIFw8iP1JeM9C+lfMBxBkQexBgZdpUHDXS
	 OLxNYG+lVKooItwGV2QoLLybzwAyL5rTZkI9H43lr3Ng++8JJF2N7MLsWeh3Qw3t8cln3DF0VoRG
	 iS5KKk95ekCZJfNmvBaBcWGSKmVyN+DlS3rR+7WX6K5is5UZMcbug8MCEPOeLxCWVkZnYjSubMDs
	 JOjVA2PxDdKDSeihDz702XrTlKhGrEIElzQccN6RE4d/3m6QjfswoHDprGnkFg0eNhexTiBJg7BE
	 dDMewgwL4eDez+pFbL5HMkIEaT7m/+U/3s9B0bdcL3/4+y84czbSpbImuKKqHcsMHp2ljKbNzrvN
	 XLDUYy+IWwXYKxkt2tiXomN8Qm5QtoyI+EypE20bpyRQfAXBTviXwJJo24C68VnzqcO6Le/O2OV8
	 cOfbAk9MNn9X5vj3m4pVH+myeqB6spvrUdjbITS4midg/a65Ni/x4mj/Jde+12GGgLgQs3z6wCW7
	 vpYLV5L7sSx2xPZeALV2jLTnQX6/j6aSFLjrO59gh83gmf7aPlPB9mSLiTcPtOykyk4j0WX4EnYo
	 wiYyUPidpf8paUJwPaJMW6qKZXieqgbM8Wlxto2izR1hwpPa+SMuiXFA58BnbgC/OXvjPHZiHOSC
	 8HIbgNoTrrLvRdyxSGPHWW9xWy11hzNXUvxxS2R8Pxl6apPYElJ9NA0Miml36VQqEzoAZAdoTI2l
	 MVOn91pqnmkK9wNiznkuQZgCrsOzm5JB40mZNSYGMnqJGy7JrGs/kQKkO+Q3dVQRZ6evKDkTj3xi
	 MswSvuk+F1OUc6+lAzslG6f7IYg19onX5xOizXdG/viKsiwNLcivMIfP/E0fQP9Oby5PhFLZXPlI
	 WHxu3oIAM25oeVGz4CZqG2Bd55t/vr1ooNDTcsUl8kNTQyhlEKqFd/sHZ0xZQAEyejzLnJk/JYdJ
	 TVeyY=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
Sender: ddostalker@foxmail.com
From: Ronghan Yu <dDostalker@foxmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: chao.liu@processmission.com,
	wy@wyuan.org,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ronghan Yu <dDostalker@foxmail.com>
Subject: [PATCH v2 2/2] docs/zh_CN: translate bpf/prog_lsm.rst
Date: Thu, 17 Dec 2026 23:49:35 +0800
X-OQ-MSGID: <20261217154935.111292-3-dDostalker@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154935.111292-1-dDostalker@foxmail.com>
References: <20261215172340.944876-1-dDostalker@foxmail.com>
 <20261217154935.111292-1-dDostalker@foxmail.com>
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

Translate Documentation/bpf/prog_lsm.rst into Simplified Chinese.
Add the BPF and program type indexes so readers can reach the new
page from the subsystem API documentation.

Translate through commit 6d2ed653185b
("lsm: move hook comments docs to security/security.c").

The author reviewed the draft. Codex helped format the documentation
and check technical details. Verified with a full "make cleandocs &&
make htmldocs" build without new warnings or errors.

Signed-off-by: Ronghan Yu <dDostalker@foxmail.com>
---
Changes in v2:
- Add TODOList for untranslated entries in zh_CN/bpf/index.rst.
- Run a full "make cleandocs && make htmldocs" build to verify.
---
 .../translations/zh_CN/bpf/index.rst          |  46 ++++++
 .../translations/zh_CN/bpf/prog_lsm.rst       | 152 ++++++++++++++++++
 .../translations/zh_CN/bpf/programs.rst       |  18 +++
 .../translations/zh_CN/subsystem-apis.rst     |   2 +-
 4 files changed, 217 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/bpf/index.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/prog_lsm.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/programs.rst

diff --git a/Documentation/translations/zh_CN/bpf/index.rst b/Documentation/translations/zh_CN/bpf/index.rst
new file mode 100644
index 000000000000..751904f2c063
--- /dev/null
+++ b/Documentation/translations/zh_CN/bpf/index.rst
@@ -0,0 +1,46 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/bpf/index.rst
+
+========
+BPF 文档
+========
+
+本目录收录了 BPF（伯克利包过滤器）的相关文档，
+重点介绍扩展 BPF（eBPF）。
+
+内核侧的 BPF 文档仍在完善中。Cilium 项目也维护着一份
+`BPF 和 XDP 参考指南`_ ，其中深入介绍了 BPF 的架构。
+
+.. toctree::
+   :maxdepth: 1
+
+   programs
+
+TODOList:
+
+* verifier
+* libbpf/index
+* standardization/index
+* btf
+* faq
+* syscall_api
+* helpers
+* kfuncs
+* cpumasks
+* fs_kfuncs
+* maps
+* bpf_prog_run
+* classic_vs_extended.rst
+* bpf_iterators
+* bpf_licensing
+* signing
+* test_debug
+* clang-notes
+* linux-notes
+* other
+* redirect
+
+.. _BPF 和 XDP 参考指南:
+   https://docs.cilium.io/en/latest/bpf/
diff --git a/Documentation/translations/zh_CN/bpf/prog_lsm.rst b/Documentation/translations/zh_CN/bpf/prog_lsm.rst
new file mode 100644
index 000000000000..f58d0b1162f8
--- /dev/null
+++ b/Documentation/translations/zh_CN/bpf/prog_lsm.rst
@@ -0,0 +1,152 @@
+.. SPDX-License-Identifier: GPL-2.0+
+.. Copyright (C) 2020 Google LLC.
+
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/bpf/prog_lsm.rst
+
+============
+LSM BPF 程序
+============
+
+特权用户可以用这类 eBPF 程序在运行时对 Linux 安全模块
+（LSM）的钩子进行插桩，以实施系统级强制访问控制（MAC）
+和审计策略。
+
+结构
+----
+
+本例中的 eBPF 程序可以挂载到 LSM 钩子
+``file_mprotect`` 上。该钩子的原型如下：
+
+.. c:namespace-push:: zh_CN
+
+.. c:function:: int file_mprotect(struct vm_area_struct *vma, unsigned long reqprot, unsigned long prot);
+
+.. c:namespace-pop::
+
+其他可插桩的 LSM 钩子见 ``security/security.c`` 。
+
+借助 :doc:`BTF </bpf/btf>` ，挂载后的 eBPF 程序
+无需包含内核头文件即可访问自身的上下文信息。只需在程序中
+声明相应的结构体，并列出需要访问的字段。
+
+.. code-block:: c
+
+	struct mm_struct {
+		unsigned long start_brk, brk, start_stack;
+	} __attribute__((preserve_access_index));
+
+	struct vm_area_struct {
+		unsigned long start_brk, brk, start_stack;
+		unsigned long vm_start, vm_end;
+		struct mm_struct *vm_mm;
+	} __attribute__((preserve_access_index));
+
+.. note:: 字段的声明顺序无关紧要。
+
+如果在构建时能获取 BTF 信息，还可以用以下命令生成
+``vmlinux.h`` ，进一步简化上述步骤：
+
+.. code-block:: console
+
+	# bpftool btf dump file <path-to-btf-vmlinux> format c > vmlinux.h
+
+.. note:: 如果构建环境与 BPF 程序的部署环境相同，
+          可将 ``path-to-btf-vmlinux`` 替换为
+          ``/sys/kernel/btf/vmlinux`` 。
+
+在 BPF 程序中包含 ``vmlinux.h`` 后，
+就无需自行定义这些类型。
+
+使用 `tools/lib/bpf/bpf_tracing.h`_
+中定义的 ``BPF_PROG`` 宏声明 eBPF 程序。在本例中：
+
+* ``"lsm/file_mprotect"`` 指定程序必须挂载到
+  哪个 LSM 钩子。
+* ``mprotect_audit`` 是 eBPF 程序的名称。
+
+.. code-block:: c
+
+	SEC("lsm/file_mprotect")
+	int BPF_PROG(mprotect_audit, struct vm_area_struct *vma,
+		     unsigned long reqprot, unsigned long prot, int ret)
+	{
+		/* ret is the return value from the previous BPF program
+		 * or 0 if it's the first hook.
+		 */
+		if (ret != 0)
+			return ret;
+
+		int is_heap;
+
+		is_heap = (vma->vm_start >= vma->vm_mm->start_brk &&
+			   vma->vm_end <= vma->vm_mm->brk);
+
+		/* Return an -EPERM or write information to the perf events buffer
+		 * for auditing
+		 */
+		if (is_heap)
+			return -EPERM;
+	}
+
+``__attribute__((preserve_access_index))``
+是 Clang 的一项特性，允许 BPF 验证器在运行时根据
+:doc:`BTF </bpf/btf>` 信息更新字段的访问偏移量。
+BPF 验证器还会利用类型信息，检查 eBPF 程序对各种
+类型的访问是否合法。
+
+加载
+----
+
+通过 :manpage:`bpf(2)` 系统调用的
+``BPF_PROG_LOAD`` 操作加载 eBPF 程序：
+
+.. code-block:: c
+
+	struct bpf_object *obj;
+
+	obj = bpf_object__open("./my_prog.o");
+	bpf_object__load(obj);
+
+使用 ``bpftool`` 生成的骨架头文件可以简化加载过程：
+
+.. code-block:: console
+
+	# bpftool gen skeleton my_prog.o > my_prog.skel.h
+
+包含 ``my_prog.skel.h`` 后，调用自动生成的辅助函数
+``my_prog__open_and_load`` 即可加载程序。
+
+挂载到 LSM 钩子
+---------------
+
+可以通过 :manpage:`bpf(2)` 系统调用的
+``BPF_RAW_TRACEPOINT_OPEN`` 操作将 eBPF 程序
+挂载到 LSM 钩子上。更简单的做法是使用 libbpf
+提供的辅助函数
+``bpf_program__attach_lsm`` 。
+
+调用 ``bpf_link__destroy`` *销毁*
+``bpf_program__attach_lsm`` 返回的
+``link`` ，即可解除程序与 LSM 钩子之间的挂载关系。
+
+也可以使用 ``my_prog.skel.h`` 中自动生成的辅助函数：
+用 ``my_prog__attach`` 挂载程序，
+用 ``my_prog__destroy`` 清理资源。
+
+示例
+----
+
+eBPF 示例程序见
+`tools/testing/selftests/bpf/progs/lsm.c`_ ，
+对应的用户空间代码见
+`tools/testing/selftests/bpf/prog_tests/test_lsm.c`_ 。
+
+.. Links
+.. _tools/lib/bpf/bpf_tracing.h:
+   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/lib/bpf/bpf_tracing.h
+.. _tools/testing/selftests/bpf/progs/lsm.c:
+   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/testing/selftests/bpf/progs/lsm.c
+.. _tools/testing/selftests/bpf/prog_tests/test_lsm.c:
+   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/tools/testing/selftests/bpf/prog_tests/test_lsm.c
diff --git a/Documentation/translations/zh_CN/bpf/programs.rst b/Documentation/translations/zh_CN/bpf/programs.rst
new file mode 100644
index 000000000000..f15523974746
--- /dev/null
+++ b/Documentation/translations/zh_CN/bpf/programs.rst
@@ -0,0 +1,18 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/bpf/programs.rst
+
+========
+程序类型
+========
+
+.. toctree::
+   :maxdepth: 1
+   :glob:
+
+   prog_*
+
+所有程序类型的列表见 :ref:`libbpf` 文档中的
+:ref:`程序类型与 ELF 节
+<program_types_and_elf>`。
diff --git a/Documentation/translations/zh_CN/subsystem-apis.rst b/Documentation/translations/zh_CN/subsystem-apis.rst
index 62680243e799..4f5146b6a298 100644
--- a/Documentation/translations/zh_CN/subsystem-apis.rst
+++ b/Documentation/translations/zh_CN/subsystem-apis.rst
@@ -87,6 +87,7 @@ TODOList:
    PCI/index
    peci/index
    usb/index
+   bpf/index
 
 TODOList:
 
@@ -100,6 +101,5 @@ TODOList:
 * hwmon/index
 * accel/index
 * crypto/index
-* bpf/index
 * misc-devices/index
 * wmi/index
-- 
2.56.1

