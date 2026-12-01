Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100328;
	b=YOHnwKmN/YGI9+bgQHZ5JJSVgbVP1AobEeEu92CdJ4fhnC3wghFiP434RQgOsP5Dgiek
	 hExy2W2RW+ebCBB5K2p7NObWHySKgiJILyPIBrcaAPfZO07lRLWMOjY3Qy2bZA3sIZu2L
	 GZyrSjpUv0LhFWBPL4XfcK//LgMW7k8ytMpZGIflZ4DYmJIGi0vJxCKGl/5pZrV2erlwU
	 yxmN5k0Ugk0MrROEZHFF8XzCVnzhYEYASYktd0CAbCKuqOqJ4eHGNnr7UNNUWpC2ou3tQ
	 emGFiTjtFjUHpd6ddPG9FEToS/dRGbCZkAddN6KX9fYOu1NMzySvEIroUetlRqzEy9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
	b=rWpLXiJ1bSzz7Hc0WHJgou5PuEd9gDySkQjibg45Qoqik63QqNhr6cpsPA0nyCZiE2bf
	 /Hxl1AoU7e/1A0n1nYBM2DDrEMYqodCw1fiIzJzkT4sJGcrylDPCuvYrvJGlKeq8609uI
	 wVIW6+V7gt0YJgic4/0Ywbl5OPoo8I7T1IhOLsHkZ+VJ/DE3kB2B707/g0vCPvo47vxjl
	 t9eQq5lT7C8/VGrm4B82eQIlhSo+NmdBmOE0/2Pzw29z3yzkJk9mi7lxEgYpZFH2CZFVH
	 xoTmH0rdqf/YiMoMrJWqt/udHxZvw5qGpOiYIy5x+NesoPqiX0gEf4dIHV7hczDroaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ER1iXZpK;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A1D606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ER1iXZpK
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso5027071a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100328; x=1796705128; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
        b=ER1iXZpKwZZy7thEWzB+Sroyay3jiB0jZINAyhR+si9FvKWy1rk1Y3HOwxvYaii8q1
         D9EtDjcKcQNyHnKgYIjrBNAxVJEAs3p8qBNjCt/sYrYcxgSASz03zvsIcgvlPZaZMpx7
         29hMa80ZZYD77o9Th8CJSWjdsb0eGIspoEf0lu6jJNwYEjLOQysy5kX5taOMM7jxtuz+
         gNfKuGKISMGLKkDwfoPq0fzcVh8R5fMlBMih8dBwx8quL1EBLA5DSu89bsEkXEWrksPy
         rGmjZQMdZ5HKkqBRbaOKPO/ZJYoXM8ci7JDAc6nmx/HRa1iEgORMrH+YrNF4wMOVAiLX
         cvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100328; x=1796705128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
        b=XqppovcpyB670W/YU+xpwaEuTmMpR/QJWWkbZNjvavZCbqaZAJD6L29+43uTe0osQA
         Mmo/pHzNHH1X8usOHReOTVOW5/uW7JUeY1QzbocurjYwSywrBi+lQWu4h6E/OfCeq+jL
         zqzc/gbVbndMU9wrbRJDumLrYzHFuXMtqc8/SUqzxFscls+CbYBLTSq/J2gJsyqP+cA2
         srlPjHfkOFepImIEkgl7gvcMbJXNthVi0kp3VzktCDIvK91NebK6StNP3hQqblAzgWP5
         99AXHGiqRZs50IItplotpgLRSstlkE7/F9BPpPCNY5HmcOo7zFJT44RBWFzH5rGSW/qC
         gaQg==
X-Forwarded-Encrypted: i=1; AL+hErEhHJVOiwJPZJ0Gyj7n68I+j8e2WrgnouYSxgn1XR0RvkwofUfUBxBiYbwRTT6Lq4+RjhlR05uvHajNbrY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/70K1bZc/XVyhrUS/AasMpH4nJa/XQGcqwNJpIXNaYDjKtS6NB
	VPxlIriCak0oc3Iq7XDLh4nzeIgefK0FTLMFJXkxwg8ZGU0Z2jeEbSwVXn6HYxm1
X-Gm-Gg: AZFdTZffSN4Zsz015+4pIrzEDdgva51QKsfWz1OtaWLrH+wBua6+dpY5sl6mYIx5pO5
	Twwoq2x6zKjpQnacGoiCbiKYfLzO9Zf35pgTlLfEr7Uggx4Dr+boC7Fm7q66hsWEnDdEkDqdyJr
	5lvso3LdGoNxlqv8JeEcwcfWoo/egk36S+TOe0H3YIA363y3szqBuYpy7tX3QlMAgr/+PJfgybn
	qhsPnwpn4tFB9Sq9LVBIwBINybviGCjd94KZ23jdELFCA7n8280B9DaV9YKOvM3b0wutYnZeqtc
	+FPHgd2xxb5Ayy59sipMIb9F6G0rRImL9qaHXaIF8J7YFjENJmufBjzM2kDwMPcysYfGZKn2sXg
	suczDAR5fbmvqMd5gTI/FLLeS8YgrWCpYPlTZ1CFKdFtMKN9jOMUlVh7cz8Yk9NufefWOCx+Ztp
	KNZQFka5JwIVViRcSnuuvd2PqPSOaNQkn0/gpIKWQlYqwzb3Gf3Gf49GbVgYZTevRgRfFIp0g44
	eQvfHt5f4zx/qNtoyv+NmxlS+Rcaa3yBifBjybLMeuM+yKOUVq210GdNeWisOlWtOJAl+WE2uuc
	wEm1IXZCDQcGiXkUnlo=
X-Received: by 2002:a17:90b:4e83:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b41c956a0cmr35901695a91.53.1796100327731;
        Mon, 30 Nov 2026 20:45:27 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm19029157a12.15.2026.11.30.20.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:45:27 -0800 (PST)
Date: Tue, 1 Dec 2026 13:45:24 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <aw5Q5Mpd5xWCYmqM@hyunchul-PC02>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
 <20261130030708.59798-3-zenghongling@kylinos.cn>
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
In-Reply-To: <20261130030708.59798-3-zenghongling@kylinos.cn>

>  		if (ret) {
> -			ntfs_error(sb, "Failed to look up attr %#x", ni->type);
> +			int rollback_err;
> +
> +			/*
> +			 * The truncation already happened, so undo it
> +			 * before returning the error.  A resident resize
> +			 * shrinks the value in place, and the conversion
> +			 * to non-resident uses FGP_NOWAIT, so it never
> +			 * sleeps on a folio under mrec_lock.
> +			 */

Could you trim down comments in this series?

> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	bool stream = ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err = 0;
> +
> +	if (!stream)
> +		filemap_invalidate_lock(vi->i_mapping);
> +
> +	truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size == new_data_size)
> +		rollback_err = __ntfs_attr_truncate_vfs(ni, old_data_size,
> +				old_data_size);
> +	mutex_unlock(&mrec_ni->mrec_lock);
> +	if (rollback_err) {
> +		/*
> +		 * The sizes may be inconsistent now.
> +		 * Mark the volume and sync i_size with
> +		 * data_size.
> +		 */
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		current_data_size = ni->data_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
> +		i_size_write(vi, current_data_size);
> +		NVolSetErrors(ni->vol);
> +		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
> +				rollback_err);
> +	} else if (current_data_size != new_data_size) {
> +		/* A concurrent write took over the extension. */
> +		i_size_write(vi, current_data_size);
> +	}
> +
> +	if (!stream)
> +		filemap_invalidate_unlock(vi->i_mapping);
> +}

Could you reuse rollback functions which were introduced by the patch [1]?

[1]: https://lore.kernel.org/ntfs/aw4WTiSNWO7JYxww@hyunchul-PC02/T/#t

-- 
Thanks,
Hyunchul
