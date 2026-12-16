Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435094;
	b=w8ZksN3OeoOldFcc3B1mRnBdrMGaZVIS5Lqh4RTng7XqMuOIPeielJnzKlsd85YtmxJT
	 XKth+5z6w+cXN7ceW0Ejpcj3G3bx1jdSPmiEE+8ZFhhBoiJIwdC73XBj86MpHx5JRN20c
	 htHKxStz8WePAArETNfsNGt8LP0yQJS1FdWMbUFeVMwWXBKsGBan7xqy1zbpwEuRP8H+j
	 +/miGIc9MGy1mmDoj5XBPOPyditMDuOJ/BgDwL/bxCR5zNqXF3gZmaBFSw1F3/e2Fhghy
	 Io1YQuxLxgxGH0TFc1rNpIrQhwVdCmYTqZ6e44Acuj8aVG/rP1xJ6im66n7fRbT8h0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
	b=gOsGzzC6ON6rhJTmrtosPH59RMugHIHNNkKDVPQLcsPcBAh1aq+kKvyn7a9JLK0qcci4
	 pdy5+dUqs9q7nlzvqujU3nGfnF6gviwtKaPMnmkUZZw5l0qv3cx29yOxe2S7ezZKdxvbc
	 wywKhTiKys3Cet8cbDN4Ffky8cgz/+ZbZKlb2yFeOK791BtTQ4sbnVjzR7inv4D7kJZPr
	 YTaMzF/kD6JdQE7/RPCpdJzIRYNjpOwOMLJJY+cn3VwTL5bXhZLvVpRwcs4YXfgNS+c89
	 Yd8Gz0hPvDH+pTFZgt4tvAsw4xTtG/D5T/v+qOLbraCfv/btUkuiV5kWK0jndxcyXfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRIPqlfo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CC3606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRIPqlfo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490b7266f7bso174011f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435092; x=1798039892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
        b=HRIPqlfoR6GCh0PxDLpijg9CyxdsNnbGxLrQZE9ZU7NVp42X4OZ5UbNBuJ18RUxg5a
         1s+0OJXfo8O3SzIxzlfDiv1OUPlcNh9DukFW7DqMG/CCvhj0lwBvAljAbLUuNZ8FRqOT
         rDNeJ1bdHDMnFDQhF21wrhRpljrO1r1D0McUgka1kMVCI83WJPgjXavBnYaqJXDxgPUy
         ZHbsrz/wgVx1Rr5H6t1C3K5ynIUqRtcI7sEUKCN91+vpVX8Lx/gVjGiaNZAzaeh8TcDD
         rVleAxRolZhnOuhGqenF7CSUPQmHQoksKgWAnAftGa0gG/5DDNhwuJj7aAICiFceRWQq
         EG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435092; x=1798039892;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
        b=wlCHyluBzRxZDLrms8K7loJGizAXqrG0z2erUfDYlXlnbW0EoEZoV4V8d/y4Q4aZMv
         /cRRCZJ9ZYOtMhJeYKwB3dSrbQwKaha2A5kvNYl4kCN+ueqgb4gTF1494HjRK6M/b8l4
         kD/KcFEEhykJqiL+KMRz+qr1MJ+Aw5asM+vPgIf5m9SpW6ohE6Y8uJZOHIhfRpxO/9If
         lcUnjXTx8W3w46fS2IHdKc8c8Two7tnNNpgfiBKYNTM5LQ/WJ8KxoxeoSLrmonIrr69C
         otZUbR09iY107XsPa3ucvqJ+/o2RhF3MLF1omzHdcFsdSBqVh/7Epuir1ggbtLds7zta
         FjCQ==
X-Forwarded-Encrypted: i=1; AL+hErGbQ0KqDy+ZxnVa6eA6TP0qk9O3CQdjRvxL3nYxR+LAuni0eE41Cptz6Nr6UOcrc0bJEHrxc5k2xmVyl+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA36ClzT6R01+7JqZiIjEG77gITjvm9V4dFvkv2fFJsLkbtcJc
	d+P50cxx28rS4zkl1zZNl2xbt4/mW0ZXNcf4ZYD3nOU5KenSLXhQGjKm
X-Gm-Gg: AZFdTZf8E8bD2KbbT0kpsmjaMaJzlms8tFY9gF7P4JQiTuVGs53pot+buWhJXs4fyMw
	i4nmHXb6qltOjmofrEuwjiSaylDoE4/RUFfTyzhQITmMMQsQZ5f4Jxsya8wtvVLmd0cInmOFwxE
	i2qTYpbNpeUVNXg4ZhOr5q7SAQv3xVQW7luJRt/3BbHIVAkAWsiIRf0KZQolmFdIRuEw238xgo0
	eLX6MAFuRyhggPCZ0FHug1OjYIlipL4hEcgxYKWNABZlklUrUcLt65F0Ph6MgqKvFk8Anqe7Ogo
	RecQIN2DCSfCusdnEbIzn5zIOJcw25sBPUdTUSUNUJmjhDQMLeGvWvIGQKLxJDHqCoINxS1vXrh
	0LGuJKARRIs4Al+0sqwvbxXWNbgJy5+QoLw4G6d4iJiXqhU/IffBQRtyp6snkfDEWTSRPAES5B/
	/y0++XTNaB+MIvBte/71HL9qh78o/f2DE1lnTOUi/tYQj+zAEkXJn9dtsnf1F+7ZB4H9wJ+8oL9
	F6yd1QKoaEcw99XElhjghiCTfaZQzC3H4r8YeKLQzkUy3UjJGGhg8WUCNkSFrM1OEHCWFcS9A06
	L+h0EfSNgF8+eewTd7gGZL1egOtoIz2LFTWtvqB/ZXGOYvdFegQLqIUiyNUgdm8U8tXqb23k+TR
	Q9Ff4StqY+VAmEJzxq0uQ7dM4
X-Received: by 2002:a05:600d:82e1:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bd92cfd462mr46180975e9.1.1797435092332;
        Wed, 16 Dec 2026 07:31:32 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:31 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net v3 0/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Wed, 16 Dec 2026 18:31:24 +0300
Message-ID: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in the wrong flags word. Patch 2 fixes that.

With patch 2, nfcmrvl_bulk_complete() dereferences drv_data->priv on
every completion. Probe sets drv_data->priv only after the NFC device
is registered, so a bulk URB can complete while it is still NULL.
Patch 1 closes that window first.

Compile tested only, with W=1 and sparse.

Changes in v3:
- Patch 2: reworded the commit message after Sashiko review. It no
  longer claims to fix the state after a failed resume: RX stays
  stopped until reopen, as in btusb, and that is a separate issue.
  No code change.
- v2: https://lore.kernel.org/netdev/20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com/

Changes in v2:
- New patch 1: set drv_data->priv in nfcmrvl_usb_nci_open() before
  submitting bulk URBs. Sashiko pointed out that v1 widened this race.
- Patch 2: same code as v1; the changelog now explains why the
  dereference is safe.
- v1: https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

This series is independent of these nfcmrvl patches, and they apply
in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
  nfc: nfcmrvl: test NCI_RUNNING in priv->flags

 drivers/nfc/nfcmrvl/usb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.56.0

