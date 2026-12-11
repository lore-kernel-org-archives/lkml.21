Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961627;
	b=F3g3xFZp8OAbwHi9hdCM3HoqlSmjz8ZkEqGj39RJsnf1zeIcD9PLoxo6QSQGvK7qkPJf
	 W1gKbdQGOV0iPwrMOJThjjw7o6l8IImYOTnSjigk7uSqcxQgJA57gsfhFZASoN0/iElDK
	 CseLNBnwGRysWRzkz6r+/ek/MJ6DzktgPd30mLlnbfNGvsbJQKma6WWcdLZ5ZdCwKWrX2
	 cE00N8VGjNbFGDdrugAxRg/1suOWjwlojRjOrtYZA/RkRX11t6IgjMJWERs3Ja+cHmgLR
	 5F8BCR01oTnuT2c5UYtn5cg3WCYrVgzRp56khkib3DNaWx/Ic2KWVF+PMfy59WATGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=83fUppe3JmhLnRG89nY9zf2DcrcxP1lcFBRyxkbAbPg=;
	b=DKzcPDbodEpeBregdOi8uEw/RiOZwkLyPXBePS8lt7xmLmcSh6wi0zu9j4XTw9daS5PO
	 iZ+wVucGMI4Pau6IGm/5jCir2APF0DGn2lzb9Fv/eRxE9cvg5J61UsLLFCHCzms9gYWQu
	 WCzgDgEGO8DR/gcWeqQcidJA1612olgQbQnfJ4X73OuPNeUWPr7hW9MLJLfzYp90AigE7
	 f1ewTLVjTbPl76SNb4fu5+4LmV3MLcvVFu2c9m7TqIIXgFu0/SSVZDWbUXxZr+EAFjAi6
	 VFHepl+DnPaZIWeUipAJcRqogtVAm94ao7aQ8FTzGb5mvsxjFSIh5K+Lj9RwDvu5twA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PWEWx68l;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5A7606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5A7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PWEWx68l
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4f4095a7aso2504557b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796961626; x=1797566426; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=83fUppe3JmhLnRG89nY9zf2DcrcxP1lcFBRyxkbAbPg=;
        b=PWEWx68lTIJHzry08gJq2kOqb223axBlckJUwkJSHQDkPZVFf9EMYxPYTHYihF2hEN
         WiAkF+IZg8FQkbmHXUrnl97vsLYZzFZDS2/hYLjzsJ08hN3xyXRvehR57cXXvHVTTXYX
         PCb1U1IWPnmWo3y6IxVXh2Qrf/TbMZvTS/zrI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961626; x=1797566426;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83fUppe3JmhLnRG89nY9zf2DcrcxP1lcFBRyxkbAbPg=;
        b=HrrcIfwwvToZPWH8VxeWVZaSRoKsOV64BKQohA7m9SezEfdBWhmN/TO8hOq9SU6B9u
         ZsTDJTpxlo4v5GV1Uh7SsDqVbjAt8XOJcGX2002BmelZ3MWEgXCTrpap9ZRx2akcO+tp
         xXWfBaNckoi8rH6E+FpP2bzvCf3RyQ5Ykj8RZVTc8fO/Z3gllvVJT2qFB55657yMTTAB
         4DtLblEjB2S+pgbgDQq0NCPj+kwX9E950w305+uDUPMcXal8tun8ITQVFcLFQI0KDNFg
         rnOnw3FStMwUCU7NEYskUVHgn54IN5BbPM4pDkc21nA5IJghBYeVctoe2Uj/wnU2trdj
         PpFA==
X-Forwarded-Encrypted: i=1; AL+hErGv73cgmOisE9Lc6ynM2l+DOTQbmG7YZq4yiCyEa/EKRJHC877U/y4h0TJYH/ia8bUDObMaV6djNUL5Qik=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d6qmThmwYT+bDL74NDNE6MxTdv4GqsiBrqMd6j5uiuwrB90r2
	bBpTxxNPz9+i0KfxPpd+Ghp4f1hphK1lIclvTdjYD/GjIV5i7Uc78clVWbSTiOnYLcM=
X-Gm-Gg: AZFdTZdeI/BOfTGrhEZ60Y501s7pq0XfoqybitVGG02QclcFHErza+h/shccIIJIj3K
	7EJxPrcS8v79DWi6lSXODISA55fMWpZk1giiITkELQcMmzBJ1II6pJZeBcsI31vU8sKCiGd1BM2
	3ckBW6G9u6uLRxBXPmgEMmsTumPgCo+hnTXBdanH6hNsTGnjlK3yyOQiur8Q3a9j9kE0tJSqlW3
	6TSBptRk8WBodZlJ22I3zQIjrl6Hm+TZYmDXLpyq1WArxQ4d0xs5UaU09Yvl0lr6lWFDd4A6cCP
	fy48mKCOrersqvTGIK8xIUUE/65S7wK7lVb0pZDoiJlv4JKJ/glJJRR7cuOlk15vXfAS1YB2UGt
	2lVRaUls7x8kRAPG/z2hNZAWog6xdpb+/H/SzM6KfNVyzFRRIDQOFLtsRBRPFSmGLiyYVXl+FXI
	DH3CKl90EwnBECKef/UNbyk6gVZMAbpMUeqxJuBA20WGY/UfwGIFN4czjZeSz2jufxDYx7H2/Zs
	YaHcWw6o3TBj8zopHL1is4aBcIBlbJCsNpdJJnfK6/TY+0nydnTC1iVG+F6f9pMqccK3jB1SmaX
	c6Vfu/SRlFkModGbIGCC3YQa0ALs8oYlo6fwHmGqK2E5ZRUWfcAo5yOtz2FofifknJzd3etXFdE
	lV56UFFpz1nlJOBRAoqs/jIUFbKjdabsRTDZN6POD3+JloFVCdLRuoyCKWBFSEuD1iiRHY7nKbF
	MlFktDFYiGiWd/4EoGQgfk0WIVacgYUSd4HVXYBW8ET0GAU/H3kYQWUTHIlEKrzVKnUB5yKavbl
	n3EWj1hS4SFQ7Pkklo=
X-Received: by 2002:a05:690c:e650:20b0:8b3:47fd:a020 with SMTP id 00721157ae682-8b75ead2f8emr6705007b3.35.1796961625796;
        Thu, 10 Dec 2026 20:00:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb8af31sm5408497b3.19.2026.12.10.20.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:00:24 -0800 (PST)
Date: Thu, 10 Dec 2026 23:00:21 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Dave Young <ruirui.yang@linux.dev>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, vschneid@redhat.com,
 sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
In-Reply-To: <axpkSs_EJASEZmI6@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora>
Message-ID: <axt1VfnyAg5a-4x-@chrisdown.name>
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

Hi Baoquan,

Baoquan He writes:
>I understand this can be reproduced with some steps. BUT I don't think
>dumping vmcore during kexec reboot is an expected functionality, I never
>heard people use it, never heard people complain about it. I am happy
>with one lock to only allow one to do the loading, jumping at one time.
>I am not fan of being for a rarely used case while introducing a new lock
>to make it perfect. If this blocks your work, or you did see a crash during
>kexec reboot and try to debug it with vmcore dumping, please let us know.

I should be more explicit that yes, we've seen this in practice, and it is
relatively problematic for future debugging :-)

Just as one example, since 8bd2fa086a04 ("virtio: break and reset virtio
devices on device_shutdown()") in v6.15, virtio_balloon's free page
reporting can run after device_shutdown() has broken its virtqueues, and
can then hit the WARN_ON_ONCE() in virtballoon_free_page_report().

Now, that was fixed in v7.3 [0]. But you can see the general class of issue
that we lose kdump support for. This is not the only kind where we have
trouble on shutdown, driver shutdown ops are also a common cause of issues,
given we run so many types of hardware in the fleet, and this loses us a
lot of debugging visibility for that.

Re: the lock, I think this can be done without a second one. kernel_kexec()
doesn't touch the crash image, so it can hold kexec_lock in a state that a
panic is allowed to take it from, up until machine_shutdown(). Loading,
unloading and hotplug could then be left as they are today.

Would that be more acceptable to you?

Thanks again for your thoughts!

Chris

[0]: https://lore.kernel.org/r/20260624140846.2616797-1-den@openvz.org
