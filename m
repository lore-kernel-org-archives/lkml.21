Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355444;
	b=opGU1PSeehGqu7tQiP1q2EcaXk0JwsQPtfcdWb4ZO8Yjus3fqJjVUS5n8kXWa0WWQL7+
	 uW67zb8+VM4IsC6ntoB9DY6RW+pQ3mpi/s6FRvXg1WMkcBUlLVACFL4VGENUPkiOKb4Yg
	 qDvBWZEAlbNl74iX2gxbZ6m52nXjupZ5eIYvsHYImrJxiEB1aLvMqX8Jd4u6m/yBDZCdC
	 nlzLW79JE4cWviQrh3PaZTcUxxuXRDa7NDzpqULjL/1dGLDkJjE5UE/fnoKkRx+8+XlCw
	 qkJPtvdz5ygxXfdUKGckHl0Lm4B6hcM/J+6Aec3qFrfT58fIzox/FgbbVfFYwUMTQbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355444;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kh5SiMXmSMiGMrfZQfhjZy+AIKojpPGmx+a3OwFfDY0=;
	b=cOh031iCnMAFKZDrayxa5DKZ5ybXFHZfyexeiWtgrobVVfqKrGMEqZ9fdZmRTIR/f6BB
	 2P8wAiFWZ0+ZTe9ids+PsN9UQ0voJiWEYMvvt9Kh+DH3V/S7TR0hC3FWwT44HphVl41Xs
	 NOhqMlAeFwxNuAVhzeU8d404CZz+YPSy3vm6kgABDwWO742w8J5cv/ab3YaGq+Qate2bg
	 8r8LX1AaecPJXT0UTOfInuLusoVLp1ZSZIc5lA64ViUBgBS5KBvlbbJvokbbfCUBbCZyO
	 GZF/iuSI0lSd2EcfWPVvMJqi0Zfa09t7DpzmPuznN6gxg+rlJTb0dFO9X8nq6JHItZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=grtw5U2I;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B76606A324;
	Tue, 15 Dec 2026 17:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B76606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=grtw5U2I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797355435;
	bh=Kh5SiMXmSMiGMrfZQfhjZy+AIKojpPGmx+a3OwFfDY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=grtw5U2IgY/Bs/ue01o4EjMEZgu6l/AUyWiht/FTLk91+ltB7uHG5NcOFfofJaHN2
	 aZsxncwmDRRC10YH/97bKSuI/CYxL4A/q5/E3HKfTA5Ak8krJ1jZsmjlSl6FwpW0eR
	 u8/FFJ8WW8r0T01bBH+Q1C6JJ3doQ3HheHsXZv58=
Received: from dDostalker ([122.224.70.37])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 5E9B140E; Wed, 16 Dec 2026 01:23:41 +0800
X-QQ-mid: xmsmtpt1797355430tcez1ycz1
Message-ID: <tencent_6DD8E6BEBB0EC2220B07C1C47A0621961F05@qq.com>
X-QQ-XMAILINFO: OHjCcgV/l7bu+/BPK3kYvMqMYvhYRMOCS0y4K5TjMWp8Y5Xm2YqlowpFYUyi8M
	 4Jrq22UiP/zp+qbX8+EuCwKiB34BaA+O4Rg418YZTZ6YuuPusFO6wLoDVYi3mXgib6PVqeuZKa8j
	 CBeC+vJ232RFDLUo+Y19Myt0IHUGY4TBXUMoTlcFUzrztJ7sIlaT1NttuRF+kTk97HN4sV6YoowC
	 50tMfZvkPkMp14mla2XHUJcHrLjbtbNuzUZgRtKALTC2usYfAfgEIlx/QZ6BcBTR9q3vYVKHxIRJ
	 615KSGXucAwwF+TY5Tlc0jYzDEJ/Q07m2INjIHx/o5f/obKTUt6ljfHWqLZuLAJDfJKx8BzpR3eB
	 ff+hpuoP8Xrcb2+QwakvNyygOVqhyVKcgWn/tjJFj3r0bcanxmMxsPQfZGkEf65yhBqYlMFF8Zoo
	 o6bfYyl5+OGzhKY7mVTxMSNZWe5TTX59shxEo+L3CT7VgZGCyo7N8aEmmljZcBxSGBlBaihjCUMm
	 Rm6HTaRSdDHaSxvF/kZ4AZzFhkxaA6nMvYDVNJHZFlzX0QkfykkpXpuJv5Q0j6RW9elwswhzyBXL
	 sAl685xmnSrQSFQ3UGTvORhkGfPFHK2LYgP1vfuqMbFTaijmLP/nlrDEcPdcnY2WcWcqXmZ9P+k+
	 Iv9ZKRoiIUhhwJx+DUJ05YfZfwzjbvBCxVSKOfIO3m9pGs/nLsvF5+vVL6N/X1G38dvTXvXAzp9r
	 hP2mRExVkdKxW3EjVyC0k3T2kR0SCYC7f91t1F8speHceevjcaInztLv4jFlSuixmgzHUBQJFX5E
	 Cf9Xkrgr1ktvsNfoK4BC2mDZMM2Fo3hs/ogUsF8rwJ2X4dWV1dwbT8MeLXoTC+kZTH4nbl5bgQy6
	 0kzWLmjq0cdAwJMnSvLpcGI4bgNjeMFjxgf31abeJkUydatFEryd6jCwwJuI96Mpf/Xvk7mKbZfB
	 avAC/ulpSzfZnGbGW4xVgNzjaCngabQl+o4zlMRus2JXrb//Le0q6nMwVCnhrP5SI5LxZ4zIahjg
	 XKZlEDWyy75040//XKDfF8CGdu8WRKkU624xw2jACILVEWWCrbJPa6AmcJQcXhzelbW685ZGB2/7
	 v5L/PBj7raUp9ATbXa+8eT45mY5tnK6woOZEH4cJp3f2E1B9CNfP8XUhZN/Tl7Yprsh4yJbfFzYd
	 yBAlc=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
Sender: ddostalker@foxmail.com
From: Ronghan Yu <dDostalker@foxmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ronghan Yu <dDostalker@foxmail.com>
Subject: [PATCH 2/2] docs/zh_CN: translate bpf/prog_lsm.rst
Date: Wed, 16 Dec 2026 01:23:37 +0800
X-OQ-MSGID: <20261215172340.944876-3-dDostalker@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215172340.944876-1-dDostalker@foxmail.com>
References: <20261215172340.944876-1-dDostalker@foxmail.com>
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
and check technical details. A partial Sphinx build was used to
check the rendered pages.

Signed-off-by: Ronghan Yu <dDostalker@foxmail.com>
---
 .../translations/zh_CN/bpf/index.rst          |  22 +++
 .../translations/zh_CN/bpf/prog_lsm.rst       | 152 ++++++++++++++++++
 .../translations/zh_CN/bpf/programs.rst       |  18 +++
 .../translations/zh_CN/subsystem-apis.rst     |   2 +-
 4 files changed, 193 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/bpf/index.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/prog_lsm.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/programs.rst

diff --git a/Documentation/translations/zh_CN/bpf/index.rst b/Documentation/translations/zh_CN/bpf/index.rst
new file mode 100644
index 000000000000..b1e38b703cfc
--- /dev/null
+++ b/Documentation/translations/zh_CN/bpf/index.rst
@@ -0,0 +1,22 @@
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

