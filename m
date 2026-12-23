Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985980;
	b=npgqqaT/8ICudLp+UvINL2S7wY5+gt/JCmLsq4qW8z9/YTQa/TE1diVPMYgiu55nN8+D
	 Tj33qeBXdwluTqt+7SDI5PHwGDnUJ6vULw/FgQBSUFB65jpuUUmbcwnk6M1pnJwJ+YBt5
	 xFN5GxyJa/U1Hf6KDk/Vo7YrZaPO5Dr7yx0S6ilgmlBuwLmS31Xm+HbylJRA78MqfMRHJ
	 A9AgaKHDtM0cm5MQy3ZLrBjeDkjveh10uV18yDgxg55b3vFlza9JqpZCU2oHbZHh6EBM+
	 SIsFFDR+s0fuge+u4alGU1aqQdrRabaKQvHoWUrNNFoXQxmq+zYvcVjVvrjBB6lXgMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E+tfQnLule5holu0GUOd3myAXKIL8huFFFtePLIhhxg=;
	b=3xG276L39Ux24b8fL8QeJAmnMTUUQN2FJHm8O6sV3ciAQX/ZH4xEGK+hB+NBYGC3BxFk
	 KHnOyewF2UcCuiyz6HhFrJe5d9rKh2IdZ8rb5JqWuhyO4IjVzlIXrV+8k0jdZocX/Ans4
	 E5NtThNMNVzl1hebLGG2ojyzspT1gBrrh8h5fvLH5iFnTHMR0XIToHn3NO0/8kDn0JoPP
	 KiKPqv6nUfpQ1GecZCiI21HMd9+qIJpNj0bPyPGxPuEq3cItXl/EQvs1o2S6299XQ0Sq7
	 4sJB5A+ZErGelBmMkarUwvqJcpsrSCpVot94GYRhCA3yaumZszkIJEvYRHOEGa6E14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1uej66r;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1739D606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1739D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1uej66r
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso1534292eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985979; x=1798590779; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+tfQnLule5holu0GUOd3myAXKIL8huFFFtePLIhhxg=;
        b=c1uej66rPf4SFxw8nOYitEy/ASjiTnSTse0ag3rqQ10ZXSFBhJfk+88axegkzAG4+s
         6saOGoinkjtNzfTEKiWFTXTlJJW4kvPN1FZDoX7WbNJXqG301zfIzb7I3yANXYRsQ5Kv
         SeRP5zetWVZmTM/ir94s7mJJxGHJgmc1mRhpKqZ590LKDqY7vIQBxpNpm73EpM4niQkn
         IMnp5rPLACjR32R7rvsy+gRboR8/YKe6E4ZYed8m6NDACFnfONxVQEaiAqIW0+h+hV1c
         wpJVX56Gqk23a+N9mtqWvo0ljfgLfCCU7q6Wyb0YM+TwN+jOFkVsGsnR4XpSeNJYhoPm
         R9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985979; x=1798590779;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+tfQnLule5holu0GUOd3myAXKIL8huFFFtePLIhhxg=;
        b=QKV5Lfpo7LUYDFHd91qis4FK4nTBbvQgqwRo5qmQhSf00Pn475bZZZNgLGS55vW4/F
         oKkBTdP/ODgUIYPXWTJomLX2VW/3s4usAH9zrlduvr+jRyI1pUdo1cCZvrSOc+Gw1P1i
         xALFHjvAuHsE2oAGj3vvHELW4Zrj+HV/GVTiC3A4k3mS2ft9vukGwUwcZzM27q2jVtzJ
         Ima/62mf7B5yrYrA7Z4a0Fkh1He+jJMnmUCsanFcq5raWDYyXSY1VXZqK3tGhSzl2jX/
         mrIPSq+SJRzQUrslefKYdten6IVjYegWyxRb7lXvIYlzXpGXLD+EzM3K1EhpJsXdD13h
         /hgw==
X-Forwarded-Encrypted: i=1; AL+hErH5QuUYZmHS1xqES9j88UmSOv8M1vhjU1lZYnIpaIbYVva8PfaT+/1+U1N0QesOZwrBuq6X09ta+OmJpiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq+ghDeEiRYC2IZVT3QlTisX/PoO3qa3KKj1GRFak8oQiheTdH
	qK3X+x8SMkSK2D1Fom3irqJjDyrCTz1sSq41Q96SXtsaeb4KqsDvzXN8W+4yoA==
X-Gm-Gg: AZFdTZeOf//Wv71atqAKrZ8AVuOkS/UffoZs/HFa7IIID8ygmT7RiF9MGifncjlXK9t
	N9rrpe0yfsxULgXz5WOH3x1eJPBRwS9N/KKGBv/JN63xhCYKXF9knv2mn/No6SSGa7aSV4SxMdV
	92zuewumAsAlXXd+P3SWHaINAysCvge/OZhhO65AaYcWuR6WgXYywvn/5r6g48g38C/v7l/9Urs
	4hKDEwUvqszHCgMtP9l467P7FEWSapTH+ADiaSY5Mx6Kjmf2apLVFKex8ublOiS/mO/GVxzWxoS
	cRtCzfKzsRXlUKInhRMfGHM4emYML0Mv1TUzrnqzRHHVyuYWCoysm6t7AqRU1au0ZASKAjscE+C
	663ueBlmoPjzOLsGExDHdKOay7pe5kab7Mh2ZBAcMqpNKSbMKvpjDJP4QGZ2JCllA5XlmrEueov
	zGNlDXGL1xf47+aDhEB0S+A0TwUOCy0HYFZLOPXNwA0wEUx6/tamg5g10rGmT8u+Pk+UYh3xDjH
	2xPJ3o65PWqNftrap4+zVNs7Z6r5eig/VTkKkaoEHRkl2TgnfdpuYQQPFPgscE2QwMH42ehLpmw
	HRtJ1XFyr5WGuIRp+eyroUL3lrmefc5ovf3xeSGuzI/iUIipTlAnidY=
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr5563227eec.4.1797985979245;
        Tue, 22 Dec 2026 16:32:59 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm5117160eec.0.2026.12.22.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:32:58 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
 linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: report st_nlink=0 for removed merged directories
Date: Wed, 23 Dec 2026 08:32:50 +0800
Message-ID: <179798597087.477337.6839633131337914641@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When a merged overlayfs directory is held open and removed with rmdir(),
ovl_getattr() unconditionally sets stat->nlink = 1 whenever
OVL_TYPE_MERGE(type) is true, even after the overlay inode link count
has dropped to zero. Calling fstat() on the open directory descriptor
therefore reports st_nlink=1 while pathname lookup returns -ENOENT,
unlike upper-only directories and plain ext4/xfs/btrfs.

Check inode->i_nlink in ovl_getattr() when formatting the link count for
merged directories so removed directories report 0 while live merged
directories continue reporting 1.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index b2cf151..b0f311c 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -295,7 +295,7 @@ int ovl_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	 * other utilities.
 	 */
 	if (is_dir && OVL_TYPE_MERGE(type))
-		stat->nlink = 1;
+		stat->nlink = inode->i_nlink ? 1 : 0;
 
 	/*
 	 * Return the overlay inode nlinks for indexed upper inodes.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
