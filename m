Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856136;
	b=UMgaB0pqA3CMNe53/zhmkwIxgDB6X8SMy+Qqd9Sr1gPZlP0fqdRLfRpVfRkvP/TZGIHT
	 Yz0vvL0ct8vXpnzbGjAyuUh7p/luRqiGTr8OmFGAlDRKx65fZpV3NDOW+zOCGMUsATj5n
	 EobUKm5J+r3rP83D187JVc+nMWbKWsM0Hne+RVhGDTY8OmoNwLMw0JvQ/yiCJshHpLjbx
	 pVGUQtepl3IknuhHn5Pa/zt1B9S6SNfmVzwBxQFZMBF+v3D8DKMJH4k8+0nFfQHG7J+iL
	 ulc+1gyNYvbMIQuhE4Dln9WQ+qh+/ixtZooi3aqz17vD5sv+3pw9Z4cwWFd2MZRPhbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aWR94msExeGlJdq1GMXUls1pBTEyojdll8mywWt1sT0=;
	b=wIvtdUEPtcQPuoHc4d7eYYBetFpptiiiG5CWKwZfbOh2+UZ0E6JlXTsAVQZEvo5xnWvC
	 B7sq/9a1I6c/KNw1Jc5mLnP6oYcUy8ZZ2KIT5uwZjyudfId8gmmrrO/3Bn8D+oIcK8wi1
	 yGHYDL0/fehyx8hnpCDXS2kVU8UMsq8rFU4kEvb83xvCJDTEcD68LN4AXG4qR6Q/mHF9Y
	 t0WIpAl7fPNyKI9VJ+SdpsEIniJ3xE8TUw5AkvJvjPxo8G0ykN+TpDivEwZcWtQ1LDV4h
	 7pJZVN4s5LgmMkYO9N9EhhlTaCp8omZQ3RAqDMfVlwCupTDjCCEX3vuQ36glCzAIG0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Ev8J4swG;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667D1606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 02:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Ev8J4swG
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so12142595c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 18:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798856134; x=1799460934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWR94msExeGlJdq1GMXUls1pBTEyojdll8mywWt1sT0=;
        b=Ev8J4swG0l9r0X6zT+gEe1iwWo6xbvgDmZIdNUhooavgETSVRT4pqbNE8OdRAYamUn
         78Tb/KJKM82B+SqzI8DGgR2oSQ1pMA4NbdrFa8PYsukgs02JuWdqplsNyF7zARXnFsfy
         iJKtsXhHJJDrJa+CFy6O+fedZwpPe4GN4fxGw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856134; x=1799460934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aWR94msExeGlJdq1GMXUls1pBTEyojdll8mywWt1sT0=;
        b=1mOCTpXOp02MraY6SUeAMv02HvqUQFvl6RxcWgMQ1haksGK+O2bStQoGtL4zG/85ni
         h2cl1UfNElONgeykawzAz5CWHYwqNXgjrGwMwUGMnjhyTbquCXdcymqB+JhPsrwJKRgW
         5qIbQYUtSf60B868ACAcejpri0AbcgoFJYqIUO3cUDdcdwTeceB0UUWh6Xa0RD4YJMDo
         CNe0P06JZT1he90tYdPWJ+QZLb/U6zH8ShBcpLcYkmCAGPv9vRyvdqeLpiD57+jHANDp
         3LAMtXXk4M/CCP7OEPhsR7QuKztK3QV+kx4/JZ/NCj3rJDNicNarGqT0bEnPXNqpLrgL
         2W6w==
X-Forwarded-Encrypted: i=1; AL+hErEf2rC9aeAV90T5lHBkXa3kgw4rTThHZ38zhUe/cWFebw8BKzLxDeH1tTa6huAiN6XzjvX/LcKdW5Wh4PI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9M3ejdpK4QT+VDcOAeZ9Nmcs+yiP7XhOuMSOA0mGpy/nWW2Kx
	5DcetZOTYjzsF522vrUV1yMpCyG+UZIaKp/W4oxaQKRz6l1Yts+rorOzmZec9JYUAxo=
X-Gm-Gg: AZFdTZcFwvRaLIRu9Xy8hFA/perggVU/w6RusBtqdbmGaLUsPFw1BHrDWDWuzTEnMnU
	1FlNYY4QyyiEVJZGi6CH82tK3cPqe26ohHkaU8jwaMbGQk4FZ6qwhc3FY6u0Leh9uTHTNoJGOA/
	6XlgErmirq/mEWMyVp4q4WDXUufZtcGzyM4KM20LrsiAmk9G+j7+9ktXhQ5afDYdDmgrOWPvEx/
	zSFv37/SDJNmATQkF0QkVPWThFLRsfsNU8xkudvAExEUwgd/foe0KvATkXYru/PedLUmUNqfbRQ
	v/3ITYQqGDFY7U3MjD9ziVUXrM7Ci7QdFOdm7e2vSFyvZC+kXMWRXWlDrWT8apHglbm40DGghLz
	Y1xmQt+3pMkaLEDSVsK1tSxIkTNcQbjGDpWq/Er4Xdt5FHV2NBC2bacX8XX8dHlNioWadosCyL0
	eIe5LEkbVW+JN1lUNgvC+9w99Pr4d5b7C64X20wPa5ng9ZQlRRkbVZG+jM4WW0byG/izcHEmf6a
	Tlcw93B/7idqNqKSROKSHQEdvlcUt7mZ7buJhdvfKPxIUesjbmTfqcPFJYLRKT+OTMtKX9q0tgR
	Xs1eRCyS6XJ01FWIftiLhwIailsjWxxiaklmnogygjg6Ss71tgoxTLYOnKNe
X-Received: by 2002:a05:7022:e887:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1c9b98bdc98mr42490320c88.25.1798856134224;
        Fri, 01 Jan 2027 18:15:34 -0800 (PST)
Received: from shiro ([2400:4162:2428:2ffe:3d51:7e1:6575:5f6])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c1601896besm116514787c88.12.2027.01.01.18.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:15:33 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: dsterba@suse.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] affs: Allow splice to write to a file
Date: Sat,  2 Jan 2027 11:15:29 +0900
Message-ID: <20270102021529.1437843-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Currently using spice() or sendfile() on an affs filesystem fails.
Use iter_file_splice_write() to allow that to work.

Tested against real affs filesystems from AmigaOS 3.1.4 on an actual
Amiga. My homebrew "cp" command that I use to copy kernels into my
affs boot partition uses sendfile().

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 fs/affs/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..662d3a0b8482 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1009,6 +1009,7 @@ const struct file_operations affs_file_operations = {
 	.release	= affs_file_release,
 	.fsync		= affs_file_fsync,
 	.splice_read	= filemap_splice_read,
+	.splice_write	= iter_file_splice_write,
 	.setlease	= generic_setlease,
 };
 
-- 
2.55.0

