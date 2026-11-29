Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916484;
	b=CbnlIS0uwUmV5CZBa+lIsrjP+F4tATYoHK36Sd5jQc8CVtYMRN3l4ZIY+/7OPtMWGze7
	 7mnullDdV7xbXkK8CxZ4lWdR9b12wtcgb2vKDaB+DwciYpIoAfdM2n0rB0/H0WQomqN85
	 GPgpXVHzZt2BD/CRAyyVeEacUNJo3JV/Pd9VT+JhUNgFMZn/nbSfv3EpwBP3yRXqHqBYr
	 Ma8ZDqsNkB47EacFyUKZlbOXimnrYuJVwDPGwvvBSXuqTFRgbg+DZpt6V2wZ7wyRp2pOd
	 7A5zcBsXRVFuOLDPy446Dk5GcEE9F1bc794Zc547vmocZsKpxDMeRaWU/xX/wy4Ii7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kSj7pDrXAP+/hvwKTbkrZkuMCUjQH8GFPL5O5FPIsdA=;
	b=QdjUFOZz4rMRCGeZ/WDOmrQJnmzFLgiUulx0xxuQLb4v8aNkPtppNRjj3jGyDroLyI7w
	 EqjU7zamAPNKfjLheQPlQHBmX96Pcdq1un9O0lZePGS/gXTb6mdraTKG1MJ2Duw9QV/0D
	 8SmvInf2aojVXUWq8fnOHCQebRQnHjOZ+LALK1SAYDG8d4ygy9pGAeVihELtfM+8qx6vq
	 70eJ+Gs0O78V0EB0AAfMgpYlF/p8bl0E7WPkR81xpJUSuT/21lehU7BMWf4JeAq5Gnptr
	 FjDNVQWHhtso47eXAr4PJre6YBaU8m18xScm7WZHPGgCuNmQW+LOz9K1wVsygGv9CfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLqcBrwR;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F69606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F69606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLqcBrwR
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5366ae57896so94558641cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916483; x=1796521283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSj7pDrXAP+/hvwKTbkrZkuMCUjQH8GFPL5O5FPIsdA=;
        b=FLqcBrwRjkCsFDAoxY+Jq25zu2n8crRBGSjVVEbPeQHCDuDyMCIgyWj9zup6mXnErC
         yGSmoXAL6c3cq6w1peSuf+18j4QqE4RtfKbS3oyoXQtBzyhmKwFst5ygdrtdOMvp+3On
         nmMySgh5mjulBHHtoc/jNd0/NJeqV6jPl3velxsg0V5vh2NC0CwICjPkPp31He/ETxNB
         ZLNHs/MI2V66Yh9W0iCEuFtrByrlCp5kSBqJcNSaYopSqvf8xe/fBEbD3TccaCzfF5CN
         eL40HJSzoBg1I32U7D0L34JO5xRASo0DbZri3X6Qap9/GAcIN23MNHnbsncky+ko2+AH
         V5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916483; x=1796521283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSj7pDrXAP+/hvwKTbkrZkuMCUjQH8GFPL5O5FPIsdA=;
        b=Y2a45ORVnhS21OxCTLIrCTUGEKqSBupnhX8z7XYyquuh+v2YGCZRQrIlEEqV4SejcR
         aaMfjUf2M1+iteMQ+gNJXg5dgYq3HRqOhW0sQ05YRCJmGUjbg5rS+HUAbBWG/7oFgQwK
         Kb92ShjrFUFZD7JWI78oysUOVxHlRisGfF/+bQRsxleWjFYZisDassDAMAX9LX6JlU23
         E5HgPeWVOzmEG7RRe8M6nYsQ9VBp1VeeM7Z9cR9BZMirDvDVndg9NoDrAHb27HR3Yuad
         8uu2mrJ7JCNHM6K20bc60372kpIzwDt3LCfLrxVOrqoC2vbNvIfPSd3SlYEt4NnbM9YO
         1FIQ==
X-Forwarded-Encrypted: i=1; AL+hErGej3yOJoc+PwFYiMPh95FPbg9Jq/dU2AW7/ST5jYmQWQni5CL5x3iNEWg1dOGLKcYA+ky4a1/MbmV0QUA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1oM9Ixr9ZZuKrCXY3TJJFBo9Me0NgyrtgGMefcBOI56Th7fud
	Q+sclvyEGbu5LhJGUL405qqOm/6kMX5epAoXIhMuWJhKKOIwW1UQozd4
X-Gm-Gg: AZFdTZe+uVCqAFZMok0Sj71zJk9J5hH67bqmbiZY/027e7WM9P6xFQAjAXgBtybVdx8
	4cJXHbD9vUV1jPhnfUCEwXMAZvLXV5vmtQq736nI4PkCbH2myQbOERuwK0aGjtNeWrqKYyZkdRh
	cfXMv1RpKfJMPQ1S9zE3tIvajUDVRlLxKKQimIJSi6p6+5zW3vnOzKU9y3ahO9tqz0welu9XMC/
	OjbTT3ygb9kxluVFY882ZvOzMUGmBvsrlxOxhKgu0haxqRiEnVwPUNZ2oKzQhFk209Y8BPK23Rk
	ymgWnwgJ7ccChZe/+gjmVWEl1AvbfGlZdqlHzwLbEleM4CED2IaEhNkHWZKtLfDKCPuRAVuAgFm
	i+8IYUad6aABC4dGWnem3z6l2C+auiXBFaA6u2kQm9kug9SIBaOcu4lVjK3YerTG2GTv9s94YeF
	FIHVjd0jlzNcbZgpcRCR6TfWqFTa/Ylci2FvfKvl6O03Kr6c1dL5Cq48fPiTgPBvfVPKwYgLL3y
	FwFgWITrRbPLpahkPfEEuGz0MvL7xKO7IxxhUw/qeVJFLg8Jw1Rgf/L+Xc8NJlgY9u8QKnKVqzU
	SLsw4WvzcWV4VR1qcGSiQ05VC9YqDSssV3og8snMmRoQuHVP/kWUh0Vuew4k8bZC2u50XRFb7TA
	E9JHR
X-Received: by 2002:ac8:598e:0:b0:55d:2f53:4e89 with SMTP id d75a77b69052e-55d76aef4c7mr552707481cf.71.1795916483270;
        Sat, 28 Nov 2026 17:41:23 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm247792091cf.2.2026.11.28.17.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc
Date: Sun, 29 Nov 2026 04:41:20 +0300
Message-ID: <20261129014121.57356-1-ndokutovich@gmail.com>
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

The structure used to embed struct vduse_iotlb_entry as member v1.  The
fields were flattened into vduse_iotlb_entry_v2 later, but the
kernel-doc still lists @v1.

Fixes: ebcff9dacaf2 ("vduse: avoid adding implicit padding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/vduse.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/vduse.h b/include/uapi/linux/vduse.h
index b7f8c04a0a44..2fb458ea7ef9 100644
--- a/include/uapi/linux/vduse.h
+++ b/include/uapi/linux/vduse.h
@@ -298,7 +298,11 @@ struct vduse_iova_info {
 /**
  * struct vduse_iotlb_entry_v2 - entry of IOTLB to describe one IOVA region
  *
- * @v1: the original vduse_iotlb_entry
+ * @offset: the mmap offset on the returned file descriptor
+ * @start: start of the IOVA region
+ * @last: last of the IOVA region
+ * @perm: access permission of the IOVA region
+ * @padding: padding to align @asid
  * @asid: address space ID of the IOVA region
  * @reserved: for future use, needs to be initialized to zero
  *
-- 
2.43.0

