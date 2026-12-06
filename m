Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563666;
	b=fEjMd2Xqj3W8UxT+KiXdhhioNljNyA3ICmhvIOalwlYu19tR11VVMfmeLfBQyai8S1WI
	 Sh7UUm0EyrOX7d8iOGC/YI6HWZumpzNykqJqJdZjU9Rw/FJBdIKB+6f2qy2QO+m5BDzuz
	 hTEK3LtcHaIimMWbkBNUB14Frl08z8eGtikrdyied+COTjdiWIYq+60CG3tvp5TmQUt7Z
	 GM2bSVDtQtd7XJAUiGZEhJj4osARvHnvy9j/RBtg0OAB/S8jf2NEIjZf2Kj/oTdP5M3aG
	 KRRFiLxFVfIr3HdfLtdGRhDSFosCDVHT87zXP0E7EkC7m2YDA4IRbAy8uT3CZbRcrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EgXbBUu6AjO+iuWVPmIKwt3r9HAORn8r3YhX37UU+oM=;
	b=FI7kinTHqzy6FOE09TN4UqQeb0GPsjpfvzF16yK8TikzKRNr22mjiMvWSPdjJezRy9GT
	 Tw/yVL6JUpB56QWP+f+Mn1SGztF3XRzVoJZ1lv2WkyehFec4mNx0LJZp6HUISrPVCm1b5
	 JzSE1LWJsiapFAdV6jTNa/BmmWV+PrMuSDDnbsguLZXX6PawM77RoaBy3mK9hpX/Bk4Sf
	 rqzIVlV3TMH+RzM2NdtvRRQsngztymZPPOPzLVHS/kS4LIF8c1P/TSzeToCOipe8gWX5m
	 aenuJeA+WPDs3OAliDFXnG4fxmin0+Mwrd/5wYQk+F1ZynEBc47JwbCsJDGOmL4aqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO6YLXfs;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFC9606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFC9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO6YLXfs
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0426a65e0so13939725ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563665; x=1797168465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgXbBUu6AjO+iuWVPmIKwt3r9HAORn8r3YhX37UU+oM=;
        b=UO6YLXfsUF8vR7cacbBHTrUKYVuFMjR1Yb30o47Iy+SpgRYQWXoREeuMgUCO9scRoL
         J4jK6yVU3rhfnZIF9RXBuaJrwJmYVcRqU1lk4xtAhehOmrUjpdmBV/MF9C2xjSCq9dPd
         yrkO6N03S0IWQiBpAquTOkD9k+gat1Gxo4LODTCDTJo1yCqtTxZUvDlJ6a9vdVy9oTAz
         ug/lXkCEXdFbl1z+uwULtizCMA2jED+a/daoVzGarKppHnivtXUG5wWYPcyegnPBp+k1
         hH2+dhEJgcQ0IGtRwqUVIUjBzGgC/qD07dcJeR410+jK2epMw54zgo2NLG0CLERNTZL9
         LN2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563665; x=1797168465;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgXbBUu6AjO+iuWVPmIKwt3r9HAORn8r3YhX37UU+oM=;
        b=ZdBfTHMjfqJRjhL5oS/00FX+wnzmjmr6/XsluSF9ncQDvDRNYYoRMHJ51NDxxbSV3k
         dXuODVCK54WZvUPtS45y6fUkp+03vqMpleUxv3/ZHrbiZvnyfsbUohMMZcdporFOxLq+
         4gTEKdDsZxbGOJB9dbf1h+L+X9bLL2LGsZF7xcc+4vbMVbWeQR8lhKZFy57r4pqeYhWy
         X8FxqBz6TmwoEKqq0TB9xBoEX3mIiS00LBPZl0LJAJq1ZAHqrMvdJnp/RE9+w7oJXZMF
         cQcbSd6iVGHJ1FQyYPRGD7wRkB9aEctLMG4yaikZkUfPXKafz0qXnapFd0GBMuy4dtLw
         QcMw==
X-Forwarded-Encrypted: i=1; AL+hErGuXsFgewSMdkuaKB0HroLa7vhUnlE/s8ilQdBweK61dFgwJfgi7q2rwHb98CVtLSmngrN4C/M3mcSb+4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1ttxVIt7Rvgqphxoa42YugzpWxg3GgZ+rc883vH+NV0QndU1q
	IhPNBTpghCK9A4YhaU1WbUDXkB4/HdAYFF+ttC1jgMAyQXsoYVoPxGeB
X-Gm-Gg: AZFdTZetRnOnspMn4EZRvRkRYs0ucOl1wDSGHMf8/sGy+jbZwVD0+RvIziNtoJnE58o
	WnNtSUnRDX9aONcE6m9StE6qbF5r5fQpNMAq0cfGGzaAkol0/Dr9Ag/NgEZd0KXrQesZBMTyyYm
	D2DvAVvnL2d6Ov7UP/o9e0m+0EZHQFYXRv90FyVFwO1QDuQxzFQIFdG2ep9LnWGiz6uyAxULHyY
	sL3zvX1kfi51H4OlrzcWIALznBSW5RMKaPK3YoPN3U9ahE+s5t6ALUElRvfybsOc+TwEnEdxdj0
	JNNQ5/HJH2R5MSEpsM4ou13aV0mR3LPrFFJp2yvHK349Ln3066v9vs/x0XQzHWcoeUi9IHE0wry
	wr3GoLXyVwM6h9C5+MPnttbaNXTJKzFL8yrci3ol1LuxmSr1AO1BX+FTNOipgJ8M0wjyfiV+hnq
	DHHly3/0GdTefCDeAuHwMHigKpvRokAbTAyiAGLWmX0YbCKaDDT5GbGIppEMiz+ElfmVPDbodj7
	E0kN5uB9YlkxWLSEv+dWe52umLLTDFO5CvRbhldJFe/bI+aXENyRc6At2jVyEj52GNCjY6nKY/A
	cq2FsNy1dy87ef6jKRYWgQm2g2HvU2fFvehX06wP
X-Received: by 2002:a17:903:41ca:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f1ba1d1e34mr68700895ad.72.1796563665400;
        Sun, 06 Dec 2026 05:27:45 -0800 (PST)
Received: from yunyun.localdomain ([210.126.232.75])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21ba94csm25843995ad.41.2026.12.06.05.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:27:44 -0800 (PST)
From: "Yaoze Wang (Yunyun)" <wangyaoze999@gmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Yaoze Wang (Yunyun)" <wangyaoze999@gmail.com>
Subject: [PATCH v2] docs/zh_CN: Add i3c Chinese translation
Date: Sun,  6 Dec 2026 21:27:36 +0800
Message-ID: <20261206132736.31-1-wangyaoze999@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261115034307.15-1-wangyaoze999@gmail.com>
References: <20261115034307.15-1-wangyaoze999@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Translate .../driver-api/i3c/index.rst and protocol.rst into Chinese.

Update the translation through commit 395107a7c91a ("docs:
driver-api: fix spelling of "buses".")

Signed-off-by: Yaoze Wang (Yunyun) <wangyaoze999@gmail.com>
---

Hi Dongliang,

Thanks for the review.

> Please double check the compilation warning before and after this patch.
> This patch introduces some new warnings.

Confirmed.  The duplicate declarations came from the two kernel-doc only
API pages, which registered the same C declarations as the English
pages.  Full make htmldocs on this tree:

  baseline (no patch): 95 warnings/errors, 39 duplicate declarations
  v1:                 406 warnings/errors, 350 duplicate declarations
  v2:                  95 warnings/errors, 39 duplicate declarations

The remaining 39 duplicates are pre-existing (drm, power, time, ...),
there is no i3c one anymore.

> As done in thread [1], please remove 翻译 field from the patch.

Done, the :翻译: field is gone from both files.

> Could you avoid registering these declarations twice?

Yes.  The two kernel-doc only pages are not translated anymore; they
are listed in the Todolist of the Chinese index, following what
driver-api/gpio/index.rst does.

v1 -> v2:
  - Drop the kernel-doc only API pages and list them in the Todolist.
  - Remove the :翻译: field from the headers.
  - Polish a few sentences for readability.

 .../zh_CN/driver-api/i3c/index.rst            |  18 ++
 .../zh_CN/driver-api/i3c/protocol.rst         | 180 ++++++++++++++++++
 .../translations/zh_CN/driver-api/index.rst   |   2 +-
 3 files changed, 199 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/driver-api/i3c/index.rst
 create mode 100644 Documentation/translations/zh_CN/driver-api/i3c/protocol.rst

diff --git a/Documentation/translations/zh_CN/driver-api/i3c/index.rst b/Documentation/translations/zh_CN/driver-api/i3c/index.rst
new file mode 100644
index 000000000..ff0167848
--- /dev/null
+++ b/Documentation/translations/zh_CN/driver-api/i3c/index.rst
@@ -0,0 +1,18 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/driver-api/i3c/index.rst
+
+==========
+I3C 子系统
+==========
+
+.. toctree::
+
+   protocol
+
+Todolist:
+
+*   device-driver-api
+*   master-driver-api
diff --git a/Documentation/translations/zh_CN/driver-api/i3c/protocol.rst b/Documentation/translations/zh_CN/driver-api/i3c/protocol.rst
new file mode 100644
index 000000000..38adb5232
--- /dev/null
+++ b/Documentation/translations/zh_CN/driver-api/i3c/protocol.rst
@@ -0,0 +1,180 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/driver-api/i3c/protocol.rst
+
+========
+I3C 协议
+========
+
+免责声明
+========
+
+本章重点关注与软件开发人员相关的内容。至于所有与硬件相关的内容（例如总线上
+数据如何传输、冲突如何避免等），请参阅 I3C 规范。
+
+本文档只是对 I3C 协议及其概念的简要介绍。如果需要更多信息，请
+参阅 MIPI I3C 规范（可在此处下载
+https://resources.mipi.org/mipi-i3c-v1-download）。
+
+简介
+====
+
+I3C（读作 'eye-three-see'）是由 MIPI 标准化的协议，旨在克服 I2C 的局限
+（速度有限、中断需要额外的外部信号、无法自动检测总线上连接的设备等），同时
+保持低功耗。
+
+I3C 总线
+========
+
+一条 I3C 总线由若干 I3C 设备构成，也可能包含一些 I2C 设备，但这里先只讨论
+I3C 设备。
+
+I3C 总线上的 I3C 设备可以扮演以下角色之一：
+
+* 主设备（Master）：该设备驱动总线。它负责发起事务，或者决定谁可以在总线上
+  发送（I3C 中允许从设备产生事件，见下文）。
+* 从设备（Slave）：该设备作为从设备工作，不能向总线上的另一个从设备发送帧。
+  如果主设备允许，它仍可以主动向主设备发送事件。
+
+I3C 是多主协议，因此一条总线上可能存在多个主设备，但在任一时刻只能有一个
+设备充当主设备。主设备要获得总线所有权，必须遵循特定的流程。
+
+I3C 总线上的每个设备都必须分配一个动态地址才能通信。在此之前，设备只应响应
+有限的一组命令。如果设备有静态地址（也称为传统 I2C 地址），它可以响应 I2C
+传输。
+
+除了每个设备各自的地址之外，协议还定义了一个广播地址，用于寻址总线上的所有
+设备。
+
+一旦为设备分配了动态地址，与该设备的任何直接通信都将使用该地址。注意，即使
+已经分配了动态地址，设备仍应处理广播消息。
+
+I3C 设备发现
+============
+
+I3C 协议定义了一种机制，用于自动发现总线上存在的设备、它们的能力以及它们
+提供的功能。在这方面，I3C 更接近 USB 这样的可发现总线，而不是 I2C 或 SPI。
+
+这种发现机制称为 DAA（动态地址分配，Dynamic Address Assignment），因为它
+不仅发现设备，还为它们分配动态地址。
+
+在 DAA 期间，每个 I3C 设备会上报三项重要信息：
+
+* BCR：总线特性寄存器（Bus Characteristic Register）。这个 8 位寄存器描述
+  设备与总线相关的能力
+* DCR：设备特性寄存器（Device Characteristic Register）。这个 8 位寄存器
+  描述设备提供的功能
+* Provisioned ID（预配置 ID）：一个 48 位唯一标识符。在同一条总线上不应出现
+  Provisioned ID 冲突，否则发现机制可能失败。
+
+I3C 从设备事件
+==============
+
+I3C 协议允许从设备自行产生事件，从而允许它们临时接管总线。
+
+这种机制称为 IBI（带内中断，In Band Interrupts）。顾名思义，它允许设备在
+没有外部信号的情况下产生中断。
+
+在 DAA 期间，总线上的每个设备都会被分配一个地址，这个地址将作为优先级标识，
+用于在两个不同设备同时于总线上产生中断时决定谁获胜（动态地址越小，优先级
+越高）。
+
+主设备可以根据需要禁止中断。这种禁止请求可以广播（对所有设备生效），也可以
+发送给特定设备。
+
+I3C 热加入
+==========
+
+热加入（Hot-Join）机制类似于 USB 热插拔。该机制允许从设备在主设备完成总线
+初始化之后加入总线。
+
+这涵盖以下使用场景：
+
+* 总线探测时设备未上电
+* 设备通过扩展板热插拔到总线上
+
+该机制依赖从设备事件来通知主设备：有新设备加入了总线，正在等待动态地址。
+
+随后主设备可以自行决定如何处理该请求：忽略它，或者为该从设备分配动态地址。
+
+I3C 传输类型
+============
+
+如果不考虑 SMBus（它只是对访问 I2C 设备寄存器方式的一种标准化），那么 I2C 只有
+一种传输类型。
+
+I3C 除了为向后兼容 I2C 设备而保留的 I2C 传输之外，还定义了 3 种不同的传输
+类别。
+
+I3C CCC 命令
+------------
+
+CCC（通用命令码，Common Command Code）命令用于所有与总线管理相关的事务，
+以及一组设备共有的所有特性。
+
+CCC 命令包含一个 8 位的 CCC ID，用于描述所执行的命令。该 ID 的最高位
+（bit7）指定这是广播命令（bit7 = 0）还是单播命令（bit7 = 1）。
+
+命令 ID 之后可以跟随一个负载。取决于具体命令，该负载要么由发送命令的主设备
+发送（写 CCC 命令），要么由接收命令的从设备发送（读 CCC 命令）。当然，读
+访问只适用于单播命令。
+注意，向特定设备发送 CCC 命令时，设备地址放在负载的第一个字节中。
+
+负载长度不会显式地在总线上传递，应当从 CCC ID 中解析出来。
+
+注意，厂商可以使用一段专用的 CCC ID 范围来定义自己的命令
+（0x61-0x7f 和 0xe0-0xef）。
+
+I3C 私有 SDR 传输
+-----------------
+
+私有 SDR（单数据速率，Single Data Rate）传输用于设备特有、且不需要高传输
+速率的场合。
+
+它在 I3C 中相当于 I2C 传输。每次传输都会携带设备地址（DAA 期间分配的
+动态地址）、一个负载和一个方向。
+
+与 I2C 的唯一区别是传输速度快得多（典型时钟频率为 12.5MHz）。
+
+I3C HDR 命令
+------------
+
+HDR 命令用于设备特有、且需要高传输速率的场合。
+
+HDR 命令首先附带的是 HDR 模式。I3C 规范目前定义了 3 种不同的模式（详情请
+参阅规范）：
+
+* HDR-DDR：双数据速率（Double Data Rate）模式
+* HDR-TSP：纯三进制符号（Ternary Symbol Pure）。只能用于没有 I2C 设备的
+  总线
+* HDR-TSL：传统三进制符号（Ternary Symbol Legacy）。可用于带有 I2C 设备
+  的总线
+
+发送 HDR 命令时，整条总线必须进入 HDR 模式，这通过一条广播 CCC 命令完成。
+一旦总线进入特定的 HDR 模式，主设备便发送 HDR 命令。一条 HDR 命令由以下
+部分组成：
+
+* 一个 16 位的命令字（大端序）
+* N 个 16 位的数据字（大端序）
+
+这些字可能会被特定的前导码/后导码包裹，具体取决于所选的 HDR 模式，详情见
+规范。
+
+16 位命令字由以下部分组成：
+
+* bit[15]：方向位，读为 1，写为 0
+* bit[14:8]：命令码。标识所执行的命令、数据字的数量及其含义
+* bit[7:1]：该命令所寻址设备的 I3C 地址
+* bit[0]：保留位/奇偶校验位
+
+与 I2C 设备的向后兼容性
+=======================
+
+I3C 协议在设计上向后兼容 I2C 设备。这种向后兼容性允许在同一条总线上混接 I2C
+和 I3C 设备；不过，为了真正高效，I2C 设备应配备 50 ns 的尖峰滤波器。
+
+I2C 设备无法像 I3C 设备那样被自动发现，必须通过静态声明添加。为了让主设备
+了解这些设备的能力（包括总线相关限制和功能两方面），软件必须提供一些信息，
+这通过 LVR（传统 I2C 虚拟寄存器，Legacy I2C Virtual Register）完成。
diff --git a/Documentation/translations/zh_CN/driver-api/index.rst b/Documentation/translations/zh_CN/driver-api/index.rst
index 4050a2fb5..00dab29c4 100644
--- a/Documentation/translations/zh_CN/driver-api/index.rst
+++ b/Documentation/translations/zh_CN/driver-api/index.rst
@@ -22,6 +22,7 @@ Linux驱动实现者的API指南
    :maxdepth: 2
 
    gpio/index
+   i3c/index
    io_ordering
    phy/index
 
@@ -54,7 +55,6 @@ Todolist:
 *   i2c
 *   ipmb
 *   ipmi
-*   i3c/index
 *   interconnect
 *   devfreq
 *   hsi
-- 
2.43.0

