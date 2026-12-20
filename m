Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779652;
	b=G6qnH/2OHp7MxupvAjEzwBbeuVFurpJEwSnHIsHhSCpF2XKrB7BQatuoL3U90KInxYS9
	 K935SfHiiJH3gdDcufqlUwZm0TMftZDr3sznjeQRB53jomzbOxiqaXhmJ1H2TbP5axAhZ
	 ViE35MrnwL9zUIyf57La+/mSEa3M/LYxYkZ3w7rcr+tG0bd/9OH1NFVAT0chbyRVCbpGR
	 V8grA/cxpZolkY3IW+rKAorlWVD1t5yR1Gds6MXtrx/sQepxuGRLZSbE+xzauiPRVPTuk
	 PM9OIJdMq2YO2uJpQhWHonwDqc6P/VVu5sMa1LqU9+uvie0SdHb8FePvrKBoDPv/N9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779652;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4pCSSCSf1ybvLnX88TYJax7GT5eTwJky7Vzl/OaLGxg=;
	b=1B2rwBhhIMRfE2RmgTlWYpX22S75++NvmBvGsfY6+/KnTteCwHYMpNyz4/Mg8Tw+hNbM
	 eDU4QVVb2rb2UmH2+kwGkCwksPYLxB+ujiAyqwuUQTwRSpsS4YUbEXy4xGnC8Q2wy9tr7
	 VGaItFxjbNP0YGD0Pjn6d7ampde/BAeUz/o0Wxac+P8pKWrAAvI6ModAtfyNv+ieCy/d3
	 fCIfayNmpAZqi8sec6bDiAG9jyBHVBJQO4SrUyIL+4NGeYwR+o2n2onUubpetF+baW1ZS
	 uTm4/P736djeTC/TH4aZiah1F4yHZKgvTgtEt2mr2pm647PB/cTwQ4qPneQGiyJanow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=XFNjxrTT;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3265606A31A;
	Sun, 20 Dec 2026 15:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3265606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=XFNjxrTT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797779648;
	bh=4pCSSCSf1ybvLnX88TYJax7GT5eTwJky7Vzl/OaLGxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFNjxrTTOxwwHGvG/AyO25m73zoLvqOhijxGMApo3sJDaYdEfpGT1eKH6J9djzNF2
	 XHLxld8zITdRnMt1tKxVg61cF3/aOevjCedIBxC7uP+O0uUMAXDo0PK16W2GLX8T4U
	 PtUALt1NKaCVujdTPMOq/qR4+PQQao+xKSCZLb2Y=
Received: from dDostalker ([183.134.43.151])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 36C38A33; Sun, 20 Dec 2026 23:13:44 +0800
X-QQ-mid: xmsmtpt1797779644tnr3fmkcd
Message-ID: <tencent_4889339FB117C098F7BA75E4163A38E42608@qq.com>
X-QQ-XMAILINFO: MGJQUKeBeYZpGBTFhln7gZ//wzeaxqYdVAG2uKt5N5GVe+OLvNTJbTSExO4Qlt
	 EeP6i3YRFerzxoitsdHhAVbECG2JFDFiwccyTHt0LlmxAAszxtQ3PShzXxIlwtbSaP4hLySYljkH
	 xMNQOJml3Nio2bAgprcoygcbit0WW+1V9DgXEIxPvyDAyhOehSUYYJZCKKXh+Ft501jnrCsHlm73
	 fTiTfWbLHKyv7C6I1kZwLnThswoY5HDT3SMCMLqJ3fOq4dcI1RNbzTzkCXcvdtgcp74zyHXGGHoG
	 WxAdZ+dKrc18oyjoqqkhZmQ/yHsBcBAcLzLzkzFqpXUH2bnEme6NlWOMsF+79T07yaRLin9nqZa1
	 ul/zW/Qn5lBml13VLyj+UX+o9rJDKiccvHTOoyTfxBzNQBtFUAmKtvftmd91wN9Ji9+z/Rv+nx5e
	 hjXKJoG5YirjOJrLnr+RTjcADhBjaKRKHyz/0BnqZ1aKEercixnAUYdZ14FbonPZUZGns5ESWL6a
	 mKN/XWNrN7AW9xmUNcsKSn5cUFvtfTwamUd7Y+I1NqsjdAfQ1bCLAhPaPJRXPfojlMJkzFFoMSX1
	 2jBEb6GWLC9nUMjI8ZC/yZw2WGZl10BXyjWYhBftBcvwVHMdWB09aIf8k+IiMIuDG7rNkHpBBivJ
	 up0YPG2bKNPP+ugZ4qGAXclbrKAP/JYZIW/XTfLQASsplwCGxVTORhmFRZunyLlPHiGcRULrnAf0
	 0s5qo38mupL26k1QKUs/kqsmqt5MJd+xtuvBvpBoF36UcGcKE9GdB5xX8ifW72az8MD5jF0t8LnB
	 9O0UjN/K0vHQffPkwNkPLfXNJgx9oifYOcCVUsuc9v8AmfkJkvb+IS3QGikLZlx36RxvkZzQwWge
	 TnxAAMPxqNaeKC/UzgZTy8kk+fZJy84EWNrXFY8CgJ8sGwMTDlnV8vVBm5vFcy/T4wcxLVIbQxKT
	 EA5+gh0kpdP0NlM1eeAu+av6OFGiPHA8L3lfZIdnCKlMNtRmmYKQiZSoU/K20ln3Jf6OeSAgKnqd
	 eB7jlz6o2u71okmomccZRefSbG/8tI6q5jnRLliRS5XmsYeHGYBzVvZzVEuCOP3tM+aM6JPiOQWA
	 hz/Vlu1FlYe2ZZWU4upv/U/Zfug8MTpbX0HxLV
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
Sender: ddostalker@foxmail.com
From: Ronghan Yu <dDostalker@foxmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: dzm91@hust.edu.cn,
	corbet@lwn.net,
	wy@wyuan.org,
	chao.liu@processmission.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ronghan Yu <dDostalker@foxmail.com>
Subject: [PATCH v3 2/2] docs/zh_CN: translate bpf/prog_lsm.rst
Date: Sun, 20 Dec 2026 23:13:39 +0800
X-OQ-MSGID: <20261220151342.68377-3-dDostalker@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220151342.68377-1-dDostalker@foxmail.com>
References: <20261220151342.68377-1-dDostalker@foxmail.com>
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

Update the translation through commit 6d2ed653185b
("lsm: move hook comments docs to security/security.c").

Signed-off-by: Ronghan Yu <dDostalker@foxmail.com>
---
Changes in v3:
- Use the tracking format recognized by checktransupdate.py.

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

