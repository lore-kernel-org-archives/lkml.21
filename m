Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890471;
	b=uqiQ1tyMT27SH6OI/3VO13PtMVU2xlz7Fg5bZo4DPVCHTjxOA40CadFoUvak0yrnNudT
	 fbB907sN3/F0ezU9YjggQJSlcEY+Ozgu6eXVqyWkCpfWQrOMG/lzvclvQVBJn9XhtnDfE
	 Agrn6mRLcefkYAV1xt7fuP9MOLxWFd9eUS5EIfq3LZmtMSGLK7mqaBcNrFMtjJLc4MzvM
	 zksbpTgHGvRdSGejkaYl6S7Cgk2RDXDvxxAkJiX3JX+GCXWPGlyCb5hYCEsYb6JpZBRk0
	 qYolDz1s4kT5jOrffG+RQcUlnmc6PMjiHG+D68FLFWCHQzHj8y/j7N8kgQJtZBGF2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
	b=bMzC8cyCceS8RFvMOXiYzX07HC0OtovUbt0Qt3YHTTEnInDGTOuJqlaYv7RA8LxRC0Hz
	 gE6/DrGn1Acfj0w/hrKAqgiNz6+zDrHLYhhYxX8yp05lX0ruuWvknHvJhHZTyMRxyR7Gj
	 0czuyKfPar5jHQij9ZW8Hrqxk3c8mJ0KLa9a9lE7t9bh3ddd1rWw3p8MJcsC+R5S8N+JB
	 ct2tbEGA0wXp+GffCmNfwdTey0jxsMFxX7C1V1L/EMa+qXSkQfG9Bozdzi1L0infAZsrk
	 GGVcsbbCeY51VnfvAgPo72ttZXvmBh1apV13SVxJuDXMp7ssBXckfZ0c77jAHvTdBQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQVbPRDs;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F2E606A695
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F2E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQVbPRDs
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b335eeb340so78820647b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890470; x=1796495270; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=RQVbPRDsBt0MSWCiSmKeBaFExm1TPL1sC/9S6zPlFS/KqacMPzrZNim/E+PyvO76KE
         J3xmiR5DCOf5hfA799R2rg9So/b/GIS1Gtpw6Pe+IWI/1MiGuCtatpCD4SLSS4k7dp/r
         tUQLXMBwTKhYyfMupnqcB3KXm8kozmVeRUb8Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890470; x=1796495270;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=Nf+knlK8k8f1Hm3dQZ21NCWuPqxziLbHOVtfyC+puxBsxYeC2xd7zYd4TFGa8Bl7Ur
         xV0xGU2RbSFlbZShfMKPqrmts7zRRQCKo/YBM6CXqL5L2/kqIiY3+fF7pHRGVEWFDszp
         OIaX4KMKr8dyor1sqLOkDBRSFmn8NF/3h8t/TLdqgViskc4dJ+jd9zUiLtvK60+SGZxM
         LjvSsANF4ZommBnyqdaBNqb5jzYcvqwULSwBeX5GAp3pElJ4mqlvk9STfk9Dn5F0Qcbp
         paebn0U8bhKHUGIVxdVsCdnXFbXpVbgB07fjE+at78No0NoohvrwM+2PUA0xEui4SBe9
         eWug==
X-Forwarded-Encrypted: i=1; AL+hErGZlfd+FGLv9dE89tqmp8QZzrwUNzmbK0VFuk/pTabYmwzt6/9+5wVrrzkhXpHwXHt+4GlsPbvvNMg9mGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KCtsBi93Hj0harAzoOWEmBDen65Ffd1FvOdNFa5KSI8/kj9B1
	E8w+biqNVs+sMEkukLvKWFPlSySO5Tq3e1VmXNotSfm7TdDmTvs1kUk1FxRvabpapHo=
X-Gm-Gg: AZFdTZeEsOn0RkbOoSF7pZ5viHPT23J+qTYn0X9AqNOxVdn0mO/+09KeQmCieBlhuUi
	oKWAZY07B+T2kjuDbS73sgBrug5HTAVMpbdCDaKEwQg8H+FYTC+ft37Of2aqcgb6Lk4y6tlRLDi
	RwTbd4BDLoiknfd91Ua2ZbraemiqME0FnnwUKCSR/CWAYe1vZ+/MKMHbL4wSa8YK+gBvfVRzei/
	yLl3DFwj8/loQuKk1b43ORzxq4vMPBW+NlvHcjv5iTZ5IvB8hFeX5jGj+qqQtOviXB5IqRZYaKq
	wImiJCmvnRenxzwLxpEOdJeMvNL4wZ60cZvAXpgvF25EVYle6UBdwwpymARn8e9tvk2OwiiaI06
	4nyJn2ETUtmKc3DmfA0+8443nKHWQDKWN5N+5JMGDLKDPcOdb5gXdiDupWT6rLFSH5G8D/6YF3P
	s3QnA/wHmWL7dTt0fgkslyibqXH9ioBMIB9Cu9FO8qFjaK2YKQRRreSb5MEyq2tpNmnwvZSUIjV
	wLK4aFyVYS6TOf5qHMPMVK5I7+qk2gXDhy8VKC3o7ZxpeXJej12bJsXsVDAAqTs7hc2MFmVh30C
	MrT9V1zFfrRXcB3CsNgPSKxPHpq0m9W89eAaX3seJx/1lhJQJNbDTpGJHweh9+QN058vG/UKeUj
	JWAccBy7fIildWZZvilDksBzwQb/b5vG3B8++P7g4gsOZeEuOobxf6HKVVSXqosT6BzP+ivBKew
	dWNMTwPCedryPLcWzOTWxIP/W1d+IKINnPUfKjRWGKJyoJeDjlZBDZq4sebkbZFZ2P8KDgCXAcs
	4Sie3mEKGf5qRroa07ZH6w=
X-Received: by 2002:a05:690c:b99:b0:8b4:e258:454 with SMTP id 00721157ae682-8b520436ec5mr91808717b3.38.1795890470399;
        Sat, 28 Nov 2026 10:27:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d628sm106305077b3.8.2026.11.28.10.27.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:48 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:47 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Breno Leitao <leitao@debian.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/9] kho: Reclaim the metadata page left reserved after
	kexec
In-Reply-To: <DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
References: <cover.1794383544.git.chris@chrisdown.name>
	<63ca64c004b296a998a3e531f8c0c4964916b70c.1794383544.git.chris@chrisdown.name>
	<DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
Message-ID: <awsdI3VTudcIbihH@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Pasha,

Pasha Tatashin writes:
>This re-ordering can be removed, now that we applied:
>https://lore.kernel.org/all/179508700586.361583.12491114908870226409.b4-ty@b4/

Oh thanks! That's great, I've removed the re-ordering then.

Best,

Chris
