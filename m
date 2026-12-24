Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119972;
	b=mnnaxxN64BL2mlcTs9ALy3Tdri9qdzY/yQLZooED9U5wzi5ISeecllNxcRN55ur184Qa
	 Efw4g07YGBvk5uwT8sBDVvPlTU0MsWFXLaJbLJJ1/2W2VFmdPvjca1eIvKVlXeqLqKQYa
	 gTLpX+sCkEUskB9nsZLEzBUsEaNmLbcSH0UYC6nxIAyAO7r7C4B0lYUUXMV1exp0hobbA
	 csuax7T70EatsRLM8ltdOAb2MiGc1sX32j/B+rZilnk7rUGDZM+3DK2y9OAcJb7p7Wc+3
	 y3p4t+Z2kwDz86Qaorgnp8Y1SScPzTbumY1oY1WwjkwBNHX+fgg4WM1AGbCpm6OtuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119972;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=B8a1hdlhCjixLuSPBnz4BCTbuMikXTOjoYI4XGOEf+s=;
	b=mPtyp8W3cYd5WGakNdPqOTWclIkbJkSTOn+8oVqyMgkTe2eJ2pn1zfQEYCeKGyWcSRVY
	 uMaClJSleD6cllJx2iQ+Ze93j55s5aoGLjPwFNjNpO4FnY+nMF6K0mfrWU4VmOubo894D
	 fiFU5QrftmuJ6uI0L6WFa45muVSlcGI8TjVzbUrkTsemhXzEUocwCxYfbSr6dVVwqKUsz
	 fIlAK7keS4urUF1KqxIdnlENdY0adwW3j+xJZGGx0QNreZOaXDw+t97X29H4/bSk/sebR
	 ydbDddxtbl7XFUp9xdZYWvgKz4EWWgfHnw+rZVdJyXNio4tisjLndIlh7hMT/QlBf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=LgKqb83x;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D90606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=LgKqb83x
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id ACB4E1D06;
	Thu, 24 Dec 2026 13:46:45 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=LgKqb83x;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 5B68B2182;
	Thu, 24 Dec 2026 13:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119969;
	bh=B8a1hdlhCjixLuSPBnz4BCTbuMikXTOjoYI4XGOEf+s=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=LgKqb83xXLCmPy4GheBsh7CQRV7GWl8EKpOL0Fha9R++5fl+RrobBYTZymtQNxe3p
	 AqwsA6v+XFilDcYow8ylgBJLYdLZvQt/5LQe82w3S7kFve2LIbSNQv/aE58zJa0qYu
	 IY8lGUM6Z8jWw22mXXP28Nyr3OsDruehr41Ktoek=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:46:08 +0300
Message-ID: <0b42ded0-8066-43fd-8e25-6509b9522f30@paragon-software.com>
Date: Thu, 24 Dec 2026 14:46:06 +0100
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
Subject: Re: [PATCH] fs/ntfs3: drop reachable __builtin_unreachable() in
 ni_read_frame()
To: <zzjas98@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261208-kbug-l1980-v1-1-b4191c0d8d6f@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261208-kbug-l1980-v1-1-b4191c0d8d6f@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 12/8/26 19:57, Zijie Zhao via B4 Relay wrote:

> From: Zijie Zhao <zzjas98@gmail.com>
>
> Inconsistent compression flags on two unnamed $DATA attributes can make
> ntfs3 take the compressed read path for an uncompressed attribute.
> ni_read_frame() then reaches its final else branch, which is marked
> __builtin_unreachable(): undefined behaviour. With GCC 11 on x86_64 the
> is_attr_compressed() test is dropped and the attribute is handled as
> LZNT-compressed. Remove the annotation so the read fails with -EINVAL.
>
> Found by a static analysis tool.
>
> Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): fs/ntfs3/frecord.o; no
>    new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>   fs/ntfs3/frecord.c | 1 -
>   1 file changed, 1 deletion(-)
>
> diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
> index 5e744b994e74..5b90b96fd80e 100644
> --- a/fs/ntfs3/frecord.c
> +++ b/fs/ntfs3/frecord.c
> @@ -2455,7 +2455,6 @@ int ni_read_frame(struct ntfs_inode *ni, u64 frame_vbo, struct page **pages,
>   		}
>   		vbo_disk = frame_vbo;
>   	} else {
> -		__builtin_unreachable();
>   		err = -EINVAL;
>   		goto out1;
>   	}
>
> ---
> base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
> change-id: 20261208-kbug-l1980-44851f75c81e
>
> Best regards,
> --
> Zijie Zhao <zzjas98@gmail.com>

Hello,

Your patch is applied, thanks.

Regards,
Konstantin

