Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907873;
	b=GuuRnGujI7uiZ/u89vJ23O0+0YP3loxMSyk2yR0ZDZrAkeFgrPcnN7FuQAwFw2vOBQjh
	 Y4D06QGvgLVcXdHoktYnvMg3L9UfypnZaHaFtjsgMoyohqGLIEsOmrbGrVYLRvllH892o
	 aig+m3q0ISST9Ffo8l1KpSFzap37IiszDo39qlo0Sak3x0WKEEQfZSEITOGCAVzA12NMC
	 8YWo/okBTxy4WiZwXFayz0RhEIs/QwwN6k22c2nNDkOCGzlRWDFddwmVejUZBV15xznDP
	 EsbC1aWbaYb5aGKrJ/K9Pd3p0J83Tja9byKj7tXBlteFu0jSYTrnUIxzJLd9uPCwyZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
	b=e+mQt35Pc/R1Y8c4zH3F+cRgojErO2FiW995NPiqNMeGK7LC0MDLZY3vD4v+OGTgLKux
	 95WOIPfgq0clvIEjkddvJ9S3TTTfV/HJHqo9OIFlIMFXhFOaOyYeuG7DqWVPPTbUNX76T
	 92Gj5b17S2iNk5o/o+JEkLES00ZQPc3y2KVf3qPfbwdODE4Zz4JOinjUM6OaDbQQoNht9
	 te30m+4mDYEx/asIPer8lh6RekOfDbtA3DzLq0YvzOkAtvqL08hn+WzChgjI2PrUlj0+c
	 2By7uvup6LRqHszYMCDh5tw58iQr/SKi2HPE3MjyTfu0uaatMfTqFbwIRs0IgO1mt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suqB0+hK;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B4E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B4E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suqB0+hK
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f24950ad78so181195b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907872; x=1798512672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
        b=suqB0+hK63NdbodQcay4Vz0wv1bVbXyRXTY/qTioHsEFPHx1N7Wj3suxzeGka5Bsmj
         6At78HLqs2hG1Arm0ZF7wcnFynozVsZBc5vvgbE781XcCacKUco72pqpsNFycGK3spbu
         SNR4zas6S7vIef9+lF63JjQ+Dws7mBYDB0ynSC6eQagmawZM3ZlVdFfBSTEqevGOZK4H
         TrSArxK3/ed9BQXxRz9vDfHBCbWJtN9eMPL4VDFywD4YzmYx4mfBLPZhqpUbXk32szHY
         +MLZGMRznRsuONy3NdYN1sCxbWQcDbrWQFxX5auSOVbyF27CXdtzLl8CELvIrR1TA51w
         CS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907872; x=1798512672;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
        b=hUH/95MfUlZMP14A2ZQtI8de9mBBE7FOjbjEYEkiES80mugQYEKoYNHhmjF00gfke0
         mUtbyVhMUMKNkst/XqGmiaQA8gNwQLVyWCnOB6MuotTNWCq9hNLKUYxZ/zwSfxzAtppn
         6/vXBQm4mY+w2bjOGF5wg7Kjwy622OFkbaEwHZn8z3eqr8izfXkSZIB7qdc6FTWgElc9
         Z8W29xWdhUvRK0YmB3eKw1wbIaaeAFCzGap26MWgoigw208xpQEK6BFzIlWQa3d9TVTK
         hkokr/hbJkL858xLwVRVuUqsIm+QsepF3Tq21gpmceBjibWKqKEn84WTLQluO7c4QMKi
         3lpw==
X-Gm-Message-State: AB4q+uHaPGfUyCs1P3734qZTg8lR4wDcEnuDa7U24sVWH5i0QkwTKt2O
	5a2RUzin53LDujzS4KmZWBT50crKgtXzkIHmGSqBj76ScG69anP++/LM
X-Gm-Gg: AZFdTZdG07pe4a1oUhtYaWD++CMp4DTQAbtJM3L7g4Z+0oC9xlIvk8UdiaulmyY6kl2
	XxOws2YMkrysXfKNvqJPzoEixGKKi8BQT6cTvcFHE9kE7bZbRTUErvBRezvy8rYd+iRyiUo8hCS
	IudRejBjIzqb5aAa5gInuuW2hOxQLw84/5IXgJMgVZdvVbZQxndXj/8xu0zq39MWBmvYoJM17AE
	CPVIIvz/sLMQ/RfC6msrlF9vxk20NGBnpObjRJRr07tanspiXx0xYHNFghc11Mhn5kmxusbCx77
	xojCoeBeQFVXmeEm5Fw+GuknX/trCxNrLn6ISGcSberdQ4t4131BhJmGWGKKrVbdC1WKzv3En1X
	VT7RoFj3nlbKAgpRhhyjsictGN5tRn0vhqQ0EJuTfCpj4cHeoUE8I5fCSMxc9Fx+IgiEXblegOv
	OwAWpdZR52Vh2SIPYlt20yNM1QHdLxf0GQdTfs+FbWnvl7mdh5jEoBWFF2qhIB6WfJXOCFS9Fwv
	z+A3jGnEGN4ci5+3kfWaBL6H9wgnhdAJOy/4P7U7kkblFUuBTgJxCPUuD1nZM5UyJw2OXvgN3Cc
	9VIZSNUpgp3+on4xEPKknJXYqFJqcBCGOlL8j8lbiDXvSOAlOFMcHyx6kFoV8+6vyW03BM7bzdj
	KUZVvPwY=
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr601742b3a.43.1797907872052;
        Mon, 21 Dec 2026 18:51:12 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:11 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 01/15] mm/swap: remove unused parameter for reading swap header
Date: Tue, 22 Dec 2026 10:50:41 +0800
Message-ID: <20261222102026.16f384397572-2-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The swap_info_struct argument to read_swap_header() is unused. Remove it
and update the swapon() call site.

No functional change.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3c79ff7f53ff..6139f90d481f 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3631,9 +3631,8 @@ __weak unsigned long arch_max_swapfile_size(void)
 	return generic_max_swapfile_size();
 }
 
-static unsigned long read_swap_header(struct swap_info_struct *si,
-					union swap_header *swap_header,
-					struct inode *inode)
+static unsigned long read_swap_header(union swap_header *swap_header,
+				      struct inode *inode)
 {
 	int i;
 	unsigned long maxpages;
@@ -3864,7 +3863,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	}
 	swap_header = kmap_local_folio(folio, 0);
 
-	maxpages = read_swap_header(si, swap_header, inode);
+	maxpages = read_swap_header(swap_header, inode);
 	if (unlikely(!maxpages)) {
 		error = -EINVAL;
 		goto bad_swap_unlock_inode;

