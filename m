Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289774;
	b=w4VUK4SMGMWHDmScYWwLfOm1GnaJksv5DFfDCXxNGodFBUzDLsS7UyEYU8njwu8Al8TN
	 I1hmzNf9tHoA1AEAY2BZrqqGRzKzylWrqSm6kIrgCU2a49s8cxg3JDZTiVk3Qf+OKWPuK
	 FO3kOjqXvDdYvnMEHt/B1+j3t2U7TD61zNsd0WPmzZnECBTb6iXA/kV3pUyUiwsx5IJdw
	 3OBmCqZS2wN6JNbRm8p1Wpy2KofMdf5bLPeHdR7C8UQ4REalDn9Vtgu/ltxlyJgjli2pk
	 LUac1SDEdcTONkpH2FW5BJv3Lxr38IzlQjipzXmF4+D52e+bKuutTm22VTN9iuhnrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289774;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=IelF2ebxHVeXtaXqoFiEnl/w4ut7f9eAbZCSqTDGWTw=;
	b=MgF+0PnMwlEfdqmHDevIz5lnMr1HYLizioo7B3xrb8cnhCUDR1eelXCikfXzCmvXiM0w
	 q7aVa4MZkwSPB5i1BWpBHzo4yHTv+k538h+c1OjOLgCvUbg8gzegTjzI8ijW3IlN8aokA
	 fEacqG2Gswz7jJ6ObjzUvH2t1frk7iz09bUMijvnsJOS3yZPHoS/9FNnlRkigegNyyZ+x
	 30n8kKVDXJVgyJPHwzfmKuSoAbZ9EWPY/oWtdwwfh9v8Hs3LFN7xm7EuWX1etiUuNKEfF
	 QwYG0a8EZcNQjbryYZU7FGeOYn3ZEb4uueUxuCnuIYRsbovsiBn7nCJls2g+XrS0slg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9vj9Dtt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28358606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28358606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9vj9Dtt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796289772;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IelF2ebxHVeXtaXqoFiEnl/w4ut7f9eAbZCSqTDGWTw=;
	b=M9vj9Dttzbo99HemBE6Tx/inwE1RVW/T5fPjmyOc1hSGQ7vTh3gCLCVimb0nCSqY7YlzKZ
	YuQ27pEbseuK/k5yoFwqH7bNEGnEziqX+ogV8p93FgVHfjI+iTcehjl3qGD7gbiHCDcekl
	wkeeZRvW0o15qZi3XSmsAbfv9q58D/I=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-546-0UgyCIFeOkKUnqmXq84H8g-1; Thu,
 3 Dec 2026 09:22:30 +0000
X-MC-Unique: 0UgyCIFeOkKUnqmXq84H8g-1
X-Mimecast-MFC-AGG-ID: 0UgyCIFeOkKUnqmXq84H8g_1796289749
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E2148195C5AF;
	Thu,  3 Dec 2026 09:22:28 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D201F195604D;
	Thu,  3 Dec 2026 09:22:26 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 10:22:28 +0100 (CET)
Date: Thu, 3 Dec 2026 10:22:25 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+d608d486bd3b7062bafc@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
Message-ID: <axE00Wj_a4LVpH7V@redhat.com>
References: <20261202175210.4123870-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261202175210.4123870-1-zhangjiayi1014@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/02, Jiayi Zhang wrote:
>
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -2064,7 +2064,7 @@ out:
>  
>  static inline bool proc_inode_is_dead(struct inode *inode)
>  {
> -	return !proc_pid(inode)->tasks[PIDTYPE_PID].first;
> +	return !pid_has_task(proc_pid(inode), PIDTYPE_PID);
>  }

The same change is alredy in Christian' tree, see

[PATCH] proc: use pid_has_task() in proc_inode_is_dead()
https://lore.kernel.org/all/atObuVZXbl9n-zFq@redhat.com/

Oleg.

