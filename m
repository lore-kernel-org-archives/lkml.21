Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537820;
	b=w7KHSBezo6xUflzpN8pTIqg0SixG4kMbcpW2XA7DV32FprHei530eOMsSD9U2qIw5FgJ
	 7Jvxq1CgRjdVOP/MwrVJH4+jPKlo/AkpD57BZ09dYoV2Kq782Z4ENd5dQVr8kK+LPJ/6I
	 3FHajTKrBvwqBoY7QPLJw9/IGwNB5GX9kHqcJv+d5lS7eYwRTMdYitimNt42zXV4spK9b
	 ml6vz42G9NAtO8fMHAhGMDZQKd9+s4ogA/kmuP3hjQwpxsgjQC5YJ6nP4ECeNaaLdV28r
	 f/PuIeOnNkQtkRGwiNCCcZF9/YjbGB9U3NOBbaeNwSs60JMrWz+B1imSpfAZgw3efuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ngVJNDrS71EiHqh7UL9ChTBLT4cJjauLI9v2FJZH85I=;
	b=t+U5b7xmnYKnanKbM4Bi4tSnOfHWIKmpcex2CaGWi99xd0GcCPodvDeds4ysf1iRoGa3
	 yrDoVxh7sqllRgLfxJP4thbfTiYVYSbnLihs3SBtcBe2Om23CkIzTdojeBaBPnkYsGxid
	 mgYhepjMt6d4jqhSHZn86IWBXsO3ZMA/DN613lPqoKC87O2m94vFMck+ffEaBNxbSA06Y
	 aC2i+SpjY4ekKzueHmp+c13NZKgKNyLsF3tKJa1D3cl5flxlaNEKtXKR/ZH25arjpFGV2
	 8dufK8D6GhiBXSiTd7NxyIzH5/KZmrNlpaywxFVrtHyBNhfAwCA/d+AJjSq1KfgsjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ho9uC/wy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73ABF606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ho9uC/wy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3221F000D9;
	Thu, 17 Dec 2026 20:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797537820;
	bh=ngVJNDrS71EiHqh7UL9ChTBLT4cJjauLI9v2FJZH85I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ho9uC/wyPWsis6Zdjt5XpUxYdkeW5T7Ub0u3GHOsWnO9Oga7wTRot9rYd5ZUY73xk
	 S+8IDR23AiXqQMrkFP0gWKSoN2Y7zQBKUn+8AbT+FceR/e8gDyOsc8PDlJJzw+3SZS
	 HyA0ZFkvZ7GstjkcOt2YEpetnwtUrGdKIwia1fdY=
Date: Thu, 17 Dec 2026 21:01:35 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alexander Usyskin <alexander.usyskin@intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Karol Wachowski <karol.wachowski@linux.intel.com>,
	Vitaly Lubart <lubvital@gmail.com>, linux-kernel@vger.kernel.org,
	Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: Re: [PATCH] issei: Don't take client_lock in the wait conditions
Message-ID: <2026121723-unbutton-dreamy-de5d@gregkh>
References: <20261215-issei_no_lock-v1-1-e78b5cf98e02@intel.com>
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
In-Reply-To: <20261215-issei_no_lock-v1-1-e78b5cf98e02@intel.com>

On Tue, Dec 15, 2026 at 08:36:39AM +0200, Alexander Usyskin wrote:
> From: Baoli Zhang <baoli.zhang@linux.intel.com>
> 
> issei_read() and issei_write() use issei_cl_check_read() and
> issei_cl_check_write() as wait_event_interruptible() conditions. Both
> take client_lock, which may sleep while the task is already in
> TASK_INTERRUPTIBLE:
> 
>   do not call blocking ops when !TASK_RUNNING; state=1
>   WARNING: kernel/sched/core.c:9187 at __might_sleep+0xec/0x160
>   ...
>    issei_cl_check_read+0x4a/0x100 [issei]
>    issei_read+0x3df/0x6c0 [issei]
> 
> The lock isn't needed there. The result only decides whether to keep
> waiting, and issei_cl_read() checks again under the lock.
> 
> The wakers, however, use waitqueue_active() and rely on the waiter
> holding client_lock for ordering. Switch them to wq_has_sleeper() so
> a wakeup can't be missed now that the condition is checked locklessly.
> 
> Use READ_ONCE() and WRITE_ONCE() for the fields that are now read
> outside of the lock, so the compiler can't tear or re-read those
> accesses.
> 
> Take client_lock around issei_cl_check_read() and
> issei_cl_check_write() in issei_poll(), so poll keeps reading the
> client state under the lock.
> 
> Fixes: 2207e8d48088 ("issei: add firmware and host clients implementation, finish character device")
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
> Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
> ---
>  drivers/misc/issei/cdev.c        | 24 +++++++++++---------
>  drivers/misc/issei/host_client.c | 48 ++++++++++++++--------------------------
>  2 files changed, 31 insertions(+), 41 deletions(-)
> 
> diff --git a/drivers/misc/issei/cdev.c b/drivers/misc/issei/cdev.c
> index b7d65e2d0813..fbb45e470111 100644
> --- a/drivers/misc/issei/cdev.c
> +++ b/drivers/misc/issei/cdev.c
> @@ -226,20 +226,24 @@ static __poll_t issei_poll(struct file *file, poll_table *wait)
>  
>  	if (req_events & (EPOLLIN | EPOLLRDNORM)) {
>  		poll_wait(file, &cl->read_wait, wait);
> -		ret = issei_cl_check_read(cl);
> -		if (ret == 1)
> -			mask |= EPOLLIN | EPOLLRDNORM;
> -		else if (ret < 0)
> -			mask |= EPOLLERR;
> +		scoped_guard(mutex, &idev->client_lock) {
> +			ret = issei_cl_check_read(cl);
> +			if (ret == 1)
> +				mask |= EPOLLIN | EPOLLRDNORM;
> +			else if (ret < 0)
> +				mask |= EPOLLERR;
> +		}
>  	}
>  
>  	if (req_events & (EPOLLOUT | EPOLLWRNORM)) {
>  		poll_wait(file, &cl->write_wait, wait);
> -		ret = issei_cl_check_write(cl);
> -		if (ret == 0)
> -			mask |= EPOLLOUT | EPOLLWRNORM;
> -		else if (ret < 0)
> -			mask |= EPOLLERR;
> +		scoped_guard(mutex, &idev->client_lock) {
> +			ret = issei_cl_check_write(cl);
> +			if (ret == 0)
> +				mask |= EPOLLOUT | EPOLLWRNORM;
> +			else if (ret < 0)
> +				mask |= EPOLLERR;
> +		}
>  	}
>  
>  	return mask;
> diff --git a/drivers/misc/issei/host_client.c b/drivers/misc/issei/host_client.c
> index 8f36d1c319ec..6ddcaa9d07c8 100644
> --- a/drivers/misc/issei/host_client.c
> +++ b/drivers/misc/issei/host_client.c
> @@ -50,7 +50,7 @@ static void __issei_cl_clean_wbuf(struct issei_write_buf *wbuf)
>  
>  static void __issei_cl_release_rbuf(struct issei_host_client *cl)
>  {
> -	cl->read_data = NULL;
> +	WRITE_ONCE(cl->read_data, NULL);
>  	cl->read_data_size = 0;
>  }
>  
> @@ -72,9 +72,8 @@ static void __issei_cl_clean_all_wbuf(struct issei_device *idev, struct issei_ho
>  			break;
>  		}
>  	}
> -	cl->write_in_progress = false;
> -	/* synchronized under host client mutex */
> -	if (waitqueue_active(&cl->write_wait))
> +	WRITE_ONCE(cl->write_in_progress, false);
> +	if (wq_has_sleeper(&cl->write_wait))
>  		wake_up_interruptible(&cl->write_wait);
>  }
>  
> @@ -100,12 +99,11 @@ static void __issei_cl_disconnect(struct issei_device *idev, struct issei_host_c
>  		issei_fw_cl_disconnect(cl->fw_cl);
>  		cl->fw_cl = NULL;
>  	}
> -	cl->state = ISSEI_HOST_CL_STATE_DISCONNECTED;
> +	WRITE_ONCE(cl->state, ISSEI_HOST_CL_STATE_DISCONNECTED);
>  
>  	if (cl->read_data)
>  		__issei_cl_clean_rbuf(cl);
> -	/* synchronized under host client mutex */
> -	if (waitqueue_active(&cl->read_wait))
> +	if (wq_has_sleeper(&cl->read_wait))
>  		wake_up_interruptible(&cl->read_wait);
>  	cl_dbg(idev, cl, "Disconnected\n");
>  }
> @@ -228,7 +226,7 @@ int issei_cl_connect(struct issei_host_client *cl, const uuid_t *uuid, u32 *mtu,
>  	}
>  
>  	cl->fw_cl = fw_cl;
> -	cl->state = ISSEI_HOST_CL_STATE_CONNECTED;
> +	WRITE_ONCE(cl->state, ISSEI_HOST_CL_STATE_CONNECTED);
>  
>  	*mtu = fw_cl->mtu;
>  	*ver = fw_cl->ver;
> @@ -307,7 +305,7 @@ ssize_t issei_cl_write(struct issei_host_client *cl, const u8 *buf, size_t buf_s
>  	wbuf->data = buf;
>  	wbuf->data_size = buf_size;
>  	list_add_tail(&wbuf->list, &idev->write_queue);
> -	cl->write_in_progress = true;
> +	WRITE_ONCE(cl->write_in_progress, true);
>  	cl_dbg(idev, cl, "Write queued %zu bytes\n", buf_size);
>  
>  	issei_poke_process_thread(idev);
> @@ -352,9 +350,8 @@ int issei_cl_write_from_queue(struct issei_device *idev)
>  		return ret;
>  	if (ret >= 0)
>  		idev->ops->irq_write_generate(idev);
> -	cl->write_in_progress = false;
> -	/* synchronized under host client mutex */
> -	if (waitqueue_active(&cl->write_wait))
> +	WRITE_ONCE(cl->write_in_progress, false);
> +	if (wq_has_sleeper(&cl->write_wait))
>  		wake_up_interruptible(&cl->write_wait);
>  	cl_dbg(idev, cl, "Write %zu bytes\n", wbuf->data_size);
>  	__issei_cl_clean_wbuf(wbuf);
> @@ -421,11 +418,10 @@ int issei_cl_read_buf(struct issei_device *idev, u16 fw_id, u16 host_id, u8 *buf
>  		return PTR_ERR(cl);
>  	}
>  
> -	cl->read_data = buf;
> +	WRITE_ONCE(cl->read_data, buf);
>  	cl->read_data_size = buf_size;
>  
> -	/* synchronized under host client mutex */
> -	if (waitqueue_active(&cl->read_wait))
> +	if (wq_has_sleeper(&cl->read_wait))
>  		wake_up_interruptible(&cl->read_wait);
>  	cl_dbg(idev, cl, "Read %zu bytes\n", buf_size);
>  
> @@ -478,15 +474,10 @@ ssize_t issei_cl_read(struct issei_host_client *cl, u8 **buf, size_t buf_size)
>   */
>  int issei_cl_check_read(struct issei_host_client *cl)
>  {
> -	struct issei_device *idev = cl->idev;
> -
> -	guard(mutex)(&idev->client_lock);
> -
> -	if (cl->state != ISSEI_HOST_CL_STATE_CONNECTED)
> +	if (READ_ONCE(cl->state) != ISSEI_HOST_CL_STATE_CONNECTED)
>  		return -ENOTCONN;
> -	if (!cl->read_data)
> -		return 0;
> -	return 1;
> +
> +	return !!READ_ONCE(cl->read_data);
>  }
>  
>  /**
> @@ -498,15 +489,10 @@ int issei_cl_check_read(struct issei_host_client *cl)
>   */
>  int issei_cl_check_write(struct issei_host_client *cl)
>  {
> -	struct issei_device *idev = cl->idev;
> -
> -	guard(mutex)(&idev->client_lock);
> -
> -	if (cl->state != ISSEI_HOST_CL_STATE_CONNECTED)
> +	if (READ_ONCE(cl->state) != ISSEI_HOST_CL_STATE_CONNECTED)
>  		return -ENOTCONN;
> -	if (cl->write_in_progress)
> -		return 1;
> -	return 0;
> +
> +	return READ_ONCE(cl->write_in_progress);
>  }
>  
>  void issei_cl_clean_all_wbuf(struct issei_host_client *cl)
> 
> ---
> base-commit: fda08e0e718d446ff637878cf3d32d46e6cf35e6
> change-id: 20261214-issei_no_lock-b29fe5284536
> 
> Best regards,
> -- 
> Alexander Usyskin <alexander.usyskin@intel.com>
> 

Does not apply on top of my char-misc-testing branch right now :(
