Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861869;
	b=djC2guYntH1sf+ynskETN4WsN4yer8KGZRy2K2TxkA3/tmHpR76foQhnQX3W7qsF5gqR
	 peko+1m+R8Z+M/r9T0QSj8uC08tQLqtU8OW7N046QcAi3JRMGC29fxVRs7BmmnOMAZMeZ
	 7suYwshYnA6UeI8lvDAi2/i8nupx7eUB/ZZMSe1UCOq3RMMi6HMKUy9o6hiqk6KLUDkM8
	 41eHE1H/2aqaq7s2K9nKXtWII4O8Chruha+XWJaATfnxDtKDtn8tjx41jeiSew1ZA8r7o
	 RAkIFPScyTabzh4zJc4FQwBYf0QrZ6A2UixZ24Wzn1FRUF2QJf20XY9Ndb8pl1qkt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861869;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=S9qddiVZX0d05sfSEQXrgPrKXnNTyoSB1uima/RePls=;
	b=mrZm51su/hwrYUCkTvADKY/CUQNOOVMbvClGU9XlscvfJvQfg8Ftvb7GE0f0sIi6jciS
	 W7bv+tuX6j7WR5SMpuDMgHSuWFzyIYd/pGSyx1TGvR3aZ1fsJ9wWbvgZUKBPTk4qJLFQU
	 MOf8pjpJ6jTjS/lgXmwrOPNKFJ9UjGGF1ZhP5B1Z6gKwL0fWgcDWuXw2WsL1X6Y3dFPIx
	 8VXlQBVwvQMwHMnnSBoJmSKcEPDhyv0r0fwQMCpS966LpM+zHTnmWFyLr3x/BOT7hBNv0
	 755ZZnZN6vBCRLzTiP2CZiLiKV11bFH2Dr+053iAoOqWNs0Z+B8GZtS4xLy/+olX8hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BnKTGimr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E41606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BnKTGimr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797861867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S9qddiVZX0d05sfSEQXrgPrKXnNTyoSB1uima/RePls=;
	b=BnKTGimrwYYpbJgdfEcI9RaCakBqTOcbbG8C0ghGhY3G3kZRjaJ7SAusk/HCh7j6smy3ja
	hI+mURoXeaOtv51DJdZXYBmTm4tYSqIx0E+WwEckysgga4QVine5MHLqjs2NvYfiIV4CqC
	ngPdqaiuWPUhZz467aqsHwJuDHC8p7o=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-452-h7hNLzmpNrOg78-EchdptQ-1; Mon,
 21 Dec 2026 14:04:23 +0000
X-MC-Unique: h7hNLzmpNrOg78-EchdptQ-1
X-Mimecast-MFC-AGG-ID: h7hNLzmpNrOg78-EchdptQ_1797861860
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 909D818002E8;
	Mon, 21 Dec 2026 14:04:19 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 86C0130002D3;
	Mon, 21 Dec 2026 14:04:14 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 21 Dec 2026 15:04:19 +0100 (CET)
Date: Mon, 21 Dec 2026 15:04:13 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	brauner@kernel.org, adobriyan@gmail.com, avagin@google.com,
	linux@rasmusvillemoes.dk, jannh@google.com,
	jaime.saguillo@gmail.com, rdunlap@infradead.org,
	alexjlzheng@tencent.com, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] proc: print signal masks a word at a time
Message-ID: <aykx3dWY0T2ka5DH@redhat.com>
References: <20261217184647.3297903-1-usama.arif@linux.dev>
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
In-Reply-To: <20261217184647.3297903-1-usama.arif@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/17, Usama Arif wrote:
>
>  #include <linux/types.h>
>  #include <linux/errno.h>
> -#include <linux/hex.h>
>  #include <linux/time.h>
>  #include <linux/time_namespace.h>
>  #include <linux/kernel.h>
> @@ -229,19 +228,8 @@ void render_sigset_t(struct seq_file *m, const char *header,
>  	int i;
>  
>  	seq_puts(m, header);
> -
> -	i = _NSIG;
> -	do {
> -		int x = 0;
> -
> -		i -= 4;
> -		if (sigismember(set, i+1)) x |= 1;
> -		if (sigismember(set, i+2)) x |= 2;
> -		if (sigismember(set, i+3)) x |= 4;
> -		if (sigismember(set, i+4)) x |= 8;
> -		seq_putc(m, hex_asc[x]);
> -	} while (i >= 4);
> -
> +	for (i = _NSIG_WORDS - 1; i >= 0; i--)
> +		seq_put_hex_ll(m, NULL, set->sig[i], _NSIG_BPW / 4);
>  	seq_putc(m, '\n');

Reviewed-by: Oleg Nesterov <oleg@redhat.com>

