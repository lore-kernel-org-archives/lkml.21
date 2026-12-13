Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153260;
	b=jg22GxykuoQR0jqFLJ1Y6zKakSYRy283uRsXBWh0FuJ7Q6FC6bHqnyd5rpczEP91f4Ph
	 wABywPS9MOqauMiD75cWHDi5ieV7EeNC+KbB0+G5cQlAzHgZ0tm2BrK7DKNXaQab/gz8Y
	 SCwGvv3t/AHQY2Qa0IgfRRoa6SucnNVGLqDUQR9xo7Pf02w8tSfAaCLJ+JqVCsgDInJAL
	 hn4xBSjqEBZMOaMwOTJLVf0SlJCrWexeBdOrNJd653yUK+lNxeVUaabzIp/p5aLQsUCVH
	 gfmM7ps656KQBb79H1R6NVIgy/PcVK8F9TTI7EV00Fl8adwg5POBZaMfjj7qkTyvPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tG3ZPZpdYtgZlQ7NKxeZDZQ1hqOOUNn9gVCnNAWD6Sc=;
	b=w8x/qp6VHAOnFoWEjTBWWNHGsM0zS7bvug9F+kpasJxIkfYwgW+FyFknpbimmSsjnMw4
	 yEvbW/y3r9kmNkc7cAEFQzk8gPt7TNT7aEqt4L+xjWbLJz7f1zDm4Rm9NwCrqmatuRNkf
	 PY7Ajhg80iUHUHbl2wujen2I4ub69bbKh0tkNjY/+AUpRKPNwm5utlutlWbZ3Cy0PN+AU
	 eYoJyKS7OsZbS/c8bBpw0rVksuRwurLdvEu3xjKdXoAWeZYAWCRuP2Y87tuquLnEFzyaO
	 uV9wn7f+88ArS2fKs/2ZDxI2k2z+aYQ03ewLDKVPCRFaYH8ids8cSp0hhFY5+Tvi4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHgiOthx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2CD606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHgiOthx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1523670f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797153258; x=1797758058; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tG3ZPZpdYtgZlQ7NKxeZDZQ1hqOOUNn9gVCnNAWD6Sc=;
        b=NHgiOthxL7Zmj4iGubNq6US3OiMdYQM97hOEYfAUG5tz9eRVFNPnmdupedE4K7SRa6
         kCxu+ZHkZlfxxYiCVB1ojR80sFUWIOCSb8RAbXHNN9QuDQWWHCf+1IJkJQyEL1+z8pF8
         CCrMj/h5Xri++EBnxpWGHzNyow9N5nZ/OhuXJfPT2JrK4mgMBPxXQ/3WUICMF76eITME
         SP7adLU7zPXTpRPs+Kqn+n7DhImvx6bYaLo4lbzghZ8o83x4z4h5jjrqwuGXBmopQ0lD
         4FkTnXVMFky6CedIJgVoq782oSGfG4jy1nCo0/huSDdJU2OVeWtV6rJaQ8cxU8AwDkid
         p2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797153258; x=1797758058;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG3ZPZpdYtgZlQ7NKxeZDZQ1hqOOUNn9gVCnNAWD6Sc=;
        b=IoL5s66WPXLr9gdMkOAHb3lvk0ivWX+uC/loiALoJM5o1T0kq/5u9I++ipG2JPA6x/
         TIU22DTH8BiCHOo9WIe1FfKdyIjnHt+xpqPeqs6FlFeUNT/ySZhdVi0618Gh6sH9T3yt
         rwNuQwOIjWco/19I89H03P0LLUoQ8LXTAL/uA20KO434hbOV+hQXLx09pnxpo7OaXGON
         foqp1upowcTUQON8gDJh19/D/NPcITFtXlk0lw3Z00O/rkvvSGqbSl8v8rwBVuFRoAMp
         QtzwMqUJ7aZFfiiQX9taXXtHo5DxdzdzjBU0tTMVuoJuGglkupdGNce78OKjxxVAq+Qr
         zFTg==
X-Forwarded-Encrypted: i=1; AL+hErHYNHeoWgFZYmOqlOPMGpGUAJlzNXC2hHPIYlklWkBVHEPLESNUWo+LJ1h+LIdQuo9h3qNdVLBzB1IjKDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpE/ey6rKg/41/Q5lBtJKGbBI/ZUH6MxVnYIMED3CTyvb4ZoL9
	d0f/p3PSF7Mf0UHDTUHBGlkXxLAf08wOZDa9u6KfMItYRBYYSajIXYs=
X-Gm-Gg: AZFdTZf3B5zzur6tzMopgKMMpthIfLoultLkAx8MOQ7Dnvn2A3bUkeKqibjKm+7PiHd
	Vj1BRcKzmp69oNYXHVZ3qTqy4Le4J9QaNRUsglHNWZ/DvPss9O+pcBs/LAgtn/6BUJPnJ6Wgk70
	Xftpz6Jv5/m7Or6iODPxefigKHH2o919Zh4aMk/2DIhHerKZzqR23RmTJP78rW8ewn+yJN6mS+S
	jIQi1/36U7AIpRAROyN3Dws9JrkfBLB8bLZgY4gMwsCaOfosSh/5BYPIihnng98rdH5KzPWXzT/
	I8hgQ4QEI6Aiy0e0nZF2CU+jrQeq50Yg2DwoVAWmvD+uaPKwg8vEiVwkOuRBEj1qXoL54aPgEyV
	O70mt9Xhia7gDv/zq0ZXhJTRnD45/178Yx4PALTEcxTdWN8mgwiCwQ5Fi0g3SLdf7OBeE8ffKY2
	U+EeYJNMCgZ0rcBIONLTkfVIOvPZxzb6sV7rC3tWGLAHTHY3QlOkKtoD/lNEH21QQoV2N98r9OV
	ar/tfkr434z0VHiXT2LO3cva7YOjoNwCUyXS8glCHEzdPOqHpsAVL30JdCQoWe4sdWG95ReWk/e
	sEkjm9AoRI+TeKrhjA==
X-Received: by 2002:a05:6000:200c:b0:4b7:6dcb:e909 with SMTP id ffacd0b85a97d-4e4b71019b9mr7694394f8f.8.1797153258151;
        Sun, 13 Dec 2026 01:14:18 -0800 (PST)
Received: from p183 ([178.172.147.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm2767757f8f.39.2026.12.13.01.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:14:17 -0800 (PST)
Date: Sun, 13 Dec 2026 12:14:15 +0300
From: Alexey Dobriyan <adobriyan@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>, Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>, Chen Linxuan <me@black-desk.cn>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] proc: stop the timers file at a privileged execve()
Message-ID: <825ff0e6-d2c0-4209-a2f7-43394650a298@p183>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
 <20261210233538.29552-3-dennylin0707@gmail.com>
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
In-Reply-To: <20261210233538.29552-3-dennylin0707@gmail.com>

On Thu, Dec 10, 2026 at 11:35:38PM +0000, Hungyu Lin wrote:
>  static int proc_timers_open(struct inode *inode, struct file *file)
>  {
> +	u64 *exec_id __free(kfree) = NULL;
>  	struct timers_private *tp;
>  
> +	exec_id = proc_exec_id_open(inode, file);
> +	if (IS_ERR(exec_id))
> +		return PTR_ERR(exec_id);

This can (and should!) be merged into

	u64 *exec_it __free(kfree) = proc_exec_id_open();
