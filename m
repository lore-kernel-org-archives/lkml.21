Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814800;
	b=Ce+TPq+01UBvZICWY/UeQ6prFoxhglrlLRZ+Qd3wO8K/yBaHaZCzFs1kgHNoqXeelxqo
	 zwsKVKP/bFHDL53OUPjmHmr0wzoytck0S8O8nP/kdbC3cks12r1VivRSdSJjl5I4kY6Wy
	 I0jAvaynq429AS4k2+D6Z2dpcaxxNBXx8+2G9Ib9HjdP90nuqkrpNLClWfwrvj0XIMGkn
	 xshA9dI7r+zvy8xLYCgjtqXooSdhshHlNJeWCQ5ijmV6O+B778Qawr5qAJ4hmUNQ3xJo3
	 ceyXA5ovXyYQHdDp9zX+IcFVoInuKz9SLt9QzPIzqKlOln9RyIY3P5pYR4X6o7ZTebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EX5hy82LkKYD2ijZWDPH3hz4oBvkGjxWm3xRjj6EFn4=;
	b=NTAa9IJwCNxBtFkhpjW2JX6PfJId5zNGAJtG4QfvkXFlktQGJFoIorNHWzf07WeHiWqS
	 ngub+h1sf5ghItqoTR+cwOR2cVhy3PrVpHT3JS7dDAbPC/xk+6vG+2di+waE3iKp3Fi9k
	 8s4evwy+k3kbU3eMR4vYLFIRXrUOiLDGOgvKGAq2Lv2QTpX9D0qJCuOcClkC2IZhm0I0+
	 8FSuKkFR4nO4rFVWWBHS9p5YE+xNztW9SHnalBPNQwzqzBx48ZT/9/ZtMgzpFFyLsP6zT
	 R8LOn4aj9J/4OhraAS9eHggvk6QwUXQ6NOy1pcv9wCLE6n50MX2R30vcDRdILfQvtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FXMDl91O;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAF4606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FXMDl91O
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so533043f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797814798; x=1798419598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX5hy82LkKYD2ijZWDPH3hz4oBvkGjxWm3xRjj6EFn4=;
        b=FXMDl91OeFXEufTrw79epfv+HqTbWxaXMMl+khQF8tw6PV665KxIBZeyaLOc49dH0A
         rCZ0AmYnhMxyDG/e3CuXkGBB8KyQEqBJR/DBwtPsuzuwFAbDAJgkp6iQMSkDmaM4JFzr
         Hd6KXdA8dRsN2+rleeyXsXzBo4bbf8wtJevx/hFDglWAE172jMULifTXA4sDytkzubrO
         fyC+WHBOcgE3RIOZw9lSrg2aBn2ACni5M+lzdOk+bD3yRLfyKEB1XUolwjm+JcNe91+O
         g5ZnBADz7BOYxU0DVwvctnHJLSDFjFgGvNR1/dJRMIOtlpdYJKhkh2d0QUhljoXwOLGe
         /T+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797814798; x=1798419598;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX5hy82LkKYD2ijZWDPH3hz4oBvkGjxWm3xRjj6EFn4=;
        b=JURFcLVn/SnbABdEFI6kcZ2T/pNsUZ1j3/yPH9+m0WESuRc1uVJPYPZLtR3aEMcQ1k
         3eAzuQIqDJf12dV3gdwyfEO30f9eeI+5/KzWyJgRazNxMMczjXkxYzM/K9MV/q64qsIG
         9stVvSZ/KQCfCW42//Z+uemq7TNh79UgUiFtyUoh1HuKQXky6nPiC1nyMGTKQ5HKjyjD
         E8epV/mUDUc34Dl+ch7D+Bu8+2iMGOvsJUcwxfP3ksWmGg6kJOFhNVlySi1ayTzP2q5J
         9zt08Dnu2n+TiNw7E0minZagHy7VSFCpQ4S69A3c0K9j5IApRWNfyCyTNXz6A4bepAqh
         VwoA==
X-Forwarded-Encrypted: i=1; AL+hErEx/5zTr0t0C0FrFKBElzC+ZAU9wfI7xnko7UlwbV+rKkIVKh/kqo3E+GL28dDunju9wmVh+6PtZfOiqrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHT/FX7+uB5a2a8K00ML2neXQShJJDiV9CtSHfoBwxTbMTfkeA
	6JP9XHe47ZMihvo/Vtc0OvBT1LyL5adnnlGLw3HUV7au0WbCxl+yxXo7viefiKlyKQM=
X-Gm-Gg: AZFdTZfhK4YZashSWOZCPP0CdrLF0wpBseTYv6ci0MZ8rRG1VkpfXEdsRxtROaTWQfP
	6f0W3FePsYxChkJzp7x3xj0810jMWGnPanY9A9mNhDbIxLRMYsbE+6l5wzC6zTbBs+vtVvo4h1i
	QUmt63QtWQTmD/fLLOxTP8VTTGA9nBty5Cg/yXRtyBu/1Z4j7ubiKWuQI+O5scimrBxrLVR+0Rm
	3ayuWz2KP/Oc6md/B1oYDE1CORukHypB9ZDpkOO/TuCqzdR2IKxze3nVlI63YZWu0PTTJAG19+S
	OX8pxFj1UKptzNP48xCrncEewYic+RJjNiBxLK1HNALjr03w0/357TsoKpOqJ5YKORSaEDSO1Eg
	nchcsiKbJeInMLXDDTtlOtxOI7RzutlCr5pVPvZGJRR4j7njJI1kksgu1vwJRroTS6tUn1Z4644
	HdxRQ+gfq+W0ETYgxG8DoBp56quGIVfQAtMX3U7AxNGvMet888R9GcB2ff+k7ZgyZUwlSyBUtoN
	FFU6ED5z6LyLj8MKKMqt+GzPe/+XV3QcVzld1c2F/+niJmSZc8U5kf4iRxVeL4KmzUDW1LMtuv7
	Cw9ekexA0EKpWDdUmxnYiCr9LMzhcqil7PpJ7F7uhoJH7aqeq4FIQwEg
X-Received: by 2002:a05:600d:82c6:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdbc3dd068mr44772025e9.2.1797814798616;
        Sun, 20 Dec 2026 16:59:58 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm28385895ad.46.2026.12.20.16.59.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 16:59:57 -0800 (PST)
Message-ID: <8cf2462f-7c18-4608-8827-58b2d6881653@suse.com>
Date: Mon, 21 Dec 2026 08:59:52 +0800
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
Subject: Re: [PATCH] ocfs2: fix unlock of unheld dir lock in ocfs2_symlink()
 error path
To: Luyao Bai <bailuyao1997@gmail.com>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Jan Kara <jack@suse.com>, Junxiao Bi <junxiao.bi@oracle.com>
Cc: ocfs2-devel@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 linux-kernel@vger.kernel.org
References: <20261220165959.3834244-1-bailuyao1997@gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261220165959.3834244-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 00:59, Luyao Bai wrote:
> When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail. The
> bail path always calls ocfs2_inode_unlock(dir, 1), but the parent
> directory cluster lock is only taken later with ocfs2_inode_lock().
> 
> On a cluster mount this drops an EX holder that was never taken: it
> hits BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if
> another task holds the lock, steals its holder count.
> 
> Return the error directly, as ocfs2_mknod(), ocfs2_link() and
> ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself
> does when taking the lock fails.
> 
> This was found with an experimental script that looks for error gotos
> whose cleanup chain releases something the function has not acquired
> yet. We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
> 
> The bug was then reproduced in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c: an ocfs2 volume with usrquota and grpquota on
> a one-node o2cb cluster, and symlink(2) in a directory whose owner has
> no quota structure in memory yet, with the allocation in
> dquot_initialize() made to fail by fault injection (fail-nth):
> 
>    (p43_symlink,514,1):ocfs2_symlink:1846 ERROR: status = -12
>    kernel BUG at fs/ocfs2/dlmglue.c:857!
>    RIP: 0010:__ocfs2_cluster_unlock+0x108/0x110 [ocfs2]
>    Call Trace:
>     ocfs2_symlink+0x174/0x1910 [ocfs2]
>     vfs_symlink+0x86/0x180
> 
> With this patch the same test gets -ENOMEM from symlink(2) each time
> the allocation fails there, and the kernel keeps running.
> 
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
> 
> Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Looks good to me
Reviewed-by: Heming Zhao <heming.zhao@suse.com>

> ---
>   fs/ocfs2/namei.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
> 
> The test program and guest setup used for the reproduction above are not
> part of this patch; I can send them if that is useful.
> 
> diff --git a/fs/ocfs2/namei.c b/fs/ocfs2/namei.c
> index d8759605786c..a2f3a6a40f60 100644
> --- a/fs/ocfs2/namei.c
> +++ b/fs/ocfs2/namei.c
> @@ -1844,7 +1844,7 @@ static int ocfs2_symlink(const struct mnt_idmap *idmap,
>   	status = dquot_initialize(dir);
>   	if (status) {
>   		mlog_errno(status);
> -		goto bail;
> +		return status;
>   	}
>   
>   	sb = dir->i_sb;
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

