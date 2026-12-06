Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572383;
	b=JYgixnxvZEAfwGv8gRKSR2/kZQqMw4cagXnViuwUziNGQJrZBGwbwZjUKODUXBoY41ZW
	 eUwHQU9zFGdKpIKeAOuYfJ8tVmwG0iV2Zgue/adVSxZcnioDsbo/TiaBbM68wqBiEAdp8
	 P0mOA+zD7GIl5McXqX+bNaHEwNiI2B3CUp4P2C0uVP8GAEVVvosu/2qJXztLUX540jgSF
	 BThg3rzNfQlt6nG3GtDo6YRLP3l9GtRJtdq0ehtYu38aM61MAKf5el7AC8g4azV6wtQUR
	 TzXaFe9mauLWZ20XDSV8x7vZSKZr+Dijp/SZaCHARbjT9R8Shkm1vfj5//p9z+YctCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q2syUk27bw0Iqh2zByKANcvWmaWuWOA+76JnxQmab24=;
	b=YN4C35Vpwws/RYctnq4m4SZgIlunv3OwvOrMqszSu38jsVHK/YzWmXU/hz4/SeLv/Ztv
	 7uvFecgaEylkhtVG6mR4XpifAZxdyiyt9Z9RCJZqrWkSCN88DZGk1XkFzm4JZ3MsMf1p8
	 lHdQGQakDXwI8eaRwTVvkLWadq0EKrIAQ1wguO1jKeMOOqIbksDBRY/F+EEPU/7X3xO4r
	 W9QfGdONFbQfrhJAYSY6X0kcjMJ4W+e0hcgvwiuXD9AZcSOBzIOreOXDw3FuIJJN6H4MD
	 iVsTq66gA0tS2tuba+yK8R7Kh0kmlCx83XFJFUdHx4DfZ1PzLv3Aeom/hydFvPwSfyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Fgb38Mc;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F412606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F412606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Fgb38Mc
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b26e33645fso71773c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572382; x=1797177182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2syUk27bw0Iqh2zByKANcvWmaWuWOA+76JnxQmab24=;
        b=0Fgb38Mc8UtkJmOBWrb8LcISdL88pDTADr0OiR11bPWk5LP35q++8LX8exR+AJH+aO
         C2k0rGM61okJ2BkfcW+785drBtUligcZXwmKLlpgJDxlauDo6M5Cx9jrmye6bI60DZ8O
         gzK8qlL9xbzNminxgwCpm3EqqUBOJAT+XrsC6EshiCSABUSjtDHXwuP7NONlMMXmWBOB
         jn4LLEmze39YzyETKisO0SLt4P7yjDxX5Sp4+o9y5SSobOiWpNJb+KHOr6v5mvf6YKxJ
         0a5NT65/xzTrI3rwOrpN2UNFxZUkB5UziHMl2W3Gpnnugdtgj87XESAMY3J4JMgy15Cz
         Yc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572382; x=1797177182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2syUk27bw0Iqh2zByKANcvWmaWuWOA+76JnxQmab24=;
        b=o7xipDh6Uu9H2JD/l81kRsJmwmeKRjZdYRXxyIg3Dggy6joRWWRkq4ucfh61QQsq07
         MAQvNQ4NRpnO+k4Owfd4f7qtn+Wuv90bXOtANylXgTlEEwNSqfwO8s45m+vtvVNZ4oCx
         As0ZzZK5A4rsPkot+JxZb3eVy+zf8yWlHXWwdZdLe2Mgv5G1gCzp77qwjwmx40pnA80t
         Z2QpN7sH0ROmvL/BV9I31nHPFK3rpsGjWUZ1XE67w6VMPrPyLmjVnAlUJ9nAkEZNulB2
         nX1a/q93PbxZMq1ILABQXYl6wpc8m2vxfa++lol0Q3kdjn62mSCIQXCLeBfOvyXKiDNF
         UDpQ==
X-Forwarded-Encrypted: i=1; AL+hErFPJjCFzgoEu/iIV4MEiFE68rER7uK9QpyhhB9KCuUmvWfbIafnQbYvtqFT/Q2PJx/98ojqkKuMuVf4fBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Low/LgE2UDiTcwk/RpqBAn6fbE2NdgahmKSQkBPD75aksvBT/
	9WSw1ZX3ipsDRHY9oIRgKPr9wo2BID/nfMQNDHAqZQrRzeE/QSE/rKFh
X-Gm-Gg: AZFdTZfYkk7LW9XifoA9k/Rtid4d86K/bjm3yETJM3ACpxb55QpLOhpoklX+4Ppcxfu
	2fp1p4IsaFNnqe28MXRtSMqOdBQIDDWF6g2dBLCtHjRa0nRNbh9sfagVI0oCJyY/qk94FeTtxCR
	RSilMqoidojTLlpesAP7UKySE8cC3MJ3BZx4Sv9CPWoAi85ESssCdnhX6/fNcfg4+DxDgucnPO5
	+SPLWEdpvYJkN/8RvPb1ztcuJxky6H7Ybrmk+Bh6duSYfmqhjxnk8CX691YEVUx/MXYWn5tDXcy
	gyaIQEzxW0DytM6VNWo9RtI+KSJ8h0FOOvwgo6o9rwpaBMTJo9czPORfBSF3kyLodOQQS8M27F4
	4P5NoDPhfaUoYECPnjpyOOvzDStZNqKyMB5VoleH66hbGdg+ch4r/hosSmT3NnBZoD3DG0B1eqD
	4CN0lBN1tFH5e14NjEkCN4pSLk1PJG/7ZwigC3D1kNBtvyx0m1isOV3oFuZk1137xMvdlhBe3oY
	CSR1V2kQ0yehj3roP9YrITFKlzOkXnCPJFweyYTia8o99HUDZxMAKid2S0tYsSbELT18SwcJ/xV
	8g3T/uJL/ZeH13lNeqw3lsF2kdShx3kl8/fT/f8FUQhSqXAzNw591gC83bXllvVgIRjuWJucFBn
	k++D6zxooCVZIpQhlrKHYRTED8P/9PCpAA4Fk4v3Y
X-Received: by 2002:a05:7022:286:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b5d70c728amr6643217c88.3.1796572382234;
        Sun, 06 Dec 2026 07:53:02 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm26652715c88.2.2026.12.06.07.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:53:01 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 0/2] ksmbd: refuse to overwrite append-only files
Date: Sun,  6 Dec 2026 15:52:52 +0000
Message-ID: <20261206155254.47001-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Patch 2 is the append-only fix that was posted as a single patch up to
v3. Patch 1 is new.

Patch 1 fixes a MAXIMUM_ALLOWED open that gets FILE_EXECUTE for a file
the user may execute but not read. The handle is opened O_RDONLY without
a permission check and a READ on it returns the data. It was found while
looking at the case reported for v3 of patch 2. The two patches do not
depend on each other.

Changes in v4:
- New patch 1.
- Patch 2 drops FILE_EXECUTE together with the write rights of a
  MAXIMUM_ALLOWED open that has no read access. The details are in the
  patch.

v3: https://lore.kernel.org/linux-cifs/20261204211104.93304-1-dennylin0707@gmail.com/

Hungyu Lin (2):
  ksmbd: require read permission for FILE_EXECUTE in maximal access
  ksmbd: refuse to open an append-only file for writing without O_APPEND

 fs/smb/server/smb2pdu.c | 28 ++++++++++++++++++++++++++++
 fs/smb/server/vfs.c     |  3 ++-
 2 files changed, 30 insertions(+), 1 deletion(-)

-- 
2.43.0

