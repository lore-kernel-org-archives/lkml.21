Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062326;
	b=O+tqX7Za4M4MQGRmocdFSaa3Eo3jq/Nnk4SjraE/AKwCgAd43ZRQsysdGRU+gyWkN9MP
	 wiTMQI8mKJziYPI3e4Wx/qQACrzQjEdnxWyesuP0MSnEuGrWZ24hIWzBy55acV/j/Weg+
	 krGtzKDO7ehe9NKe4Ie1Kwkgu8pKLR/RUKHGhK8N64Tb0lHxYT7FFDWMmMYLdZDGdUT6r
	 XLH7WVhOnKfh1dNfc5qsqIbIuY35e9z5e8INp7USJr/QP8AJ1lLwKt8g4TGET+bDYyRpe
	 tcuG6QhntyQhp3N9wdURWQQBniUFO2d3xbDT1zSAP864wGViuyGy3+UuxVIt1VPfQVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kZnpiTRQU8fEyaLz6XotHSaOpd8z5OQKShvTySDt+c=;
	b=ROYNrHzBXEWT9iR+EYok72zIBi4ZEjuh23V5PgyeW7Y6zjauLKpxYTZmMx8Bz0I9R6rG
	 LNqRRVPLF+c3+pJEy8eqUEvYzgA9V8XtbyDD6S7QKq4uABjE691ACUFZ1flOKiLmvvy7T
	 7F5WUA3uuBr/CbcSALwMuwFXWbXvLatk/zuk7IMn3H+M8JkG3vtJQZOkf9Y6MEbTNh+aJ
	 T670tMtbOZ5/YUQW50HDCvjfVu7T50B1HyW7779l1PvXOIbpwGssimbkrEZNb2p1HUS9m
	 69SKYQEHQtH0OuswGFO82MvS7yrdzxupx2q9ls+4TMkgEpfjyR/h6Eqk+MARNfUd36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AxLikw3/";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D32C606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D32C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxLikw3/
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4127912a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062326; x=1796667126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kZnpiTRQU8fEyaLz6XotHSaOpd8z5OQKShvTySDt+c=;
        b=AxLikw3/pTLQv/cIKi2ZTtOE2gPgp+tgit9HXLkqD+Or20O1M9R1vvbuUT+GyXjBm5
         W959conRuhdXoI3BX6qDTAhzrtWEdYZoBmPE3zbJWnaidFnRKmK70EcU/8aJS96RChcB
         y4mP+a7Ck52JD0GKlUd/1n536eTltJPpBgp7N2WCuiPojMv/kscD6t+xW0yHe0yswOi7
         vGVY3EHmX4BgjL0GnAaH04cam5M3oyKaFFnsGp0Ksxk4/1sl+lYRynlrpIoyk0uxzGB1
         yZW+oy94oIUwy7F6YaV9eyxr/EGovljMilF0QYfy8iyhTv3tkMAAtuS9PLbY3OXBcVWA
         wOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062326; x=1796667126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kZnpiTRQU8fEyaLz6XotHSaOpd8z5OQKShvTySDt+c=;
        b=fPurh9ZH/RBwXxcwjSzqk8E+gCNlqONkI1fdq5Po/QM4Y/M6vwOfTuCL91+/uHN6Oa
         myz/HtaHGxXMm3TdT0atu1keiqhzpZyPN2Pflmv5fm+uKayeb2UeRAjKsMJ9bCy2HM5M
         j+bwfNdzP4IFmMnl68ocqpqJbbBniwpsa/1AEmC4zEyrrY4NLKLo7aJEFbx5k1KG6vws
         +ZH08COD9yAtA3OnISO+QEoFp9xvIgl3rJJe3hWXwgO3UkBy/knfYds30WQmSJxsCUu+
         OwbfbOakOJegJzN13KGUz6PVgXKilvdDyWsOk6nFuxkw5ptBa9tfPofXiplsXCRQip90
         yjJA==
X-Forwarded-Encrypted: i=1; AL+hErFQGZ05RqDsHUHa2NKsl1l3e/ERRWR+yEEuWrduGiKffHwdvVpESgq7qK/F4gm0ozqGBsB7YocfGm1E06Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HM5C5kbcoxQspGA5s9QI3QaJRFWrHSvL7GdO1IZO131psk1lo
	YNscLSSW+iyJPWHJTHPXBOnlqFufYYurcx3/1uIx0kmP4+Jsg0d6tD3G
X-Gm-Gg: AZFdTZcrPVwnFsg+9p6cq05DKGnRai/AJLoO8hsiktu0rLXpdpVb/mRazdRo0SuuI15
	hPZziMXietjIk3feQ5YoXgBfCRLk59Rm8Jn29OJfeKSPkb77V19AoEifJTLuVZtRLEwzq4LHJW8
	YFQEN7MavD2eLbcWRGKyjEn/I6KUoVc4gmaudMYjPNmrtu5LV4ZXpZbsFgFVdeSdOYoZodXuqJO
	0AwcOSZ3QHy5RyoNLnFSAny9AYp4GKDusNfg+Ny2+EwjEQ6d0bIV02J1FqpigxsiLedmQnSG2M1
	9X+ni9R/LHAsT/zjRfbcUoFsjvbqs6oonaKGKXKYk8+5UJ1WozHa+qUfCwFmuuhkISfSzqg1XXp
	DYL0WPXTvlA+9kJD0pp6AMvpKIHUcT5zfK3Qw7K5APn7WL/zEG8T3BKrp40+FagUTtZs66S9Ey+
	5gX7VxsFXRWsb4aC5P1gwLBBR+5XvrZEF/JjI3m48bQkKhaW63DHB83cYKnj8BFTLuKytER9w3w
	N/8gcjtn1DDe3DwlABluOdPPPvX0ioR5svO3QM6Ga/m+S3R4TpmeeP3ooIpr7GECPZeQwMoqksa
	bd2q55jvB5TfYPswdL9+vjIo36BgP437a/aPLUcstPN0b58VLiNpzzpDn5mnpURLxHWbqSw1tyz
	/dX6YKXutZRgVR3YQb7yeO0wMFgQ704lom/3d+kOFQaLj9ky8WWC7SxRCaYaMBI3somUR/D2rod
	Cw13Tvia6tkbDbBi3zy2IZcHMWSJiN3+el4tvj60vo
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b41c908fa4mr30757804a91.20.1796062325483;
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
Received: from sid-dev-env.cgrhrlrrq2nuffriizdlnb1x4b.xx.internal.cloudapp.net ([4.155.54.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm37919254a91.5.2026.11.30.10.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Allen Pais <apais@microsoft.com>,
	Rachel Menge <rachelmenge@linux.microsoft.com>,
	Hardik Garg <hargar@linux.microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Gillian Laming <glaming@microsoft.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] smb: client: fix cached-dir and deferred-close unmount races
Date: Mon, 30 Nov 2026 18:11:57 +0000
Message-ID: <20261130181159.93456-1-sidchintamaneni@gmail.com>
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

While investigating the cifs_kill_sb() unmount busy-dentry race fixed in
"smb: client: fix busy dentry and inode on unmount from late oplock
break" [1], I wrote a static analysis tool with AI assistance to scan
for the same teardown pattern where objects are moved off shared lists
and locks are dropped before their underlying dentry references are
released.

That scan identified two more unmount races in cifs_kill_sb(), both of
which I reproduced in QEMU where cifs_kill_sb() reaches
generic_shutdown_super() while dentries are still in use:

- Patch 1 walks cfids->dying under cfids->cfid_list_lock in
  close_all_cached_dirs(), filters both cfids->entries and cfids->dying
  for dentries belonging to cifs_sb, and holds cifs_sb->outstanding_rreq
  across dput(dentry) in smb2_close_cached_fid() so dentries for dying
  or concurrently closed cached directories are dropped before
  kill_anon_super() runs.
- Patch 2 counts cancelled deferred-close handles in
  cifs_sb->outstanding_rreq while they sit on a local stack list before
  _cifsFileInfo_put() completes in cifs_close_deferred_file(),
  cifs_close_all_deferred_files(), and
  cifs_close_deferred_file_under_dentry().

Changes in v2:
- Patch 1: Filter cfids->entries and cfids->dying in
  close_all_cached_dirs() for dentries belonging to cifs_sb; fix
  function name in commit description.
- Patch 2: Update Fixes: tag to 340cea84f691 ("cifs: open files should
  not hold ref on superblock").

[1] https://lore.kernel.org/all/20261117001733.192399-1-sidchintamaneni@gmail.com/

Siddharth Chintamaneni (2):
  smb: client: drop dentries for dying cached dirs during unmount
  smb: client: fix busy dentry on unmount from cancelled deferred close

 fs/smb/client/cached_dir.c | 35 +++++++++++++++++++++++++++++++++--
 fs/smb/client/misc.c       | 32 +++++++++++++++++++++++++++++---
 2 files changed, 62 insertions(+), 5 deletions(-)

-- 
2.43.0

