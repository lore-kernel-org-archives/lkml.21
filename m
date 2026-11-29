Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942601;
	b=TJqE/9E0+zP+bW2ZE4ly6kCTmDRrbft27CMvCbEo6FgT625EI3+iwsCIRTQ+Y0BP6XId
	 ydgat37A2MbO0PktvRp+vR+F4g8zCtgewZ81I0hruPBXcqW3D5YuImwPk3kV5Dsjb87l/
	 W3tnFeZ6+xTXbkJEdDbt7VITe7cg2T02AluVh4JBuWW9X7f2RhfDX3ntj+58uTOhdAWA2
	 e5LBbbcSLMLkZK2HUBERFE0kpOXd3OClDJGKGqT2pVmQar0h+xzZwc04gtYzX71vCJEjQ
	 N4T97BxvnAaEe/0gWjwhKIJ5O04w3r+aEai+ULr6+iAF2yD/mzKCA7u5XodLfwCDmsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
	b=D8CTgSDqO4bcXbMQmD6uvBpAGRTHGuOhYGuKQwBzRAq4+ugabhdk2sRf2h22uvyqUl2Z
	 m1tiTNKKW8ViMsX/KRc/ZXtH+34bHAP1VeACcIPAORDcR69/33vN2IuQUAY93/OONTRNR
	 r/5R5gRguqMSCLBf9/YcOEmJbmtc7shRm/oP0ErgjZwDdNQE/tBidf4Lv/3XCmpa+gGHT
	 mcQlyM3KF2Cb5kv7q1hu/+aTpFxuvo25QqA6OFfQF5f9/vnsUUe+jhlrBSnRn2CVLKeul
	 kCrGISXJ0xBXL2rVpSh9JN6WKZ0WPkiJh5mNGoMXhRB6FWMQ6aoEdpyeLrGDRPxP+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cODvGYgN;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F9C60A2607
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F9C60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cODvGYgN
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02f04a426so74771285ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942600; x=1796547400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
        b=cODvGYgNj6wFqBY3Dy/ol6jmQ9KoLXgwOsxjgWU3xbmsJDVBAe/Jeicn/XdNx7tMvu
         pwn6iRWD4jXV1/GaMo4NvivAbGgvoPt7RdtUEWr6jEInWSePlTpePjL7NuXc8bsi9SKq
         uzIrHdh9ybP88RQKUQgSoLULARL0nQ7LzdESEn9Vkyp8wKGTrYZfsnLPTmcpCpThyopL
         HYdY1aBsn0no6d8hdSVoN0RGCabEQp+z7NyeULVYR6uSkI1D65QEdsocwBLL9eSAo4c4
         5jFqZsryiCVcO83GLL9or60KVvZ8e5604sfgCRwcneuoH2ciwYRh8o8/WOEsNATzBb+H
         z1FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942600; x=1796547400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
        b=uFur/0DaA49SSoW4xJU4hgj7A997qTWMj2ge3p27O2Ey2Ir6gNtsdfpIJ9wLZvZyct
         W1ujCZZX3XnvEomQfWIqCfKTTS1Ab0HkbImaOpVGHZN9WroWlmxUSn53hVJtQPqk7MUp
         EPcaypmPAQ4X18v8fGsR+GKswF1oQ+mNOp9wjPgEYvKEsmOOk1W3QPShPm1cbSNsHYyt
         PgpPA7jQ1ZlWJNO1yVf205NV6ds7nQU093lRBRTo6JkejBeq+XjnSLzpIabHnw5irPoc
         F+lblYDbAHw0iMIj3czFtlDwLTl9EnX0cVHVpmA9zgCmJH6FI2fQN8sOelnTe7vgcG/O
         g+gw==
X-Forwarded-Encrypted: i=1; AL+hErFQkNJ1P8mX6wI8aG1fDbf6TDT0kU+bSlJ5ClC5zBxqsFV+9RQWFHtssxC47mIoVffqcIvjJZ+5NTHRtpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mJWThaxuJiLspzuMb1Q3ENV6PrjwBnJvP7neMoKtUwmCwjTNp
	nnRYBTvjmTxNK+021Hv0cx2zbxczBU49NCb9JxVjrUADOyHFYIPMtvEI
X-Gm-Gg: AZFdTZeewfSo4GdMu5Nc+UaZ0SXIDk7guvot8Ff67pWG0OaeSJTJaV+JBgQsFJNH07J
	K2pSwFZU4uJUKGh/4goe9rrcFgrLBLb5XwjZUTFW1CpSVo5r4h2KbDvorl4Z/C3gK8OOzd4KsOb
	m1E56GtBUHGm8OvjGjtjskUcjtLKuhQVY/FanrR2sgDDD6peZgboVxIfrOXwE9qr1p6I14Fau9U
	YMVu1sM2J+R64Usul+gQOS0X3oAN2UE1GzeOpJ3SH0a+uj2jZN1vzo/fMVytsQORg62PgKdw1/R
	yJj50nji1P1FFcRzEbsf6xEnQCGLAdUSvpL6EDysB+G1vkX4eBppsT8CAMx+AeOCNco0k0FmsPe
	92bSgjtsVUgvsYtURVV7KofEcUC5MDRo6/N+2c7lgZQ010ePBbEyUI/eepJz+nd+6WH51UyVxjM
	/q3e198wTAlh6Ll9zNBfIxphbHP5aI3SGaokkwZLNHbPw2guG3SLzjGP+XYi3siBJLuaQrtoLPy
	Q5jIsGtBa1Em8SPbY4ciFhmV5d0dx+JCFzfhUZuSMleXIFZzBIz7pxOy5PkX8z6F0TWOYSVXVXS
	z00LRe3MXK3Dj2MbwlNNny4eSKCVIE0Jv4rwYKrR/Dho0r2ZawjxItxjA417dIPj7NGs+OksMMA
	rr+bMMGhMEIJu0z/m26Oq0uo6au80jfI/4vAR/Afc2TrvKCm36MvSbYqkJQhg4RCDve8EbDssJ2
	lbsvq6
X-Received: by 2002:a17:902:d4c2:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f087995606mr250011155ad.44.1795942600273;
        Sun, 29 Nov 2026 00:56:40 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:39 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 6/8] scsi: be2iscsi: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:08 -0800
Message-ID: <20261129085612.22266-7-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. be_ctrl_init() passes it the DMA
address of the mailbox, a dma_addr_t. That compiles because PTR_ALIGN()
casts its argument to unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size.
With that change this line gets -Wint-to-pointer-cast and
-Wpointer-to-int-cast warnings on 32-bit kernels with a 64-bit
dma_addr_t (x86 with PAE, for example).

Use ALIGN(), which works in the type of its argument. There is no change
on 64-bit kernels. On a 32-bit kernel with a 64-bit dma_addr_t the old
form would drop the upper 32 bits of the address. I have not seen that
happen and did not try to trigger it: this is a cleanup and a
prerequisite for the PTR_ALIGN() change, not a fix for a reported
problem.

Compile tested only, including i386 allmodconfig, which has a 64-bit
dma_addr_t.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/scsi/be2iscsi/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa..4e1387a39 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -561,7 +561,7 @@ static int be_ctrl_init(struct beiscsi_hba *phba, struct pci_dev *pdev)
 
 	mbox_mem_align->size = sizeof(struct be_mcc_mailbox);
 	mbox_mem_align->va = PTR_ALIGN(mbox_mem_alloc->va, 16);
-	mbox_mem_align->dma = PTR_ALIGN(mbox_mem_alloc->dma, 16);
+	mbox_mem_align->dma = ALIGN(mbox_mem_alloc->dma, 16);
 	memset(mbox_mem_align->va, 0, sizeof(struct be_mcc_mailbox));
 	mutex_init(&ctrl->mbox_lock);
 	spin_lock_init(&phba->ctrl.mcc_lock);
-- 
2.43.0

