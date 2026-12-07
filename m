Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687556;
	b=KRWqgJLxhukfPsA6EJSaWYMATivpWwZHLfU/vCBl3SPHcwqSUrVDyDAUl8kXVCLkTvjz
	 ALPsxUhIV97rdhzrZD215ze7106ghhN2/pmTzRGRWdlSPWKO1aQT0Z2U1tkTqBeRZSMU2
	 bZAKK96DrsEge0CC0d89dVAsW/ggeBi5Wr1npbeccCbk/LE8ouMyJ0eDb2jplCj+RqEzc
	 v/bnj65KQATM0zMVAJ0vRorP2NrJKMpEZoiXNlpSh/3enMKm+vrqUe1CnxxkFGq31khrH
	 iPKFf8vt6eglpialQX/L4KTfHFn5HjrbhSSlrjt+oaxq/gUBzgSTiaPJ2AE3boNTjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
	b=H+PzKNE0sww14n6HrUOKrzNKc/Hob2Kj3mV+WAFMAcSIaumiYQKMdGO2GepuJao5AxA4
	 YIZC7Xq0rc1VjvPQ0F8i5xdA4zhVmXBPpSYWCAIamKvDxKEG8raUjwT0rhQ0DZT9q8vR/
	 hFg+Q5IZ+bI6D1uKpDB+RgRJQUKYZcXf26sCiL4YQHwQxiUwwRgfiPuF95Y1zTmpfXSa+
	 P35LpMdX0XOxkdJi3yt5gzcuDzJ55XQcQUGuuNpJGNRXvR7T0YMbqgfj4mSdJkj9O24Np
	 NjF4C/biKpmE7o7Hb4YjDDrmw9/fiMRPN2zwHj5nyr9hs9TNhOEVxdyNHpUxts+00tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Xu7/t20L";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADC660A5BEB
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADC660A5BEB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu7/t20L
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26641525e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687555; x=1797292355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=Xu7/t20LJSH/08WrlezufATSpEFLUA7wHB8gwbbp+3iqEU99C0+wGXERJXe5iM912G
         bRvjEUYz0Bsvk4PT+cxpWfi+QN14IGwOQVy/5OC8qsEoTXLgw5J6OLFP5YOHLYnmxMox
         QCKT7rkgxEWkE9nmBYjhT99ml0DIS3GcU3mzniTkTO72Z7RsTOjbayQE9IvXksmNZ1bT
         MAbXoA4LX94HSq0HbLWNXhIcSIu6AazPt2OTRPGLgerrcs4zqz9PHcGWIkTImVj8OCVm
         FhMx+yEfd/IhLhm4oiHVsxSez3KM8K8WcKO3o811dG63rzk8U3h/KR64S/LVHbZctYxc
         JcUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687555; x=1797292355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=G3OiKWUQPFEJzz/riHEzjx5Xm1tAH8B7aMQS6rqM5bc+2jvVSSaVXqLYwsYeCJkw+m
         0Sh1vqFrLa7o3eYI2ZV/sVo9JSU/sd2c12Jb3WueGPyAOqP3GC8n6yOvB55iEvYfg4ii
         aTI0/wnzJNfbxCbWCJB2a9rRv+r9CjTbdcbxye4FRd8U2wls9yDT2CzvPSF/HmoNY/HR
         45rDS6cNUxkVdfo6vCalwUhHeJ1+Bf/OVkX9WxpOuwllsby6hCtEc31T0Vi9Kp2MnRGO
         6hHcAAw0nrevLvLhkeLPYAnetLGdBimaKXTNj1+PYeXIsaDglGjcw3xZe9L67/vzT69K
         Q9+g==
X-Forwarded-Encrypted: i=1; AL+hErHe8GtUeGZSuLCVzUFERivV+lHJt595BjE0nWh5zfh1sO2OI9VCigc8aV+0pSAzJ3NndOeXJxET2mr6nS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kAI5R/3lEp84Xa8DvicEmdhJMxJl2CKQekKDowCILDd4onEOV
	fDj/3nXfM4jh/NnckrNC3+JldP3lzVPO8aN5uS30/L0gwul/yicHaFAl
X-Gm-Gg: AZFdTZd355pNP56UGzVRJS2VBbM0ELiiGvShA27UcHIZwShJmT9Dz3R34u/gWNGVgxT
	10Br7kwntVU/r21EbbbsEvfAlGnUaKDXLv0vZ2shM1ca8eV/SqlxMuX0LnanteRrCVzAH3+JoGL
	FVt1c/JGwcjC4Zx51J7xvYo8IZP5mYohXCl71pL/eWB8olBJLV7xBzsR7fBqWrjVjWxyUl/E4Jt
	NmoQ609dRhdI+LhHmHgbTTmFRDICkuBWAwes4hbHZ6+r0EpN7jndCKE5msy8Mc7E2vfH1mn0+hd
	Op6OVC79vMNyp+V/FWsoM/v+L5w6EOYmafGFKL59CnXPvCwLrnAhUvKXLa8CLigdTJhmgmjucUP
	68FxAp7HLuHlUGOvlX6dUoj0eanawMc5hgiZ0VYnqPgOlkd1KtN1jLgaIo3PGLkAUhAz12h6ldM
	yXId38ksbuBchrdwuRwLl8tQ/Sibgar6P9G8zV5O1gwh5MbeItqrHzxU3EHnFWk8VM5K6gHanYW
	BtlmRsV2LKCMeHnlH/BJtg6EvArbmtcDCFx/itBTe1dHnmxRwWILG5nGpa6wPHrkqPe1JoJk6Vu
	N8SXJ+eMMxcWg3g4r0WfAYYID5OSsN3H4zgE3yk2VjodqQ==
X-Received: by 2002:a05:600c:4f88:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc04de39dbmr47843305e9.14.1796687554593;
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 00:52:01 +0100
Message-ID: <20261207235205.2180813-9-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 0294ce4c5bab..feb67b464373 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

