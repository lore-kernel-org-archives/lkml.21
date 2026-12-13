Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135272;
	b=W1tKXnZj+Pl0H7fDcxeSpRGrruUAR7IAcUZ8dNvMTaB3uf1iL61ZJsr6Tx7A61VKDeqZ
	 gxHPivIXQxsYtOSLbDPWquoeUydVGjjNA3AFIf4tI9WRnPPHaYTkZ306GOPso9dKGT6wX
	 tddW3GeXVnDg5sZgLKTyItji2//a4d6c5XBOEHTX97dTbFMRV5BsAAYEJUdp6HlqqqyKd
	 NPMCvlZY7vx7pZkFMQh5+AZJgHT2RrM3K8MskavJO34AcE5li65U5Z4cCOE/JKpEPYzsD
	 v2mw2kU1TyCGm3CWR4Wc0o+pmJPt8UB9IzXcIVkt87c4JccDWMDAzzHDcs9FG+ZSN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=;
	b=VsWE3RlgrYlU9Ujwfkpr6MrH/VHHjTvacGXpD6ELsMmDmACvgeZNJmteq9dJG7PWSlTC
	 /UaEZ+gwM/mG+o+1pcSlYZcEuMmzpJOIDROAFkoePB9tbnhZea+H98sJ+IQNiyFluFwnV
	 f7ExucdW5i1J+OIujUXhbV0zMWAjspFrkJdc23+0yk1VBDh8+AAtltIlBjvKyXKStHxT8
	 Jvm26f8W3QwoEwcB2moCAAfLHLOJTqzPPnuVR9/xERI/PZz2gT2Y8KNPYZx9H9OiBeAk2
	 Ns/2CD+QIEicqfW/a4mRzm5MS9zL1Hc9DCBlrugWgAk1l+9IC8ru67543YvyTxM5Xmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5W70fOY;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90EC606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5W70fOY
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso24428755ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797135271; x=1797740071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=;
        b=Z5W70fOYTEiTSuQ6P+M4eZ+vm6FreBO7JJjotFneoYfluIk6/BSUM86xIblhiYwBVp
         ficNd/q+3+KMLvAG68nOleCXBdHW2mVNK8JnvbQYDLxjF59sGftoUyR7JdNMj9VWGnvb
         15+h4p3cpflQJ8/d8Npe5Gvhn0cNxQF1P511VzXTNPfpn6HX4qNwbrh1np/FfgcrTp1f
         tqeB4Cj8C+Um0UXhrtd1CQnHr61/vNlol/RZ52XwA1sp/3rpf2ZhetEAaKATmB1nmRRT
         JASZCexdTZgL3S5nznpr9mrpNcCm10NA4qZT3XZMHr/B0qN/l52PZheQBbdcWWEZ9H/F
         iKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135271; x=1797740071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPlwkSWdbA2cKCQeDnPvXVp99dlTvZe0A9H5rKPdvig=;
        b=QsXlD1sN29y1rY1tuNgq0EYHXdYV913rJdaarmO20UQ5HaYrxCXU0IiTckBaLwuLfm
         OjuKNcXWPaPSscseoEsb5QcCYNlSbPslvR1lbF2vs+D66sS/rzDp1LCuyteDAltESXQM
         ScQLAARkwYOOoWpbwfjO5XsHhzAXPoFUhNjVXb8ZgTULN2CV4ABx0V273vPQa50SUADN
         aWongYiKFLHevF0u2P24oV80XsasEO6Gti5cAOKpZ5BA6mVSOb8vDPtiDRz9WLhYPJHf
         CZSERtC3YduPxMit4zMH6+abDInnG5Cz2U4zWTBLEkzJ4000UXhymN5ObXlZiGXdPbIZ
         en6A==
X-Forwarded-Encrypted: i=1; AL+hErEfxLIePUJfY1EAhBld2AGQ6ns83wWL8K1lzK2E/5j7WIlbUSixBOfrrfrq4YyOHIS4SZnGf5J85rf8Heo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8S/KYpGcCKTo2YJde9YOCa0tkbSkS5rLvFbMddIn+iKxE1KV2
	lrMRo5UVNoW43gHy30LdDrY9fWUS86UuO0vH5lu/wkz9HrYO/7hAdnKR
X-Gm-Gg: AZFdTZeqkwz/Ahjzl0lXFF7JH2evxrrJ0JsOwGI2BreqsLg+RDRm3ic14ZjbfqATvlG
	NNu3336wXuiVSbbcpDdY2qOJekReNWrgo9WXFMZkNQuxOhXfBY+AOU+HMTJqjDlwCX7fjGXTaOR
	IM7VPv+kB2ok5jC/XJ6mJnx9VNZ0idH7RNPO3J+mhUqzFnqnx1eEZgmXMofAKBK70admyr0bKSD
	90RXxWHYB0mkOBLSZG3JZadV/RN7lkasV7/98rW2cuqs5rR3m8n0GmjH9o/fLOh8H8/Dch7H4VI
	mFtkwuPj20WyF8brM9iqOAhgUPX33bgQZDGJb0eYlhkkhoro/mMxq6FtEG8i2bS+LU1ofXXIYA2
	Dqvo0d+/t0ba0GTyO2Ou32EM0gP/v3Ir0k1D0Grf9K4jDzhPsRSAxB4i815BFtEpiDxcI5DXL+0
	rVvNg2aOfrScg6PZG//1hcSYZo48UEDZzLfua+P7VsgGgehUq0GoD81GaOKK2X1rOWIkVz514Wr
	/a2n/IAsdXjDCzea82urao7yRfDliy0DAkevTOl/cJZfWiRxqipvjBrg38zkNy8gGUFA9uxXYIA
	j/tvW38FzPeEDYmBaoSMj9395fJNHZ+p3eJoq24ocg==
X-Received: by 2002:a17:902:ec82:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f49f389176mr26769395ad.8.1797135271074;
        Sat, 12 Dec 2026 20:14:31 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9d175sm11120935ad.68.2026.12.12.20.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 20:14:30 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v3] f2fs: log a failed symlink rollback
Date: Sun, 13 Dec 2026 04:14:26 +0000
Message-Id: <20261213041426.918348-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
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

When page_symlink() or fscrypt_encrypt_symlink() fails, f2fs_symlink()
takes the name back with __do_unlink().  When that fails -- cp_error,
quota, or no orphan inode slot -- the code keeps the dentry consistent
and deliberately leaves a broken symlink behind, but the failure itself
is not recorded anywhere: the branch has a comment and no log.

Add an f2fs_warn() with the error, so a rollback that failed is visible
in dmesg.  No behaviour change.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index aaf5d98..1c0911f 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -742,6 +742,8 @@ out:
 unlink_free_inode:
 	ret = __do_unlink(dir, inode, &dentry->d_name);
 	if (ret) {
+		f2fs_warn(sbi, "%s: failed to roll back symlink (ino=%llx, err=%d)",
+			  __func__, inode->i_ino, ret);
 		/* Give up and leave a broken symlink. */
 		d_instantiate_new(dentry, inode);
 		goto out;
