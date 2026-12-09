Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808695;
	b=qQBNy0erBKXvX/gb1wqmGZUD17zjkXYdOeO3umL6JVJYjXiDad2/ZhEJayMFmbMf7b4Y
	 IChoZcfzYojJdMqrhrTebdXv9l9smqR9eQTCLvoL37hpW/TbTIagApJdK21pAv9phO5XV
	 0rUvTEtziyI1Tc9sM5qQvSxn/EUvSE95gWxe/AG8wiA1oyCX8F+lCM2AKtZsHe3bSkDnA
	 hiQzmvC/4o+h6iq9iCzRA48F2lW81QvjsOz5q5mfii65BsDLns4DaW7zKS7UAu4cGidXr
	 /mSm3MlorU6//Sp4jSqJewkTH6NMkzDBBhyENufuuN8tEek7+xXq3GWKzlFKV1gAykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808695;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
	b=ic7fZlErucRJExrYS1wkIhmyIbk96l8k636sEXJtcJrZZ9XsTzI5WvB5Vj+Eo/1d50gd
	 okJmXcawQyc8j1+XOLR4f9xh/iPLBqsN9ZLYvhcDDhvKtC5t9GIq4J606PbumrZJ+fgt+
	 2ZHVOOB8ns2Ha03bNwZemWfCWpcjHx6Z06NUCywmg4oaA5w7QA1xt3rpnOkG8lwT28+BH
	 bmyRDqxi6UvZShLYtqgKSJTnClGSnb/Fa5ESikPZ+Ip98PEA8WP1PnNuD4Z5KLQHDFYjG
	 yylehu7Ihfp9f/l+44wgXyywBhrbXqHo0V3KeQTrzIUuTaE5QUNjdl/OXer8OMZ2TmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NXBQHtVy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G2vstRAH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59214606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59214606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NXBQHtVy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G2vstRAH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808695;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
	b=NXBQHtVyO33Oz72n5ge/y9I7oK9pIb9QSXt9MwdDbs8HvZZDhYR9fsac7yTHj2Zv7se5Qn
	YZKuVAY+xj9YxXtI7gCOJmLXUfdX1LHdgFj9ILVTR4UwBgQCd1hYo4vrdq40vWfyQH1CV4
	OboN0MyZNF2SsZqA2cOkFW6evmsfGsI=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-660-ySpKlE8bOCiHlqXrjoEr1Q-1; Wed, 9 Dec 2026 09:31:32 +0000
X-MC-Unique: ySpKlE8bOCiHlqXrjoEr1Q-1
X-Mimecast-MFC-AGG-ID: ySpKlE8bOCiHlqXrjoEr1Q_1796808692
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so138840885a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808692; x=1797413492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
        b=G2vstRAHPMEQ89zMNA5mF50vMWe0OPfio/0xlyuwhmLFMkubS/Ye5XfYxL7Id5wHkH
         PunUSOxeQr19w7zovLwrCl1m4iWsoC8ak4ArIVOkErmRgUZhlWNhoBHgUe8C80aAK7Pt
         EoCXBK91WUdv9fpXq6MDmg4VnCzZlqEY3eaiu1+mM7hv6Mc90pJspdhmF902f7vQ7KQR
         VbUZFg5fQdmPk9VzfZk7adaTsjlQvsYlQsrilHH0VHNdneEf6R2tn6Lvt0nJ6hEddxae
         ZjuNnaU3RGEtY+awh+v+S0u8dB3Rf08sBemE8WzvH9/V0xG6PM1GF49/n9f97acLdC+J
         Yarg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808692; x=1797413492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjSO3FQcPhmsH1lqWtI6AcXR+kNn4fAgkbex+DcAdYk=;
        b=jTNVQ7+9eGcHbkOoiS0+ZP86jb6okmvaU0Jg92Y/Jl9xlUQW0rT0YBq0r/u+ZppMIk
         CIntSudZe1PttyfpPgxozZIr1YzM3NmBq9aM0APUoA5dEXPe0C62IM2q5ZpLBFJsDOmH
         t28N3sQZi5sM3VmuVNPeGl/qO7sOb2pGUEHi4JF9kSZqvtWem6P0Z1VUuIXy2kgj1SkQ
         iXOntTnMr1WuOQ4Hz3HLmzapZHRXbYfaWK8mmvDtlZUAMy89G9SNZKTpSGZQEgQPAXZR
         oNgj0i4bkurH161AFvKsMSV5dcOXest65nCLSDJwy0Jj/BpDDl9RVq0q8d0FrwFyWBAu
         YTOQ==
X-Forwarded-Encrypted: i=1; AL+hErHqIduCpj/CEOgI33e01YG5oiBCPHfeWv05ZQkM42IVVYvtgCjBN2Xi+YYmF9h1hXV/V50LLL9ghtkR8ds=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VjJg7zVL2puG7ifbu+bAdFytEGmk/uJbQYU7x/VybsbynCVPG
	dBJjLZchss4/HyMbZSv6SLlPFhEEBrBYctgqGMywIqGErKfKKWIySwq8l+RsPDWjC4KNvEGveA5
	S3Sw4eetXqTCVKOa/5kPQZ3NovlsDTejO3cT2G29LP06RK5s3HLMZxpdPO4QMJ0xaHQ==
X-Gm-Gg: AZFdTZfg8esb0pfG0LpYe0HQfN4Zax3Vbl4Z7whROaK//7yNfNbEUxVfl/ldaknfLcW
	iQ6QIEuY7x7kBr+okMHU0llQeQgrRLY9R1wvAXSVy8UWwsQJRx8jCsiQFoYzhOUWzkz8s+XZGPf
	h8kKy/Ew4jFVNNbbQag7PYpXr2+OmbmtiHMAaPCIZTxvnijFFbPsYmq4w6mH2kTXeZsKZFjv1oq
	wu/Qk/nYHU+/PjudljoSjDSWcHWGl24K19gazXWiToHWbGyNO69P9xLk9QARLt6DH1c4x23aMPA
	vM0vqSdXUnGVxX8EVEMzc+d6aiTOE1nmV+IITY9HLD52LPuZKtL6i2214OrnxMGYj397UtWdQpi
	zrMbzrBb4gl+BSygKvjpEnYYKrCeAVADm5xtVAIQ7IFDCsqsIcj/RM6cubxA56OpyHK4A5Woaqf
	bpXRP5BKjfnZAAQWTZ/17rVF227QkQg9KfCGEzUYTXcM2KV/VXtMzMq+SCLeIavpx38nsVUQFSz
	MKmmcNmH2XM1OoO93LnWcar8skGydt5DcMjJ3gySBG4I6i8QSXk
X-Received: by 2002:a05:620a:801b:b0:949:8b84:289c with SMTP id af79cd13be357-94ac2f84a54mr343019185a.81.1796808691767;
        Wed, 09 Dec 2026 01:31:31 -0800 (PST)
X-Received: by 2002:a05:620a:801b:b0:949:8b84:289c with SMTP id af79cd13be357-94ac2f84a54mr343016785a.81.1796808691338;
        Wed, 09 Dec 2026 01:31:31 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac447e60dsm134641485a.41.2026.12.09.01.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:31:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ceph: only check the caps of a clean file early after its last close
Date: Wed,  9 Dec 2026 09:31:28 +0000
Message-Id: <20261209093128.2581184-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203-ceph-cap-idle-release-clean-only-v2-1-19cb641fb484@clyso.com>
References: <20261203-ceph-cap-idle-release-clean-only-v2-1-19cb641fb484@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

From the code, this can still extend the MIX window when data is dirty
at the idle deadline. With two writers in MIX, one can dirty a folio
through a non-lazy MAP_SHARED mapping while holding Fw but no Fb, then
unmap and close. The existing idle check can return its unused Fw before
writeback completes; skipping the check can keep the MDS in MIX until
that writeback completes.

During the extra interval, another client can dirty a mapped folio
without Fb, and a third client can write disjoint bytes to the same
folio and complete an fsync. The mapped client's later whole-folio
writeback can overwrite that completed write. The underlying mmap issue
predates this patch, but skipping the check can extend its exposure.

Please retain the early cap check for dirty files until this additional
exposure is addressed.

Thanks,
Alex
