Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111334;
	b=LBRjGiLq6i+WN24nsFEdPJ88bm03mYbzRb+ySRX+Rngwnl8TNFCiepK23s4+S7WmKx5A
	 Q0ARMLb3ncqI8dG+3gGeqNqX701rVO0dnjci+2DdF5LmifwYS6c2I8CedPTClMxjPtTbv
	 d/ndXoh88huWL4Sm9r+sLND/EIUNXaqB8NquihcmH1KnnwUKxO3A6ZuewwacttWkhsBpC
	 UJXOqRpU/FJmVL6O7d9WG9Wc//ApA4uohtsn4vxlCiHXobosGp9krqhg7RyLVIuYUqR9v
	 jWMh5BowYOWWuh4AFAzzwtndAybn8+N5SQps+QETgnCjY86UfVAi4bPATX59UMZWysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111334;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O3wnEvJ5JaXltRDsAi87KHIGLKaIdmoNXFy2vPGR34s=;
	b=NJrAxYra4R6YT5JY8RLLkU+dCfbUQprMWg/3/Rw7FlI0di2w4DnnLpBwt7D28BqAexDK
	 CuxXM3K18NsHARtnGgQNsBOlMK0YUmVo27pxPbCvs8mrflTj2yjL0Y3jTcMlfR1nwCCkb
	 Rf3SfezUriXBEzLvoENBDRdaOoXjvWC71G7W7NLDLQx1msukf4B1Nu3K1GamWblkFeL7t
	 YtycrxeV2PKc/TArYsoLvMYNW+LUeKlIOLtJar+Llw9GaIUaS14aLM0cXhnfqxJMmJ56k
	 Hs0czxGlIwx1t4bubrskAV0rg/+iOWU5uTGeuVcCx2jq2+8ovBYbKx3FyESkAUVk9lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wA2XLcnM;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B660D606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B660D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wA2XLcnM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=wA2XLcnM7iZz7OQNdNY3aNNqcANkiqj9+XZ979LbYUw5Y9Bzni58gX9RqnXLe75Rx3eZjYKQdmHdS
	 bVmYSjggmjSz3xD8TBsJFLUlnj5V4t/4QcoHQ+ZeRfJBl/BbFtvxKV7is2DxP+jPBS4EDThd+Cd4hG
	 UjAByn+/JkMg5jbk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b0e7be178e-897c9;
	Tue, 01 Dec 2026 15:48:51 +0800 (CST)
X-RM-TRANSID:2ee96b0e7be178e-897c9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0e7be11d8-15ad7;
	Tue, 01 Dec 2026 15:48:50 +0800 (CST)
X-RM-TRANSID:2ee96b0e7be11d8-15ad7
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: Fix memory leak of ntfs_fnd on corrupted index root
Date: Tue,  1 Dec 2026 15:48:49 +0800
Message-ID: <20261201075300.1814-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261030085315.1814-1-laixiangwu@cmss.chinamobile.com>
References: <20261030085315.1814-1-laixiangwu@cmss.chinamobile.com>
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
Content-Transfer-Encoding: 8bit

Hello Konstantin,

A gentle ping on this patch, originally sent on Oct 30:

  fs/ntfs3: Fix memory leak of ntfs_fnd on corrupted index root
  https://lore.kernel.org/all/20261030085315.1814-1-laixiangwu@cmss.chinamobile.com/

indx_insert_entry(), indx_delete_entry() and indx_update_dup() allocate
one or two ntfs_fnd structures with fnd_get() before validating the index
root with get_cmp_func().  If the index root describes an unknown
collation rule, they return -EINVAL directly and bypass the "out" labels
that release the allocations, so a corrupted or maliciously crafted
image leaks the ntfs_fnd memory on each such access.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


