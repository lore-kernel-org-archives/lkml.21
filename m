Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882767;
	b=i1O7An+SQFdWJNWrDYB4bnoClMQhwQw6+910wS6TrSYwtABnQvpq055hqxB4Qkglf9ah
	 fFrt+/J16u0i/8difzvyOHCkbng+surBwuW9AfpqEV+ofRuo7jl+M+UA8o75NIu6Vb9Gq
	 f+t0uBaS6nxuF+3yFTa5FHhPUXOMGe+TS8Wj7y7pyd2msdU9Pdf0iW3mjh8IIkIMcHccr
	 /N3dJ7Wbs+iQXagoPSz6yVfQHLnml+c1pWkeUVq+5kw6cW8IEq6GIiWTU4O3Skj1OzEj0
	 Hk4sXL5P0MQlcMp2bU8w7rDApm2/6i9Dzvs4uwl9uP2nQZ/8BpxGd9ryE6Dwf4EVOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
	b=LycSHvyp5EqgLVpghqBbgzlY1TZGdxgrH0qAmbaLFpsAl2njJxF+012F7VJwY9AP/5Pc
	 qXM5ALZJWqpdUm1bZgca2C7t6TbMthAoIS+J++x/DfHlT1oSzR4d1JOT2b4kuT3wZjPG6
	 FM7YstLikA5oAFo8TSHYyHjhcQiG947swDDgScfsTnDj1T/cniS8QXCN0GnHNbWTYaDNn
	 3L8Ej2CEZS3NvA8X+7ieIa6dDxsvr75aBOSgDAYoSbWdp0+uhehLAbByK66LGWi5LEPHB
	 sx3U1lxVNf1c/R0bZB+5zXKjeB5/8YG/iyytRGfU2f0+gvx+FlRfxAj4JkYRzaGAJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIQrEHp4;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD74D606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD74D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIQrEHp4
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so38242a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882766; x=1798487566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=QIQrEHp4XGYkHwhyChikXfZocgfWH3t2g+VcAfv6kJpppSnEMAWxL+ZCMo23szFqFb
         YFXMFX/woAY0Obr+ExEMiynCldL8ApvXfJTOAih7YcYONIOU12oA6s3uM8PJHgOvDQgt
         fNry26n68/39CqZFeyKMKK+b5yjyZS8atvETroXmMWO2bFd7CzdwwdAt9WmrJhLJZpHZ
         1Fi9SrjOTBiyYY37k3q8tJ2ZcPnGLI7EA8QJQYqE476MZaRglPGocPHuDfDA//XxGl7x
         tnR3or0H9NCwVkF2aTeEQhPaW+/N6zHQJ9BaLpivDSRViVcfBIb1cqP7WN9Yu/9KX/Xa
         ZVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882766; x=1798487566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=dLxSsaog6AhbWnJR47mzTmLZRgdUpdqXR0tL3qJT3m3e9b8od4wdCP/G708WDhNPBg
         9wnecYVRdQrsCoJnURbQSkuVIf5WnL8Q9jWWwLfzBTiDhmOZ7fCsviaUxc4dhIj3HeIN
         sEcUABWmOPGQBcsofKXK2Km0oBY6grRuSCszHa5WR52jVhptUjTiUoqweawwH6O8prZj
         l1pol4ac6AzDzjIhMvh3xWfNPkFRtI/FVl8L6SrOFMsGjYYMVgu6x8mScR6i5CHdOSTv
         OCTcZjkTh5TkGYjWWFKjOtjmZFeF/vHGQ8KKC5OMj1PVcOA4BMNu2uccxuTl46rx4hGs
         mJjA==
X-Forwarded-Encrypted: i=1; AL+hErFC9B4+IIEu/ykPNkdqZuUHFXmSm+5hW8fjgSh8CxmBNaib+bBTDvMSwQoN8x3VlzOuOzdJ9Nxd3LFd+nY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc7si7D/tb1eMpjiaJcKIUaGFp0F6qfA84Zpbs0mswcBAcO5F+
	cUjH5ADQbFNiiXpWkPPUsBMFf4kZ+65un39bhqbIH7q5y4pcjL5L2xV6
X-Gm-Gg: AZFdTZcldXZ1pDp9khTHLsx7bASqZD1kVjEEShTezeyf1U+DiFC6AatcTeb+0QIcRow
	2WvwpvsOjIR3uZq0iqxNa4F4fk9oOi1X92WWh3sVh6mGvj66e88qqS8xVcuPd/gIhe1W3V/YB7R
	Ih9B2BQKOh0jS95jLqX1Qt1MMEdTWoqHhGHA6cSTn6EwxxO1XucuSk5GUUgdz3QBIJasMKj3XQu
	ZqrqyEUXc6XLFV97atYJwr0IIeYAmqH22da3lzBlNMe0p1kH+pTTQsSZVGciK6SsCb9TAvyke/R
	OTVCpGtd15opV2E+7zHaK8NJKPGD5W3V7+3xSQt0t1LVNdh16Mw5nWKJ2fvMaepMBnV/qvlQAVY
	9Z+Gja5Q3xhJijA6ovAjupdfvZXZL/sJ93ZKHZNUrNiDdmBjYoG0XpUEb0EZwHd6PPSLuv2KGxp
	N6yhs3vDlGVjdn6hTP2dzmwBFk9GSaWJmWEPzrN9/Whz02lvEQU0uomcdfVSoDz31kSh1lXTlVo
	nppYIaRkoAoAgukqAPiHdPx1NAPsDtHvxfs297QXmEKY/fLCjKCp5aCWWy2YHAgwoQxfNkPwUmo
	rNzWwPEZ/OShfk15KNcUbGOG2oaN08ovZX/vRXLNPN+d1SUFoQRX1Mo=
X-Received: by 2002:a17:90b:4a0c:b0:3b9:c2ab:5f7c with SMTP id 98e67ed59e1d1-3b9c2ab5f9bmr5944081a91.18.1797882766156;
        Mon, 21 Dec 2026 11:52:46 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:45 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 07/10] pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
Date: Tue, 22 Dec 2026 01:21:17 +0530
Message-Id: <73925ead1181b7ba53c86b3bea7ce8de4076e9e9.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

A write() which is given a buffer it cannot read from, should fail
with -EFAULT. That is the error for a bad address and it is what
read() of this file returns in the same situation.

But papr_hvpipe_handle_write() returns -EPERM instead, which wrongly
tells the user that the write is not permitted.

Fix this by returning -EFAULT.

While at it, keep the return value in a ssize_t. It was an unsigned
long which also had to hold the negative error codes.

Fixes: 56dbc6678bbb ("powerpc/pseries: Send payload with ibm,send-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index dc3dad5205b0..8f9a7c11ae16 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -257,8 +257,9 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 {
 	struct hvpipe_source_info *src_info = file->private_data;
 	struct rtas_work_area *work_area, *work_buf;
-	unsigned long ret, len;
+	unsigned long len;
 	__be64 *area_be;
+	ssize_t ret;
 
 	/*
 	 * Return -ENXIO during migration
@@ -329,7 +330,7 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 		if (!ret)
 			ret = size + HVPIPE_HDR_LEN;
 	} else
-		ret = -EPERM;
+		ret = -EFAULT;
 
 	rtas_work_area_free(work_buf);
 out_work:
-- 
2.39.5

