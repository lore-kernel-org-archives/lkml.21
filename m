Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170216;
	b=2feyPY0qnigezW9ExxwrlmAX95MKqplrI/fqFLQO5UGYbogbDrV35un1Mjt9Le9UifyD
	 jfol6Xui2NrPbrY70ZNPwfOVsMWVXzTcgInNMUXR3jxxF5hkOWgC9VnjUrI7CKIo2SlL8
	 Me2lrWzN/qK5wL33z/0YIGHX18tP4kXe3hOdcZymz2OvYyqq73rmGPGLlTMODyMX+ozYo
	 WWecEPC/7kN2bADHSzp8Uu1EvOLq9YI4qfczoBQ+lcuyZVLlav/NIhuG2etm8aNiaE9uA
	 IJjt5tCMf9PL3oS+ZXtwUrxyByGeAon+xnXpqY5s3HEs/BFjxdBqXQNmRtepiVD9Q9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
	b=HGTuqtmRFQRP0fHzVT1TKH0VhfzCKRq9e2tsYthMsyCQCiJkfeKfoPYZxubC6IxQrz+Y
	 tpbp8T7F1ECMrdg9NOpMB1BKuTMgU08l1M426PgPJ5QEC2PwkM35Vb7pAfWjWHQcIg1V8
	 1aTAqaWh1Gk0Enl+1hLkw1ae7eKXbuCF6gptE2Ey0dqGrVKErxqo48szgqiKOI651r6tS
	 2beRHhtOCGMcDSFloSEg/pg256iYvVguKqmBUc+OZzvDfThGU2xGb59oYXNX1dctkwErP
	 gZRROL92fhYzA5VLPNJUkOflTtKd+6BI22T8eL9DA+7HCUvwqu7RtuJTfBwEun2LG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXEkGhZN;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE676606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE676606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXEkGhZN
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so3039416a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170215; x=1796775015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
        b=sXEkGhZNjoVoAC3IA9F1atUqv9zwxElGT1x9BoTxSOrOaIsnlswkYkd4DDwAuGnbWL
         +A78/rYwQU90XTDBIoAVST26tJ7f56xOQyUE/+JKWa26r5Jb44NO0u3WsRRu3opeumXf
         nh89Y1YCaVSQDAAHYW7IIrtVtxsL0qt8MjWk76ggG1DjZ44zEx9id/0XnFSXlRHBy6nB
         0eVVNtVAXuSpjb83s3dF4mQyxIUlA920C6yom7ViTs3MdvJTYoEze4a5GAViF+bSiZQh
         bHGVK7z1UyN9//z/9KdKKB9DCQtop/93Onn1gD3AJsNAIqTSur10xss2xPx7p+fl2F1T
         4EZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170215; x=1796775015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
        b=MYsX/GDQmKyi1u5BnMCb0VrBNBTLzTYHDZ+2vq3Lc7UzII6+766I0ITVTKI4zA5FTW
         mSAHJSETaRzcMPOyzB6pJ8E/moOQyNOWhimfqaE0kQlRaFH6LxomYtPLgIJNZ5cI2jpb
         I4xvASMOTznWH0oRllJTe56l979zBMMHbTLv1CvLNUe1esM/la3eiWShz1j+ihABCKIr
         9COGnmS7Igv0ccG01mYfeaF8cewlh34BH2X/Q8IjnEiwd3vhtQJKQf+30+5BuAawKrnX
         O4W8CwLueWlU2PkjcqIR/QB8HHJfhkmleAOn/ypW1GfIMZZWD+xlW5mFUvJk7M4iCbqo
         R59Q==
X-Forwarded-Encrypted: i=1; AL+hErFMhJ+sUEtOdARc7+E3XADjI5Xv8VAxPdJ729s61Dw5hvoD9T8fNYq1lj47I2PsR916Qg46a+O7JUgX9sY=@vger.kernel.org
X-Gm-Message-State: APuU4Z81wPe8R9tCTKEL3RFgKcyIjkjWZ52VS+FFSgwc4LhGVCiR6ZKI
	QxYrf9NV7w1CNnBxGOZkwcGSRREV+aN6YSeQ61DIqEwtWE5b9ZyWFbzZ
X-Gm-Gg: AZFdTZcKzIkCxGHiH+0Eea2i2WipG64rTKWtipyIEU8r3xYbaVEQ3pJU/bftdSGd6xJ
	CA7embnqTQkhVj3CwhKc9dyzqfaBHy4shGQDXtr08xvcC6JptCtB3lOVtEBlIe6ruo9O57jmizJ
	/BNhqhQ9pcPm5EluwZQsNbJy4JPcIuGb9+UC7XA3DHpOcgFMHhLK88AHJHDIjzNCXJudD+K31e0
	HEikey4pXyJt92S5wKOhdU7YYwpAPK0Zci9mEV9FQuXYmbxPyYoOENupqv40tnNTuK2w+uX1yCt
	RG2SipDnSrZt76Uf4VKFPbe7KYH5o+qjtQtTodQm+CW7F80bEqXkhYNQVGVBOmsUUo3C5TOS9Um
	7VlvYxdjsMdlGZ0Y0RHAmu3fo6YPknEkQpWiCApYWx8LjdbbbcKYfhc4j0rAB6OrybbvaxYrNXj
	CAYXDQXdZxItWYZgqUSgP6qyTVJiIEQ5kpycLRXlcVObd1yTLh1Bc0pK8zbg9ro/USLngYPkct2
	k5Q0Jn31mGjZZk2S8VY08PeaBkHn8JDpZNe9lOI7te0KnoUFDm+l2WKh3EQ5MxUGMXLwt07Wy8R
	VKnI9JJhaxexipkeXQ==
X-Received: by 2002:a17:90b:258e:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b4fd896a22mr23934679a91.17.1796170214702;
        Tue, 01 Dec 2026 16:10:14 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm44234600a91.5.2026.12.01.16.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:10:14 -0800 (PST)
Date: Wed, 2 Dec 2026 09:10:11 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v5 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <aw9h4xSFE9uxTUyR@hyunchul-PC02>
References: <20261201111321.747420-1-zenghongling@kylinos.cn>
 <20261201111321.747420-3-zenghongling@kylinos.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201111321.747420-3-zenghongling@kylinos.cn>

> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	bool stream = ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err = 0;
> +
> +	if (stream)
> +		truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size == new_data_size) {
> +		/* Free only what the write allocated. */
> +		s64 keep = max(old_data_size, old_alloc_size);
> +
> +		if (ni->allocated_size > keep)
> +			rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);
> +		if (!rollback_err && ni->data_size != old_data_size)
> +			rollback_err = ntfs_attr_set_data_size(ni,
> +					old_data_size);

I think this part can be extracted into a helper so that both this 
rollback path and ntfs_write_rollback() can share it.

Other than that, this series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

-- 
Thanks,
Hyunchul
