Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358876;
	b=tWe/es4QKxCV4pw+wY0J1V3EhkR2gdKbwAYjHcOWm9q6CHpma+C/KOR1T6hBFKeNzEsX
	 hDTqK9mu5PdMaKEmbSqs6aAr7RLBNd0lZtx/3o6hxgE/ayOQ8smMDXx5/ng7YrGyV69Yp
	 cMFRHuVSZ0BgCMvc8J8IwA129Pq4ZyWDmheAEyAJWCgm2t06PkDZRFtg+YO34oZSuiTAb
	 WChDfmS8heAA2cUFIKh3DH3x0iRM64RqEjXz++vH0QBKCvhYdAGJLOXnvZBu/75ePMGsB
	 uIjDYaignixvi7ONvOmWT9WClz/NhoUETqXFMs1zZKw1m2IEpw5LRkzzpjkU5O2UfQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+bTyy9c+8BzW6Po0+qWll/CDwY2RoknoYQDa+Pqox6Q=;
	b=Xuv9fS7zXY4st8+beEaATd/Gq3AgUTlCE+IZO5/crWKA4Bt4o7N8DApOlgVNCHZJcIY8
	 /EViCuK3QCk3edTaKLJRER+mEJSM3MnXaEep9ibNnN12Ns432dkYgo2wZp61JwdufbBr/
	 1c6U7VJSKfZhzYNdPci0emkZ0g6nvzbFejPqaQ3H8DUgocwunFgW3xdI/Z5C9+5jLXjt3
	 B5APnNliQeYm2DsKe+7Pb2m2+eo7PaoQ9HZ1fI46Y+MMGCKVqCv9Rx85t4Hepqijhyh+2
	 BMN8ca049+5TYuU2o7mnoMdZHPb+EgOFDz/08qs+24DSHr57H9438JkofpLG8LidQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptd2WSPu;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90380606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90380606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptd2WSPu
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd3968dedso11601525e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798358874; x=1798963674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bTyy9c+8BzW6Po0+qWll/CDwY2RoknoYQDa+Pqox6Q=;
        b=ptd2WSPuIk68bQuRHAvOy7yHcTBkvQTnx00AGMKqJi/PLKpgpXCrAALdHrLtk6ivnI
         BrnTptJbT/N02yyDnuWQYxiNXSN0uzslV6kja+uSqSQoWA38aWkigyHdEaZvNrVgt0Vz
         gK5xrGQvuZFhzS3G8I0ER8F6G+ETYD8+b3zilXAg3E10lCyuXIVZZ2OfCffICkiIS3l1
         P3jicf59+E5uu2IA86OBCXKSci4yXxeolF/zp031mNs3se+H+eGxIwUE8obiI7thuMW6
         9W/nUoNVnIFty20LTSnjhkziRSE0ZfF/81pPNcmgjPu9NoLpyEe33YsZEkJx07AQ+AQx
         YVsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358874; x=1798963674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bTyy9c+8BzW6Po0+qWll/CDwY2RoknoYQDa+Pqox6Q=;
        b=jH8XosYR7dshhwH2tcnZ263ljh0TJwh8adSpoyBljah3FE7rJ5YBvaDfmKP34PS3o2
         QCUkjBs+GK9uoOezT6OzcgEoVkYedZgkGpmP7hx4GCJ9bH3VNckJMNPeQgKr3BIEQQIr
         9XHUY6e8FLFx6RNVTQMIPxmulGFkQNBLidYJYvoDlGG22L3AonZqECJPj6ETChgW2dlC
         lV565WiEsfKQPq+gaYLvkRjMh0EuzSoEJ0wmzeVVODSeck1TS+IseRgzy2wjc7QjkUgZ
         I8qAQkozuDnDaQRL4idNrm7Y3e1YqtuWQhD4QYuP2UXwPTC6y44EKNXQogUxtAh8UP7/
         p7pA==
X-Forwarded-Encrypted: i=1; AL+hErEeaiP2GPwQsXRaZBHnuLIprjQEQsg6uSQ9GIIZ7Ma8paomoKSjtXWSHiQzqjsP8tLwUp72kqf33pazbuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjDJ0xQN2NcCtmlIPbCgMnxZDUYBPAQ+rqwvUMZqFnk8cvQb+1
	vWWg5UigpvYbY2vfmxfIfKq85w3X5zig9d5ifrjrQWdk8sf2h9Ia4gfM
X-Gm-Gg: AZFdTZeotKGzTp+NHKFQScq8beVmdVxMOUm2B0+DK9NeLgPcdP3MSvGjpVuu09Tp/WW
	80Ds2/4bMF6K++YQfcj1+3+TZf27x0P9kQDHxT+LbnVeR5iI7D3ZFCc56XkYy4/onYTGD9IuR6c
	PW63IDwWkSlJ//3rEpkHzGoWe+kxw7ctx2Oq2RFXiMvGP5+n5NejGVXvOuE92bSnTAb0Q8JkZPp
	xnjOf6BDHWgJghYllKR2QEiIq2iHDxu5esF1I5q+Ffcs5+WL3mI3X092PZ+66Qr9wc8fGAvfJr3
	5OSclnXE9HvpQ/wOOCAbltT98qHdwyqhKlavMYI9b49VVlhudi1vJEJ+BBO4Wh+1dLLqtAJcRKV
	UKgMygtheb6A2PZDW4BoeK65e9CT/UWntL8RPSgaxYq6NL7FgEds4D8HHp7eCBtAx3P3odBGKo3
	qjXX0v43Q/uojiaGxYZch9OFUukyUGkjVTq8Q/yOO8zxsNPLV2K8gjt9G2ILd8/CJDkHsZx1feK
	ayCIegq6QHaZem2naiG8GzCXeb86kMwarNGvY4UNRi3Cjo1Cc2Ol56gaEqo+lM1MLjKPEfh49bt
	jdLT5eMEOgJFgdIP85uV/53AX/vbwGhZ9eq/ec8ioLAxn1bNU0ocDVOMjyGx8t3jq14SqvdlwZB
	XgnZO7njBC7qZcC4vApn3JP9y
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr275543735e9.29.1798358873752;
        Sun, 27 Dec 2026 00:07:53 -0800 (PST)
Received: from DESKTOP-6M0DCTC.localdomain ([187.52.242.65])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm567147755e9.15.2026.12.27.00.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:07:52 -0800 (PST)
From: Muhammad Abdullah Maaz <krnlbash@gmail.com>
To: Scott Branden <scott.branden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH] misc: bcm-vk: fix false fortify panic when appending inband SGL
Date: Sun, 27 Dec 2026 13:07:18 +0500
Message-ID: <20261227080718.350-1-krnlbash@gmail.com>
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

bcm_vk_write() allocates room for the message plus ib_sgl_size extra
bytes, but sets to_v_blks to the size of the message only.
bcm_vk_append_ib_sgl() then copies the scatter lists to
to_v_msg[to_v_blks], and to_v_blks is only raised after it returns.

As to_v_msg[] is __counted_by(to_v_blks), the space left at that point
is computed as zero. With CONFIG_FORTIFY_SOURCE=y and a compiler which
tracks the count for this access (seen with GCC 16.2), the check in
memcpy() fails and the kernel hits a BUG() on a valid copy. Embedding is
enabled by default, so sending a buffer with a short enough scatter
list should be enough to hit this.

Raise to_v_blks before each copy. GCC reads the count where the array is
referenced, so compute the destination after the update instead of
keeping a pointer to the old end. The final count is the same as before,
so drop the update in the caller.

The problem was found by comparing the fortify checks which GCC and
Clang emit for __counted_by arrays, with the help of an AI assistant
(Claude), which also wrote the fix and this changelog.

Build tested with GCC 16.2 and Clang 23.1.7. The function was also run
in userspace with fortified string functions: the old code aborts with
GCC, the new code gives the expected buffer and count with both. It was
not tested on hardware.

Fixes: 3c69d52e3e12 ("misc: bcm-vk: Annotate struct bcm_vk_wkent with __counted_by")
Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>
---
 drivers/misc/bcm-vk/bcm_vk_msg.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/bcm-vk/bcm_vk_msg.c b/drivers/misc/bcm-vk/bcm_vk_msg.c
index 17114092a284..bbc8ebfc8907 100644
--- a/drivers/misc/bcm-vk/bcm_vk_msg.c
+++ b/drivers/misc/bcm-vk/bcm_vk_msg.c
@@ -549,7 +549,7 @@ static u32 bcm_vk_append_ib_sgl(struct bcm_vk *vk,
 	struct bcm_vk_msgq __iomem *msgq;
 	struct bcm_vk_sync_qinfo *qinfo;
 	u32 ib_sgl_size = 0;
-	u8 *buf = (u8 *)&entry->to_v_msg[entry->to_v_blks];
+	u32 msg_blks = entry->to_v_blks;
 	u32 avail;
 	u32 q_num;
 
@@ -568,9 +568,16 @@ static u32 bcm_vk_append_ib_sgl(struct bcm_vk *vk,
 		if (data[i].address &&
 		    (ib_sgl_size + data[i].size) <= vk->ib_sgl_size) {
 			item_cnt++;
-			memcpy(buf, entry->dma[i].sglist, data[i].size);
+			/*
+			 * to_v_msg[] is counted by to_v_blks, so grow the
+			 * count before referencing the appended blocks.
+			 */
+			entry->to_v_blks = msg_blks +
+				DIV_ROUND_UP(ib_sgl_size + data[i].size,
+					     VK_MSGQ_BLK_SIZE);
+			memcpy((u8 *)&entry->to_v_msg[msg_blks] + ib_sgl_size,
+			       entry->dma[i].sglist, data[i].size);
 			ib_sgl_size += data[i].size;
-			buf += data[i].size;
 		}
 	}
 
@@ -1201,7 +1208,6 @@ ssize_t bcm_vk_write(struct file *p_file,
 		/* try to embed inband sgl */
 		sgl_extra_blks = bcm_vk_append_ib_sgl(vk, entry, data,
 						      num_planes);
-		entry->to_v_blks += sgl_extra_blks;
 		entry->to_v_msg[0].size += sgl_extra_blks;
 	} else if (entry->to_v_msg[0].function_id == VK_FID_INIT &&
 		   entry->to_v_msg[0].context_id == VK_NEW_CTX) {
-- 
2.53.0

