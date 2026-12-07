Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618938;
	b=xs7mMnXjiAZDPnHrEIQOrcK/7OoDIp1ssL6nBuZPr2iifiWWiwtFtQ+7OHT7yeFHXyEM
	 LBoLxRLH/hBGarshLQrvG3jYlROq7Fo5Jrn1LOnvfaRs+vILpIqDqlgot+mVVNypqJvjg
	 QWS6m+PR3hOk5pApHCOaa2spKZbyWYsBVG1yOMPweh29H0DSnJ1jo8Wk7iHbmC6RTXN7s
	 /4GLvkh316VnHia7Rc1sJy1eI2wSir6dxfBiOmrnQ8Uk9LbXFYLNCzfHVdZ/2s0fqkSct
	 sabUY/X3dB5LCZIdCeUVnzxxTyK8scd75iP9jovQ0MVUEzz2DYtCyV+9eiN23V6O0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
	b=QrOCKZR6zg7Xadv8HLIVUkBk59d+HxB9Y4vNcBJyLyJrhq5UNE8+WiPu50jJTX2XjrBf
	 ECSYuVidoUsCvmB4HUGNEm1fAl86miVcHmfNIuMl5iM29WQerblYaMt+kviQtMnnCd6Ul
	 WYwKtYIzWKOPJn8W89mP+WE9N/M3R0utRTO04dypQTq6X5S4HXbYuQ3uHMvsIY8MUnlDS
	 Dy1aPy6tB8ZVUqHmZGkJUOltZAfEErBgpsn5ot9n9+iFWidIUuHxDbG8jMuW3YT+V5+2T
	 9nVd+iTnjXAPpNrWKT9Lrd7TTyQ382H94Q+x5wM3mdLmNIExjvqe1HleQwSVvkpk+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=GnJPAsve;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE017606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=GnJPAsve
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-677d35fd1d2so2798453d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796618937; x=1797223737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
        b=GnJPAsve98qrmNsdwxCiqb3UHs+uzG39z/rzU2vPDNJS0znXftCrYcja8uOcMiBXKc
         rcfyK3PHZ4yJ97geGkHLqID4mI/i8MWNREjKwN15nyv9Pgv/Nmjwnunc4ADEaLJQVLVQ
         BbGkx/TQKIT+xC8OShMAvA6Ss9WOT3DA9wqoFvnruj6MWf/GW1ZenpFCbwOizcXPKFck
         2Hu6V38AVD5uvqRvhUPmM83XoZ09S1oJS2Mc4+RgDl8iurrxTfoFVmYPozuYeL6EGc4G
         VlYQEitGOLg7rZCVv1AerWQ+L2UfOyHLme//aPdGkXeW+6Ihh/mgDniu2ZBEWOgiBvOS
         9zVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618937; x=1797223737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
        b=dSTY96Nt+Me/cYb52i0DecVrEQvE1K98lMlIUfousem/FrpFpR4wd2UKPzk8lgTTN9
         3tZXzwobyJ39HM6OCk22xGhZk1iVATaOb5JzKFkyLBInAMqXYf0+eCn7tSkv1BgdDnFV
         L14nipKilhnMKZUTSvtd0tesuYt6F6OMPE/M3hvRm4x0HihP83eaLUL2hwkX1zkb44wo
         MWte5GBGHVrqY2B7UqOhS8wLEbklV/lb0ZHT2yp9cft+K2vdM7LVWcHuUnIl/8oMB9sX
         qGXwD5SAwpAS3nuwVnTdGAfnledhI/wGkupVJPSH9mnBRFP82bfgqdNCL4yKQroaX6nb
         ciDg==
X-Forwarded-Encrypted: i=1; AL+hErG9ecEg+Sur6bKvUlqE/LNKlLWfT/kF/MjZJlUFo5KPtvnh5cuwCJNQsY+BZkkMUijWGSGv3UWU871m+gM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ZVlIXSm1k8kXceegL4dGvv8n2V9KkhrlUqhI6L7v6XbwZ+fz
	567bL+CPLpVHaOn5C2XkDCQDbpoEuBFMJqLiNqsth6UWq68Q2gaa6F6sanRdwMk6MVHKohSo7tY
	dEoRtgw==
X-Gm-Gg: AZFdTZcITsnDXALUiaHiVHGtMUL/rmw4S7mje7EhZE9s0wqPjR/kBPJcYB+RKhAU1VB
	rMntiJwb5zT3xxi2Kt3QpY0tZ/j/RNNo/c3nz05whrm9FGIZ3dSwcyHfpS42g7cQukj7aThGes0
	KUpMDY6HxdRNyZIE4XZjZWsaLv6MWQjOeN63XDWGQu5smF1L6YmtOjXNT74VvwmK7AmyREv+uxT
	A0sFVkPjGIZvILXkvjj9q3GDllVQ1iDLAml4VMdBpyQAOkBSDxFxwOyzKJAih27FQepOFujHDjC
	726/giS7Bayv4LKX/UkRPLmoLH7uI/aOREAJyGx9VQmSSmWZq9XQ/yIJssxIyScdv7NBjAGUnM6
	WJ+CDaI5x8oTXf9Q+5Dqt7ZCTnUA15+GQsmZvGRu7YsdOxMN0IxirF0dDy+uO3bD2sMbgQi1OXO
	6kyCYR/bAHZTBdd71d7nkfR4y+5wcCbr8KPub/TrnO3o7CNOKLxNm7RVCPDwP7AoVCq50V9+Kzo
	1/EmjyUrILjOSrOpXGCrLIoBEnXpw+zO1rZNjte6ONPixNBwTubuzbVX3uYGdpCEz1Uxb81y6u+
	ZS8qJJ8/xvaMOkM6OMsojcM/5WIiONQoNziylSzij5IjCgJDnHJS+3eRfOJb6SpB6yF2FvAs
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr3600257d50.33.1796618937004;
        Sun, 06 Dec 2026 20:48:57 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm4107583d50.19.2026.12.06.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:48:56 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>,
	Ethan Ferguson <ethan.ferguson@zetier.com>,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] exfat: do not change the volume label of a read-only mount
Date: Sun,  6 Dec 2026 23:48:45 -0500
Message-ID: <20261207044845.814798-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
added the FS_IOC_SETFSLABEL ioctl to exfat.

However, exfat_ioctl_set_volume_label() does not ask for write access
to the mount. As of now, the ioctl changes the label on disk when the
volume is mounted read-only, and when it is called through a read-only
bind mount.

The issue can be reproduced with:

    mkfs.exfat -L OLD /dev/vda
    mount -o ro /dev/vda /mnt
    xfs_io -r -c "label -s NEW" /mnt
    xfs_io -r -c "label" /mnt

The result is:

    label = "NEW"
    label = "NEW"

On xfs, the same commands give:

    label: Read-only file system
    label = "OLD"

This patch will call mnt_want_write_file() before the label is
written, as FAT_IOCTL_SET_ATTRIBUTES does.

Fixes: d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
Cc: stable@vger.kernel.org # v6.18
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
 fs/exfat/file.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 5b67bbf81186..a4e1ae686d91 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -632,9 +632,9 @@ static int exfat_ioctl_get_volume_label(struct super_block *sb, unsigned long ar
 	return 0;
 }
 
-static int exfat_ioctl_set_volume_label(struct super_block *sb,
-					unsigned long arg)
+static int exfat_ioctl_set_volume_label(struct file *file, unsigned long arg)
 {
+	struct super_block *sb = file_inode(file)->i_sb;
 	int ret = 0, lossy, label_len;
 	char label[FSLABEL_MAX] = {0};
 	struct exfat_uni_name uniname;
@@ -658,7 +658,13 @@ static int exfat_ioctl_set_volume_label(struct super_block *sb,
 
 	uniname.name_len = ret;
 
-	return exfat_write_volume_label(sb, &uniname);
+	ret = mnt_want_write_file(file);
+	if (ret)
+		return ret;
+
+	ret = exfat_write_volume_label(sb, &uniname);
+	mnt_drop_write_file(file);
+	return ret;
 }
 
 long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
@@ -678,7 +684,7 @@ long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	case FS_IOC_GETFSLABEL:
 		return exfat_ioctl_get_volume_label(inode->i_sb, arg);
 	case FS_IOC_SETFSLABEL:
-		return exfat_ioctl_set_volume_label(inode->i_sb, arg);
+		return exfat_ioctl_set_volume_label(filp, arg);
 	default:
 		return -ENOTTY;
 	}

base-commit: bed2920b29eb46b884f8b8330e3e903a218ee672
-- 
2.53.0

