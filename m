Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472398;
	b=LamwZjrLyeKAvPHPGO/oS3OQykj/Wv6rhfKgfoT2FXlLIwbkv2mgYkdvWPTNAJU+n6Pw
	 rljjN46JDca1USFKa+2fYHNcuW63o5HhlbMpxAnecKXyE/M45FQc0K4BpjKP2Dju5oDG0
	 63+WA1D08O4vyZLimdTHS5+C3zM+VSUQQanlTsstBjxy1zyjC+qsZ/ei2f5sKMiUU/fp1
	 ba/zGD35NuSWTtZo0D6UtC+OGAc5+TBTlUHQFq8WH9hv5p7wxGSpGH/pUKZapgKO2AzPi
	 pwWxREeAJdTwcniD5+QDuy7D3/vNVkZ8WNsJ3e1KB+qytpUJrrAPrAjdvQtROWupjpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qbDcu4KsiI9500mc2j7viRN8uGzHEt1L9ZzCRo82lxE=;
	b=gyabHq+R9w1BSHF5j8YWx8/q4rSvV1iaA4jHkQqfIdhk9/s5aFwmkcblzLSlLUfz3qrD
	 4L8OZBSZQAYaaMXj0y3B28UxdAFCHQ2o6qfBh5M9ZkSAUVDOJ1pZOad6f9Hh8KnyjWiMK
	 vaATmyx0toxbiBjVdlvlpyXCSF9hEC9qeEBTeX/Qq2ZQM6vJyGnjuqLgUZATnZdDtsiWQ
	 5HAgjc/QjREh7VoBhkeRJqMiexIC0a5Zngzw8fe6KkndtVV8EYtXcniFkru1a+m3+EHUD
	 00Yv8+Ud0KWU6Cc5waO8UdCYGckxePnxryfZAT7FYuoqNrX6746Ej6R5vh7F+qy30Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H+7Nn4Kp;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0AA606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H+7Nn4Kp
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso336785e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797472395; x=1798077195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbDcu4KsiI9500mc2j7viRN8uGzHEt1L9ZzCRo82lxE=;
        b=H+7Nn4Kp+HdBk19ERQTB1pYFeu6nTA2wLAGQ+I1x3fyam6CiZyershLXgcc62BbOtJ
         +xLVM/g1tpewQaIXhAjPOyfU5dOLLfv6H+lzZE2e8j95lFxbeYhVyGTQBwddMfTg4WQ9
         bFWvYwh4r5jcDopyPeFv+Kxf0MhuXQnMKbHnFe0EwLIo7J+m5bvKe0JYEVrcE00YPwKX
         VOzkJwYBpq0HZcgJQ4HRuo66g+PsUv1/+hUcPghyo2KFpZIhML7SiNNHAR0XDcwXS8bm
         QlQrzaF9rcsvT4HYc5a446nAapj16TOZ37y8zwptIx9Plhi/9u3IXRR5hZSNNytDf960
         AovA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472395; x=1798077195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbDcu4KsiI9500mc2j7viRN8uGzHEt1L9ZzCRo82lxE=;
        b=AWWyzFSdMUohNFmGMVnts/hbpKAa9YoXelgBtcqgSeYU8O2sOzSvfiqV/iQb++dqQj
         GZNIhNB8kGqccnCLjej9O3EuMLGxgMgVWKbFtqqPGhmkeuqfQ7OyPqNVuAatEN3ulBIe
         wElSjZhSik+ReUrfRuNJD26bc4g2l0nTg0FowDRYFJaV5UIDAUBuGBht8/n3jTlA7tK3
         fS+7IfRZMPbTpE79nh7V29uxGx4zYNr3JaURBl4z5Ixsc57wqGDGsbeUjGj0bqGwka72
         4N+o3PpKouyUHzsyPxpHIWpdosXOXVp1V9Ye/I/AkcWKSvdjqKAumn/ZCgfQHuL5fICa
         5BrQ==
X-Forwarded-Encrypted: i=1; AL+hErEaisDyRCv0v5nuvtJZSQbZDO1tbC9dy3CBAv9gekfglkM0RuIFGFchmgjbNFUosoHrVPYXw2NtKozIrek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJQBjaklA6xcTkaG7kOt0TCrO2Ew2Nh15MkTsS+x0aDSI2Gvwx
	BGThUHqopTC9iJZOqEZdxbJp9RwuHjG+PtWLlW4zh2+iElm+O7cuBym3HYb8Jo9MUu3N5HXsoom
	mxQaFMlg=
X-Gm-Gg: AZFdTZc8usStw7VzpCZD+OTVpukZ52CGeDE9u4mQR19sxtoscK/wDwo7ORIQHpeJ9iv
	2pks/m7674niRFe6zYdKcXzkqUiUU79jdYk+jLNNgt+Tr5oNDtJthVfQUPNbILhSmDn1DL1PmXh
	bG2pRPIINjWgyK3CHf9LlZR+qkJ8Tp9TLZlpKQzvQ0zAjR1SR0vdwdjy9oq1vrMF6Ahdq9GL/gR
	C41aU+subFmt1Qcl5wQRB/VjQTs7rys9TkwoO5TgfN6DVm+Lyb21gyuBWyzlN9yM1GD+n9LaK/6
	kPAEXErHF62ZQsaTqhgXLwBn/hhG1/LOoStfhPqQWDwjrs/YjF44/Q7v/7YyiDx6LoQTerts69G
	8rdcWpAlLC6jwbX8q0QbY5+0XkU5XdDIh8gL+cWd672xNzzHJtAzop1W8aDrCh3SsWl88VzH+aN
	vne7pOTaCS8k5YDBF9PLnwZKhcT0aRU/5pvsXMtI4mjSIWWoIElP4BO22ZT37AL148Gzw+ePoX1
	maAtxdsX5dAw0Wxi24zBBH3aAH65HG6851e8cfi3CyCA+zz5YIr7Z9TNdX0VkjASCyKLT9hq+oc
	g77mXdsx++stk5a7yjBjxDrQBrIoG8jPwEQVKz0v8XeAtFB1gQifFMdP
X-Received: by 2002:a05:600d:c:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bd9efdc4c2mr2003415e9.0.1797472395293;
        Wed, 16 Dec 2026 17:53:15 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96d777485sm282251a91.1.2026.12.16.17.53.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:53:14 -0800 (PST)
Message-ID: <0dd5d1c9-aadc-499b-a9d5-7e3e241cc0c0@suse.com>
Date: Thu, 17 Dec 2026 09:53:08 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2: use the on-disk size of an ACL entry
To: Josef Bacik <josef@bacik.io>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Alexander Mikhalitsyn <alex@amutable.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 04:17, Josef Bacik wrote:
> ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
> posix_acl_entry) for the entries in the xattr, but that's the in-memory
> struct.  It only works because both are 8 bytes, and breaks if somebody
> makes kuid_t bigger.
> 
> Use struct ocfs2_acl_entry instead.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Changing sizeof(posix_acl_entry) could break the code.
In theory, ACL maintainers should notify all ACL users when changing the struct.

Acked-by: Heming Zhao <heming.zhao@suse.com>
> ---
>   fs/ocfs2/acl.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/acl.c b/fs/ocfs2/acl.c
> index 801a2f56ad08c..95bae30a3c30b 100644
> --- a/fs/ocfs2/acl.c
> +++ b/fs/ocfs2/acl.c
> @@ -38,10 +38,10 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>   
>   	if (!value)
>   		return NULL;
> -	if (size < sizeof(struct posix_acl_entry))
> +	if (size < sizeof(struct ocfs2_acl_entry))
>   		return ERR_PTR(-EINVAL);
>   
> -	count = size / sizeof(struct posix_acl_entry);
> +	count = size / sizeof(struct ocfs2_acl_entry);
>   
>   	acl = posix_acl_alloc(count, GFP_NOFS);
>   	if (!acl)
> @@ -66,7 +66,7 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
>   		default:
>   			break;
>   		}
> -		value += sizeof(struct posix_acl_entry);
> +		value += sizeof(struct ocfs2_acl_entry);
>   
>   	}
>   	return acl;
> @@ -81,7 +81,7 @@ static void *ocfs2_acl_to_xattr(const struct posix_acl *acl, size_t *size)
>   	char *ocfs2_acl;
>   	size_t n;
>   
> -	*size = acl->a_count * sizeof(struct posix_acl_entry);
> +	*size = acl->a_count * sizeof(struct ocfs2_acl_entry);
>   
>   	ocfs2_acl = kmalloc(*size, GFP_NOFS);
>   	if (!ocfs2_acl)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ocfs2-acl-size-1c9b1ed8084c

