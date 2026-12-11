Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965435;
	b=BnbmPO9C02CiSAeEKxMvgOQKM9rSo2UFTwHEx1EXby0D/pLC3nczzC5pB8gEO0p6I4z4
	 1CDKkP0q0Rw4wcUbtS/jE7ew+YLA66kmaev8nhl66esghbzgZKwa6z82ZM74o7/YSkzd3
	 5BHXQTBd6ApjDL8jM4LzXgCqN2uKqttwBZzzOKh94uWkXRzYm3yE8bFBO0/fDU+/lg8FM
	 k695GcS4Iw5XIk61vP69ZfqV/QIMLJhl654dC8EYjKxrTAGlVbxJcF3ZYfJR70IdmZQX6
	 vo4Y0K/qATDpoU/ZF+oOjyBPrl0LfWrdR4oykfh/W1VCQad8v5LLnq7hk1ZeWs7wGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
	b=lIMB2wgDA/VOOAtd35SuqDDZzWq8JOF95YdBNUq5fi5zbEnCtWb87QCBIJ9TuJCtijVO
	 6CbKV3GPnRuD9DP7qx+/eamkvJcYoZK8BN+ZP4NQjNWkb0xfLHi3tMWW8EFubO8oyYOPH
	 ceRZGzYU5TS9fJoc20f8yYM/5SnR3ypdAw0MWwW1THIiRJ5iV/lG7hhqZu57hOHbBxraI
	 dGU82N+RF7ipHMIyGQk6s3jEv+SGTUe7lGjgf7vcB1dFk07sBsQJ7xSwIdWaNidxMoOsk
	 ap32rkZPwW3W8p8j9aW9Pz0mjs7kZjZQwf4p1fobk3WCJRWf40E+CLR0Q3VGsw/VwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EA8606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so209072241.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965434; x=1797570234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=kRJr3eZjlZYm1NJ1C/k+1tZbnPkO0llsxVuHV70kIPgKjZkWxrB3q8ll3CRw9IQfie
         ZGBzGJxgpi+A2VooVYedglhzcpLVUK6/hDoHDghgXWFvCdKJ9fjVOW7h5099nXwaOxC1
         GAQPq28v1tQIrq9p6ubo/q+I804M2OAvzGMHAR4eiN7q62Qf4+i+1YfY9NCOCHXh38Fl
         rLCyDVKAvSqYCZCnBdM4av09LVf2RiL16YPhjgGKMlZG2kivuQ9SIRjo8MG4jILUD+qg
         lcDssVoib07KvxRrsR7dd5CKBkQEAtCqLpiDiz2zPM1RHHWItCcHx3hh7SlGwNSsrBdn
         XGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965434; x=1797570234;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=lyR4u/OuLoJmC+Tsadx33WubJ4h1kgRn6yIMUC78QQ4eWch0Wjcbf1BSpE+zWtBf4N
         Z/FOIG4z8dKkDgmTfizGa9pqHR/qptY2TDYSFixRlYMWL7Kdf1d5B1UB9o9LlULXZ0Hz
         FyzkYIUFoDO9Yglsq0dWgu3+kgXWsDsxUDhLtkkWur/vuCIxFiuAJyAigvOaZSIpqZ1T
         AP1Hph51qCcmJT2cTqTNoM+T6D6BfOtSsjhjZgszyj70OrU3aZlITtlf1FzmaSZdEn63
         wdvtE39K0huvcEHSm1/+OtPI7BoKO2WpZoh8SrVPtyIWOU8Lu5Fby+nBKBiYAaLjIHF8
         h5jQ==
X-Forwarded-Encrypted: i=1; AL+hErHxEsDLkiPGjZwQxoRVAnKmBhSqJL6dqsaMysu8UDLxGzmLNqlCaIpkdc/9ASx49GIDnAnHxkXfKARsIXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0iMXksl/gU6MojMiQ1KO5gmYWZ507sXcLCmYXyVLGYK++aPxJ
	vxqq4O4UeE09ZJi/M2ajQ3dbenLMG1ZGF8r9a5Jv1Z0B39BQOqKYdwHR
X-Gm-Gg: AZFdTZfC+bUa/9w4l7z3kdonFRnslG2fCja1H4PQDVc4J4JkJvYkbffQQGiWmr5lMOW
	Z5ONByai2Y1WvGiU/YeyhhXPBouoJGxiHBJ3568OQBAJwIFeLji1Gx2TtoS6N3yPBFPUvMJrLdj
	NaLVKqTBCgrajkOXtUYt0XEm5UAnNtRjLXiJeHAqIK1llV+5QYaWOQ5GLNZXtDm55/lkXk+oWRz
	YgEdPoTrXqpz9NETVUCAG+Uvi5pcbsuFYv2n1CAN5n/ZkwkPSCgqEIvO+uvcqB7jC3dZ5hMr6kT
	YVAfcSy2Zu2FUCf8dLtu2VYi3hEYrKOsaDiDt89NBR7o135vAPKFtdJgxI7lC3CijxkBQKQutTM
	FDQVOz5ZjuZ1c71MzPdzvBC4SlY0EmYfboXn/DRdC1j0Sdhy1GrYFHYoXkfDi/QTNQdvihwfmzR
	5qAT3HZUhcetjW/CNEKe7j0e/YvGvfaeEYqLm3JMiedJ1LOzg4ycS1sx8hX5r68uDNt9K84Di1e
	35FJfjGHF13FdtkHdjH5NKJLho3Z7veoXZB8ftKtd4lzSMGx+AvWbsn6HiSav+x1UuYp+bWEWWh
	OaNzdoIYr9q+ueKgZ+khhjz8Nw35z+/vay7oVHbnSzBkSuhrVtOHz/UO44podYTW1rbiww1BzF/
	PbruckBmV2Pk1KkC5b+iaCGKTMR0oBtxKpQ==
X-Received: by 2002:a05:6123:4203:20b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f069e7fd5cmr276225e0c.1.1796965434245;
        Thu, 10 Dec 2026 21:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa638bcsm231323e0c.12.2026.12.10.21.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:03:52 -0800
Message-Id: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stefan Hajnoczi" <stefanha@redhat.com>, "Stjepan Poljak"
 <stjepan.poljak@gmail.com>
Cc: "Stefano Garzarella" <sgarzare@redhat.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Bobby Eshleman" <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:37 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
> Someone who can use this feature has a great deal of knowledge and
> control over the guest. I think this should be done in guest userspace.

Agree. We're not going to expose kern_sys_bpf() to the host.

No need for map_get_pages either.
Andrea is working on sharing arena pages between host and guest:
https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
With that the prog can write events into pages that the VMM maps.
The agent only loads the prog. It doesn't have to copy events.
