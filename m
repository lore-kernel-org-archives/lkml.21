Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171964;
	b=X5mo3ppXY97QdbbLwbXTukQK5FfvKNzkEFdzg7vjyhFqKFddWC9orT4vBDi1KI278u1N
	 hUbhcSkvI/o3Rg6zSxC5e7zz3x8kcLM5FOOTs06cpBgX+9Stjf9MO7a1l2I0+LpqGNO2u
	 jjUwPkgr9nXaEVqNQup4gblqdtQHeooSQCB76Eom7aJj9KgijYkz2ymWYKck2d0tdEFu3
	 Ba34A+lK7bjhL+x4ZuD301DoskkQKRaHMXL5249uf8MqfzoDKsWg7WBcEsQYzbtbTdGhI
	 LH6vyuXISF2TlKXz3mR7iWg+P0hoGuM6SfYfU2ri5ctUeaB2CcQxFticoNORlEbeM2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
	b=xv/gJ2GkwDHMLO4XTW1eZuYIxI5YA6aq4pmAmJHOSg/njCkQ3hEbc0uOeQUNvoyhnHuW
	 +5WjPcuQ+sXqMp859192PXsG8lFrcKj45heZt1rojZeUI8egfKuEJMrfAN6erx4yX5lWO
	 hiFp5801oFSym8oPIejqIapofoM0DVzyDAZQGiilClhLPsZ/TNo2l+WgcN7Rp6Re9Sw4U
	 OHcZq1EK3koU+/M2jO3bHLBHos9+Jz+aZqjklwrK8WGqJK/xpoZGDBJu+nIINdbO7W16Y
	 GW5omtlrmGyAfB22mExPdOIDNI6J9YlpSLy1VGUxSFU6UhYFLXIYmpWz/xlLiLzL5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvTcCgeD;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD4D606A320
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD4D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvTcCgeD
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so143980051cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796171962; x=1796776762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=xvTcCgeDY3OLheD7xJa+UgGrGFG6qlDiEx8cID2//uCs+p+/eoz4ZwI/8VOGKHueOW
         hiBAs79ouPXH2rOKjWsQOsjQmrqfvqlB1Zx8DVW8Y6ng8tvtcH0vwXuk5Sqdvghu65h7
         cOwm03zjsz87umFtAXkYk4RnevYGOw/f4e+D6yS7W+/dzTbWoVYqkBPtCClWwEoYH3Rr
         THVYB9FYH2XNVQLLp5EZD2ImYXt+OfGuWonknarn+8log71/lgYPS3mRQK4OSTkN41UJ
         IWJKkb1yLgoW/oVDbFnlltwLPe2vdvHKtll2goFv1wCJqaMAW9EYPgJ62nS/WcTR3yJ1
         UnEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171962; x=1796776762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=SXq54L7JqqgqcDTpGMyXG6742hjfuSKvbrctWcUR2ydcVF+yjDXKSii/Jl7lpXqUjm
         hZGrfpSY7mmcyjxFKg3Pze3jG3ePnyzyYfnjopp/AtoDQODsL6AiuIbEoN1VQMtHTvST
         4ISH7IAIwI0j6tpsdXqwO15x/lj7Wau+I/M3Kndx2/vmAI4av5Ti519MQpM1f+BN1VOk
         VIWAjfwBXqxqz/6MVkDqyVH+UBk2I4dFiSVgtB3UEh6vQVckORG9vyUTAcdg+gpZh23A
         29CklH1BxBTN6O9VYJIFmOBhsi37Q0XcKQ32aPqsckhcc//6A0KrzCQfg+qI1jSSePD1
         7qSA==
X-Forwarded-Encrypted: i=1; AL+hErGJXdET77ifcLF0a5POTyPlJUiLd6ALA7iEZrp10aC+4yn1yJLzPwcxR4XvN0fQE5Qxx4XMhpyewyW4P7E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vigmLDClLRsFORtMlXOToUFWudr8LXoff6oy72/RB5zJnmGYg
	GGx8z4hOn32F0uRkUweZwh/q6Cprhs9Sf/+M+ysqDOc14/5Dv+RpO8VsNVzFWjBD
X-Gm-Gg: AZFdTZdxAu8xVMpbAnidzV+C9hk4KgcmGr9XK7LjQV8qqbTevqq66/k8euGwFKSVG2e
	RY3bGQEzqRY3/8rlsAbp8HSGa6MiTelbaS7qkSSf8z01odbYL8BbwMZ5zQvzGWsuA2izzYl/E6Y
	qLygJId9DJYDNiWSUxYxHFi1BeLTGKTyPYyMNMLGo+e86R1/SI64NTsqTmwJwzKqh+9tlUjo4Q8
	Vzw2NH+8ftzSidOUHeZvTXpO2eQN/qw0iwpB40XMRwD56fGFA4iS6lK8TDcDNNe6zuTgZfk58PD
	4qtiW9gY+aWz3rHyoqJFHAhiR0As/LITO90LaEOVEVjLhbiRqXtNiIZnw6CO3rKOsCsNSFWOwNQ
	2Zo/ceF1J/lbX0ayiGgFGapPkgucmz2jYVTVDRt7DmvbRJrBdrCgC1tpj1GSNIJdaYbQJ+Z9wPp
	M0QKT3c46seh/gU8q0oQD/+xLkr1xrX/qy8wZb6VJyHUIB2VwvELKQ66lmc1MG8TJDuAh1299ox
	JJYA4fLAcmue/6MAFoLWYvwZlHxkjJ6N9f8pd737NSpvZvXQEuWw9YbMZcWUakOOKe1ws33dGct
	YOq79bMcw3AviSw71poOWZHsGHe46rTm+WwW1kbOjk6n6oHUbF8j5Dh/oQnKHI8c61tYPYJsKgE
	JUqORuGmjgrCec4j0110b7Dnd+3XpIS3j1wryWQ==
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr786426771cf.18.1796171962235;
        Tue, 01 Dec 2026 16:39:22 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm318734531cf.16.2026.12.01.16.39.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:39:21 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Andrew Price <anprice@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] gfs2: Fix the inverted barrier mount option
Date: Tue,  1 Dec 2026 16:39:17 -0800
Message-Id: <20261202003917.75965-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

For an option that can be negated, result.boolean is true when the
option is given without "no".  So since the conversion to fs_context
"barrier" sets ar_nobarrier and "nobarrier" clears it.  A mount with
-o barrier sends no cache flushes to the disk, and -o nobarrier has no
effect:

  # mount -o barrier /dev/vda /mnt
  # grep /mnt /proc/mounts
  /dev/vda /mnt gfs2 rw,relatime,localflocks,nobarrier,rgrplvb 0 0

Use result.negated.

Fixes: 1f52aa08d12f ("gfs2: Convert gfs2 to fs_context")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU: with -o barrier the disk gets 0 flush requests for 20 fsync() calls before the patch and 80 with it; -o nobarrier and the two remounts are the reverse.
Found and written with the help of an AI coding assistant.

 fs/gfs2/ops_fstype.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..95ac305e99ab 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -1526,7 +1526,7 @@ static int gfs2_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		args->ar_errors = result.uint_32;
 		break;
 	case Opt_barrier:
-		args->ar_nobarrier = result.boolean;
+		args->ar_nobarrier = result.negated;
 		break;
 	case Opt_rgrplvb:
 		args->ar_rgrplvb = result.boolean;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

