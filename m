Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358116;
	b=uj5V96a2x1kwfGw+qIj8pQ93G0wQ63YXrN7ZiaGTlSc0yF46H+emXS7U176WU58ulZ1n
	 Y06V1Ow9Btm7O0X2mayIABjbs/LG0d5j/thFWh0RdK8PumpLRSTmlwGtAspq0qRTSQOVV
	 DczgP7geB402lmk4stXCr1Frzqg7UZeF3XuBs8MwqS+kcH44QNm81X9roYmf4/cSx8K8x
	 vHUJRZdn+ncabZvr9YEwKugvmgJXjXNV0lg5C0Jw1qkbgb0xMM7kwDYdE02YvyfV76o9H
	 SJ5XueeDk1vX6Ow2LUzKVEdkanOCKSGb6xxd24q95b4Xg0trzI3oxjLCk687jGzmETg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358116;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:X-Lms-Return-Path:Cc:
	 From:Subject:References:Received:Content-Type:To:Mime-Version:
	 Content-Transfer-Encoding:In-Reply-To:X-Mailer:X-Original-From;
	bh=drld3HP8BYC0Km9NRsHqRzto3v1R1s3MrUKyXQ/6PrY=;
	b=DOxgsSuagVpq/fKPCtFxZmOwpTJS9c/dtLjt+zw7yqwd0wTtv6+/RdICDVYCu0DdisvQ
	 yMCbuswCmzG3IWJCjtvpl6CdSiB/eIMsEIz5bHBAcF2Iz59bR7hhT2MimmsFf214FYYoU
	 e9W2fx9PohiN8yOQ0u+oMEoKi28OzqIaq5+tbyJU7VYUyXSliHJFdE82a+Cbo4dWsmtZX
	 fWg1fb6vxdpgRfbDVo4NzwA2SSkvadTToIlHQu00/2YqhCwsy23EfdBWOLRH/odJg3Q1F
	 S8ckvrUpRGWzhvriIyNnW17nZu/fDmHr6BVtgpXKXOfC/dn633ywzgKx3INFpfiUDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=LLSXkfmK;
	arc=none smtp.remote-ip=209.127.231.27
Received: from va-2-27.ptr.blmpb.com (va-2-27.ptr.blmpb.com [209.127.231.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A185606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A185606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=LLSXkfmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358104;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=drld3HP8BYC0Km9NRsHqRzto3v1R1s3MrUKyXQ/6PrY=;
 b=LLSXkfmKAL24q3zywTarknkdeijTpNvBLLBz+nOeGyDlYyNJzPKIX7cciNsar4ESVqD4VY
 CJHAiz+MlL40iXsXLC5v6eDA2rHy8ou8VnL5FVYAm7U6QK5QrcBMZjd36vdP2vpzLK2d7p
 FO/Fu65EfesLr+rdPcxfk+pxEcA5BskcZWbGl27+0FnpQOGtxkWnmH8LTLRd+ORstZ1d+H
 99k8vOjK1gpaRTbvFqXEYzWQ3AcA95k2XvxFw69ieT+PhTRyV06qWgyF23E0XmVIYd+NRB
 2bn/+aLMvdXhjwoWUp1/sTQfyuRGF8twpjdVToLff410mVgYq87FRQTvvbx5Hg==
Date: Fri,  4 Dec 2026 12:21:11 +0800
Message-Id: <20261204042112.2985112-14-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fd7+e97171+vger.kernel.org+yang.wang@deepcomputing.io>
Cc: "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<linux-riscv@lists.infradead.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: [PATCH v2 13/13] riscv: defconfig: Enable the FML13V05 EC keyboard modules
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:42 +0800
Content-Type: text/plain; charset=UTF-8
To: <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
X-Mailer: git-send-email 2.43.0
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>

Enable the K3 controller and build EC transport and keyboard as modules.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/configs/defconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 21e7011a3b1d..de3d0c27748f 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -112,6 +112,7 @@ CONFIG_PCIE_FU740=y
 CONFIG_PCIE_STARFIVE_HOST=m
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
+CONFIG_SPACEMIT_ESPI_BUS=y
 CONFIG_SIFIVE_CCACHE=y
 CONFIG_MTD=y
 CONFIG_MTD_BLOCK=y
@@ -149,6 +150,7 @@ CONFIG_INPUT_MOUSEDEV=y
 CONFIG_INPUT_EVDEV=y
 CONFIG_KEYBOARD_GPIO=y
 CONFIG_KEYBOARD_SUN4I_LRADC=m
+CONFIG_KEYBOARD_CROS_EC=m
 CONFIG_SERIAL_8250=y
 CONFIG_SERIAL_8250_CONSOLE=y
 CONFIG_SERIAL_8250_DW=y
@@ -260,6 +262,9 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_CHROME_PLATFORMS=y
+CONFIG_CROS_EC=m
+CONFIG_CROS_EC_SPACEMIT_K3=m
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y
-- 
2.43.0
