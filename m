Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866833;
	b=AaMTDkh6xQftK61orRFsgVFoH5etmTBZZisHdVgf99gltGQMR+bb/93fzZLBRIhUL/Wx
	 jzwylhY2pjoouGlMdrThDXYJPtc0kAYIy/3rCgJXdr0DwDZVTgra6fskdCKxxm6uCV3ZQ
	 pG9VHcouxM3DSGPPUvbZ6xlMXgtIY5EPA3dnoHNWc+/lEpWrdfQ62jeq32M4811qvQSC8
	 pLKctH/IV44dMDrQAQ/XZMWinyFmRkXe7U5w39m5EUMWGwwUY3dVWjTDmUw0pUDO82tuM
	 fzhFapTfyckYHv2wkH2BbSgTZlyNy9+UQvtDmKWhNs0E9RUBlYB+sluRub8FzQmn+nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
	b=pUx6YA/Q8iy85+mK8OBUPYczbhj8fzMegM5SX24A3E9BnjqW96sAbzmtvPEP0ff6p4zB
	 0exekQ3lq3yiuoN/+0t2Ktj/J1/FrLpeo8oVVZSg3z+kr/AfR9oHGewIRcXAJphekFD+z
	 sA7uU9bOTWdAGqEkAYVlsJSjdti6ZxvmWA6HP1YJAWIBjuxkQv9WiIsz3L4KMIPTUUb7d
	 wKsM225sb/fOVP09JN2qi4LuE3VeeyN+EnxXLblxnWJnWcvZHVPdXHxV2vIu0Nk5zH/ur
	 0uuldd7xcLWczNZ4ulPaPDM5RFNoMwMRq3thsgsS2h90mHK6NvD8e1JVO/2o8ehaKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ixTtt8L8;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922D1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ixTtt8L8
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so303962885a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866831; x=1797471631; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
        b=ixTtt8L8va64d3VoBTfjUbqvBimnMTyoKsYYf6D55v/lDfitH2phpoyMn4sOA7curh
         zhKW3kl9MFb9xDjvUBsb7dUmOrxUvYos58I6sp3p6oCYjxKKqK3qjzi1LbEnqIjLsvRY
         OWuTfigdHYAZdkxYCSzMY7fn/t3oYDXlyyuIxOWH4q9b/AU7ztp5FFAdgQspZbgi/I0C
         K1o1F/yyedG3pq44oV5sFw558/WP/fc5ME6uH49EWHFkPqnqTsqA0mK+nHL3Q5VLwdUm
         VhGzufkM6Tkz/lkiN7YbtTANGiIx7tDixpRbxHWRyKOdVqjf5s8YQUHtHQxHsv94g390
         5Y+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866831; x=1797471631;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
        b=GNcrv5gUVpKC84BLEtrt+W7NEbdV3EOpNOZlRrGQXrLWrvdT8RBn4VTAYmEoFvXWP0
         CzrbQiKSSmlF7bmOJQoial5xmq+oQuDtgts3iMjsL8bz/lrKggv/bYZNJMKtoOJuhfdb
         XFesDxJkenQ6PHWvPt/35XIcf4Aqc9ZsV9GNyVp3SpOl3MJqS5OCTnFYJXC9s4SRHY0x
         U08aX/Is4xvDhGy3zJgUb0Whe+ecpjzxIo881A+iM6G8brBNUTnsA+4E8++Bf388oKbC
         C3+EuzQqyGtgfIz4ReROCfNYFCsAhWUS3UaoymbMtSsJubd9/0ruM9TzKpbzByRslQp9
         Y09g==
X-Forwarded-Encrypted: i=1; AL+hErGDxCovdczPkSHFGrwA0IbVLaHWtHLZzAjzDQgzYcAvWw2uLL3VsyeJho7UHJo2/PclkLjP4eokU0LMD5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+P3kwQ/wude52D9O1/RqiCNheM5xXueKM/z9swzsUUVnQIHMi
	1EwfQuXm1N1yMQvvu0HvAnT884PwL2ZQMCBnjvE0pwZqca0sb4gx1vIfI+rlBoDcu2WswZMtY9Q
	jk0RNQepNBA==
X-Received: from qknpy22.prod.google.com ([2002:a05:620a:8796:b0:93f:c1b:9052])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:408f:b0:949:730b:53e9
 with SMTP id af79cd13be357-94ac2e714fbmr877346285a.31.1796866831361; Wed, 09
 Dec 2026 17:40:31 -0800 (PST)
Date: Wed, 09 Dec 2026 20:40:30 -0500
In-Reply-To: <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202211046.3007751-1-poros@redhat.com> <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com> <willemb.7a267629888f@google.com>
 <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
Message-ID: <willemb.26840405e7fc6@google.com>
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: Willem de Bruijn <willemb@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Willem de Bruijn <willemb@google.com>, 
	Petr Oros <poros@redhat.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
	Alexander Nowlin <alexander.nowlin@intel.com>, intel-wired-lan@lists.osuosl.org, 
	linux-kernel@vger.kernel.org, Ivan Vecera <ivecera@redhat.com>
Content-Type: text/plain; charset="utf-8"

Tony Nguyen wrote:
> 
> 
> On 12/9/2026 3:13 PM, Willem de Bruijn wrote:
> > Tony Nguyen wrote:
> >>
> >>
> >> On 12/9/2026 2:18 AM, Petr Oros wrote:
> >>> Hi Przemek, Tony,
> >>>
> >>> this series is marked Awaiting Upstream in the netdev patchwork and so
> >>> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> >>> [1], so neither is in the netdev queue any more.
> >>>
> >>> Arkadiusz reviewed v1 of this one and Alexander tested it on
> >>> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> >>> reviewed all four patches of [1].
> >>>
> >>> Could one of you ack them so they can go to net directly? If you are
> > 
> > Why do these patches target net rather than the usual Intel process
> > through Tony's tree?
> 
> There were some recent changes [1] that netdev would apply Intel patches 
> directly with a review tag from an Intel maintainer or, coming soon, 
> select reviewers.
> 
> Thanks,
> Tony
> 
> [1] 
> https://lore.kernel.org/netdev/20261125124652.3843638-1-poros@redhat.com/

Thanks Tony. Applied.
