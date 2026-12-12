Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095498;
	b=n+W5mJH3aTXyguaoF2DoytI8gAVkWlg6zZ7xFW4wrnFD1YtfAVwd8ef3VV5r0y+8j7ft
	 7bEKBjcFlxlXl9dTDT+HrXl4DYkDOobUJR29sbmfNIIHnTB+qQmLb1skZBC674cRXvbKu
	 EtbnK4B/K8TBPV4CUhfIvHJi6lqZkBLV9KgTXJ0r/ADyqwSpU3wyvf9FP/gJ1tFBkBkHp
	 hHAhC9jA/xMPsIbDJpd5iBlUgesjsITF5AzJGngs42l77W3DL5aXMtqLTIGjYKi/EEqgf
	 HosF9pLuwoUPxMsr2mBMFm/M3A7rE07NCCJYPjqXSUqv4eTUXM1ZF2OGYH6judPNKWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=njehk9TZSEKr1pC4HJ1adal92ieMtm0Rnl56QvphWjQ=;
	b=d0Krqk98Zv3WYJDVxuUVX+RmRapf3MHm+ws/26xEa+rcIPCaPhqUzIRKlpn2RlgjJYnx
	 yxpSUYOTpNVUqtE42iOb0UooePqiOoMpAMdshVSVAQJh62ehdUdPsqzs0YKxmpV5AWSkJ
	 kuQ/lbh91S2bVs0IlmzbDEQ1b6lgXeHTqyuXkzLp4LAFLosCYy7F4unxNJkXHDf6PIK56
	 N2cJ1l4yuU5MWQV67nk8z3xL8dqvR12xtrsyFWd2U+kimyvlN+6hdX8o/0SVOwmoqE8oT
	 CkE+QPJm3dAyvsqkah3QHSIsZkIlPhW8wlWLU4TYPmkTENlh70R4abI8P2IaWm1S9AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOARxysl;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6282E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6282E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOARxysl
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so3031458eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095497; x=1797700297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=njehk9TZSEKr1pC4HJ1adal92ieMtm0Rnl56QvphWjQ=;
        b=GOARxyslnnNZYtChcrJDEYiTcCuc8hxv/2+p5Sm86XtM6FVWUJTBhXBDDl6QOd+tw9
         jADFU+1Th9mhj2CnT1ydflz3b/+ToU2Acr1Fy7T43nsoLvBsPUJCNbS8YQyPJYbGhlOe
         Dl+SnKoGE5iaOq/Y6bSxXVhlW9po1p8FckmUMfXBSXVYjMjtxLt98INx7O8ad9cgwi8k
         xygmg94scCHvlXi4qezSJ7k8qK8dQDxHPjum9R3tBpMGv1Z7rH7cA8l/5miq0IiYu+cI
         onSRHWShypMMd8rG7+nGJTQeIz7VVT/pkasjVTEiw3DLHAPV1bQnMWD08npBBxCYMnDx
         GNiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095497; x=1797700297;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njehk9TZSEKr1pC4HJ1adal92ieMtm0Rnl56QvphWjQ=;
        b=bdsU/9xomzhJ8J0jQkHp1AfKtzUraABuRVLrO+fpwd9NRxZHeImzy1Z57xqH8jHRDv
         lqNZsWhvlMeuscCN8FANnL14u3YJ/naIPs8nHxAJHJ+3JPh5zCEZaXfDFMa5FTpsSAgW
         JwJwd5aT2S7/++MBSX2w1NzqQz2NaOILZ3llpjnfb1so3mvITtTWw66qF+3+agcj9yt6
         F2M8vDgMzeUhmeCl/KGuX/oMwLbnDALZip+vFcOWdKIijsvbj8XTDdB6ax7pQhrO2a81
         0I/rGMa/dsu2Niz9HZqmue5lgODr+do82OYXGb49F6NNIqAfH6iGC0TY5nhgZ9D/3g28
         Iweg==
X-Forwarded-Encrypted: i=1; AL+hErE6QMFqXzEmy8y4WCUHEFw6MtvRPMoVDeh8+WZLX2TSvfMce3SVseUsYsEHyV6hVnMOhHXJ3PTbjbwjtTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Sc5B/QiGGuzKs6d9mK/DCJzcpKGqYDsO6YDtgcmzUujhfJfc
	LlrDJtayYEbt3z5kDyynnW7YL1OU7fLoAV6N/ceSiPQSZACGr2ZQFIlx
X-Gm-Gg: AZFdTZczc2eIFPSYk7iE2W3YTcpESo9JS2fhgbhWyuw6PkkNlpY270z6jyVNb9I+JI0
	Vn9TMjxjx8Dgjn5YsbC++7amuFEvHUXhaUgxu8fK2BNLAyZE0v50DVOMMdvKJxgLUHi168ugEJY
	3Pfo+q5l4vym0+E/E+y2cLGgqGpvv6SqMvD68wEH0r8QebdTeHCtYK5eeLxHUDdV8sdef+k7rzh
	IMm5qY27Ht8hUU78nIesnjyo9WqCa4WSrD72ZzTKYIxdNgUFJ5nz9lfuZyDmyvae9wCQcGcFYvJ
	52NxfzcD0p1S5JZqVeT4tXkRdaEInSnt+yzHSaB7FGIkDNkASCbv1XLoH9Hfeg87mo+2KHgtfQ0
	RFRPv2ldfHrf8uZ+Ly7zTmLhUz4XeGI75/EaYRLMuCOYFAMnjuH7yGL5OlUvyvAsXC0Yop3oAwf
	RKMuQ5dwn07wQA99AygdAP3jJLosCq2pFzjIUbHO2F8eVGK6aJsGrqzTmTG5T+xhReXBo5ALHAM
	4pKa0NDW3EizluxaISPzNjufimagqN7v6jrh5gaG9Phpt4T4vTNIqWHNM0cpdT8aaJ3veVNOHI6
	T0S/IqkQrtFG/AEFKCxXCz8z4FlrpGg77v5xr/v2nKaQ
X-Received: by 2002:a05:7300:8184:b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-389fc92e821mr1651457eec.7.1797095497322;
        Sat, 12 Dec 2026 09:11:37 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm10244515eec.3.2026.12.12.09.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:11:36 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com,
	Song jeonghak <thdwjdgkr123@gmail.com>
Subject: [PATCH v2 0/2] hfs/hfsplus: keep corrupted volumes read-only on remount
Date: Sun, 13 Dec 2026 02:09:13 +0900
Message-ID: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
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

hfs and hfsplus force a volume read-only when they find a corrupted
b-tree map at mount time, but "mount -o remount,rw" undoes that. Patch 1
fixes hfsplus, which syzbot reported, and patch 2 fixes the same problem
in hfs, where a mkdir on a volume with a damaged catalog map hit a BUG.

The two "MDB is corrupt" cases in hfs are not part of this series. They
are in hfs_mdb_commit(), not in hfs_mdb_get(), so they are hit when
writing to a mounted volume and not at mount time. In linux-next, they
already use sb_set_emergency_ro() since commit a3eace353a20 ("hfs: use
the generic emergency read-only state") from Christian's series, and
reconfigure_super() refuses a read-write remount in that state.

Based on the for-next branch of the hfs tree (6ff40fdfc7e4).

Changes since v1:
- patch 1: use a generic flag name and message, shorten the commit
  message
- patch 2: new, as suggested by Slava

v1: https://lore.kernel.org/all/20261204043815.368179-1-thdwjdgkr123@gmail.com/

Song jeonghak (2):
  hfsplus: keep a corrupted volume read-only on remount
  hfs: keep a corrupted volume read-only on remount

 fs/hfs/btree.c          | 1 +
 fs/hfs/hfs_fs.h         | 1 +
 fs/hfs/mdb.c            | 1 +
 fs/hfs/super.c          | 4 ++++
 fs/hfsplus/btree.c      | 1 +
 fs/hfsplus/hfsplus_fs.h | 1 +
 fs/hfsplus/super.c      | 4 ++++
 7 files changed, 13 insertions(+)

-- 
2.43.0

