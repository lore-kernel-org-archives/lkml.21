Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193488;
	b=Lp3KUJrynv9fR7xaGnBAj7KKypdpPCKXJvEOglcMuNVgTZUuWsyOc1xlOElUxE1DGh6l
	 kGc9atezkj9vqXSxk7hJKFyer6Y2MdU855MHZAbiSHcVkeipBwX0K3FW0v0RpHLCey6ai
	 /Hw3WBA0/Jw51tvu5bjA0CVUNTzQnYaQzAxCo1rKfIoWE/oUg8tZBvVklGNFUWEQZB8xp
	 JpKrAjyTN9x0X7hh5OEw+Yb7Hez0s4iViTUXUE0J84VoqrrKG8CLTsr/tdrbz7Eeyg5vs
	 brmDq13os0ggjagnyyznrxS/LrEU80klLr7Oq81gqJysD2+QM+cfiMa9TThSv75kGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=SzLHCJPQRaB4f0B8Va+1yrBRhtXQMzq2m3VJ8erTI6Q=;
	b=LDc4XqqlZI7xiBJRxb5B1rUE647CieS8/8NavEeCmxop08p2CHHjaFRE3ZK2+x/l4cGH
	 LcKh4vUoKDu0qHY9Uw+IsugN0gobhEDF9xMpbIJCKJ5h97maA86SgWOtma5mfsEJqZclo
	 buMEaR9xLX+LmIb34EL8Lkksmo75uYkQzicLDafiPTk2ZHfFkfKsWoh4WYFpBqC6oeT4A
	 SIvlgJ91GahPlC/kxO6D/cnjiedE3MOFWEPg+u21n5VEWpGhM+KQyeFWN7vx31Nf88QrX
	 SxJoQuMMPk4dxBFZX9RImiJpLT2LDsCJ37k32PZ0mKlLl0U52jhdsR6c6nlOqkx1FNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y+hO/QUS";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791EE606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+hO/QUS
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so248485e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193487; x=1797798287; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SzLHCJPQRaB4f0B8Va+1yrBRhtXQMzq2m3VJ8erTI6Q=;
        b=y+hO/QUSyIB0d1R/EtVI/QNU/vj3ymOgWK+yHSGDI8b5PHdvSSoTftWPrWYGuYG75+
         /DbsOfwHmCSluoGbOSCSpfXsr5vN1Rn6vCeO2tqlRCWdX8MM8+0yMDB8UIrlpyhQcOZF
         kVgQGvH2bTZrHfxnjDXkD+DI47rG9lhE8WCqfAkpgLWIdyYuReSwQVuyxnRyLr8K1Q/e
         DLW2kR0YqNS9XtidnCLiERpp3MRGDTcRoUWE0JZjgxWL3yMYC+fx88MvmWy2npoEVcjw
         MEATB23cy+yr3IG9wLULLuO9wBuhg+uX4QcGdkTYYfGHgGKfmYDjZ/jrId57II3MkbLK
         Lt6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193487; x=1797798287;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SzLHCJPQRaB4f0B8Va+1yrBRhtXQMzq2m3VJ8erTI6Q=;
        b=1ttq9sl/Zjxvmg7jLwibuSJKMoU3g3PNB/qaRihYAe2VxJJ/sczkYK4uire1UyZfRo
         rXTrM11jjr+2COuq1SLV5AaxqXF6xF9LAlkgUgJ0UengIhlMmN8lCKR/TG4hxW3abEMq
         Sq09SZcE7uftwwslvIBGGvEGfrio0l/hr9ULXXf7gwcXZFclotk/tdcWj0txkjKHb8Ri
         MRJHoA634BQp0zw88rrOY8FA8AhLLCy0U86byA0JWGH+WpCr2uZCPsJ16hDfwERRheTu
         ymTcgza6l1taOQSWUhKRNiVq0M/M+amWjkRADJdf9wjmHiTpVAkEaedao/qyd5UeiljF
         hi8A==
X-Gm-Message-State: APuU4Z/hypwA1oVXuyZDiBElhfuIkR/WBQCZPph1X05f089WLhAU67QI
	jkzlF0iz2jEcV0KTxY7m7OfakFK8a/9wPq9XIrlX80Za3NXU5mtnDgoPQUbLbA==
X-Gm-Gg: AZFdTZcfG+2405exAb3LNELpkrWf7thel1ISmVyR31y2DY4rjCMgTvEPZdMQOpGA/FU
	0s3sy4BLUPjgryvn9AFUOwvXPWf/Mom7PrzrNOIXIMhmahtu4s3sjR7xG57gWg1o6VfWDIEOliR
	HEk83Dma2MXaQwu6QcW9hkt1Vb9ASinCgN9F2ReskBxkjDt3H7HBvWlhjFLWDoru7yG7Nh/1/u7
	svHQplFxOvkA1elR5D9Y7ulodyQJGWhis2ICbLvT6U8qWrfesOQZ1GkCS7Ctiv6DleujkVHf7NF
	9z8YKY/MctNuo/dBn0NXD4z6/bZX5LuRFOgeb9zZci/1S7zBSyXkOQohg+EtCGuUKPKUDJmYseD
	0be1I6kgTvCzKayQy8ypmUdr83ctVH2MCr374jvFZf+0l3VNI9bFBJ2qwfZpJyp0JZJtYJqnKCN
	NU5m513ql4uBkyeH+dhEIyMjytxIRf/l1z+oMURjh3ZfCnxFiLRC8iALgkErcs5aQGfl+Xvnb3m
	QDuGRnhk+i1CyeBzYCL8wPmkdwL3AOECEHGy+rd3QbLVZxPdDUxxKygyy726TMMtkfBUqVzHF4r
	2pmKhbLHW1z30ArU7Qkc31IizcySOurRfcGSwk5mpvamB7/qUYtSn3yu7ah5iQ1YrvGkxR5+4j3
	DY8Uo5Ehtchwh2Nl4hRtniHWQi2omno9bj8TTRrlj2fHJ4CiELqmAHGMMqXKyoPb6TEJ7TmYv+f
	HdOWGKXA==
X-Received: by 2002:a05:600c:4f50:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc368bb6a6mr88815095e9.23.1797193486581;
        Sun, 13 Dec 2026 12:24:46 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:115:cf3e:50a4:b697:f2c2:7404])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm156553485e9.2.2026.12.13.12.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 12:24:46 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Sun, 13 Dec 2026 21:24:33 +0100
Subject: [PATCH] mailmap: add entry for Javier Carrasco
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-mailmap_entry-v1-1-96703f197c63@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3dzEzJzcxIL41LySokpdc+NkQ9Nkk7QUi0QLJaCegqLUtMwKsHn
 RsbW1ANzpEWJfAAAA
X-Change-ID: 20261213-mailmap_entry-73c15c4fd8a8
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1073;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=DtxRntLnN2CrpAYdgp11Td9pzXzagEhhRXvoLmRzeIg=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmy5/zy/mz/wHuloMbfcEZ02vdXNqv/Jvpy1RfOt9fl+O
 QTtzP7YUcrCIMbFICumyFJ/V+pB5LFzT7/5HF0IM4eVCWQIAxenAEzkmgDD//B531dWOWeuY1j1
 ZNF8Xc0CNV52wWLnyaHLj/wue6svYMzIsEe61c7mR2K9KBuPrHlv/KFDiYv7XcxfMszb+zRjsSw
 bNwA=
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The email address javier.carrasco@wolfvision.net no longer exists.
Map it to my current address.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd..06de5257ce8c 100644
--- a/.mailmap
+++ b/.mailmap
@@ -435,6 +435,7 @@ Jason Wang <jasowangio@gmail.com> <jasowang@redhat.com>
 Jason Xing <kerneljasonxing@gmail.com>  <kernelxing@tencent.com>
 <javier@osg.samsung.com> <javier.martinez@collabora.co.uk>
 Javi Merino <javi.merino@kernel.org> <javi.merino@arm.com>
+Javier Carrasco <javier.carrasco.cruz@gmail.com> <javier.carrasco@wolfvision.net>
 Jayachandran C <c.jayachandran@gmail.com> <jayachandranc@netlogicmicro.com>
 Jayachandran C <c.jayachandran@gmail.com> <jchandra@broadcom.com>
 Jayachandran C <c.jayachandran@gmail.com> <jchandra@digeo.com>

---
base-commit: e1a93c1918306748a44cba93fdb3acc0cbfc2c68
change-id: 20261213-mailmap_entry-73c15c4fd8a8

Best regards,
-- 
Javier Carrasco <javier.carrasco.cruz@gmail.com>

