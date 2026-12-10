Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935241;
	b=fo0cbM/eUlRlHKMGrB2q9KuJX5iaRdRvz6b30a9Z+zffvVt55kGd9pbh7xQRkq7rirpJ
	 pJ/9apNlXFXcWabQhMfECPBFBHVslQC6VGkua+G/uc1FydDn7076LIZKoNi/vrQt7t9fM
	 4fKSMOA7lbikiCuc3utvjkf7lg0ab22uk3tBBjpfjOWdM1b6k8IiSA5jD/GliWnT/DRwY
	 EJyR26W/buxa3RTOuROgd+m9zAseW3lk6epgE+3eFwD4ul2dfiPzmzu+3X4Y4rkIelWsD
	 U6mHaIROHiZLDWmNJZXnVVWOve2N7aKLGtT4DVRskxAtR5X2u5aA+q5GuowWcp+whPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
	b=iZgHgDe7FbywUOzRdQbuQAja1BmCXluqFFQ4BVQuWiZISQbufrbrp8FpOr9kmjRrD5i+
	 Zh6iQSlYwxCtNoMZylVfyoiEAbnC6WAdWr8nFeYX5dGSrt0nfQROAtwPQO187kfYlvqpc
	 b4m6zQrjoXTMp9wiBKhh0UtAZiQryxTlTTQRLSjlVSMP0NzZDRv03kBAAwc2g9g0+ahso
	 JX68JwGkiVI0RKkb371aYODhOpFi0mZfXVRe33NzHm9qzpqDlvlajkpWcGJIJTF0YFM3I
	 B3Y7B477y7bEi5LiKsVtGqJP4huGdEpu1XK6iLCbGvYzW7Oh6q1uQZ4ltVjUFeHb5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vY98gdGV;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25407606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25407606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vY98gdGV
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4fb5d96b3so2625997b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935240; x=1797540040; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
        b=vY98gdGVWCbFjjUkougxtyxxyJbPR2tGx/rhYR7eGIYfpFtmExllTRHJZtFTFXAd9j
         5wGbJJPF0HC8a7Rdlprk611VZdYD+KykNYZzl/i7AB56QWKm8VLHZOYi1ph8xnzvGzTa
         0K7bN71Zxmbx+dKZfwyK1vbxypfnCBGowsXk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935240; x=1797540040;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
        b=xzPYRdusHqlj0MjM43WFhPIWGRcbSshYQt9BjxcFV7qwj68qCMxATtrHhc7Ns0eNQg
         YXdI1vu9+S6X1naR8gMy2tbYkyoTgqCgq+obDdjxbraoYLxzR/fJbeLzy/3JEz+4A7Ob
         Y4NALCyij57eqBgcir6H07NiEmT8hyjeanPULv6HjtrNqZ0EBTnlo4L5Xj+waAhvcK4c
         cLaRwAsekdGdQY/aucYGt90FTkItktkgkVKcLscklfsEhayhOI3jk0dzI7EVdNPjBljI
         oz9nwge9n4bOXMaVqUuOMw8hpVIpyvCKEkbasgmfcuYVNcdErc4OVVMo62qnvw08Iquv
         XOQg==
X-Forwarded-Encrypted: i=1; AL+hErFXZ0z8eFp9QKNxbssBxxKY41KqCygN07x4SsbqP6GxMOsdMpHPhBFFM4rYyWku95ft3OJ2aLD4ltvepTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9G3Nq3cT1N+5xfogIljCtDlNTrCUN0gn5ICYbxhfvl5Kv2jOwm
	ym6URTJbNnIqVe+io7v9KMvYi7rHDEgtm69upxVruqPviBjFzEncXvsZjV7p9CnhyZ8=
X-Gm-Gg: AZFdTZeHgdA5yi9jkNZky/58J6z40pCTb9NkSYhhGk+s1EZSlbxnotMvRUNr8Gm60uS
	7amCcbT38ughqukS2tuNk+MVCHkeBDs5j8UyO+XokQskGqIqRzG5aIcTRrn+FHB0BllqqdT02Px
	OEwv7VSnjcy/H7wH64+WMU1whNEJvyn0r+QYmgSechL3N92tK/YoOrzhlDPDBJ85EiMeYUkfVwd
	RtVn36HTaWGoa29cBIfjWlom+oHzi5GbUKnDOWl3BfG6ywODUq3qMxGJ67Cj/14TkdX/lcHkaTo
	p5WBxIkIz15LnDGc8fU3P0d3gtiQi3hSodePcjSnln4Seq5/XSohRurXDQVYAZ+JyxKBtvbrlA/
	ms5935L7tboUsWe0hAEkZYLZFl+BtsTBkdS3AHg3g1KzPfLx3nhQ11eqyH50FA945NOZgLUE0sI
	bODvgq/elszXrMr277NW7QTfWBJ81FPu7BUeX/BQiCkvZ7aXbNW0lznsqOGIEeSlpviSSnS1JL2
	0u8ZAj3hb9eM9HJDHs2gAz0QS5pQYROgoTZyAsYyOQ8ETvUtgT0jZdLqKiiGb/5CRVhExRus8/7
	ITdHudcXe4sSuK6UvfRCqAzGhFiSTRjE7CNM9YcQdtnc4tsBatGsspGAfyZk1b1+biM2QbUuTUb
	iP8/2eA4N17qBe5o4iyZQMpxNgt4wpsR62ECYY67JoopCjRfX/m55DOUXG/KhQvvAiGsKlx0+if
	OkowxkfwK2IkVSR525MBkmlrbkXw95b1vNtoqwyHFc1EJ/coTtppq3W3eqTn8e2CFbzsy2SS3y/
	Encr92YaqM0Tlf+x/0=
X-Received: by 2002:a05:690c:9986:b0:8b0:c8be:f884 with SMTP id 00721157ae682-8b75fd38143mr218087b3.1.1796935240183;
        Thu, 10 Dec 2026 12:40:40 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff50sm1141507b3.4.2026.12.10.12.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:40:39 -0800 (PST)
Date: Thu, 10 Dec 2026 15:40:38 -0500
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Suren Baghdasaryan <surenb@google.com>,
 "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>,
 Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
Message-ID: <axsORlbPDkhOIeNV@chrisdown.name>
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

Hi Shakeel,

Thanks, this looks good. I've reproduced the issue and stress tested it
under various sanitisers and things seem quite nice.

For the series, with the kernel-doc warning from patch 6 fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

And for patches 2-8:

Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
