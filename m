Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687565;
	b=h4IAlDKFcu3XivZw8rC2Llj06oUqmn120rq2gReC0xYEqtesUqJ9zW0fZZA/poFWMh6e
	 vL5SbFvkVoZVEy+k4ftTmR+e25OI6mniPvUm1n7NwLtGT9d1oN7FWwTXw2RTRdoq025r5
	 Tn0PuV19TTwDZL9h5OPONYxyoRnm9tz3GRaD8vZsPm0ThgeZVla+lRgL3uH411BI232VM
	 0BeLQ92ib0ljLKrHI10qgS/SAR5BwHdeySYLZQxo+z5sefA4GUbFjJbjWoPJf83e+9YPy
	 07CBh+pyhkQjZ+8xqzhXWODY2FmQF7W3RwmdYq2MGZrbZXWzx+ou8kbrRM0Kry1pKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=;
	b=wjvxGxyt3DWOp4AzcPUJq5hOzyd5k/BV64AnwNf3G04YrvT78QrH1z2IgOVYZq4ny3jF
	 vO30lUIWovnsjqVCScpWvOjtSb/KUcl6Jxa36hnnpxl6f8ENBgMh0L1uPwFiP7XtNmbUB
	 nRlayW4kMrmGahDLFUg8szAp8RrLET28WQioHjKrwPXsroWv+/RYb3MdawwDRucdkYeyp
	 7Kq4j2Ie4Khluvo66p/RoYoLewCyH2GV5W05Q4bezjKrmMmxdi4NCDYX/Ol+/5e2s7FZN
	 FtGnbpUJDET9LcSEhwU/MQW0WjG50z5PG7XaYw2IKyUIy8rqy026uy9IM05AiKyL34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3tFywCR;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1083060A3812
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1083060A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3tFywCR
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso2451988c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687563; x=1797292363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=;
        b=e3tFywCRrcHLYNkZdhnPMiFQ/dJRiOXqTPiEHARi0VWGaW+XEaWeQ1VyLDVdRPrSHl
         K5GGdwAyW6O+gBijB44f+w289QCnn2z48eEI11oFKDVmLDughDslCeGwCCEZP08JCJ8G
         KnWv3ZKUn/oSXGFw8RQflu64WqknxMWUZyoOuM9KRuUzJkTnwOn9DrQ6i1tNK0aUCh9g
         ywXl+85//6+lFlgEcHkNMM3SrqMUBh/oAHBmAIrWX0UZRu5K7Z9uGFGozzhdvCC7TskN
         euLtXsx37Q/GVFigmtFAil/xY4IiEdjtufguwd7rh4IikEiheKjqn+Rd+bGkQw3NLSbW
         lcQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687563; x=1797292363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WvUlOeDanurqLbDS6/09GivlgebJIQFHQ91QWYUQty8=;
        b=iEZSar7zIjrao6eWuWufdm6DA77iyQIXkuVR27ROQEAkrnKvEHaiUI2Io3OMq4mHsn
         p9pmW0hwZAyDvo9MqS0p7ovORB2uezvxW5gKJ3ZEAFpXAc6kvVbyZSQebJ4KnT8IgiNH
         6CKgidN1wHX6SsW5wqhmxfFtfc8Ql5s6pG4KH8JVjW3WVO0a7IhjJNs/bfezpAsAimj8
         4rc6aKrp8oKDo6dKNDO93Jo88L/fbA71g3dBCJ8x1Sddl6s6+dc9Qx5OJEvoYNx0OwEe
         FRR7mRxybQ+WACpQO/FHGn4uLRto2JUpkJ07O4b0thZZ40J6W9+8PdRkyxaXjALj2yht
         321g==
X-Forwarded-Encrypted: i=1; AL+hErFhaWe09BgdCkzlhH+OsIv/y7/t/vI7+MKWmjlninsAyT8B87sMU6eKLDBOiFAzfT6TOyGGR2ETCCCP8qE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qtYPhWsHi4gGUJVct/N9vhQ33i8RJuV8f+/nmQ3n+8FCjBMit
	YtSeTf/4liZSC/sjznJ25tapZpYdQ8YhD0FFeP1DKLWHDSMRarAuk5XL
X-Gm-Gg: AZFdTZeTICHrUonQbRd0O6PGGV6HQZK+LXMj5TgB5C7YDjIDLbWxvtezCxyme4b0yr7
	UBeNhvaHwaHf/fUyyUITed5e3OWWnXLVmoac7Gsh2HBMmuQ90ILvRCHKWb5Kdey/Yhw056tPk3n
	RHub+Oy8KFnETd1nP8w+R49Z/LBuG1Lwwe/BhoeR0LDjQ/5a0clJ5YDxemrgrSNgVh+fiOpeC8e
	pDjl6NdfSWA9LFbxj4iLtteV5Q752IrrE2txrCDGtHiW6dShutyG2Qxeunj4aklhVmUU/met6Ei
	oGpWwxFpvlhD180xNdeVK01T623u2XbBtIfqU8I+pp5yibPDRvzKM4CuGXO7uY3CKe8AqcnJErL
	FolDyspVd1SqcoFSjbQd335kmBngyZWb1hdJBVcTYG3EL03Wo/qsJ7AsvAlEx9MnQoFiG/KzMPR
	A6OBqyiz6PTACZcKn7NIfbeVtDc2R9jaOX2UvU5Aj8JUwmiQyh9jFqZo+ngROHMiSRayBjs0wOV
	l/+/lfR4v9ejWZw/JgVTLSgISCaC9npFgSotJ5Lgc7S37KbbAwSuBxT+womoG6z8wAvcdlIeI7v
	/gnyDb3aZJs61p99BxJe4g+cpXyFmVoz0G4APPZ4gZMDbMFltN1A9aBALaj0fnc8exAstUV/hT0
	vhYIH5TjZvDy7X79AxDtIrX4sLYHVklj+E6mWBfaa
X-Received: by 2002:a05:701b:240f:b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5d7103a66mr11652557c88.29.1796687563128;
        Mon, 07 Dec 2026 15:52:43 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:42 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: daehojeong@google.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 1/3] f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
Date: Mon,  7 Dec 2026 23:52:31 +0000
Message-ID: <20261207235233.26615-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
References: <20261207235233.26615-1-dennylin0707@gmail.com>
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

F2FS_IOC_SET_PIN_FILE does not check who the caller is. Any user who
can open a file, even read-only, can:

 - pin it while it has no data blocks, after which writes that extend
   the file fail with -EIO;
 - unpin it, so that garbage collection may move blocks that a user of
   F2FS_IOC_SET_PIN_FILE expects to stay in place.

The ioctl checked inode_owner_or_capable() when it was added. Commit
aff7b628ac2d ("f2fs: set pin_file under CAP_SYS_ADMIN") replaced that
with a CAP_SYS_ADMIN check, and commit b13bdf03bb80 ("f2fs: allow all
the users to pin a file") then removed the CAP_SYS_ADMIN check, leaving
the ioctl without any permission check.

Require write permission on the inode. Users can still pin files that
they can write to.

Fixes: b13bdf03bb80 ("f2fs: allow all the users to pin a file")
Suggested-by: Chao Yu <chao@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/file.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f5083313..cfd24a5fa271 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3664,6 +3664,9 @@ static int f2fs_ioc_set_pin_file(struct file *filp, unsigned long arg)
 	if (!pin && IS_DEVICE_ALIASING(inode))
 		return -EOPNOTSUPP;
 
+	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
+		return -EACCES;
+
 	ret = mnt_want_write_file(filp);
 	if (ret)
 		return ret;
-- 
2.43.0

