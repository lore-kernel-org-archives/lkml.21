Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379106;
	b=p9JvtkJxTFxDnYXzFPpUgOOxBVPFYyBdaUqJdQv1FQHdGrB8zx++iW7i5bV2JJTmAZVv
	 axNRKYN/Ym9C5eNQRA5a35Jz9LX1PsjN6YTruCMVCxWYMVvNV2gsEF+hZDYAhLOTZfYi8
	 Rwr9YERmqzjqk+Sf5SSxJkF97qJ2OZw6n3H9fDjbcYiDIjHsagibAYJn1oGqg6sSESsH0
	 zvv/pc5f0L8BAY07ASV/633sw+hwxcLs9AOnJ7ma+b6zGcvTFNzSam1kMn+qTyp6ljPoF
	 oGYvVLMGBGRO/DXWp9dz54vpM0j6J4nXTRUACNvisW22kx6iHHiDHEP3SW6d1XXklBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9nyQ0d4U4XesNpQuoh0Z0jImaH4++wp5AQZbLlz7XFM=;
	b=DX2djeXQHGhUwz/iXaN1ltDF4OYQy2zcHZrrprws/3znY7j80noIHqlTUuXm3vz3mGsG
	 4wMBeGvzjKKkPtewDI3pxfZ5A0GdsupiPtRWv3Dwf9fK78HVoZzMihQALDp7G/bgxnLV4
	 S1dkmxu1AyR0KH3Y9UYiXinGiTvpVUNLixGKS/deHfM57TRjUNdnNYjSr04r8w5YZ4aq+
	 Q7DciH+YRGQVAMlDqjit9kzxsJWO2T/W6Z/NpA9nAwgF1ATSyNnmFyBsxE9KG8k8Imxjz
	 FR6eITh0mQgB9UtOlL2HJr1WF34WGzv+Ktb8mZLJVOIRi37MP+6cxGLCBg/nZxUErZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=LcEKD9rY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB7D606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB7D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=LcEKD9rY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so3352361eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379104; x=1797983904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nyQ0d4U4XesNpQuoh0Z0jImaH4++wp5AQZbLlz7XFM=;
        b=LcEKD9rY5T2GQ2vsvFuyoZUU2PtznU7VtrntsW412GQG6BNM2IWgfoQwC4uzamfTDT
         ne44snhwuBSwdSuhCifN8kJ5ZM6UNR/tEneTqUDW4v6g38i0gl7hsKOXyAwUWE1oCg0a
         RY6hMHRQDOWTBXy5ZV26SSTQKLOsli8PsfIuuho2ISYWrqFkxWoytc9h5n0C9mcvxqdg
         kQX9UBl3z248+BTgivJJIxBn5EjYbBiJ90lIwoP5af4/2xOpp4UBFCZuCXWu5ZeeQwze
         DkUji2E09UlpS7GYPYJMAsbehUeYunSGPJiktl5Ra5XbmpIw7iCQGOiiZR8Vn/+R/Lht
         cw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379104; x=1797983904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nyQ0d4U4XesNpQuoh0Z0jImaH4++wp5AQZbLlz7XFM=;
        b=16pSWWiAIEvNMNLftOlBhU7LoJQp4ghbbO/dHi2bpOCtY1eKdnd3HLdMT0h+W+0zz7
         tY5VTo7lmin2trHQgQHeo8F/OUPEesShFLV7Rg+5fk6vtruVCJQZDLjirZDA32CLtPUR
         1qxX19+s5P6/xOfqGSQY0vRTzHMia9YJcGhdWwSuW+zFFhYprLd5gCVmBHGdyypTRt5d
         1zfCFxw89aPFxfRXxcR0efaXfAojZL5NMADq2XrDu6z/PNUPvVaMIn5Ofl7BO2EoTmqF
         U2eTJdvlKNQymHoO5pqOnK5y45EL1RQ+NFlx9tORPdW+wh8uS2pPe7ShxE+A8r5TfqdX
         7DPA==
X-Gm-Message-State: AB4q+uGkFoWjGcZXRd+AfMfVXqN6kwtId4Eu4yeknIUbYoK47gCjjNKc
	4qKRG2/9AoyCRgx/jIxCu7bUDLaKzCLuLc/aiwi2IEKc43fxRPhfPtjW+hnz/CfpQ1U=
X-Gm-Gg: AZFdTZeHAHR1Cbcrrf8dAE2ErXpreWd07qOak+GAGOTeADcKlsI3tSDlC0T+npTHp8G
	S0YO9PY3FGKEcJ0HpjPo4XuVhwqaW/AVYpsmoZUGfv7IgUy7Og/dXAAoD1DtqiVAjeUP1RW1fmY
	XuiagtUbwv/xa8jjboY7LH1OK3ueYB8S4F5OqvyW38Frn/u7IiDJZ0UsUp4ksS2/pKnmlf/cVtW
	vV0ht5yt2bfqZ6+OdoewgWefUnpytODprM/JAVYxxnSsBMT+es85413pSPvsh40eNa43VZTym4J
	99z/TKUzS9IvDd5DlkRHyJYKNfccqIPOJ+pvP4QJVYsr2XsWvbfwGYzPKt0mODY+JmQGlaknxaL
	1DyxMdr1WxXV7yBzPP9lBi831X6ezgaiqKp6KRTF52FygxLLsABQxW5451gtBXStln0Mj88oTgB
	xVqxAf+fdSou6LiobjH6axmrs48Q4IHW3eAp+PIyvdSvq/9HJt3T0HNqc7EdhXcFWn+wmD39IxW
	kspmtzJn0A5VHi2g74WXH5Aw1nvH3QmfOLAxZa135uc9//ukwIz86xe1PC8vviBm1ntVkMobaPC
	sM1YAVSW4RF1A0v8pb3h2L73w6Uub2o/vFV/3BOUtsZ8eO6I0GAKpXJQZwCWHsL4IbspFoGXZ1E
	xkq/O+Ada+2M/AJ1wjtANqjA=
X-Received: by 2002:a05:693c:310f:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-38a573529c4mr421637eec.4.1797379104185;
        Tue, 15 Dec 2026 15:58:24 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:23 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>
Subject: [PATCH v2 0/3] NFSv4/pNFS: don't trust inode size from MDS while LAYOUTCOMMIT is outstanding
Date: Tue, 15 Dec 2026 23:58:14 +0000
Message-Id: <20261215235817.1045228-1-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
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

When a layout requires LAYOUTCOMMIT, the size reported by the MDS may stay
stale until the commit is processed. The client already keeps i_size
from shrinking while writes are outstanding. This series extends that
protection to an outstanding LAYOUTCOMMIT, and fixes two places where
the client loses track of a LAYOUTCOMMIT.

Patch 1 rejects smaller sizes while a LAYOUTCOMMIT is pending or in
flight.

Patch 2 takes the LAYOUTCOMMIT reply's attribute barrier before
NFS_INO_LAYOUTCOMMITTING is cleared. Otherwise a reply that is applied
late can override the attributes from a LAYOUTCOMMIT or GETATTR that
started after it.

Patch 3 defers a LAYOUTRETURN whose OLD_STATEID refresh fails because a
newer segment is busy. Today that return is treated as complete and the
pending LAYOUTCOMMIT is discarded.

Changes since v1:
- Split the nfs4_layoutcommit_release() change out of patch 1 into its
  own patch (2/3), as requested. It now moves only the attribute
  barrier ahead of pnfs_cleanup_layoutcommit(), not the whole attribute
  update.
- Rewrote the patch 1 changelog to describe the actual race (no
  truncate and no second client) and explain why
  nfs_wcc_update_inode() needs the check.
- Patch 3 is unchanged.

v1: https://lore.kernel.org/all/20261008222843.63319-1-lubao@everpuredata.com/

Lucheng Bao (3):
  NFSv4/pNFS: prevent i_size regression while layoutcommit is
    outstanding
  NFSv4/pNFS: take the LAYOUTCOMMIT attribute barrier before cleanup
  NFSv4/pNFS: defer LAYOUTRETURN after an unsuccessful OLD_STATEID
    refresh

 fs/nfs/inode.c    | 10 ++++++++--
 fs/nfs/nfs4proc.c | 13 +++++++++++--
 2 files changed, 19 insertions(+), 4 deletions(-)


base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
-- 
2.34.1

