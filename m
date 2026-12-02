Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247509;
	b=rdkR+TDPZM0ZxupzWN7zZLGMjY7CCGUQ91M5nJOam5T6DoXJ725gAH9Umk29csS+eB+C
	 O7s0zeOAWGRRlqayqiil+Qg12rEZvOXMnz0GkMrSBLFCJ508f2OHPR+rJ/isD3GQslAio
	 xFeKl/hwyRFHJgc7Nro1jNcVgFAa/+JywLKZJLA8MuNFLknDvCPGPykBcDxaUThAAC3VL
	 s6jVMF4MfRJKqGyJ3FKTC/OMo3q3fUgV3OwLH3+GykmHsBXN6PIqM/gRsy/TXWgLGV2vl
	 jUISX+pIQrJtIagvMJiGDdOFQ1wqjrSgXXRw6qRfaQCx6cHXRW0OqYABQa4JPBZqQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247509;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
	b=JXxfGDKpEHGrrIHM6b4Uck5W3H0bUTBupOI4qkqVZJyPFGgtYl638C5/MBW5xAsGGe49
	 cVOmLrCpBIJzNm0vWCMJg8idAp71wBwsWznwT+qNszjWFYne29xchFNDJtQpn+I2dr7T3
	 38IYpICA+pSXnzVKtJVai8S4ysBHo6pLm+Y1w5BQYS7cmnJcPwMRT3VGHM/EteT3g0qrt
	 +Yzia36KWA2BNdB6hgsujStxGg+6fNZ2Oe5LiUcqnI4SjSNp6l9DMelyfjusnIo+1+lIv
	 ZBf+MfvcTAzQ/73wzluG6oVuvb/FO+Mn0xZJtUeTZ9ovF5sJK6QNuCjyzvczjlNLFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HVcReGID;
	arc=none smtp.remote-ip=209.85.222.98
Received: from mail-ua1-f98.google.com (mail-ua1-f98.google.com [209.85.222.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B380606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B380606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HVcReGID
Received: by mail-ua1-f98.google.com with SMTP id a1e0cc1a2514c-980c4258105so7749199241.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:38:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247507; x=1796852307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
        b=pvPJpmQ3X2nLm6O5S0c9gPtWKGkofZv3ZFc6p09fQJmOGi2jwoBlGBBrbwQIyrgwCV
         eUq7qj5/XcMYseuJoa7lPQLCf7IVpcZwqfA/Nn0rfjJKDggCbgyqQFyDuemGaDq526JA
         fHAXPnpBM/FeLpC/qf6/kLvwBK59ah8LuhqALFoP45qLkgJUWA9+NRjc3tAAm8HP218U
         +U0+A49r1K4odE1fdXuZgEWF9pfI1bYjeRB2gRntiWc8oZxvL9sQOqXvsbRZz7qh4l/i
         KMR6YfM1OeQEG2fpblrmC6nGEfxWzAl+VevMFfr7EjcFNyCKAB1FZv+nfgILA00gK8BZ
         t65g==
X-Forwarded-Encrypted: i=1; AL+hErE16PnWBRltdbPXQ4gU7aDWAPWgDb4XOjfoULmp1gJooxix6WWZ8KDaKjP15GWVi7E+wHTpLLDnWe4/eZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z96PgpvNPHrmJ8oGzLrexYJcSvdbZlkgAo1s+EUotEJs7lvHny2
	/pKWR3OQFj57H8PXQqZ94fWMIZUZKaXTZ7r0vXikTMR1SRuz4GT0sBd+GLxfTHB4uxgTV2yYxFD
	VWSlrNfRdCDI7WM+iXPplo6qMnhqMPWlFMFGt97hIPovPOFJC5jvNex5YWbckcHsVaUh1SOyPV5
	dVPGI7voBKJN3HIcJItEsRsgFQ+YyVtKZT4OHDeFQUYrhG3Dxnxp55sdGgzxPnh8zoW/jfqR2B8
	KruL+sbkxZj25CzQ9VUQMjLRa+j
X-Gm-Gg: AZFdTZd1ftb9nN9d5z9RL4VAN0eXkx3eBhfMrli3cLIgl81R2QYDHFlYomLQfryrwZ0
	2CzQSXtFJkt2TxSrsalF69uQKKjmtwFb8S1guPFjxOSWKb2gtyI0GrET+l9uhrvQmRY1SO+xVG6
	md1narde8OC5WKs0dxDRW8gVFJxhunGX5A4+5L9YApx0Dw/0k6Dln388vXfqaw1EgubX265GYny
	8Y26MsQqRk7h5RjP38yJCT2BKA6DtI/BBRNf7sb8hTb02jp6am/DwjQks6MHKgtyZmPp7nWR+an
	33qf8rAuRKhzjqsjYbgbG61aNu7qJNPX2RCBCIFuAs3uoCXGiUmOCkmIb5itcO9MyVm2A6HozP7
	WroSox39p0m+1oP0WrCY5+geeQO1acAzoA3djV2ucsJMoI0hJmsA8rOJpS7aeUp+WNLNzFl00Jy
	btv4/Lg06evRY+e3rlHUi220zOj8WM5yVSv2iHYXPubQFS
X-Received: by 2002:a05:6122:616b:b0:5ea:df96:c394 with SMTP id 71dfb90a1353d-5ee8af0b2b1mr30381418e0c.5.1796247507556;
        Wed, 02 Dec 2026 13:38:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f00a3b5970sm4152e0c.6.2026.12.02.13.38.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b59be340dbso4988067c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247506; x=1796852306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
        b=HVcReGIDjlLYOZBnazx2bJ0+3Y/jDUKqXS1j6uGrZQk8hxQg3/qNeKjonwLcXv0YKr
         F2a29otG1NS9PeFkZ6SLrejle5gawTaJro9HYi4z5YINTtLeeqi9o+ofribfnrk6HxUW
         XkwWX5x0IeW24Q74idIgJ5qgqCkDuLcgtr7bY=
X-Forwarded-Encrypted: i=1; AL+hErGa2CgDVAtkr9pw9qQH+S191DwLMIJfAHzysYxP8lR8QC04J74NcP7vbYwsnGWFL42ocOobPX9KJQj91KU=@vger.kernel.org
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id a92af1059eb24-1b562a82cffmr35077245c88.2.1796247506236;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id a92af1059eb24-1b562a82cffmr35077203c88.2.1796247505459;
        Wed, 02 Dec 2026 13:38:25 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:25 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 1/2] arm64: Add VMware virtual I/O port definitions
Date: Wed,  2 Dec 2026 21:38:20 +0000
Message-ID: <20261202213821.22333-2-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

VMware's hypervisor lets arm64 guests use x86 I/O port interfaces by
executing HVC #0x86. The guest places the x86 registers AX through BP
in x0-x6 and describes the instruction to emulate in w7.

Add arch/arm64/include/asm/vmware.h with the definitions needed to
build the w7 value. This will be used by the VMware balloon driver.
Based on the VMware Photon OS arm64 patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004-arm64-kmsg-dumper-for-VMware-hypervisor.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 arch/arm64/include/asm/vmware.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..055ac1a3229d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29966,6 +29966,7 @@ L:	virtualization@lists.linux.dev
 L:	x86@kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/vmware
+F:	arch/arm64/include/asm/vmware.h
 F:	arch/x86/include/asm/vmware.h
 F:	arch/x86/kernel/cpu/vmware.c
 
diff --git a/arch/arm64/include/asm/vmware.h b/arch/arm64/include/asm/vmware.h
new file mode 100644
index 000000000000..2b92a8f87011
--- /dev/null
+++ b/arch/arm64/include/asm/vmware.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2021, VMware, Inc.
+ */
+#ifndef _ASM_ARM64_VMWARE_H
+#define _ASM_ARM64_VMWARE_H
+
+#include <linux/bits.h>
+
+/*
+ * VMware virtualizes x86 I/O port instructions on arm64 using HVC #0x86.
+ * Registers x0 through x6 correspond to x86 AX, BX, CX, DX, SI, DI and BP.
+ * Register w7 describes the I/O instruction to emulate.
+ */
+#define X86_IO_MAGIC		0x86
+
+/* Transfer size in w7[1:0]: 0 = byte, 1 = word, 2 = doubleword. */
+#define X86_IO_W7_SIZE_SHIFT	0
+
+/* Read from the port (IN), rather than write to it (OUT). */
+#define X86_IO_W7_DIR		BIT(2)
+
+/* Use the port number in DX (w3), rather than an immediate port number. */
+#define X86_IO_W7_WITH		BIT(3)
+
+#endif /* _ASM_ARM64_VMWARE_H */
-- 
2.52.0

