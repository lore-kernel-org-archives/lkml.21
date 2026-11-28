Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892607;
	b=MndAD4pktInz4aXX4rvgtQoE97A5j+94Bw6gQXDjPQhTiHY9XtWQWTcuHKcvHjUzjCGX
	 jHlyZeCIScuSbBDjaMOCgjv3EZb5W0ZUjNqS/2URnz+91hOrj42V7vWPG1+gymFRKEtp6
	 TLuw4YDiPTyGcscBfKMXlL8UIfw3fxkHXDKjplABaTy0rioM8bhSGksfFZEDAzoqvM8DA
	 UaK7nrXlyL4Nu0w5tYKNUdHoNu+ASlr1s5WyGxLKFEXangvxnbkjPWMNsjBy7NmGSWk2i
	 bxdPR9GMWKUs/fGeNjaX4DGELH9Y64j7CykhdSYu13I0iA+7iDQkwXaO76EYj8bIgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XW2vTnpNQpEF+miED8nsZLy+w3EPfY3fsQezaBe7hac=;
	b=HqUeM1076Y7SWLizKn6eckEQIC+tf/zUF/pC05CJr0/Vj61eB2U3kJdmjoXTO6MUnxHc
	 4i+lyiKOsG7eGhD2l3mqktpMUCJ5ph6qhAlAlO9q72DhFGWddXKyViOUvORvFHl1eoDc5
	 3W55+v9cicA02TtCBk/d/w0pCA8F9tzyuq4qAsDcEJUuDOV1QWeSfuBVVzsOl/n0vSH9E
	 ObkuxXpy4tTL43u0pP7h9Odxwsj67ZVr/6jm7ZeNKa2bRq6BWaemJZRFt/67iHqUengQI
	 6OMWG6O02CRJuxczulJWZyGPADmQ7Pr6Si0277dnRS4WEDqTCc5QzZLaenBTXY70GvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ts0WjYZs;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD14D606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD14D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ts0WjYZs
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1202638a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 11:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795892606; x=1796497406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XW2vTnpNQpEF+miED8nsZLy+w3EPfY3fsQezaBe7hac=;
        b=ts0WjYZsHenlwElUDh5rtarr47h6iHRwLivp0kx3QBAM3mIHeGw5CyPo0Gq7AUFOYl
         wpGD+UTJWlN4FmXd4Zj2lEgVoFiX3n2Iw3T/1wnFOXZbawT2bkyr57BOsom6V0mBaGrt
         XrGchj0IE6OgY5o08rWrYjgEMwFfTozk8fKE8f+Z9pmIA33LxN/tVsP3Bwtic/yOMNhL
         LnTIpn6OJgH1GfLblCzrNk1PKQTCd7FqjZn1AtK6F5U0zgMfRAILEZRPfljVrAlCsHY8
         PTvN3xjgGAJPxpGD+so19/rMj4qGMNYSHpCcngURZ7C6btuUHfK++B/bt3kmHDMLRECR
         HEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892606; x=1796497406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XW2vTnpNQpEF+miED8nsZLy+w3EPfY3fsQezaBe7hac=;
        b=fEikPlD05TzMbV44IbyYFFY5dhDrhWczQtcBte6jppCSTc2YCKf19jxPog4QfKGks9
         6/tzgbcFkpycOBCOpGYqhrM7Gay+rGKOVemRP2NaZNYXu7IPYb5T4NPfUdpnr0CH5r/O
         e5tICyjz4vu4n/K9Vjh9viS/CsnuVJLlOToDKDlWszeJOq1+nJkAEv8uhTgcXcnrDeo1
         QIO5FX9JDDfuUgMEDth4Z88zr45A63NK5znrcFWBP1KICCyXWi9+pqP2dG5UUSkKQzEP
         9Bf5WljwN3OdshQVSG+SfMDcakg4GNTAIS20m8DN8VjMRsMI8Bt7GW5I1W8lvwdegtoq
         +2BQ==
X-Forwarded-Encrypted: i=1; AL+hErFFFqkc28UVcgVuLsRrvw1tViORAYeyi2JgJh3m4XELmk2M3aOAgtvPKJyCsUBh/0CKdduiIC9x5xxZqHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xaCYMXa92BlDTYvYqsFAkYBj/M7TqOYIzx2AZQCwM+LjPTA93
	hRoG7Yz3GV54u7bzWEbXaal8AohNGrl8dB4WZAJP/BIwt+23Wn+8SbGhgqbk88DQ
X-Gm-Gg: AZFdTZcSWiW34pf7W6T+AfUwXfbBgnwZXeXKZS224ZaU4DJaqOZsmpPYlcySqZ2rB20
	p5c/WJrvGfGE9g8HkX8BFtVEcZGZkoWCs4n4h4t8K/3TuhdyLQexFHz7quLh2gauRPz9QVNg1Oh
	GwBpawU+dTSuJmOCZZ6n2+voxPfyl6rXWwq/U2yCzJRv6Vd6jlbXA7hdDWx9V1nGMjuat5fuUI1
	J4VjOy9sJOm6qRbD4ImAvgQQe0fL+LuZISxBEbWuhpDKMLkfv+LQiI48mG6naufnmJtUrjMsfKi
	XOyZgHQlstfQyEkvUPZE6l/vrEmVypZHpKyEl1uhB82tYE0elJwXNDzcgT4a+8swi8LqOtu8jwk
	UvZVxa5iw74DUUAWJoZHMMZvjp1W21n4JOeaMjY85zuUdXvcFXHV6aho2E2Cy40nbfkzZPyWI3m
	heoakAkpjLrz4XLfxD1V8rVYaAcf3Oc/99CDw6Jf4BozE0aY7nbLEPgOcsJGHzYmPRoGVmg7ob7
	tnnrwcJVGkRzkMqeeYOfkyCDBHGpLn5LTCPA7wMJMuup/f/+nOmwtES7mps/ixQHp6liwJQnUzq
	WyUSibdY+vvY9K+d4MPgYCzPrq6nn7Mgm6xmEHHVyvuWm6TYPdkEUHzSY2JTq6mY1Y010okicpH
	R1J2IYCboYr8wNQDXeuwG+Ow1Jt+FWQIYNRPPiyepaePgZQLcUAH4LSe8eqj8BjEwOFVALTbjgC
	Z1xKdE6tVTnUGR+DYQw08INr8=
X-Received: by 2002:a17:90b:4ad2:b0:3a4:7730:33dd with SMTP id 98e67ed59e1d1-3b41c99525fmr29215736a91.58.1795892606038;
        Sat, 28 Nov 2026 11:03:26 -0800 (PST)
Received: from localhost.localdomain (206.135.124.34.bc.googleusercontent.com. [34.124.135.206])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm44912571a91.13.2026.11.28.11.03.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:03:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Greg Thelen <gthelen@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with mpol=default
Date: Sat, 28 Nov 2026 11:03:02 -0800
Message-Id: <20261128190302.24895-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261127161049.aa45a628196a82f90021b0f0@linux-foundation.org>
References: <20261127230015.30733-1-evanfengff@gmail.com> <20261127161049.aa45a628196a82f90021b0f0@linux-foundation.org>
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

On Fri, 27 Nov 2026 16:10:49 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> So aiui, remounting with mpol=default "succeeds", but new file
> policies still get the old mempolicy instead of using the "process
> allocation policy"?

Yes. The remount returns 0, /proc/mounts keeps the old mpol=, and
files created after it are still allocated by the old policy. In a
2-node guest, after mount mpol=interleave:0-1 and remount,mpol=default,
a new 32 MB file was still 16 MB on each node. With the patch it is
all on the node of the writing task.

> hp2:/usr/src/mm> egrep -r "mempolicy|mpol" tools/testing/selftests/mm

I can write a selftest for the tmpfs mpol= option if that is welcome.

Thanks,
Yifan
