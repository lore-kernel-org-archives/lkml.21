Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237258;
	b=UOPwgFWtXByzLTGIZSywjO5F0QAiqGVLrke2N/Fz6eVhDC+aAIG3JtaWyGHA18SvxYzl
	 oDaM4tSdybd8NRAM3ayrDLC7yLJw5ouKwTXL56IbQIjBTGOj01ijJZGRB+eOkD9u3ezrx
	 Iu4TQ4D8CrTtBVYnqPC474r6xjX2yycbc4K4wyF1RGHbkfqq2AZ5aKKRTwqFA3Gbz5rYg
	 QnDUqt1EEzIT89iloMY0kx22QfcXVI6CM9DJsn8fDWKpx8borfZIYKk2uWsNXGVNYzunU
	 u0gXdC3LgbnWxYJlzbCZwL4BgPFLkN0vHgFkWy/kus5spb2/557iI7KoU69ccApBtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
	b=nYBYAr9K5s3bl8DVq5npBP5NF+LhRRj4Wm+gzQKbkaaX4I4wrYbr+WKQhgWGIDkttMy6
	 xVkCsH31WzcvxiXH9cZNTmjEfp5O8r8rc/OiOSrBk48RvSL3yIenijZvQcdeHd6akp+0u
	 Rx1tDLuucd9AD+FUiMfCtIaiL23+wGx7O298VlYbG5Rs+xIqfxOrskTHDz2j+xAw+G4KP
	 5cgDEK6ZepBUXBNkOpp0b64goWvbL3HChTF0PRwozD7qP0n9Mktf1RT4GNypwgbWkNFaR
	 xEphdbpG8jH4tENhCLPU4fhvoUgXHsMunedg9KLoS6umdu2HEBmDKGmUo92tq4MIQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGXCNQPi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A8E606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A8E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGXCNQPi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso4640992eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237256; x=1797842056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
        b=qGXCNQPiGmcBkJK6lPoqu5Ko1QahsHSN/mRlb/Qr0qaPzzmIvaje9+QsOjUbc4fUt1
         JnjvDu0397bF0iI+WSkHPXh9roHstAc7vAtoWmHMjk23VNxgA3p6djWxvQ3MPCRavudO
         4Fu10ycsex/g7i02pcKnvvV56dAYa5PkP0oQ88fBxc81NyqUBYzWjNFEDo+JX4S2Ae7o
         InyGJKZyRNeTZ7PXhxFlzVaYu8toMcaNXQt1o9cK0qc6myMytkKdAHk4mMRPoQ5yirwZ
         VdXE5SCHwyhYrrkytZIaMc3oC5wtZ7Au28AbclIU7GixpKbATExOvP1qyrbqe925Q8lb
         FZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237256; x=1797842056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
        b=YdXriTczZR433Z6PAPcVuh3yuSYOEPEmYqt4UL+6gP9lvU5XA9zvJJf3F+xlEscWcd
         TcMYs2wLgqI4B+TnhshIuMKFdcCtYxg8n3scEy673sU76srkWYpUjXx6bKwaWf/9YVfH
         p23tt6yukcVvHdm88cLswWOHQJkwEd4fI535uaFWc7K1mgOFSsVA/pYAOeR0AWwTUuLT
         2Rlhev6c3qj2inhuu+d3gpTztlgJKik14fjOlIiGRg5uxYF1YaU03qugj3cuhaO8Mnxi
         Y9A7Ug80D7o5x0WnWKqALijjBQz2JQfJ1SbFdFQVvGCVcrkf9SjmFQredLphRbRt+owe
         oDhA==
X-Forwarded-Encrypted: i=1; AL+hErHVvWp7yLdObKzVLLaGkJ/MNuf1+k0IbBYMIiktAdt2UA806Ij/ulMZ1QND/BnCinup4p2YJtUyB5gBCZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW/AdMaTBEbnVP0/mPql0OlXSUftUUhAA0ppra7x00TtFMWURF
	nMZMC2wr0wTqsYa2z1TH/WXy2RCbMWb2KXUIFQSGY2GmT1UAfmvfySXI
X-Gm-Gg: AZFdTZfBwyZ1XFUFkWoxLFHXy2TkXOReITR+KEebvDSZkGuAQ0PGbqqZHeYeCapPR+z
	paM/BKfb05Qd98LelriSh68g9vpXL/irtlg6cxN+BB5QGk5eL6rY5r+FRJ0/L+tHmmbisEfPNI1
	uv066E+BAc+klxPVOHCfoY84dSP6VyO2/txthDbPny7hcUZ4503j1X6oeRnkIVaLzJf6wyvupDH
	yvPNqQbmtIUmt8ubbKxppig7MhWwYGUCwYwgEfA+pAnAxBZTI0JAgJGZR9iGxt95EpOOacdNvwu
	fYoZVYdrGp0nwb5rzjlX4mgUrsCQpKl9gS0bOyPrN4KA3V9xEd5QhVWw2yppltbIF6kNxSy1zKA
	F5YFr1cJTQUTJOeGHIjuGElultB8mW76lICdrNrfvwwXDDvzULZIqoD6hicOp7+yFjFkaNLzp5Q
	2SdgEHLdyMXZ7JOQcM1pRyzKhT3EsW61gidtwLCxVINP1n4u/PB7LlTO7dEJwVRRv/SDCb0+qSz
	mHEkkOUsaOxDJBYPWWXHLtu9xK5Cf5Fh9IO+6eh87OjSykq/V0nLDc1/OnJFioXr41nbcOhSlv8
	zKORYsELsldmuVoBHwZd1YxgrQ==
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr6478330eec.13.1797237256033;
        Mon, 14 Dec 2026 00:34:16 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm27450492eec.25.2026.12.14.00.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:15 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: qedi: Fix double host removal on iscsi_host_add() failure
Date: Mon, 14 Dec 2026 16:34:08 +0800
Message-ID: <20261214083408.3846488-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In __qedi_probe(), when iscsi_host_add() fails it jumps to remove_host,
which calls iscsi_host_remove(qedi->shost, false).  However,
iscsi_host_add() transitions shost->shost_state to SHOST_RUNNING via
scsi_add_host_with_dma() before device_add(&shost->shost_dev) fails and
undoes scsi_add_host_with_dma() internally.

Calling iscsi_host_remove() afterward drops the blk_mq_tag_set and host
references a second time, triggering a refcount underflow warning and a
null pointer dereference in device_del() when scsi_remove_host() runs on
the already cleaned-up Scsi_Host:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:37 at refcount_warn_saturate
  Call Trace:
   scsi_remove_host
   iscsi_host_remove
   __qedi_probe
  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: device_del

Jump to a dedicated dbg_host_exit label before iscsi_host_remove() when
iscsi_host_add() fails so only debugfs teardown and host freeing run.

Fixes: ace7f46ba5fd ("scsi: qedi: Add QLogic FastLinQ offload iSCSI driver framework.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/scsi/qedi/qedi_main.o` (0 warnings).
  Reproduced the refcount underflow and KASAN null-ptr-deref in QEMU using
  a probe harness failing device_add() inside scsi_add_host_with_dma(),
  and verified 10/10 iterations pass cleanly with this patch.
 drivers/scsi/qedi/qedi_main.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/qedi/qedi_main.c b/drivers/scsi/qedi/qedi_main.c
index f394fcbb97e..b76e2cc7a95 100644
--- a/drivers/scsi/qedi/qedi_main.c
+++ b/drivers/scsi/qedi/qedi_main.c
@@ -2714,7 +2714,7 @@ static int __qedi_probe(struct pci_dev *pdev, int mode)
 			QEDI_ERR(&qedi->dbg_ctx,
 				 "Could not add iscsi host\n");
 			rc = -ENOMEM;
-			goto remove_host;
+			goto dbg_host_exit;
 		}
 
 		/* Allocate uio buffers */
@@ -2802,10 +2802,11 @@ static int __qedi_probe(struct pci_dev *pdev, int mode)
 free_uio:
 	qedi_free_uio(qedi->udev);
 remove_host:
+	iscsi_host_remove(qedi->shost, false);
+dbg_host_exit:
 #ifdef CONFIG_DEBUG_FS
 	qedi_dbg_host_exit(&qedi->dbg_ctx);
 #endif
-	iscsi_host_remove(qedi->shost, false);
 stop_iscsi_func:
 	qedi_ops->stop(qedi->cdev);
 stop_slowpath:
-- 
2.53.0

