Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379835;
	b=HWG5KXzA7Il6/D1GIXAKeKkrRZeMW2Okieg2GIg1q8gcyKXhhG0+VZqfsjufnkxeavYF
	 A45bzRbiaW2WvceqK9gT6rH+hPwfOM8UUzDXAZ2UBeUqsgv4yISdRO3d2AkeiQSCOJ6tj
	 1yfbuSXxFrIjTJwY4hIvAhC0GNXxcwnzmbAvHfj32typknccRNZIVopX0EL7HJ/EdHVqi
	 vajd7idMiYW+bAdxIC3nAkc8sB2TYDDqChf5Jy66vS3ZH2J0Ya5iRUw4IqcnMDZrpZXPk
	 j8R7IxtBgDps++owMUMo79KpCbL0Qpn8QFUk+yej3TirDBsIvh0fhb0UXiIuiJp0x9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
	b=QM7UZhnxysMHUx9HHME9di/AMZRrMwR4DkWlpQ5YvOqEzCHdOuu5Ofj7DPCimY959yV5
	 xcaWDTvTZ0iMWzw+vzc6gUwLAWrVv/o/CBLOFJcu6ZqC1z5eCkEIAtsmKvxxW1QSAV8hV
	 za9qkFUzKvdxfJgGlPs8Gi51OaY7hP7STvsmKSaO+7UFmBhpiOGHtydf0HVwYabVcjQfX
	 9SVIrqipJRqUBE286ueG5ri85STjntpUUWeponk9SkgNNO/9jsVtitsEKBYEPsiq2Wn9j
	 pDL9o3dNiqzm9ljz2HdyGonI31/LVRE2d8iLXJVY+ktrp366UxFYt9jns7leQZSu0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykPzTuFj;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC538606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC538606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykPzTuFj
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f07a960666so10419845ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379834; x=1797984634; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
        b=ykPzTuFjJthjM+WTFRWbxPcivabHuopI6YvutrmOnSVw9gPmrOLcBzEnXxrHokCiIZ
         Y4dr24LfKI8OdQg8GIykMD655r+YcYsQ0MZAq2uXQdTpxRsvoK9RyZ5JsL4STJ+zft72
         JTGWAAg5U4/I74rStc5uZF4z6nz0B7fS79yVldZGjsv3Vu6s6RFgEp3pu1sJ3zRhC1Gu
         trOCGRGRqoFaAk177qyCMPWs9YY2NiALC3/sztASabdxhjGLATzOjxT0VaE1WmCOKBys
         OOYIsNw6QiaCsRe6yqaZAa5/hliUfR/5eIFxX7hcdbDWeVqkljBuJOvwK9Gvd7ruSJls
         +UXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379834; x=1797984634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLY4pO2aldQgWRAEhpcZUHtOoBeLFxvJsnQko5gl57s=;
        b=HqzqRFbCXDsvOXyNCJ0bPsAkEgmkf6Hyl5M3A25CwWy9gkKvC2/9yQZHfUdht+GfcV
         Lwhqvsyn8OU0sUYxblKYZt9VBo1do4tGJhUJIbRESgaO9DNboYGe6WPnYGqzTQnGvI66
         euoWH0CcTLaBtPJY0Vr7NUhNxe/HhkMI830/YOf0mqt3pWohyOt02atD/QNSd9X4ta+y
         txMrbBBcibBDZ+tJWMNkf1fOvOjv4naZxLFvrSCT45/SXpMVVI76pwy4uB5srwjdP0TN
         iGIna5zAfAiJeUpEXguGcng39DMtvcEyoZJzlzgOFkERFKnzgkFxgloQS4Sfjb8HCgQ4
         GDxA==
X-Forwarded-Encrypted: i=1; AL+hErFgnlBD0a+iH+oSgrfwvCfo0eJX67+usQbU3OBeg7p16pd22i+uy8VY1iH5ThRepUb/tb9uXw7ZuX/fOC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs6wNram4DJohVgx4mLIwrZUT7jEdfmRg/t1/zagw7gpuuyYrN
	a3mhwzqQf/HS//J3BjHgJbvVEFFXVU+NcQgge5Ab0BGza/e54L3g4L1NJyfpGRfq
X-Gm-Gg: AZFdTZdWEmwGbbAuDaHZKqByXRfijBlDgxVq6nv6wLU6dOyxMsvSM41MObnq1GkePyC
	dR8tw6wwJ9+2uK1DT6ccu/FKClwG2jyG7jbdZLU/mkZ8AR3Or+Mj3RlMncin7l2marF1E6q+9u4
	9EdTx7EEdzOcLDy4oUYaoSHIQOScrWP/SgWFpjd6scrqNHqpUHxTkNVJ393OlLdZfOkpFBoUS0X
	zdJ6CJV6ajz46ScpG/liKGjrbb5kffA0H1SHDmG1lgtZwS2B9Fp84NgcIuWthoo2AnDmcp6sIHF
	uqYm9pQZW9ugnQgSPeX1WFBu5GiWIjhWbU2BiNqV50akQy6TJkFf2hkBDJwIzjY+8aIkI3ZznjO
	hpsjvHRcZDlsBc+aZRLO3fLwza2ZTlcAD5m/DepsxCUgUI4kk4e2I/bZjVjJVGrhP8ZhyPbeVGn
	PyW8dPiymfVFcFKppwWwO8qtne/9TRexJgPSc/mHpu8/8ATJksSvZ7UwGzF3cN7x4PFa7quHYyO
	MIoZHRimZXpNa7V2jQmS1agYLNx7BrT2hSoqGJA3/8XR8LyecZqQcTKhpf5hETYSbu554+PRV8I
	9bFE0hmu4rKlg/nnvvQqpDBl1duqJzn9O/R4PQm+n7EMN3FEvoID18BhkBo=
X-Received: by 2002:a17:902:ebc3:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f521276d5emr5300465ad.50.1797379834158;
        Tue, 15 Dec 2026 16:10:34 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9aebesm30225835ad.43.2026.12.15.16.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:10:33 -0800 (PST)
Date: Wed, 16 Dec 2026 09:10:29 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Forest Huang <foresthhys@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hongling Zeng <zenghongling@kylinos.cn>, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
Message-ID: <ayHW9a79lyGUtPbC@hyunchul-PC01>
References: <20261215162040.4109321-1-foresthhys@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>

> ntfs: require ownership for system xattr changes
> 
> The VFS delegates permission checks for system.* xattrs to the
> filesystem.  The in-tree NTFS catch-all xattr handler accepts
> system.* attributes without checking ownership or capability, and
> clearing the NTFS read-only flag also sets POSIX write bits in the
> inode mode.  An unrelated user can therefore change a 0444 file to
> 0666 and modify it.
> 
> An earlier submission proposed the same ownership check for
> system.dos_attrib and system.ntfs_attrib*.  Those three attributes
> update the NTFS file attributes directly, but other system.* names
> still pass through the same unauthenticated handler. These names
> represent filesystem metadata and cannot be handled as unprivileged
> attribute writes.
> 
> Apply the authorization check in ntfs_setxattr() before interpreting
> any system.* name.  Reject the update with -EPERM unless
> inode_owner_or_capable(idmap, inode) succeeds, which permits the
> metadata owner or a caller with CAP_FOWNER.  The normal setattr path
> already performs this authorization.
> 
> Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@kylinos.cn/
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Forest Huang <foresthhys@163.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
--
Thanks,
Hyunchul Lee
