Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310183;
	b=2tAU9ueHasAuuI559xgOFazJ/U5tZmH6Au0jmZVxAe+AucwHv8v/v6Fpjw6FgRRaDyAD
	 prAd+oWUzf+FhtYwqy27pNazvjhtvwe1W2J6vBvMqia705MYDG1ydfj957rRp1C4ix4Ew
	 NCL4gw/QxOpcjZQonRtx08Q5O1AV89WSCOnVzq2HZaNG8iKuTkm1tvQ0d56uT9rAVkwHK
	 xW5q7ywT5EedBzv3+LjjDv9pRcqtDV7i1DchAt9IYL9zGz+/jkz6AbopagbqH9QysmmEL
	 jW9PHLMbH/bWSLoy5UKYWr0vFop+XFgpJD6/dmLqsiorJb/ktEy+I9fWX18ewkvEW8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310183;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Tl7PDqVtMmnmQv13rLJazkqey3MXEbOp0XVOsLjaEbI=;
	b=swk5v0PvarqdXr+m1VU8C2PsjYwYRZUpePdWjdxyca009z9/8oPEC234+Qx3Yl7DNigj
	 mAvBu4uAEYpincAXVoeQoXu1E1lvevc+1D2uDrDRhmu39s/gcKzrjcKsha/FpXAdYmVyo
	 sYx9YAijHEfsWJDk00AS6W+NJC1HsIDhb5dmkUhwSF05nzW7kthnPrVJ2vxsAWgeXdV+i
	 1Ge0fBc+YgzjF6aJo8vuub8BEFMAa9DInl6HaxqHUp976S4v8cY8pUyjbxAgx4++tb7xq
	 I9c9WwqAf7cBBxB53BiF7vXTW39FTsh5nSrBDwsuKFnIq9r/fSRt/IEpWhzgPOGo/vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A073606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A073606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-851f720d7afso204040a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:49:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310182; x=1797914982;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tl7PDqVtMmnmQv13rLJazkqey3MXEbOp0XVOsLjaEbI=;
        b=khf7m0VKjLatbtNIVA785VsvkGVOIVjkPDjwy2dI2GM/YUQbNvRoYLqaWagSZkLoXC
         cM9eFUHUErJeR2ZzAIemo4Z3wmfZ6chGMlm/XYA16yavYSY3TVKy3L0p072TFRRcjLP/
         q2uBm+DaA6bY+AwrhC0QbEWT+TN6pQxpvRaq3jc72K4H7GBq/3/09V1EMIogAPdgkG7k
         dHASWlaNDpjm/ODRK4lvDqLcoQyyrq9+oftLIBIprGaxVThwEJMUMJ1Azhon6E7T5LrH
         7MX5/LuVmoPW2FjMrWxMK9piXTqV+Z1S8qVCKJOKPSwcUnBaCeVPS3iw5mK7IFYUpChH
         lqhg==
X-Forwarded-Encrypted: i=1; AL+hErHpQafuYdkYteXV6Fk80AdAYzDqenpg4je5oxG7Vr1Iz0m6EaJhrnjp94f+gk7QUJIRdUG1bNHRCVecp84=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+L6Y6nO0DIH7t8bNCWtasWvnEM+ClI7xThITJe9FwflHcHbe7
	cVgvCGHTnJCT+gTDRyNI2MvD2GExxgGtc2GMQNiBTeLBXCE7tR03E/8PcffQWB1quMqhi84Y51C
	fnmImdXW+TiIDTrbOMOMPnzdYiv40ArZpRNNDDlksUDXkt5nQQQkalySoO+I=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1693:b0:6fd:3c3e:3c66 with SMTP id
 006d021491bc7-71c621cb447mr8355470eaf.3.1797310182115; Mon, 14 Dec 2026
 20:49:42 -0800 (PST)
Date: Mon, 14 Dec 2026 20:49:42 -0800
In-Reply-To: <20261215044928.12997-1-kartikey406@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b20c6e6.77af066b.f53e0.0211.GAE@google.com>
Subject: Re: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching show
From: syzbot <syzbot+d1b161ed093f317301cd@syzkaller.appspotmail.com>
To: kartikey406@gmail.com
Cc: kartikey406@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> syzbot reported a circular locking dependency between configfs
> frag_sem and the gadget subsystem su_mutex:
>
>   gadget_subsys.su_mutex --> i_mutex_key --> frag_sem
>
> configfs_read_iter() calls ->show() with frag_sem held for read, and
> uvcg_color_matching_*_show() then takes su_mutex to walk up ci_parent.
> That creates a frag_sem -> su_mutex ordering. The opposite ordering
> exists elsewhere: gadget function and target TPG mkdir run under
> su_mutex and reach the configfs inode lock via func_lock and
> tpg_instances_lock, while rmdir holds the inode lock and waits for
> frag_sem for write.
>
> su_mutex is not needed in ->show(). configfs_rmdir() takes frag_sem
> for write and sets frag_dead before it unlinks the item, so a running
> ->show() always sees the item still linked. Ancestors cannot be
> removed first either, since configfs_detach_prep() returns -ENOTEMPTY
> for a directory that still has a user-created child. opts->lock still
> protects the descriptor data being read.
>
> Drop su_mutex from the color matching show callback.
>
> Reported-by: syzbot+d1b161ed093f317301cd@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=d1b161ed093f317301cd
> Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
> ---
>  drivers/usb/gadget/function/uvc_configfs.c | 4 ----
>  1 file changed, 4 deletions(-)
>
> diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
> index a8717c95e5ed..19f9663daf8c 100644
> --- a/drivers/usb/gadget/function/uvc_configfs.c
> +++ b/drivers/usb/gadget/function/uvc_configfs.c
> @@ -2992,11 +2992,8 @@ static ssize_t uvcg_color_matching_##cname##_show(			\
>  		to_uvcg_color_matching(group);				\
>  	struct f_uvc_opts *opts;					\
>  	struct config_item *opts_item;					\
> -	struct mutex *su_mutex = &group->cg_subsys->su_mutex;		\
>  	int result;							\
>  									\
> -	mutex_lock(su_mutex); /* for navigating configfs hierarchy */	\
> -									\
>  	opts_item = group->cg_item.ci_parent->ci_parent->ci_parent;	\
>  	opts = to_f_uvc_opts(opts_item);				\
>  									\
> @@ -3005,7 +3002,6 @@ static ssize_t uvcg_color_matching_##cname##_show(			\
>  			 le##bits##_to_cpu(color_match->desc.aname));	\
>  	mutex_unlock(&opts->lock);					\
>  									\
> -	mutex_unlock(su_mutex);						\
>  	return result;							\
>  }									\
>  									\
> -- 
> 2.43.0
>
