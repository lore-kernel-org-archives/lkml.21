Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846367;
	b=U0V4yc2dP9I2RY7S7OGIU1/K1UFXkS4mUbJURmSMrIkVHEyXyz4q4C1gSauOWkjdX1c+
	 +0tDvDF4RsSG4sSadjmVT0HWq4YxfBzIiDK6hB2HwPO9asPTbjU9GQU5Wn+cNVaIsbwU8
	 KK+mbAM3sa7MwHXdr2JdBN2s/H8iOTyZUNwJFLrM3GjjTWz7gOJfyLgx3Dua4sXp1vA5s
	 AxW2UbT7BFmlf7+MoSJSaN6OTFgLXHScUHjk0WobzP9/zId458Z3oHgr+CgKuJHVzR+8V
	 6N1Vlb352uts+K7i8wBCanIfKVHgi+4t0ybtkGmKQ/8R2qSi9mA8T1Bv3MCvdVIloyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846367;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
	b=TohcaaMAARN2RbgeKMXZAdX8Axu1ytOr6WOEvivVWhLxQjSkiRafggaCCyBnlBWdAyHG
	 GO1h7hzq8U1Tq73JUerr+3uoZCfNTQPL1U3NxQaLo2zn6tLdspo9rcQ0HtHdD60NP1GhJ
	 aio7zcTaAsq2QMoY9LAfOPZyocvxv7r8M5foYHQhWLS3aqp3rfm2LEMCMDkvd7187NMQS
	 8k7pG+LwUtFUpZgxeVfkiIL9+xGSLoiLYIPt3ZcjsrSUz6GfxYgdHMO5YfQST9GJ+vTtC
	 GukDlvS8doapPyEErdkxGVkboLcaIgOXz+zPaDCkGzG+Lei5QYp/WMdBnGjw3y5O+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MziqiGGP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyTGiONw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCA6606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCA6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MziqiGGP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyTGiONw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796846366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
	b=MziqiGGP9gWOVZcFlChCiy4yq8sYutG1h3Lw+Yh6n5LX6CZBwVK/0aboIyxKarqbMwmYjU
	KmwlCloy6WBRx/cBDtr1nZBzXCQXFR2SrAONFysRVhBxyo3zN8ZdrvFkufevLio5u2dpuW
	UACWVOhJPq298KFNU4kSCoO+o0qUXbA=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-52-s68kTDAVMUe6dOh2qDuoKA-1; Wed, 9 Dec 2026 19:59:23 +0000
X-MC-Unique: s68kTDAVMUe6dOh2qDuoKA-1
X-Mimecast-MFC-AGG-ID: s68kTDAVMUe6dOh2qDuoKA_1796846363
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c514c051a65so136679966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796846362; x=1797451162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
        b=YyTGiONwNj8ZqOawbx6bu/UGXb1hTae1SzsQMnSmPt1ctw0fopXtPWcR7et8wqn6m8
         gc5L55yuRVNZmLXNvQLwDQyfFE7rMjtqOHdJlRTJR1FOaNMj+WvXZWb9PE9HtouK2RkS
         6V9iQUMspnXSD7h7iSpbquzeNRtzWcG4VovW5s6ZNp4bjOfYbt73NBXMqH82xQKSbYrp
         wgM51feGBHR5clcPdgRlU3Xu/k6HXzcDhy2IzsQXX1BPlx2c04GDLSeeackaOKvFgPPj
         KaUcFUTEeUh59pBOihzNDz19M92dL8/Bf5XLWuYtjRsgcEKpYJDPg19y7vaUO987XUcN
         PuWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846362; x=1797451162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
        b=ZS1wm2drl+EMYTp7DatP5a5SI/c+sfZbiIZUbWFlHcQjjLtfJSD7DXXUVQg12/ofuM
         Xq6NvzLmbpvONS9epZLjpsWBSpte0ymFvdPt7vGXyKMKYXPvTzur5lm9om1QYqiwa2yh
         Ugxu4hU0twzwItHweuetNlnUPQU+1VrwELQZuuAyomsp8mtw7g6hdKXaG9LPvAOc8WsV
         CUVCGwzs7x2eZLmOeJXdMJR/7jsbGl0h0Du8poGpCe1uioifA7ATM9rOZNBj1V0tYGYJ
         X6U/5KC23k/ycXjZzxJA9ilLMW7lMt1cgLQ1pO+EljXy4V2VhW3lTl5Cgj/128o2UgDP
         p7FQ==
X-Forwarded-Encrypted: i=1; AL+hErF+e5Mo+95SR8tLIO/K6tNZpPVx2B7dmGE+NU2kpX0LvAtbjZ0OCN9teuFzIKr96XONNGMdMlfC1wxUZuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeW/mFNXBGzZdGAJColh83G6uNXLzw9ePeKUo5Cbyq7X/4msc+
	ZPZZwjOr9XHVhjMdGytdJ9SfYvmUHbteINzrvT1tNBhs+EZqg3I/oqf6Ft+J95uUhtEmTK6afKI
	zV6Zm8J1GhcdwxB+lpOvZ0ojhmI5yYCKmPrnOjN9DOe4366KhFe5Tk4hUbA0GrMu2jg==
X-Gm-Gg: AZFdTZdE9iXPXAdcxtKwNJuwIfVKmAm8W+ZFGYtRDnQq0YaAvatuXrvuT8lnoCUkhq4
	gAiGsS68Bsf/PPVp01VOqRTrVECM+BsXPqGW+0a2BOo/yj9fZQnOaF0fetTZGM1jrWCt3GXKJTj
	NJE6gTPwxwgfEOq1wHvdtkK+ODEJdLyC7wP06A0sXALLkZw+OFANd6oGu4hH7ZTtzKHZAI2R0ZD
	9mvJJYDvlo8BtStrm61+ywtRzMaPjlN1L3FnZBi+o0WFvSU3cnt4g6/uFjUU7s6VR2xMn0VNGxR
	L9UAubXVQazd8zsOFoqRgDwkKWVgJXvnYdkRkiayIyMtxbKWKtOqA0khStNiaQWlXAYpzIDQt8d
	2Nj+r1NQj8rAj73xijjjShRh0JJM6amKO7k9l+lJ+Dq/RINvtXNBkuJMK5cOk7SkdH5ZJvIiYAw
	e413aZ0OIYqTdVGZ/EevKdHmcevPOJdN+m9D59wMjT6mDcqw9hUsblt3EhIC7038XkpI0Lh8m8Q
	z+AIyN4sIQCG+aaQWwmQGwmMEJMn9PR+cNmtjG4wJ58P7Z7nL/l
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr217915866b.19.1796846362593;
        Wed, 09 Dec 2026 11:59:22 -0800 (PST)
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr217915366b.19.1796846362291;
        Wed, 09 Dec 2026 11:59:22 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8af8383sm19618366b.3.2026.12.09.11.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:59:21 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Yan, Zheng" <zyan@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: do not copy unset bytes into snapshot file handles
Date: Wed,  9 Dec 2026 19:59:20 +0000
Message-Id: <20261209195920.2815958-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
References: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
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

Hi Anh,

Setting parent_ino to zero fixes the leak, but fixing one field in one
branch is too narrow. The snapshot handle should start out fully
initialized, regardless of who supplied the buffer.

NFSv4 is an example of how changing one field can affect a caller. As
you noted, nfsd can reuse the parent's handle buffer for a .snap lookup.
Changing parent_ino from the parent's inode number to zero can make a
Linux client see a different handle for the same directory after a
server upgrade and detach a bind mount there on revalidation.

Please zero-initialize the whole struct ceph_nfs_snapfh after the length
check in ceph_encode_snapfh(), then populate the fields that apply.
That still encodes zero in the no-parent case, so please account for
the NFSv4 upgrade behavior in v2.

Thanks,
Alex
