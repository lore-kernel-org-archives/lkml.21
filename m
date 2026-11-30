Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032484;
	b=ryynTBjKJUmSC0eHY9vc8jcc6pvADVQygDWmRTKtk5OFcB2lyCHN5xDHgaU9E6NubJ3H
	 1cR40Lhs2B3u7h6u8FSKcmezeqQFU3RdxEkPmCLspSw6Csh1x+deTPE5EvHrXN/sFXLX6
	 cLiz2tzapHC4Ao2f27NU+otQu3tJGyO97nLhQMMc7GI0C9/tYoR74Ls7UkbEW0+QdzaOp
	 DGT/m3K/QotIGM/TCMXTQs10NUipWmZ/4d6bCZIuEBYWcCz7hIco33Klllnz6UqXRPum6
	 vftXxlE/8tioOLwk7lKSBkKCPfKeoaYDBJsy1T4YtWs25at/jvStdp916DMJjMWK8Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
	b=yibpr122Y2O68t7wd1H4mHm5mAnCP6STiucgOFRTI2nZ/o4rYKuB4UQClvK68h1CCP15
	 q3wP6wQZcN6lBC9V8GDEImzjuUnPlktR7CalRrmfwRxjZpwkdOIZXxpdDpO6XiQ4bTsM/
	 r49vn3m04jM0NGS88WxKFTGucVwPqSbPlv73JSlfob/1MAUkAnJkJqDW+n1iHCSgdy2+4
	 IX72wTSF9dvdJQPhi4cUECSkBSIiCDdrQVSpQe25HX3WKTkgNS4MM2dApx0GrNHzDh3wT
	 TFHrTqMtP46Qps4RzRGDOHkSul+Ia/3vnuoTHSviQD3ZvtgHZdF2w5UZHp40kqi19AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QbBxi/KM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639B7606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbBxi/KM
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1121072e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:54:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032481; cv=none;
        d=google.com; s=arc-20260327;
        b=p7wLU8dBUHj/fnvU5KwZyFapyhVvBJiYQh8dmPpQi+j+azgeARTndWVZl5INtU/w9Y
         3A8+CUhtqfRiZFFUv/caTuPnePXO6Gv2OM/0gLPFTwizGLS9GPaOUQzQJVaEskHC6Kb1
         woYxMVTwY4JuvxlDAf7y7v/1VmqYexSnLqqYfUFxJvYxIMu5hv8iqwvlDWEHDqipg08u
         iJgRAfkmzz2HcwNfeyVd4Vs2fA6Hfx06bi4Puk4NQ+FQsDJnTs++Ze0rKvt6kt/SrwV8
         VZo8TTfn1UjZSYxV63JQKXo5O/hTtnIy6jj/AuHqAEPsXng6D+ct/tUjFa6XNJbg2mKv
         +peA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        fh=bo7Jbuj6GJn2NouuZT8Bj2yldVHS/hb2QTde8h+INYE=;
        b=cmE4qDoJy8FzvYT+pJXwGPzatl5sMr0F/Gf5KeMagEB+xlyr7aFtzuLofqRaZh2LKk
         2GeZ7JFKxUWLeZWgnEd+6QH0KUTfG0IAR9qcpC2CRRre4N6TsZiU/tERfAN+CEue16TD
         wQAptRK15fw79bNIzzpr+wbxQ4wyDiCosxuzLBKOrd5+YGDO7XGC00FVkfJjPClaQl6u
         A62V3xtx7Ehn1wue4cqGLmeHBMqPe12DSvTLYEHNrqiYgV382DtvrnFW1kDcxNE34yxA
         I1b5q7x/ffGb1DQyCz8xCkTURIpnpa7G+PC3kUUV/iqtZzReZ1gmXCGK1nesKpt+v3Fm
         gEvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032481; x=1796637281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        b=QbBxi/KMZ7zvxVxWBksH9vsC0zKB0eM1YGdTVI5jYcMRFuIZK/Kmhpmf12dwB/91c3
         StlU+6A1J+fzxg9VrqQI3E56BAX0PhDCBq6A0Sy4FFlNCVaH3Zhs4VQOYT5Ae/5G+8iR
         cKuUWHbyjX3L2F1u6Y/xIrsbla6dVoTTTjSwltoqpFq4BgDscrVoKBfSlHgpxjP8NFVQ
         4o1pHVaF3UuAk27tegogWUwWN8ajfcTHxwmBNS0PZD2hWP9uwKYy95ytQZzNwk9p5iHi
         qs7BjE05P9ijbZnh0FiHv0FKDq42l73GSwSjr54P9U0ym2hQN+5sDCI1TuAxhRmSYbQi
         Fxeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032481; x=1796637281;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VIb43apiDL2r6/WJQuYyM5geG/wf0iik606v9jzBTIE=;
        b=N7g8PGimJj+HPPOwycQm50fI0dEG/aifCn4UvuqwdYmzDh43iRtFlheST1ckzTx8Xa
         0/LUbyguI6r+Wp3agI4M54RrQFixT4SgT5+u5bAnkyHhxYBD/Q0lOmvWey72oUb1C+zb
         2Ywn8W5o49g5wsK3WsCFUpvP2IFI7CzkYnVWLCGcs7rffCcMu1dPr59uS9UygnpcUTXy
         I+bss5sb3ErU67Quozn+Z/miuw6/oQbvWSNCL/Urdcl+v4JRCtZhMARGuYr3G85SCXbM
         uUxOaCr78ZJVco7OdNwYt3Oq1+zdR2E5lZJIP41rbAtdVv+Az5ZB+fhXsuGcfYtOXlgT
         rXuQ==
X-Forwarded-Encrypted: i=1; AL+hErECk55n/V0vt2IposHYfoYcS+JYvCNPvDbbSooL2c92orBlGBd7+G5IQNue1H+9+htwEkZcyA0fLO5V2Tg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qLCC/jIAdj2/Jih8VqH9AU5IvfkmxJP5SrUxhYODb8QzgYKvj
	VuPmt6PPPUM4m/XcLD1nS2wgjcd5IQQTa9vRPIA/PewOfW7xrImrUIs68ymKta/q8fJ4ATtmNmd
	Puh4X/Smy3vptyufL4dpOE0CZv/Z+jpo=
X-Gm-Gg: AZFdTZcjVL5HJ6F3UpVnPmb1rretKEkK5Ao47Iy45r00X+UUyFZAIeeZ9fa16mWPElE
	dWGov2YkJLvwY7f2oqti5/+DoyaoYa0JVC3oemUUjjFe2dqwS/v5mWp6Exrh3/mPiYTLZO/0J1A
	X7ibXpUD8h7Hp3n1qhmdO4jngtJ7Ez9gQ4/M3CBoK4T3yD4FJazYw8gH2KLw1vLt3gcmUdgQprV
	RGplrDt/yA3ZElmqjAOUtDqq32Xm1TXhkyWnDN9XMqTNqyQwXPWUKNxYLl0qrbtDuEbIFdOPC81
	dPJilSHMTZnI8GF20+FBCaOtGLFtokFM2lv1n4h82tiFi+v+juTemiurfdFee8ikY/1I0icPZnc
	+qldlSwH1Qb3v3YFJpMmvaO1OxSviYv00nr5y9xcLzmM9ONLj+g==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id
 2adb3069b0e04-5c1bc6d29ffmr10959812e87.1.1796032481283; Mon, 30 Nov 2026
 01:54:41 -0800 (PST)
Received: from 847330351114 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 09:54:40 +0000
From: Mohan Karthik <hi.mohankarthik@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 09:54:40 +0000
X-Gm-Features: Aa3M54pS6sjgeWiucX7_ryylwzZ1Dk1xJQqrtmeDOCnUzGMid8tG5SWpPwC6aOE
Message-ID: <CAGmQNxM7hEo3Ys+qO68sfKribLd6=tjPRoSBomuVpZnzU6fd3w@mail.gmail.com>
Subject: [PATCH] fs/ntfs3: do not rewind readdir() when opened mid-stream
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Mohan Karthik <hi@mohankarthik.dev>

Commit dffc7f2f177b ("fs/ntfs3: allow readdir() to finish after directory
mutations without rewinddir()") stores (void *)ni->dir.version in
file->private_data when ntfs_readdir() starts at pos == 0, and rewinds
ctx->pos to 3 at pos >= eod if file->private_data no longer matches
ni->dir.version.

This assumes the same struct file began enumeration at pos == 0.
However, nfsd_readdir_open() opens a fresh struct file (with
file->private_data == NULL) per NFS READDIR/READDIRPLUS RPC and seeks
to the client's resume cookie via vfs_llseek(..., SEEK_SET).  On
continuation RPCs (cookie > 0), ntfs_readdir() skips the if (!pos)
initialization and leaves file->private_data as NULL.  When
nfsd_readdir_next() calls iterate_dir() again at pos >= eod to probe
for EOF on any directory with ni->dir.version != 0, NULL mismatches
(void *)ni->dir.version and ntfs_readdir() spuriously rewinds to
pos = 3.  Over NFSv3/NFSv4, this produces 2x-3x duplicate directory
entries or readdir loop aborts, breaking strict clients such as restic.

Encode the saved version with bit 0 set via ntfs_dir_ver_cookie() so
every recorded version, including 0, is non-NULL, and treat
!file->private_data at pos >= eod as an unmodified/mid-stream walk
that returns 0 without rewinding.  Callers that start at pos == 0 or
call rewinddir() (such as opendir()/unlink() loops in bonnie++) still
record a non-NULL cookie and rewind across mutations as before, while
mid-stream nfsd_readdir() and seekdir()/lseek() callers finish cleanly.

Reproducer: export an ntfs3 directory over NFSv3/NFSv4, create enough
entries that enumeration spans multiple READDIR RPCs (making
ni->dir.version non-zero), and read the directory from an NFS client;
or locally open that directory, lseek() to a non-zero dirent d_off,
and read with getdents64() until EOF.

Fixes: dffc7f2f177b ("fs/ntfs3: allow readdir() to finish after
directory mutations without rewinddir()")
Cc: stable@vger.kernel.org
Signed-off-by: Mohan Karthik <hi@mohankarthik.dev>
---
 fs/ntfs3/dir.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 7ee1a5d..e8b65fb 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -448,6 +448,16 @@ static int ntfs_read_hdr(struct ntfs_sb_info
*sbi, struct ntfs_inode *ni,
 	}
 }

+/*
+ * Tag dir.version with bit 0 set so any saved version (including 0) is
+ * non-NULL; NULL means ntfs_readdir() never started at pos == 0 on this
+ * struct file (e.g. seekdir() or nfsd_readdir() resuming mid-stream).
+ */
+static inline void *ntfs_dir_ver_cookie(size_t ver)
+{
+	return (void *)(((unsigned long)ver << 1) | 1UL);
+}
+
 /*
  * ntfs_readdir - file_operations::iterate_shared
  *
@@ -479,12 +489,14 @@ static int ntfs_readdir(struct file *file,
struct dir_context *ctx)
 		 * ni->dir.version increments each directory change.
 		 * Save the initial value of ni->dir.version.
 		 */
-		file->private_data = (void *)ni->dir.version;
+		file->private_data = ntfs_dir_ver_cookie(ni->dir.version);
 	}

 	if (pos >= eod) {
-		if (file->private_data == (void *)ni->dir.version) {
-			/* No changes since first readdir. */
+		void *cookie = ntfs_dir_ver_cookie(ni->dir.version);
+
+		if (!file->private_data || file->private_data == cookie) {
+			/* Unchanged or opened mid-stream. */
 			return 0;
 		}

@@ -521,7 +533,7 @@ static int ntfs_readdir(struct file *file, struct
dir_context *ctx)
 		 * https://web.archive.org/web/20220122122948/https:/support.apple.com/kb/TA21420?locale=en_US
 		 */
 		ctx->pos = pos = 3;
-		file->private_data = (void *)ni->dir.version;
+		file->private_data = cookie;
 	}

 	if (!dir_emit_dots(file, ctx))
-- 
2.54.0
