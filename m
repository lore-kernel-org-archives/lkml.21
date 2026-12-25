Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167328;
	b=INJ5RlQAZ4I15tzPFJpHok6cUtQn8jMEja2E7dWGAGzeaL9CYrBp5VTxnWcULW6PxmOv
	 FOiRNKhiITF1Bw6v/zuzc4aqzxSD0mBI6wUXlQmxoI6LI7xCvZPJg9Lzmc4vSAtS4SHCt
	 g7e8w2mNdSxYuJX7aUP2WHmuV/dOCosh+/11VBLVKnl3jvSXPT4gGVHxvI+bicV3yPJFd
	 hV9CDWyqILweK6Y+3fBM8iw2DGLyDf3GPphPuuKZyJutxCGS734VuLSCiA9Xe0VOdoWe5
	 saPiPa7wXaqiXnrktP2b5oDAf64AyMs2qMbhOijRqab9ck4QuNb4HjywEf+ivP1sS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
	b=JK+ni6XGR7ggQ34mNBNNJyupfPVAXeEFBU3ZwMraNO9HUa/UFYdQV284l+k+gFJnsyqv
	 TcWg+NcsEI+yAC2cIRl0RLh7ztBnPYHYYVu7XZkhUwiK231iKuteMnGgivUvywCSW6pnt
	 Er9LCDPvlr4S0bPrqHA+SeqY5Pjy+Zye6rp9vmve/eAyS7Q39om2VIFb/OP95YfM1lGTM
	 jESBe5HX4p02EpViwWpyCP1s/so0KBAHIPde0OXWqryay8/1j5tq85zqdzlBK3r/8E87Y
	 nh/Wkn6GzMjMvcORVXvPPpVXjyNGVmyKd1EGsWkfpzjvUNNaLcHfVVubYIrWGnIn8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VJhQYk5q;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58AA606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VJhQYk5q
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so24979195e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798167326; x=1798772126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
        b=VJhQYk5qT84R7eCOI5yRy1ueB5Lt0PYcIOFG8qRyV1wb9bI+V/1GZxVRpPmR0Uoib5
         xzoyZDhNcwfOTgg27npVbJ1CHMK9iwi7g3iepJqDnnK/wXZOYt6IAN069lGELiPhORuc
         4lCbhdm5o7rNOEKVKLwI9GUalO8uhqmZPW15OgtVRR365WGUYPXHi86eM+5k+dvfGMxo
         Bgu+APlZsXyMkmFEXthslK0phl3oT2hZlaX80vrash440ZwzB81rJ6v4pJ2ITnSD32V3
         0A9vw2uqxzQoyG042JWRjzR1SgnfTICnB2wKYs17y4Di7w/TfN2fBN+Pes9C0twZh4x4
         vLlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167326; x=1798772126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
        b=iB0zQIKCR31socyFkIoVHx4k1cKNKbtWF+nixRZZ98ms8hxJvaP59MBjJ7SXJR9JUt
         gHmUzvYf5HmCFK9ek/cXMcfKmJcKjCCBd9ztBXcPJZAJnZcXhg1ABqGIBeR6I4kF63DM
         2iXvhhblGoTQfYq5vkiQtqdoqM8d6ao3c2B5ykkOhVWgzHzgfnYNKfHNZOQucWDuHP/s
         R4wAwM9OvulZueCx0SPKkWgYIgd9+Le9sAoGvI2ak9Bf0XfF9H0vwakQXCRHu7Em62ZH
         4CE12tGJfRsVWktbNiko1XcJjfxphlahgNc1zEbArDf0xkpJjMOenCQkRP0VvEnDqRpO
         l30A==
X-Forwarded-Encrypted: i=1; AL+hErG728e6VwTKv2vDbIXRH8DwIHDEgBC+FrE1A2AM5pRrnhYYLp5KQOF0CKZFhxBwXp6fmb0obtRwrA4aLwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbpJj4niEKCkg11sod/1mvtkJ1MXprPFju2c6VCmDxATg6Q/hO
	w4e5CUwR0xdYiw1MEpAF7KgyAEOvRAcZmJcUyn6iKkEVO7J2DmhC5EKj3RS7AglPceY=
X-Gm-Gg: AZFdTZe5e4AlYxrKacJ8cPlx2kfrIwytCLXMWmYiV5gEKCfP5JvDvOJwa+NWRsa7z43
	9xjY0xTGM1PY/ir+EGWJkfqU+SLTP1/PRXWxZNHmZ+uE5Uz+Xp754ZJNlRwyrP5wxmJruZK+DLB
	698FkIj00j4ILnFosUjnFV8jT/VZv+g+OOz48djNdbcw1uOcP50f/mWJLHhMjpUeZvVdwt2+JTi
	GXoyN0FfRql6MsprBcnhlYgyrSZ/aHtFp9m7FtZtRaJS/PmhrX6CuXKvg5/77LT+NzlSqNO88A8
	KSGABrQwmD2X3tnst/KtB7W/ZC0s7mAKgXazczJcMWAMT+9wSwbRHtNGfcD/k0GllqBCUArkLX4
	t/Wy92u3ga48IvJpMwmE6Stp7TPd/XOexoy7bmdBjoTgq0Vb+fv1OiXMFeYtcNu7mjwE8haFtNF
	inLyEQyH+/vatVawpwybYk5xc3G+usi1Wj7s+EVZKP1q0xzXPfKLB7To2EwSYhO9/4myS+YG1d5
	E5d3+ZBppHt/+huuvldrsrBYexYXcckTp4uYW5ikJgARurfq4x7M0uFzwjnhuwK6J16GsWTtGoe
	lmLUS1bXQnLtQWZr0AXDt/j0XGLD47y/jGF95Mr5evosU/r9rDLZn3fSJgT/k6K32FsoTOoYzOD
	jzEu5r3lJcOLLFS3XDZoq2zmUnDtYL95l
X-Received: by 2002:a05:600c:4e45:b0:4bd:c9a2:a608 with SMTP id 5b1f17b1804b1-4bdcf8e4b2dmr180415905e9.32.1798167325971;
        Thu, 24 Dec 2026 18:55:25 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm104206125ad.12.2026.12.24.18.55.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 18:55:25 -0800 (PST)
Message-ID: <76db71cb-f07c-4393-b075-164f642f4c73@clyso.com>
Date: Fri, 25 Dec 2026 03:54:12 +0100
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
Subject: Re: [PATCH] ceph: do not clobber writeback error in ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

On 12/24/26 8:20 AM, Daolong Zhang wrote:
> In ceph_fsync(), file_write_and_wait_range() writes back dirty pages,
> records its return value in 'ret', and advances file->f_wb_err (consuming
> any writeback error such as -ENOSPC or -EIO).
> 
> However, for non-datasync fsync(), ceph_fsync() immediately overwrites
> 'ret' with the return value of ceph_wait_on_async_create(inode). When
> ceph_wait_on_async_create() returns 0 (the common case), the writeback
> error returned by file_write_and_wait_range() is lost, and the final
> file_check_and_advance_wb_err() call also returns 0 because the error
> was already consumed, causing fsync() to silently return 0 (success)
> despite data writeback failure.
> 
> Store the return value of ceph_wait_on_async_create() in 'err' and only
> assign it to 'ret' if 'ret' is not already an error.
> 
> Fixes: 891f3f5a6a06 ("ceph: add infrastructure for waiting for async create to complete")
> Cc: stable@vger.kernel.org
> Link: https://tracker.ceph.com/issues/80704
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
> ---
>   fs/ceph/caps.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
> index 83d98c6d27d5..9eebc8bc0162 100644
> --- a/fs/ceph/caps.c
> +++ b/fs/ceph/caps.c
> @@ -2705,9 +2705,12 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
>   	if (datasync)
>   		goto out;
>   
> -	ret = ceph_wait_on_async_create(inode);
> -	if (ret)
> +	err = ceph_wait_on_async_create(inode);
> +	if (err) {
> +		if (!ret)
> +			ret = err;
>   		goto out;
> +	}
>   

Thanks for the patch.

This hunk is right.  I tested it on the testing branch with the data
pool over its quota: without the patch fsync() returns 0, with it
-ENOSPC.  It also fixes fsync() of a directory after a failed async
unlink (tested with an injected -EIO reply and async unlink forced on).

But the same function can still lose the error a bit further down:

	if (err < 0)
		ret = err;

If a signal interrupts the wait for the cap flush, -ERESTARTSYS replaces
the writeback error in 'ret'.  That error is already consumed from
f_wb_err, so the restarted fsync() returns 0.

I reproduced this with your patch applied: write(), exceed the quota,
SIGSTOP the MDS, fchmod(), fsync(), then interrupt it with a signal
(SA_RESTART handler, or just SIGSTOP/SIGCONT) and resume the MDS.

This on top of your patch fixes it, fsync() then returns -ENOSPC:

-	if (err < 0)
+	if (err < 0 && !ret)
  		ret = err;

It is an older bug, from f4b97866223b ("ceph: track and report error of
async metadata operation").  Could you fix it too, in a v2 or as a
second patch with its own Fixes: tag?


Thanks,
Xiubo



>   	dirty = try_flush_caps(inode, &flush_tid);
>   	doutc(cl, "dirty caps are %s\n", ceph_cap_string(dirty));

