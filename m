Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797596;
	b=bTRPqMAN+Xl+lw2lr7TnN5VMX9sjs/Ux8QJ746jqCjY4CaNuzf9U/fc89Hzg9xWCz97R
	 GACvn8Vmt3ikZruid1X+bK4oC/cqUBH8p0Nn+CQGfcdz8VJsoSrJN0EySDX03hj6vGbLw
	 S3uRKR+RCDtYX+TtQ7fgcfWwG1TyPAbbeULsOq3EC+dz2hM0E1WWaUSuY4xPic31eigem
	 gkBPYAD0MDBqefSIWJD7GJYDTj0mVt7+1SjROMat5aO9gwV/axMLzKlofwJ7Aypblt6rr
	 i24YUluL+IlzRb7jZgVZyjGpX8hs24tEaDy8k2F549+3ztPfS2ym9a/qaqgGs5se4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
	b=MKG2Y+MxRCQJ90h+Ca6LkN1jgLQ6hSVu07x790aOi9CLwAIiy6G/ezbxx0pNWOxfe74l
	 fgxE7URQP3nzZtWwS1kOj7oNl3MOxbzeaIrtLLsGq944rxcF+UEnBmCKZwiF+NDkH9naG
	 CeOW+/Osousxqn3ZI+pXWQBCewm5GBAkszNbvrwnPin6W3CEcHLwCjXRqFs4azgxi8Fw3
	 uAZhkgByK7M9tAChFA2iNkDBuAj5RSb6mCj5pZWZ+IthocHd9pSCR8Nq38OH4wzGhzCRJ
	 9lcU9mBr7nevRb8mK2Ckia31xVCycaz0hgNQJ7OtNkAu61d57e/XbrH2AB06Euyj7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvstRiSc;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FA7606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FA7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvstRiSc
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da3d03263so401786d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797595; x=1797402395; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
        b=dvstRiScWAh3P6OaSqVcK9nFX8++h36JefbCqlVj26ESUrAwSAwDcBidX6//5dHJyH
         vKSrsZwCnr7hA4p7NcPvBHThUn0d9MMhz0yqcWyzqKMXuNF4rzE22ZSurCBCa+EfZo4D
         oeZ2ZeFCU1zGHlSeRrJF+de/eCf3S5lU12zyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797595; x=1797402395;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
        b=zs68AKBj59pfdx4gd7C8S1bTS8QPJllybg5bI83W9572/4xmryl04rlm34if2IWV6j
         XY/rsc8P1BuPQ++lbuL05v753IIKZEiW2TZTfkeCUNxZ/NNpK80AA9mtXYlNkAvOb6VB
         8EU8TJEojE3gg2mifqPjF0PaGADwMMJ2lCm1a2qQ/NWGVt2cWiI5fzn+dT1cVO3XJDpQ
         bqRM9gEzyAvuRNj+E4W07GSWJnKtpLGmr13Jj0d1GJ/DTvaE6yEdrx9tlYBKzrv3/71C
         xQM5+nkUZJu+d1oECzzWACJPlsIS5GgZzfvWBY4qTbdSC8uPRO7dBBKQh6UM+fJWC0fB
         2yvg==
X-Forwarded-Encrypted: i=1; AL+hErFIU42nxrTF+EhYCz+DDUjeznorx8wpWiHCnV699PoXFoJM77OPN9JzYilg2GyXuPown5QgL7dVSnoW/xA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AoRcqX84y9hsDIbJa4ffcYMXFGaxw5RDGkaoKBDRz/m7BUewQ
	FSUMMBH8EnBwEvfoN0HQaNsyzetybbcUYmn9CHmWYVbt8NqzS75eo1oAzWfWgyRfFUY=
X-Gm-Gg: AZFdTZeLsXK+84GijD081HTCLwTiQl1qgokyDRtPbbGAlcKEO/zb7IqXmFqnenOmdHj
	GvRZydXQnroIVDQ0W6YPZSqbqdpSun6YJIiehgkln20zcUwe6tJ6ExLOyTf4xTWOfKiRGJGcsIB
	mnyiefN55ek0mz4UJXSCHgroevh1ue9GP1aKcdP23YKvPO8a0rbVNsCIPts66gO11ZkjhvHd7tE
	aZSIt15PpORYTzZLJTSeEXlN4RBSNt/Xt9TrhQ2rAI76XfPLEdSsPrq3zuv7Lyj8pEN3Ou5OE/B
	+YgzJTQgxjB54YYniYDpKQIptCdJ6hxlkrj3dXgElCaSycADw6fPtivTAEaO5vVwi/pWYBxaRNg
	o0T95vsKN4xDlyZf5eECUA7q+iNi+lVEZs8fVEhWX7shyc78VPri2wTgAo0LtFt/WuYpQxVwQCq
	K2VTucAORnhu7txhuHnVAi6vtYukUnN62ooDQ9cyNbnTE8AUxXAlSUHrH97NyuZJqa2NryHuXFb
	xuVZT7UFFpfiM//ae4I99xN2H/PcWL7p1VhIRcodpUd1Hz8l5djC0N2pl7vlfLuAWaTsyNYW9+6
	Mh3nvnu7Sk71QZy9vguHJqGzwpy4GzouaQiH+xldB8gD/d8mRUYkjSqjaalCRdzXf2gblZ9ygKg
	MiDoJpb5/vAvxVFtMHj8xqcnpvwm/3M7mvnoOVlBW0tO4XGsr+YAZ/RMkJrzD6cYz68ZZ8NUJlR
	qBxt0j4FysUk+kfZ67ZoTbbBBnt9k5n+A0RF01slq37x6InxqpfyU/Zt8OlWxKMNIqoDKYiCjBV
	6NKdqv2ef6Iaa73qm3J3HgpVnF9+EEPpv/p5Jl7
X-Received: by 2002:a05:690e:1c1d:b0:679:a8f4:afb8 with SMTP id 956f58d0204a3-6802db58b94mr547502d50.114.1796797595012;
        Tue, 08 Dec 2026 22:26:35 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cb4e8sm6119087b3.31.2026.12.08.22.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:33 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:30 -0500
From: Chris Down <chris@chrisdown.name>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, arighi@nvidia.com, rostedt@goodmis.org, tj@kernel.org,
 ljs@kernel.org, laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <179674062993.79773.12632156565287114476.b4-review@b4>
References: <cover.1796704776.git.chris@chrisdown.name>
 <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
 <179674062993.79773.12632156565287114476.b4-review@b4>
Message-ID: <axj0lpK1cDdA_Hp1@chrisdown.name>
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

Konstantin Ryabitsev writes:
>I think `lei` is unlikely to be installed locally, so I would replace
>`lei q` with a curl call:

Good point, thanks. I've switched to curl with the search prefixes you
listed, and added b4 mbox --minimize with the curl fallback, in v2.
