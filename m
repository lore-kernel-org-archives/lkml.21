Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890105;
	b=Kv+7jZa4azqoB0By+gG86ghC39WRPo/UkeO5E/iW7z8tDhquu5ouVwhWZ9LTxciJuVY5
	 qrkSmobXGCLfsGMBCMjk3BmeWl2CpT2Hn2sOnZxRDCvv9kRLk+0ddQ2moH1ThgnbZiQEQ
	 GyEiEXMRthOBfP6Qislah09McmNTpoDMqctZQDDM5a+WtuGh/hon/Vml8sD/6NYEzWskC
	 Y41/lrNcTJZmWkbDM4HBuepJoaS0Ri8PTtU6XTOzJtJJ5DbQgwajhP4qRGUSZqPUUrRdy
	 iC32EYetax2Bs7+7vCyVOtisX5+wgTghtm051KFBJXjpfryBBSopg/5PrFiIT6PtXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=;
	b=BP+GtwHWy99U126KN/fWo5lYn4+xnQTHpWLCv5p2STbVNCYxIB0zDVfP2FMCVBZKeiw9
	 JWSqfZPw1PEdbV4jBPxD8jg1X1lG4TcykJ6WQVBiXZGzYehUf0xlDrlCGfzeu7OMpYHgH
	 gREeDKOQ+yY82AZsFiLpY5PYKLzAVxJ8zo/zYarDwMCp62tKDTpD9a9aD2/Mhh7BZEaV2
	 qi4SV63pTgT0OdX15l+VILOmmRKQgB0RDjmwhEeh+N4Kku/aoRg8QAn8TGb5e46mA/533
	 5TirmzNH7D991HshWv882tQ9rCp3WriL97fNT8ovGrs4CPhRR3rXSjyWB/F1nVAaNHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJiT3XOs;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67370606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67370606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJiT3XOs
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce14f6ba48bso330506a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890104; x=1797494904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=;
        b=gJiT3XOsisULGUPr3KQcbOl2iW+l5PuvSrcqM+LzeGyfV+C9L5jbEIAXYaboEZTGPr
         H3y6ILwIXTuDYE6HvbKDFM/kJovTkgRYO1bvsjIazOesiudO1fCJKF24dGfPZs+mTGsY
         hOHUIC8P10L7bkhhcWFpnxaNeJLtiQkvB7uQmxL6QBSnatxdD8G758uS0AUis1uDaO4M
         nfU8SWL5HZ2N/mg3H+acy0diohJXuKJPUmCkk319HJFkpkFfq+FjIPjj6ydHw4MQ0+Qv
         jNzbwpLB4QYq1VjOOkd+4lXSHQinIdYs5EYT7ma2fBSPkibJkP9cCIhsVAKpHJNn2jg9
         Uvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890104; x=1797494904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=;
        b=Iby0W5Hsd1B+8BRVq04plh069KPDYskuusJ8jZjZUD94xAOBnm40ydOXhNiZvAtBN1
         q8rOnMayGXIrPNxmSO/r3UJa08amUTziTIG95r/NC4dNqC5mtZG/flg5lNG8B/4N8djK
         Ff3NlsvMbYvhXhuzCoHj0sf5GiCD7qb8yWa4k1/yaBZ1uFfAzE2cCfzlkp1kaeM1bb9u
         HOnCFz+Tlkw4FW+MnQoUs7CT6wn10TDT3KkW7LhU5KxtCWEdRdVgxURLglyudxqG5tBq
         KoiKw9MqDYbqNYM6dSSgXj5XrgQyoDuFb+2dRzepAPecOZvPDvWetivtJYmkPfTqKJkK
         ReXw==
X-Forwarded-Encrypted: i=1; AL+hErFwjU5eJdH/bl/31yxd1mFUKhVD5NhMAdMhJnIxTmKO35kVNZf8Ph80KwYA304ij0HxOh+B2SPtEvvQt7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHncJKhcHs+dj2MWX/iZvTCEfw14aiu7XKE6+94SrRKj6q4yVl4
	plvwe56hu9XqFXSXEIqGjOFbQT/eXZhZDzRvONWhHKPGumMD/HHI34pV
X-Gm-Gg: AZFdTZddoISSih7RjsUSpR3pIV6Z2b42iS4xl07sllZNy7gpJj3oumIBJzPbLkzV2Qm
	zIKmFNlQ2PxxEbf/0yzbB818/ulkIqqPXCVqrDaY+6fhIgfMwSPL2KITWIR3pqwvACyqunwqKYg
	Yb5Lkc8pNNS5RQdFoElyzmg5yVqHKT7d/zxJAaVX2wwUKbSRmk0bfbUgAvUy4lUgnpuuRUQ6gHI
	Oh/rl6JSiW19koHwrAD+7xtQxkYHHo+C5dZP3KRijMaM7U9m/juZTALmnozqVr/vlAq/LBCyqZq
	u+2AnmjEYO9u9+DzWyAeMB6L6kZNXCbnC40zDJUSngWW6lE6EcWgHdSRyDxDSl/ro/hxtKUL8By
	1g/3dlGR2lCZ7aB3SBLpIGIv/oXSZDbfPnTVJlB+Vbbp3nLsKhPpck8xmLr1cgp7bnmKxUOC33S
	wZYsR7xieJ+kXKRcTVUCkWbpHuIchXoxeDysHLq4Z/A2+cTCVCyt3itSd4hcCb2k08A+gOoQIGZ
	yuME+2XyB96xsd/KdHSbZj3HNlOB3R79zEIrOQ3KkJvJu6wPO1APKFUiF0T6meJP09o5JZkpn1O
	01BihMJ1cvcYqiMnkaPQ6k44VUcIVQe0tNTGGsGxhg==
X-Received: by 2002:a05:6a00:2906:b0:8e1:77d0:a674 with SMTP id d2e1a72fcca58-8e4ff9d018bmr6184303b3a.32.1796890103631;
        Thu, 10 Dec 2026 00:08:23 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:23 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH 0/3] f2fs: don't drop errors on the namei error paths
Date: Thu, 10 Dec 2026 08:08:17 +0000
Message-Id: <20261210080820.538533-1-yifeichu24@gmail.com>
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

Three error paths in fs/f2fs/namei.c lose the failure of the operation they
depend on, all of them while a name is being created or removed:

  1/3 f2fs_unlink() returns 0 when f2fs_find_entry() finds nothing,
      because @err is still the result of f2fs_dquot_initialize().  That 0
      cannot be told apart from a successful removal, so return -ENOENT and
      let the rollback path below distinguish the two cases.

  2/3 f2fs_symlink() discards the return value of that rollback.  When the
      rollback fails (cp_error, quota, orphan slots), the entry may stay
      behind pointing at an inode with no symlink body; the caller is not
      told about the leftover.

  3/3 f2fs_unlink() drops the result of the sync it issues on a dirsync
      mount.  The error cannot be returned from ->unlink() at that point
      (the entry is gone and vfs_unlink() would skip the dcache and mount
      cleanup), so the patch reports it instead of dropping it.

What was actually observed on 7.2.4:

  - 2/3, with FAULT_PAGE_GET and FAULT_ORPHAN set so that page_symlink()
    fails with -ENOMEM and f2fs_acquire_orphan_inode() fails with
    -ENOSPC: symlink(2) failed, the entry was still present after a
    remount, and readlink(2) on it failed.

  - 3/3, with fail_make_request failing the writes: the sync call returned
    -EIO and unlink(2) returned 0.

Whether a power cut after such a failure brings the entry back, and
whether the leftover in 2/3 survives other sequences, was not tested and
is not claimed here.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (3):
  f2fs: return an error when the entry to unlink is not found
  f2fs: don't hide a failed symlink rollback
  f2fs: report a failed sync in f2fs_unlink()

 fs/f2fs/namei.c | 38 +++++++++++++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 5 deletions(-)

