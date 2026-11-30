Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004554;
	b=Wl7LDvsFK9e/vEoAaGB4EMOwC2IPuk6sQHXJBw4wSbvmsU9FKRO9Z1NzeHarMxPPB+Va
	 zXbfTv2oAyYcepxm8q0wYohYoXhjMe0ATj2433OFG6XdRVTtn789UvlsjqHEIOSNM6R0b
	 qIVfNWjL4PzrJuNuBF2AsKm6N3zk74YnVYcCR/65K9kpLxo7NHBoMAAOoTN7D2zdBPKlw
	 srn1hU+eWY5Shmbjrwt4eDvzBnrHhCqEk72/yDTPICZMT0WQKzBbeAI4FXcgO/zUBX4Yj
	 0Ob103cN0YwQrzlGjsxAvl89A/TqQ7sEgcb40o2XfI6QrEMY29l3Qf3TmJ2YTDvKneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5c+ckJlB2JoNG3Rxu5CJXf3y9mRqJfzcZkNu45AyHW0=;
	b=f3bm2Oe6lWVEcsMa65rjBFLmwnYlywlDQZL3NTGYlXsyQKqXfNgewV5bPUrduNtZad80
	 65ixuy/FDBzQDm1BSPMOf3D/fjZ0fQbmtaqoc61q3G6eT0NSzXyjZWQayezBZy5EUt8/q
	 SZnA7xjI8+YWS4i2sO6qDglIXOqGzHBLfEfA1R3D9pLez6CjZ/ZjVXxK9AhNuzX6Eccam
	 JwKdesiUdmdB0MrRteE2brma6RKqOdx/Vx4dCjx7jDTUU990pMlcnK24dXrZQbOz63dPi
	 GgR2R7kL6WCo0t3fEtLVdiYE26WB3pFkfqE3frqACmG6rdQEYQqB4GGKjM+R4QG0wuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZDjPjs6;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEBA606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEBA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZDjPjs6
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4243675a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004554; x=1796609354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c+ckJlB2JoNG3Rxu5CJXf3y9mRqJfzcZkNu45AyHW0=;
        b=MZDjPjs6Xi5DsZxhDIZ3wn1grX8UzZE2SkDSfd/+Vb9Zt91/k9T6L/qSE/Icmq+PqE
         cD+A18w+sTU+DJf/t/pDi3YIqr5dEEuKR+55kSTgy2hbhL4pPierg5vdqCcAwT0nfb7c
         wdJu121XuiWci55mFGrF1WI5F1CiLEm71CIiomoFIBL5+FeswRwVERJJep71Jo5+hXK9
         90S/jABgVqZykyhtnyQ3+Gycl1tiejFDICuL8NX9b65YZeaRfzDXFU1Ii+meWI+PAr99
         Tdkd5V5+ZnZ3W7GsT29R1PB8swB+xVqFfX0ZYfCBgvPJlLFC8KrxfQTsaqEif1xtHaWq
         LGnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004554; x=1796609354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5c+ckJlB2JoNG3Rxu5CJXf3y9mRqJfzcZkNu45AyHW0=;
        b=Pr6vtATYT3Y6M7lXjXntxiaQn+XExth9o5Dm2UKf+fsgvCM8IUG9qNk7zItK2Y8POv
         jdE9b0EQneZEN+4N1kOlNHnI6XQ3USSPxk0pjvQp9yCPc9W3mRn6uRltIJn02XR/Vs/H
         /AadJ3CeYLbJCYUmDd3w9bDm8wg/sWR0N0M6k9Cz0GctJLIBXO+rZ1t9G+3N4wwsuKie
         WnBTQYz7rNAklAUv8mCho54a9GGDM2rWHd3ZXrcSStkbcfsDRvdUVL6TXoErt47C9iGI
         32nIduPdJkw914wLDiLrgDv1tbPy+yFVr91uhyMiVba8oFDKSnVUegFNpLdPNuEEru+1
         uwNg==
X-Forwarded-Encrypted: i=1; AL+hErFoN7BcJB259V5nK+f+5vQpdvbTAktRaLB/uBNJs6Xb3iyYOCDo9E/Wv+4FcrS7B4NClN2vCqtLVBR+X3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x4SZjwskF/b9gkSBHNEk5XpdfQ9d6q/liEzoo9btOlGkExOGi
	xOssmvvZsJ7Cz3zGm6NvikyWR0mfkm5pZPik+f/j8IDt/3g9jwMblDjQ4sZ1EPd6ANQ=
X-Gm-Gg: AZFdTZcBT7Vazq5e0F8oxLVhDUircDk0VLAPq/4WF76YYD9PXXwjTzT0SEKlxXOymw3
	DFun5PjzhGyx65twOHS73xhGJlwAb03pMcvugdNYB5IPhETwZKcIHgm+fMnkOIsJEKhkKGdBc0W
	i3AG04Jk8GzEApGDkn149tYENqWmzHzpyhZN46PdYSEi7SyENeHK7RQNSOU7iytllbm5bRD8Cq7
	Vd2b/sZZJ98QgyEEVR6IwSH1Vd6CvaId4c73IKhfORiJ00cqhCBJGqwpMTzLGqRg5UeSVmBMqkp
	bohJ2sgk5VjU8AButkbZ4os2WVD+jXIH56z5s2+8agUOH63FWvl4MGU5seIxZQnx/d9se8KR80Y
	fcNTzOXAaZdM848+8M14Ri9QlZa+IoO8xH3rgROh7SykRb3NuhXr+pjg4cbmvy3fSVTU/g7L0wy
	fbVoIkejnua2SO3EiJOrW9+E6oVvH6TVwzGcYUJNzPNEGhjqc3qoB9Mh8KGSeVnx+T9M0oQ/bxG
	BjzRiunmNIAErfZxoJBAwJ+y4R5YCzDwIc0HhHP9d9hYh3SoSARqvt0F5hLONUQu3SzaZPzanmM
	tm0/Jler/Wyc0RJ9UOQx1oYigmJhEFFn67wziosWiU1Lpw693LXk5Er18DDwvyHgBf04ErGMZCS
	XirHQzbPIKaiZcMF3C5toqLfU9FCCKp/iTXSZzn3cs54qzej+8vccZoigcw3TV1W3lIYWLfGk
X-Received: by 2002:a05:6a21:38e:b0:3e2:9025:5c50 with SMTP id adf61e73a8af0-4014d25486bmr38520300637.24.1796004553729;
        Sun, 29 Nov 2026 18:09:13 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm15158914a12.29.2026.11.29.18.09.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:09:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: escape the space in the mpol mount option
Date: Sun, 29 Nov 2026 18:09:05 -0800
Message-Id: <20261130020905.79031-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
References: <20261128233747.60722-1-evanfengff@gmail.com> <20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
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

On Sat, 28 Nov 2026 18:13:19 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> >   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
>
> what's in /proc mounts at this point?

  none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0

That is seven fields where six are expected. findmnt and getmntent()
stop at the space, so the options they return end in "mpol=prefer".

> and what does /proc/mounts look like after making this change?

After the mount:

  none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0

After the remount with size=128M:

  none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=prefer\040(many):0-1 0 0

findmnt and getmntent() decode the \040, and the options they return
end in "mpol=prefer (many):0-1".

I can send a v2 with these lines in the changelog if you prefer.

Thanks,
Yifan
