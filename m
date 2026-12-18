Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561499;
	b=Df8pu63OC06rg0HvpJRBO4UYTmKOwRhucMZPygBfXISBcM7XHrYTHiapYUIJPhWZ1oIw
	 Feujw1t1aSZLnSEHV21h8lOZfXTBovNCfZsBmpxOVbNa4g7KFwvm/Ouo8+UVCRYlbdD0s
	 4M1pYhcK63xil8dlrnAVs9AnVyLEzZkA0ueOvN3I/R1eC68FioFpfYTsxxHYtHZlJNhmA
	 VXo0qYgjzgXnBAO6cWPAZnDSHPtUQ1baGfF+730nWi6qAiR9+I5sOLzmXkjPp/BGZKYiV
	 IAsRKVMAkkfAahNSC2pJ3LrLCQvTSTxKoa9PH5Q5Dhj1GZ8dXx5/b3Zq9+boY1ZLVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
	b=OaLU6hVSMcvh6dGRmV9gCfP4OhpDWZsmy1EiulUmPHfN89JRVIs2i6ORhn5kSw6z3/Bg
	 WLboEDqqLTLwGpG4c5xeeAoC5OpgjVVjrr/XsznMKqbtrgi2mwMAgWjUP7D+tCxRsVmex
	 kULGTCm0RXUCYceNeHIBsGb6AIE7e0mN9+RR4rYoxbiQEciP2IWUwnO1xmmO1psbIEfcm
	 U9mtdhwMMzD5YddpnaEM/I1y3P62BujwXPL26BuOYRjkkjzdc4coiBlKQqzXbbnnyVfCa
	 VQl5OIQ4hSG+XbcXymUhRQvw1qBrPhB739EaUyKvjcHZa8FFY+ziRuqEQT463MhkzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPR+1JEV;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745E1606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745E1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPR+1JEV
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso240703eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561498; x=1798166298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
        b=vPR+1JEVGO3FQhDWVRpgfC79ZsgdXhF8vxixPOYr0ceBv07RywUjDnOyPM2BfBlmPQ
         iBpxF2fpnk+w48a7u+Cs1AdXvo+jUxGtwvAvM/4kcgv+8dohoWoRevcBRvJxMepLBTd4
         vP7bJGeSznv5rnG7UcjUPtxD4leZSiBDTtLlQcBy2INVyrYzMl8AjxzVtZyQnT8PPyYW
         cWzElMzxl27ybnS02PWmyLsXahnlZM+CbR6cyT2GrWB6SXFO4ooAcGvyabaNLF0nNZhF
         mmImgL743CsD7Hvinlero97I+NDkJJtaljcwFuhI7dhm20rbxAk14zHrAGA/s+c+HBBM
         o/VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561498; x=1798166298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
        b=Ylk8JHEzUIskTtLx+SkoqovZlOJWw1DWn68eYyfmdOsYfaRuoYLcHI6Yqeb1KeGOHc
         s44L0fy2xvmbQtaO3wzYrQHbueZo7autrl9uU8fsVCzrRzTTbcsTyMK4b5ryfQnxmsX4
         bR0APSrpmSq0mwVAxBt5FWQa6VymrVVLPRU9GTkmmHz/79jrgwL3vp9rdRB+603RWpPS
         +Cgb7wQ5Q30NvYJ88z+ytCVsMBeqyfxc0aDmiYkFI3cnOgkyy1KQ5XF6QRct45oGaHXe
         1p5N0yIFk2v79OB27B4WiOufXo6b8NSGmL/yiA1UOtgYz58wLNltN0OnPKIGu+SSkd8+
         gfUg==
X-Forwarded-Encrypted: i=1; AL+hErFsm1+XBlxLuBSyCDqrDlBbgbB02AdP+qceYQAuooBM1qVaEkGt+vWO/HTfZ1lIydD7mxLC90/a+t8HpyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLUAQqaJwwr1u1lb52ItllnXTTk3kmennW++W39JLlvfRhqfJZ
	Yg6IdP3E0hCtGmMuAJtbnENBoO/umE4yAHnqFHsIUPvIhwtiTe6mQJC7
X-Gm-Gg: AZFdTZeNl/m8A1DwVa9T/lt2Mvwr4pKQ41Pn5YQQtfO3AeRGYZgZs2Yf6VEk418kUQ2
	SzGJ2Iovertqy3bTPhGlYpy7f6R+hOENjKTitSO3ugZ8cTqyHdJaV75RDJnAgjOm9ZlUFNcs/5F
	ZwmH3wA3b8QU+9Izk3G7OpB4lnLWtWKk8ZtnimPsup5Zf33egAdVMn2zXlz0rohxlm9r/jWY7sz
	4HR+a3RkgvV7URJmp3wcRpnrHvXgq3TbO2z3Ze4AQ8+dIYtE5mbw/Y6VsM8QFEaq1TM+GNGqDqc
	5KeXARmexAkdy6pIcNwd/nAw7O8QtD1gxfklHd6uYClMkBsX3KQI6rqxAbymArh/H703nKXrP3e
	JMkBnEjM7IHOuZKEsYOTLhbFy81U/DPewRzIaKs8F6Ou/gNlJDQ39XdXUnu5EaL3vopwqHb7Kbd
	/BFh9pCLEM7JPtLomUf3iYk5XPb3T+suIyF7jm5ehOcFQNZfcaZydSiU79mU1rNvza1c5695ZlP
	+47Gbw7x2VFqDuj2J2X1X97EKwfyK30a7CIm/zk2nnYCEIgaSluEFFIOQw1lgLTys/tHEm+NnUh
	rCFbBPs7ERxvvE417HrWuAbYhi4YadPcUNqfuuwbP3VcxDy9SIC/RCXGvC/qxq/CJtvSVa2bHNY
	+o1FFap/OOGadhVEYD+oPkp1v48NJQpHKR0fxN1FsIDiKt4YI
X-Received: by 2002:a05:7300:430c:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38a72629b99mr5647052eec.11.1797561498448;
        Thu, 17 Dec 2026 18:38:18 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:17 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] fs/namespace: fix statmount() STATMOUNT_PROPAGATE_FROM root handling
Date: Fri, 18 Dec 2026 10:38:05 +0800
Message-Id: <20261218023807.81673-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

statmount_propagate_from() currently passes &current->fs->root directly
to get_dominating_id() instead of &s->root. This causes two problems:

1. Querying a slave mount in a foreign mount namespace via mnt_ns_id,
   mnt_ns_fd, or STATMOUNT_BY_FD checks peer reachability against the
   caller's own root rather than the target namespace root, so
   propagate_from can incorrectly return 0 even when a dominating peer
   is reachable in the target namespace.
2. Accessing current->fs->root directly without current->fs->seq
   synchronization was reported by KCSAN as a data race against
   concurrent set_fs_root() (e.g. chroot() in a thread sharing
   fs_struct).

Patch 1 switches statmount_propagate_from() to pass &s->root, matching
statmount_mnt_point(). Patch 2 adds a regression test in
statmount_test_ns.c covering all three foreign-namespace selectors as
well as own-namespace and chrooted own-namespace controls.

Tested on db76e4b3b62c in QEMU: before patch 1, all three foreign
selectors returned propagate_from == 0 and KCSAN reported the
is_path_reachable / set_fs_root race; with patch 1, the full statmount
and listmount selftests pass as root (and the new test passes alone as
uid 65534 with both TMPDIR=/tmp and relative TMPDIR=.), and 3/3 KCSAN
stress runs reported 0 races.

Jingbo Fan (2):
  fs/namespace: use the requested root for statmount() propagation
  selftests/filesystems/statmount: test propagation in a foreign mount
    namespace

 fs/namespace.c                                |   2 +-
 .../filesystems/statmount/statmount_test_ns.c | 331 +++++++++++++++++-
 2 files changed, 331 insertions(+), 2 deletions(-)

-- 
2.53.0
