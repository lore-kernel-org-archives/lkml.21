Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306742;
	b=H31z/DFgEQPEx3cSAPRZC/ZapUZ6dwJMkTO/uejTE7by9mN9x0ezgW4zmNJnKo23/dnd
	 ff2nWo7PmNOrebYqm8cTNXT97FeMnF5Aesf4T3XgGieul3w41Hyd6/obQai1URU57xKN4
	 cz7cN1kRZNCv9YAQ9wREkJvTNM8hnQQ40Jj93RBKsunmlPHqOH5BUZ8guDCAUycY5z21c
	 x0/TgaXKy+bHqJbQyyZA/PkEcKwAxyQgChFBzcGL9szN38vGg4yZNnjg+e2OG1UyovlCT
	 KxZoAcjR2WaPJ7VkjpfEs/deqbq5DW8iJM+f+AdlkMax1hHJTj4aoOcakeBBtGDZT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306742;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=69BELgKS5walxr9D8hGv4xWgLDP4R6BYYlReLtc1G1o=;
	b=hJpnjwl7SESSx1PoY/59Vq+PvM6vepzwM/YQpUd4xoU+Dwa6nTxoNeO3GbSk0+3r8TJ6
	 eh8a5XtEbI5+Lq4oA2om19YHzzn8jXQlhAAn8j4DUA59tEUkygmDlD66BNOoO8z14ODPy
	 LizCF/xPM6GHNjq/60LsVn3hUFy1gSq0Fqw4We8ZE9cop/9nApCzrPOnKVbQiM1MwnEp1
	 VRbVlaUnNQEgRXffvs4hF53kn0CeD6JSNzU6KkVb5rKTjEz50w+XtE4wk8tnQ0yCB1sR1
	 OL7wLezK+Lr0nR2qGMM/NCxliagSsUfJaOpiw2T7/sSLPnowTKE5/Z7T+aH8YcyVFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iirdTuyA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C16E606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C16E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iirdTuyA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797306735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=69BELgKS5walxr9D8hGv4xWgLDP4R6BYYlReLtc1G1o=;
	b=iirdTuyA71k6K5VwShKSgkx0wxl2zzv/x07dpU5WRr4t+N/6kwAJHesriMvUX4KjaWKIWJ
	fBiEAdyIkW+X6zZpykSNpWstIuobPMQA97LvAXTy4zreNfT1Bx/vLh6NiwpRZlkXVYDvSP
	vb2XhdHNKAkwj1fpRWe/rctuVN9ZSfU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-HbuEQ80zM16s50gQnr4vBg-1; Tue,
 15 Dec 2026 03:52:12 +0000
X-MC-Unique: HbuEQ80zM16s50gQnr4vBg-1
X-Mimecast-MFC-AGG-ID: HbuEQ80zM16s50gQnr4vBg_1797306731
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3DE9E1956044;
	Tue, 15 Dec 2026 03:52:11 +0000 (UTC)
Received: from snishika-thinkpadp16vgen1.tokyo.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 41225421;
	Tue, 15 Dec 2026 03:52:08 +0000 (UTC)
From: Seiji Nishikawa <snishika@redhat.com>
To: Jan Kara <jack@suse.cz>
Cc: Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Seiji Nishikawa <snishika@redhat.com>
Subject: Re: [PATCH v2 0/3] fsnotify: fix races on mark mask, flags and ignore mask
Date: Tue, 15 Dec 2026 12:52:00 +0900
Message-ID: <20261215035200.4040678-1-snishika@redhat.com>
In-Reply-To: <20261206080650.1945355-1-snishika@redhat.com>
References: <20261206080650.1945355-1-snishika@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

This is a gentle reminder for this patch series.

Besides the inotify replace case, it covers the ignore mask clear in
send_to_group() and the lockless accesses to mark->mask, mark->flags and
mark->ignore_mask in fsnotify, dnotify, inotify and fanotify.

