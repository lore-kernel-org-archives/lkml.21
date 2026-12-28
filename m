Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798426503;
	b=jVOYxhS02DuWORGGYVALG9e5KladHKE8V+1RZfPtas0zVp6U027hR3FsaTNay5Fh2Lba
	 ny+JrHRJ69jq0ek3Ul7K5r7iNsiz5fGE4vKwpVXt6VOJzsT5iGkDj/nVyv/qsBWrK0ouz
	 IdB97doTdQE88gxoUM/vBUw6LsciCo0h3td6twtbCzM2EVzjzq4vhvbpFW3ftUNC/wo5S
	 ZX9kWi6Rlxh+qY78q/X4cqJjMQNX2uVfB4nYjgCLq1fGhJBXaUsPN6/HTogZG0n1F1q0O
	 vwlcNy6GKl6FWpxa3pjHFWYlo9SOWZxRQDb8Ns2RrEetYe7gOkZpMa/m4g8KnmoRrkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
	b=k1qiLBU75IlUrR2poojBZBOZsRcMvOY+NDGID40msv5lpFy7j4RHwzFv5bfT3GJaCJs6
	 o/5YsFvEmk+956MEp9V7dUI7LUG7ZfpM9WRK32LF8JeOIUurEYhtNn+zrsK6aaEbP8zPY
	 gD5DWOyDvkZR8jFiki3FIhLmUd+sTgyPMM/WF+T9ITxUVU1ra0xdlm0AZuoDCd+TYagUs
	 82p0aA3JZKhNGRuwHEvuKQx7WC7NMucI9E3/mfElIFfQelBXEMpIRE03OIjyWWQ2L3308
	 mmuu2jVmmM9fqnZKJTd8RO/+UpWyVD9rxZKS2+t0J51XFzvht2a8ufmCnrqOk24S24w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSKTQ5se;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37312606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37312606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSKTQ5se
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681edb86d64so3417972d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:55:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798426502; cv=none;
        d=google.com; s=arc-20260327;
        b=nG9pIFOQ6+qloDN/ckULaj8vo9nRYzYmepjU1SniatWTV+S1ULYRaNsDP6TZIjSho/
         XzETTQG60FHzyX0fWRsbL646E+uYbHxqGXcjKfHe98HXw4a1Y9XNFzm/hlVZzNUx6nda
         E8qKOB/N4MzbwA4D7q++b6FqX3b2pe98bQNFaRysRioYf+4ztZarNqU7T8x9hGCLx6nZ
         8lFYc5/90hxPTRwfNtaTu6eUG1+5lA8PUVi87tDAAL124HzsoGUw4uX/CTfIpsGW4jh9
         zBxfbVfzhrD5cvGvwNzBjwR+L+eJhjW7rknwUs5mPnNwydf8ZOC+tgfU0uovq5BnQgAE
         3dow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        fh=LcIMjPTvcknksP1mzRpEgiMGA704qPsjfPfxfNUr64A=;
        b=pnEE93evxi+uJQOsDkngYdmg7/aO7STvMhltfhzWh1okZW9klyfr9zZKc5b2htSgDU
         LfJ1E7lBB0zXMVXnCOsuNhb2SqXJZ1yWHdNPSuW3m038Hhwd31VY6UDgVtZs3VxQ4kRq
         eEFMg1phi4xiTex16qCUM3+otFX7F4dO8aLaCAPmpO/wdqoMvDdDnxA7Bpkz1uq9nj8v
         AJcB82YCym7arVB5rkwySk2znQHpQKG7NA0hIIeywGrqhg4neev4KsFmH4pbBtAxizLr
         UTC9XesG8LD9xDQkr3bOiHnUD4QRsw/7AUt8Qc7dDS4yRFBix9dD9cQ9UuYRvOJgKL2p
         83PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798426502; x=1799031302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=ZSKTQ5sedJDLBDgVHGfd1qdDGkIDsIHfiRwAm7+hqT9Hl0bXi0XxfQmyXvUMmvfYB4
         zmLqyLqIK1S7/lmNeqhJSGmcmBf+X4t4YbauxYkWz0fFuHEEKUnC1Z/HPU3xFfhn8aER
         x9Ff+dusVgZKdBgan5U6hFr7ovdw9w19Y5R5w59Dw4+W0Y/65fDYcwLi8cz4gQc4hK+x
         B9NQaJX8TekIPErtRSNNtgAkewJ+DMwe/MeqK2Ik/0SWvZsRkHx1S6PFOGMu/WtcVCGd
         i7PcZ7GfAYMTHsvGg7+3aQlT5x1j/BAzQ3KrDee5enA5Qn37Gr4Zqj+MAVa5JZtNVqG5
         SbQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426502; x=1799031302;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=vCkbFTZVi3a1CIc7vTZQEuFvqmSmgW2AgjfHaxKoAsew6XZzUXcgfKDIaUzzjDqRv4
         RTt5o3wfNJVLNDM4NoDdZzrhTFrVgtcf1rm7BDvX0sWvVHzKPRfG5aC5FZ9iA2Sosab/
         6HGjRvSsMs2BjVxT+SbguO04P73saXE54Wx1cgGRVu1CUbEeSbyfhoNPJ9bjgcwczK+v
         qCeBq0zUWBwbjaqSJeREKjUJwHpYFPKnfdZ/G6RYkepewHtPxQ4cxvCKfwVxeIp/iR4h
         WEjFx5reazpL9LoA2Xoy2BJ8MtpL+1mMgM9QiK0poMnu6Qrg6cc/036eb7UtPZLCaPl0
         9rYg==
X-Forwarded-Encrypted: i=1; AL+hErGLcscd0NJQxN88QgWb7nA1Ur+QYdatQ39kBhfFV+VGdD/075Sixmzo0jJPgXIz2D3naHmZ+RumlHpL86k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE6X6hL2fZkyM/LoJlsdeTLxdJnS4E6kOsKyDRaD8zv6bXfDo9
	Y43oPx6WM2/a399MV+81P6o8308EuJQbffKWF6ZRrUZs17r84sFLKM6ILWxTg9XvWB2jxk1TnHU
	4xXMf7fkjlD62ADlWW/eF8tFRpzmpiUZAiAtqmFtWPQ==
X-Gm-Gg: AZFdTZea+nqOjGEfvKLVc4S/BdLO43Ozs9CsWy0lCXEeh7FrOBtG0rWgbfVI08FyL27
	EESnULbgM8LF32lWmWpruuDvIdZpRzm++sNnT8dX1vQxDlAod8pJh567rsh8c6TJtLxTwfW17WS
	jc14RAvTY675acYvDz3DQ16o38SeQ4D2c0SD/MuZGEVKotVRUbNaurVDnuUQG8P7T/hFIuFuBbk
	cDKSUOsy8nYee110lZs+VAV+fbcuYvzIbTa9Ri9ifujmbnJGRS7K8ApgRt6glqP4nkxPrCCAwRM
	kI2ji/6aq4EOdqgj70uMs6ZHQOLJUrJivgGRhtSaeMyf18ZgN4/xj4n0LBADwJobbl7LgGOZMOb
	Fw/m6SKfz0rsCigyq5rWCXEs/hm1ZQVOuLRUMYU5yutNhc15iYleemEWGBKE=
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id
 956f58d0204a3-6820eb5de78mr5943385d50.78.1798426502245; Sun, 27 Dec 2026
 18:55:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zhenao Chen <huocaijiasuo@gmail.com>
Date: Mon, 28 Dec 2026 10:54:51 +0800
X-Gm-Features: Aa3M54qU_JCNdJpzzVh9_YCTzRzPp89Jef2WqP4d09kG6Bb79GTzq21YBI4K2wQ
Message-ID: <CABY3jGaaoJ9jm=qvyiqyOdJyfBuvzzKrHuR=Wnzn6Xo6V+2S_w@mail.gmail.com>
Subject: [PATCH v2] Input: hideep - fix sysfs attribute permissions
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v2:
- Also change update_fw from 0664 to 0200, as suggested by Dmitry.
- Resend in plain text; v1 was line-wrapped and did not reach
  linux-input@vger.kernel.org.

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c
b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
  return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }

-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);

 static struct attribute *hideep_ts_attrs[] = {
  &dev_attr_version.attr,
-- 
2.43.0
