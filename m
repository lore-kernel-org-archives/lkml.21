Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072103;
	b=mX1PqNXGmnHLpOXIj+VExTo10PdEliICVV4n8+XNA5XKedVGS7T+ajQfFaYsdzdaZBA2
	 SpXsJ3KRlQLkte/reIHWp1IQAdsX9J/7ouKpL8ccjxsyBrwTLi25ee4+cvdndOkqzxRms
	 RueE/UCHDosPFq1fAioSm1fAHHP2PxqNEySWMRlIc/UtuEqULM7HBWlwP24/7lvw63uDV
	 1BD26jr8fZM7W8tT+iPVJw3UMM/G3niUKXiJfpYB3L9v+PpnTXDmkjoTpRNoOvrGbK5NR
	 Q2DMyuHXMD9+tUPmCoXl145dVMSxXZWPJwB9AvX1t/RNdVRcFPKDRkGWGPJaBRutIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
	b=yB4JZ5fWOsNDEYg9vfYL0MgZwu5h/Q81iQZ5qECD+sRDIDV9nu7lcK5XzTWSf5oGz+Rr
	 zJ4Fh1aaJTX2ZYomibEmruP/Hs8AfTChkORQLF4RLM1coQrmgubY4UgI4b37fqyW6QdFK
	 darj5VmmC7lB1HMdTAEEIiGbDd+JpECdRgTo6Wzf20SQgbmPkC1iMJPMBKCdmu89FWjXb
	 Iwczw65xDJ2m9x5+aXhraf3acj4bkBmWSTfTPhCaSwrYPwtnZnsZ4R7P95IzDDY5ofkUQ
	 jcSC2/gdEDlMfYOvWrmgsfJ4+w2lGoQ9UZz6n7L8Fvcu6B/1JQoStVgM2ZP3ie1oFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nPyEe/Fv";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1A6606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nPyEe/Fv
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so1009612f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072101; x=1797676901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
        b=nPyEe/FvXR8L+J1DrPx0yAarIv7tNjB2sFJ6zD0sfJwkSvQeNxSUeWElwtCwcsOgC7
         oFQ0MJGsoUWpS83yyWXixbHJ/x3C5D8phQ6VMMNH3m/pd0Wls8vj9Kf8pyVQ8WkaEhPH
         A8gJFICiloqBIIq/WCVEbF9XhtR9bwjWPSr+eapHR+QCHFqvEP9YUplifGjnXa/e9V0U
         h9OQ/sYvUDMK2vHopTzYa8GsrzULl34DKZ+vQKJ/DiNL6iZWEisC8boJezkAdbXo+rjm
         fqfl/R5ysG+naqJlhZD+k+9H2DbOMlm7lwwLKYEjvFwFxKahKRtrEyibMrt8moj08EQ0
         CtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072101; x=1797676901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
        b=FxLkZsq71jA1r1zNVu+hB0GwYGZlIfxCODaO8ELWZrSyiYPHQg+EEizuJ8OJFb7F0F
         uQTdCKIj7lH2BhTf3fZnA3eGoqu9DCVzTc//eVAS12CkMRFniZ7tW2mywAarzVC5xnhY
         ejU/n5+PEyod1iKpG0yksiiYQvZQN6EWkkAY83RsGvIC81uFHAjGduq/m9JfccpXdpfG
         c69Jn6AfnMUq1NhsncJCAyEvXayQqaRGqy7usgwTdCkMhOokDhy/YcvUM6YO2yqt2Pe0
         oLmbtrnve3vEmmPHOj1PnG3K290t9tGu6iBgYtjh2YgdE/zMjZbKhw4WxkekH2CuR1EM
         ff3w==
X-Forwarded-Encrypted: i=1; AL+hErGQOY1crgJ+e/5s5CKEheOGS9cmNNsdDEvG9OchEgq/PG2Fv3RC+su7xeUVRHLT6H0rqykZINd9y/li7/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfLzMu35pEYJ31sHKv5UXTEame7mBEVAt8o697fTYxw/QAFR4+
	4hW9OmLZNalyLo9c3BmbdQuID3i3akgcUvFd7ViL5v1jdcj5xw6vEf/HS+RbcJNX
X-Gm-Gg: AZFdTZdjGhiT4rJMt5wZPoWDrcRdfadjxq90NFPyvIYtQNBlqBrwGMxjCGT+g5LDTeZ
	trHPIn5s3dUF6Xnje//SwcKW1lRiAZyGl+gAeEEpGHIHEA+3fxiElYsvlO93BUvQmBZohvgTPBC
	ZOOL7ct7JHN5dne06aqAQTgJBxdh57jIfroOx9uM4RTX9XiRQNTos0T+jpnvFXhNb5zNT3A48N3
	fvrsbQVPshi6sa3blyQh6r+qNwor4Ngwb4Ap/ogrLTSbHTWI7AOnjSS/5F3UgK5mfcgrJYd/YB2
	j9Bg1D8MhCObJuvjSDhzPGEYwF/z8yR76xNLjWkgDGNTq7Z++f3Z0Hjg68QZlicRohzSkM+AJ33
	dyfugEgwkfVex7XPfH7j3T+1EwGmwSyBijKBc9G/h+AP+hhkFa1GPfEkkL2UZ4VLkcZoREBSpZI
	bXqCVVAYWD69WQU1EK4bJ/qWncjHluwMWujH+ADkIDnhRGDwwEkBmIWh9omJGTwDu6sLdYa1/a4
	tA1hIEMcZIg9mVJhm86SPhr2AvTje3uy3o/N4khF6bbpjxjL7QPqz2rbEmrNnhd2Jiv7yD8ycIg
	UZ+3Bwg5KmmR5VtdNvcs+wQsAhknojePA3aun2Duqtya+RxJVqIoBNOaicQumyUF7h7KybNFV2t
	JxBlcmh4o3iWGmC73Zo23MyTOzHOTRGum6BtH1XsU6CQsRjCyfYyPpfzveRu6joI=
X-Received: by 2002:a5d:5d0c:0:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4e55a8cecfamr1200259f8f.16.1797072101183;
        Sat, 12 Dec 2026 02:41:41 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm13762057f8f.36.2026.12.12.02.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:40 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	yangguikun19@qq.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kovalev@altlinux.org,
	brauner@kernel.org,
	cengiz.can@canonical.com,
	Ozgun Kultekin <ozgunkultekin@gmail.com>
Subject: [PATCH v6 0/4] hfs/hfsplus: pass the key buffer size to hfs_bnode_read_key()
Date: Sat, 12 Dec 2026 13:41:33 +0300
Message-ID: <20261212104137.78568-1-ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127045416.1160-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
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

Changes in v6, following Viacheslav's review of v5:

- 4/4 makes hfs_bnode_read_key() return -EINVAL on an invalid length
  instead of zeroing the key and returning void. Every caller checks the
  result and hfs_brec_insert(), hfs_brec_remove(), and
  hfs_brec_update_parent() propagate it. The extents insertion path no
  longer discards the error either.

- The ineffective key_len < 1 check is removed. key_len includes the
  two-byte key_len field and is at least 2. Short keys are valid in
  index nodes, so this common helper cannot impose a catalog-key
  minimum.

- The original comments in struct hfs_find_data are restored and
  key_capacity has no comment, as requested.

The code in the first three patches is unchanged from v5. Their old
per-patch revision notes are omitted from this series.

Ozgun Kultekin (4):
  hfsplus: pass the key buffer size to hfs_bnode_read_key()
  hfs: pass the key buffer size to hfs_bnode_read_key()
  hfs/hfsplus: name the node descriptor size and the first record offset
  hfsplus: stop after rejecting an invalid B-tree key

 fs/hfs/bfind.c             | 15 ++++++-
 fs/hfs/bnode.c             |  9 ++--
 fs/hfs/brec.c              | 49 +++++++++++++--------
 fs/hfs/btree.c             |  9 ++--
 fs/hfs/btree.h             |  4 +-
 fs/hfsplus/bfind.c         | 11 ++++-
 fs/hfsplus/bnode.c         | 11 ++---
 fs/hfsplus/brec.c          | 89 ++++++++++++++++++++++++++------------
 fs/hfsplus/btree.c         |  9 ++--
 fs/hfsplus/extents.c       |  6 ++-
 fs/hfsplus/hfsplus_fs.h    | 12 ++---
 fs/hfsplus/xattr.c         |  8 ++--
 include/linux/hfs_common.h |  6 +++
 13 files changed, 158 insertions(+), 80 deletions(-)


base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
-- 
2.39.5

